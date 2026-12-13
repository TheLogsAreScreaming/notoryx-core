/// Drives one firmware update through a GDFU proxy.
///
/// Sequence (ported from the reference app's `lib/dfu.ts`, which mirrors the
/// project's hardware-verified flasher):
///
/// ABORT → check the target is still live → SELECT_TARGET (retried) →
/// START_DFU → wait for STREAMING → init packet (with response) → image in
/// 192-byte chunks without response, keeping at most 8 unconfirmed chunks
/// in flight, paced on `confirmed_bytes` → FINISH_DFU → boot check.
library;

import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;
import 'dart:typed_data';

import 'codec.dart';
import 'firmware_package.dart';
import 'proxy.dart';
import 'uuids.dart';

enum DfuPhase {
  checking,
  selecting,
  starting,
  init,
  streaming,
  finishing,
  verifying,
  success,
  failed,
  cancelled,
}

/// Progress snapshot.
final class DfuProgress {
  const DfuProgress({
    required this.phase,
    required this.sentBytes,
    required this.confirmedBytes,
    required this.totalBytes,
    this.ackRssi,
    this.error,
  });

  final DfuPhase phase;

  /// Image bytes written to the proxy.
  final int sentBytes;

  /// Image bytes the target acknowledged (init packet excluded).
  final int confirmedBytes;
  final int totalBytes;

  /// RSSI of the target's last RF ACK, when the proxy reports it.
  final int? ackRssi;
  final Object? error;

  double get fraction => totalBytes == 0 ? 0 : confirmedBytes / totalBytes;

  @override
  String toString() =>
      'DfuProgress(${phase.name}, $confirmedBytes/$totalBytes confirmed, '
      '$sentBytes sent${error == null ? '' : ', $error'})';
}

/// The update was cancelled with [DfuSession.cancel].
final class DfuCancelledException implements Exception {
  const DfuCancelledException();
  @override
  String toString() => 'DfuCancelledException';
}

/// Timing budgets. Defaults match the reference app.
final class DfuTimeouts {
  const DfuTimeouts({
    this.idle = const Duration(seconds: 5),
    this.select = const Duration(seconds: 3),
    this.selectAttempts = 12,
    this.selectRetryDelay = const Duration(milliseconds: 500),
    this.start = const Duration(seconds: 25),
    this.init = const Duration(seconds: 5),
    this.chunk = const Duration(seconds: 6),
    this.finish = const Duration(seconds: 15),
    this.bootVerifyApplication = const Duration(seconds: 20),
    this.bootVerifyBootloader = const Duration(seconds: 60),
    this.statusPoll = const Duration(milliseconds: 250),
    this.discoveryPoll = const Duration(seconds: 1),
  });

  final Duration idle;
  final Duration select;
  final int selectAttempts;
  final Duration selectRetryDelay;

  /// START waits for the target to erase flash, then for SET_TX_POWER.
  final Duration start;
  final Duration init;

  /// Longest wait for confirmed bytes to advance while streaming.
  final Duration chunk;
  final Duration finish;

  /// After FINISH, how long an application's target must stay out of the
  /// bootloader. An image that fails to boot falls back and beacons again.
  final Duration bootVerifyApplication;

  /// After FINISH of a bootloader update, how long to wait for the new
  /// bootloader to beacon.
  final Duration bootVerifyBootloader;

  /// Fallback STATUS poll while no notification arrives.
  final Duration statusPoll;
  final Duration discoveryPoll;
}

/// One update of one target. Create a new session per attempt.
final class DfuSession {
  DfuSession({
    required this.proxy,
    required this.target,
    required this.package,
    this.forceBootloader = false,
    this.timeouts = const DfuTimeouts(),
  });

  final GdfuProxy proxy;
  final DiscoveredTarget target;
  final FirmwarePackage package;

  /// Allow a bootloader without the GDFU marker (a deliberate downgrade that
  /// removes radio updates). Leave false unless the user confirmed it.
  final bool forceBootloader;
  final DfuTimeouts timeouts;

  final _progress = StreamController<DfuProgress>.broadcast();
  final _frames = Queue<ProxyStatus>();
  Completer<void>? _frameSignal;
  bool _cancelled = false;
  bool _started = false;
  int _sent = 0;
  int _confirmed = 0;
  int? _ackRssi;

  /// Progress events; the last one is `success`, `failed` or `cancelled`.
  Stream<DfuProgress> get progress => _progress.stream;

  /// Requests cancellation. [run] then aborts the session on the proxy and
  /// throws [DfuCancelledException].
  void cancel() => _cancelled = true;

  bool get _bootloaderUpdate =>
      package.softDeviceSize > 0 || package.bootloaderSize > 0;

  int get _total => package.image.length;

  /// Runs the update. Completes when the target has booted the new image;
  /// throws [GdfuException] on failure.
  Future<void> run() async {
    if (_started) throw StateError('a DfuSession runs once');
    _started = true;

    GdfuException? invalid;
    if (!package.bootloaderKeepsRadioDfu && !forceBootloader) {
      invalid = const GdfuException(
          'this bootloader has no GDFU marker; flashing it would remove '
          'radio updates (set forceBootloader to allow)');
    } else if (package.initPacket.length > gdfuChunkSize) {
      invalid = GdfuException(
          'init packet is ${package.initPacket.length} bytes; max $gdfuChunkSize');
    }
    if (invalid != null) {
      _emit(DfuPhase.failed, error: invalid);
      await _progress.close();
      throw invalid;
    }

    final transport = proxy.transport;
    StreamSubscription<dynamic>? sub;
    try {
      await transport.setNotify(GdfuChar.status, true);
      sub = transport.notifications(GdfuChar.status).listen((raw) {
        final status = ProxyStatus.parse(raw);
        if (status != null) _onStatus(status);
      });

      // 0. The proxy and target must share a profile.
      _emit(DfuPhase.checking);
      final radio = await proxy.readRadioConfig();
      if (radio.profileId != target.profileId) {
        throw GdfuException(
            'target is on profile ${target.profileId}, proxy on '
            '${radio.profileId}');
      }

      // 1. Clear any stale session.
      _emit(DfuPhase.selecting);
      await proxy.abort();
      final idle = await _waitFor(
          (s) => s.state == ProxyState.idle && s.lastError == 0, timeouts.idle);
      if (idle == null) throw const GdfuException('proxy did not answer');
      if (idle.state != ProxyState.idle) {
        throw GdfuException('proxy is not idle', errorCode: idle.lastError);
      }

      // 2. Fail fast if the target has gone quiet, then select it.
      final live = (await proxy.readTargets())
          .where((t) => t.targetId == target.targetId && t.isLive);
      if (live.isEmpty) {
        throw GdfuException(
            'target ${target.idHex} is no longer beaconing; send `start ota` again');
      }
      var selected = false;
      for (var i = 0; i < timeouts.selectAttempts && !selected; i++) {
        _throwIfCancelled();
        await transport.write(
            GdfuChar.command, encodeSelectTarget(target.targetId));
        final reply = await _waitFor(
            (s) =>
                s.state == ProxyState.idle ||
                s.state == ProxyState.streaming ||
                s.state == ProxyState.error,
            timeouts.select);
        if (reply != null && reply.state != ProxyState.error) {
          selected = true;
        } else {
          await _sleep(timeouts.selectRetryDelay);
        }
      }
      if (!selected) {
        throw GdfuException('could not select target ${target.idHex}');
      }

      // 3. START: the target erases flash, then acknowledges TX power.
      _emit(DfuPhase.starting);
      await proxy.sendCommand(
          GdfuCommand.startDfu,
          encodeStartPacket(
            appSize: _total,
            softDeviceSize: package.softDeviceSize,
            bootloaderSize: package.bootloaderSize,
          ));
      final streaming = await _waitFor(
          (s) => s.state == ProxyState.streaming, timeouts.start);
      if (streaming == null) {
        throw const GdfuException('target did not accept START in time');
      }
      if (streaming.state != ProxyState.streaming) {
        // Older bootloaders answer 2 for any rejected START, usually because
        // a failed run's session is still open.
        throw GdfuException('target rejected START',
            errorCode: streaming.lastError == 2 ? 14 : streaming.lastError);
      }

      // 4. Init packet, with response.
      _emit(DfuPhase.init);
      final initLen = package.initPacket.length;
      await proxy.writeData(package.initPacket);
      final initAck =
          await _waitFor((s) => s.confirmedBytes >= initLen, timeouts.init);
      if (initAck == null) {
        throw const GdfuException('target did not acknowledge the init packet');
      }
      if (initAck.state == ProxyState.error) {
        throw GdfuException('target rejected the init packet',
            errorCode: initAck.lastError);
      }

      // 5. Stream the image. confirmed_bytes includes the init packet.
      var confirmed = initLen;
      _emit(DfuPhase.streaming);
      const window = gdfuMaxQueuedChunks * gdfuChunkSize;
      while (confirmed - initLen < _total) {
        _throwIfCancelled();
        final burst = <Future<void>>[];
        while (_sent < _total && _sent - (confirmed - initLen) < window) {
          final end = math.min(_sent + gdfuChunkSize, _total);
          final chunk =
              alignChunk(Uint8List.sublistView(package.image, _sent, end));
          burst.add(proxy.writeData(chunk, withoutResponse: true));
          _sent = end;
        }
        await Future.wait(burst);
        final before = confirmed;
        final reply =
            await _waitFor((s) => s.confirmedBytes > before, timeouts.chunk);
        if (reply == null) {
          throw GdfuException(
              'transfer stalled at ${confirmed - initLen} of $_total bytes');
        }
        if (reply.state == ProxyState.error) {
          throw GdfuException('target reported an error',
              errorCode: reply.lastError);
        }
        confirmed = math.max(confirmed, reply.confirmedBytes);
        _confirmed = math.min(confirmed - initLen, _total);
        _emit(DfuPhase.streaming);
      }

      // 6. FINISH: CRC check and activation on the target.
      _emit(DfuPhase.finishing);
      await proxy.sendCommand(GdfuCommand.finishDfu,
          forceBootloader ? const [finishForceBootloader] : const []);
      final finished = await _waitFor(
          (s) => s.state == ProxyState.idle && s.lastError == 0,
          timeouts.finish);
      if (finished == null) {
        throw const GdfuException('target did not acknowledge FINISH');
      }
      if (finished.state != ProxyState.idle) {
        throw GdfuException('target rejected the image',
            errorCode: finished.lastError);
      }

      // 7. Boot check. The beacon ID is MAC-derived, so it survives the
      // reboot: an application that fails to start drops back into the
      // bootloader and the same ID reappears. A new GDFU bootloader, by
      // contrast, should beacon again.
      _emit(DfuPhase.verifying);
      await _verifyBoot();

      _emit(DfuPhase.success);
    } catch (error) {
      try {
        await proxy.abort();
        await _waitFor((s) => s.state == ProxyState.idle, timeouts.idle);
      } on Object {
        // The proxy may be gone; a reconnect clears its state.
      }
      if (error is DfuCancelledException) {
        _emit(DfuPhase.cancelled);
      } else {
        _emit(DfuPhase.failed, error: error);
      }
      rethrow;
    } finally {
      await sub?.cancel();
      try {
        await transport.setNotify(GdfuChar.status, false);
      } on Object {
        // Already disconnected.
      }
      _frames.clear();
      await _progress.close();
    }
  }

  Future<void> _verifyBoot() async {
    final budget = _bootloaderUpdate
        ? timeouts.bootVerifyBootloader
        : timeouts.bootVerifyApplication;
    final clock = Stopwatch()..start();
    while (clock.elapsed < budget) {
      _throwIfCancelled();
      List<DiscoveredTarget>? targets;
      try {
        targets = await proxy.readTargets();
      } on Object {
        // Transient GATT trouble must not fail an image the target accepted.
      }
      final beaconing =
          targets?.any((t) => t.targetId == target.targetId && t.isLive) ??
              false;
      if (beaconing) {
        if (_bootloaderUpdate && !forceBootloader) return; // new bootloader up
        if (!_bootloaderUpdate) {
          throw const GdfuException(
              'target fell back to the bootloader: the new image did not start');
        }
      }
      final left = budget - clock.elapsed;
      if (left <= Duration.zero) break;
      await _sleep(
          left < timeouts.discoveryPoll ? left : timeouts.discoveryPoll);
    }
    if (_bootloaderUpdate && !forceBootloader) {
      throw const GdfuException('new bootloader did not beacon after FINISH');
    }
  }

  void _onStatus(ProxyStatus status) {
    if (status.ackRssi != null) _ackRssi = status.ackRssi;
    _frames.add(status);
    final signal = _frameSignal;
    _frameSignal = null;
    if (signal != null && !signal.isCompleted) signal.complete();
  }

  /// Next status matching [predicate], or any ERROR status; null on timeout.
  Future<ProxyStatus?> _waitFor(
      bool Function(ProxyStatus) predicate, Duration timeout) async {
    final clock = Stopwatch()..start();
    while (clock.elapsed < timeout) {
      _throwIfCancelled();
      if (_frames.isNotEmpty) {
        final s = _frames.removeFirst();
        if (s.state == ProxyState.error || predicate(s)) return s;
        continue;
      }
      final left = timeout - clock.elapsed;
      final signal = _frameSignal = Completer<void>();
      await Future.any([
        signal.future,
        _sleep(left < timeouts.statusPoll ? left : timeouts.statusPoll),
      ]);
      if (_frames.isEmpty) {
        final polled = await proxy.readStatus();
        if (polled != null) _onStatus(polled);
      }
    }
    return null;
  }

  void _throwIfCancelled() {
    if (_cancelled) throw const DfuCancelledException();
  }

  void _emit(DfuPhase phase, {Object? error}) {
    if (_progress.isClosed) return;
    _progress.add(DfuProgress(
      phase: phase,
      sentBytes: _sent,
      confirmedBytes: _confirmed,
      totalBytes: _total,
      ackRssi: _ackRssi,
      error: error,
    ));
  }

  static Future<void> _sleep(Duration d) =>
      d <= Duration.zero ? Future<void>.value() : Future<void>.delayed(d);
}
