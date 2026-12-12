import 'dart:async';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:gdfu_client/gdfu_client.dart';

import '../l10n/l10n.dart';
import '../services/gdfu_ble_transport.dart';
import '../theme/mesh_theme.dart';
import '../widgets/ember_backdrop.dart';
import '../widgets/instrument.dart';
import '../widgets/mesh_ui.dart';

/// Picked firmware: the file name and its bytes.
typedef PickedFirmware = ({String name, Uint8List bytes});

/// Updates a repeater's firmware over LoRa through a GDFU proxy: the phone
/// talks BLE to the proxy, the proxy talks GFSK to the repeater's bootloader.
class GdfuUpdateScreen extends StatefulWidget {
  const GdfuUpdateScreen({
    super.key,
    this.finder = const BleGdfuProxyFinder(),
    this.pickFirmware,
    this.timeouts = const DfuTimeouts(),
  });

  final GdfuProxyFinder finder;

  /// Returns the chosen firmware ZIP; replaced in tests.
  final Future<PickedFirmware?> Function()? pickFirmware;
  final DfuTimeouts timeouts;

  @override
  State<GdfuUpdateScreen> createState() => _GdfuUpdateScreenState();
}

class _GdfuUpdateScreenState extends State<GdfuUpdateScreen> {
  static const _scanTime = Duration(seconds: 8);
  static const _targetPoll = Duration(seconds: 2);

  bool _scanning = false;
  List<GdfuProxyCandidate> _candidates = const [];
  StreamSubscription<List<GdfuProxyCandidate>>? _scanSub;
  Timer? _scanEnd;
  String? _connectingId;
  String? _proxyError;

  GdfuProxyLink? _link;
  GdfuProxy? _proxy;
  String? _proxyName;
  String? _proxyVersion;
  VersionCaps? _caps;
  GdfuProfile? _profile;
  double _txPower = gdfuMinTxPowerDbm.toDouble();
  bool _radioBusy = false;

  String? _fileName;
  FirmwarePackage? _package;
  String? _packageError;

  List<DiscoveredTarget> _targets = const [];
  int? _selectedId;
  Timer? _poll;

  DfuSession? _session;
  DfuProgress? _progress;
  String? _result;
  bool _resultOk = false;

  bool get _running => _session != null;

  @override
  void dispose() {
    _session?.cancel();
    _poll?.cancel();
    _scanEnd?.cancel();
    _scanSub?.cancel();
    unawaited(widget.finder.stopScan().catchError((_) {}));
    unawaited(_link?.disconnect().catchError((_) {}));
    super.dispose();
  }

  Future<void> _scan() async {
    setState(() {
      _scanning = true;
      _candidates = const [];
      _proxyError = null;
    });
    await _scanSub?.cancel();
    _scanSub = widget.finder
        .scan(_scanTime)
        .listen(
          (found) {
            if (mounted) setState(() => _candidates = found);
          },
          onError: (Object e) {
            if (mounted) setState(() => _proxyError = '$e');
          },
        );
    _scanEnd?.cancel();
    _scanEnd = Timer(_scanTime, _stopScan);
  }

  Future<void> _stopScan() async {
    _scanEnd?.cancel();
    await _scanSub?.cancel();
    _scanSub = null;
    await widget.finder.stopScan().catchError((_) {});
    if (mounted) setState(() => _scanning = false);
  }

  Future<void> _connect(GdfuProxyCandidate candidate) async {
    await _stopScan();
    setState(() {
      _connectingId = candidate.id;
      _proxyError = null;
    });
    GdfuProxyLink? link;
    try {
      link = await widget.finder.connect(candidate);
      final proxy = GdfuProxy(link);
      final caps = await proxy.readVersionCaps();
      final release = await proxy.readReleaseVersion();
      final radio = await proxy.readRadioConfig();
      final tx = await proxy.readTxPower();
      if (!mounted) {
        await link.disconnect();
        return;
      }
      setState(() {
        _link = link;
        _proxy = proxy;
        _proxyName = candidate.name;
        _caps = caps;
        _proxyVersion = release ?? caps.firmwareVersion;
        _profile = radio.profile;
        _txPower = tx.clamp(gdfuMinTxPowerDbm, gdfuMaxTxPowerDbm).toDouble();
      });
      _startPolling();
    } catch (e) {
      await link?.disconnect().catchError((_) {});
      if (mounted) setState(() => _proxyError = _reason(e));
    } finally {
      if (mounted) setState(() => _connectingId = null);
    }
  }

  Future<void> _disconnect() async {
    _poll?.cancel();
    final link = _link;
    setState(() {
      _link = null;
      _proxy = null;
      _caps = null;
      _targets = const [];
      _selectedId = null;
    });
    await link?.disconnect().catchError((_) {});
  }

  void _startPolling() {
    _poll?.cancel();
    unawaited(_readTargets());
    _poll = Timer.periodic(_targetPoll, (_) => _readTargets());
  }

  Future<void> _readTargets() async {
    final proxy = _proxy;
    if (proxy == null || _running) return;
    try {
      final targets = await proxy.readTargets();
      if (!mounted || _running) return;
      setState(() {
        _targets = [
          for (final t in targets)
            if (t.isLive) t,
        ];
        if (!_targets.any((t) => t.targetId == _selectedId)) {
          _selectedId = null;
        }
      });
    } catch (_) {
      // The next poll tries again; a dropped link shows up on the next action.
    }
  }

  Future<void> _changeRadio(Future<void> Function(GdfuProxy) change) async {
    final proxy = _proxy;
    if (proxy == null) return;
    setState(() => _radioBusy = true);
    try {
      await change(proxy);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.gdfu_settingFailed(_reason(e)))),
        );
      }
    } finally {
      if (mounted) setState(() => _radioBusy = false);
    }
  }

  Future<void> _setProfile(GdfuProfile profile) => _changeRadio((proxy) async {
    final radio = await proxy.setProfile(profile);
    if (mounted) setState(() => _profile = radio.profile);
    await _readTargets();
  });

  Future<void> _setTxPower(double dbm) => _changeRadio((proxy) async {
    try {
      await proxy.setTxPower(dbm.round());
    } finally {
      final actual = await proxy.readTxPower();
      if (mounted) setState(() => _txPower = actual.toDouble());
    }
  });

  Future<PickedFirmware?> _defaultPick() async {
    final file = await openFile(
      acceptedTypeGroups: const [
        XTypeGroup(
          label: 'ZIP',
          extensions: ['zip'],
          mimeTypes: ['application/zip'],
          uniformTypeIdentifiers: ['public.zip-archive'],
        ),
      ],
    );
    if (file == null) return null;
    return (name: file.name, bytes: await file.readAsBytes());
  }

  Future<void> _pickFirmware() async {
    final PickedFirmware? picked;
    try {
      picked = await (widget.pickFirmware ?? _defaultPick)();
    } catch (e) {
      if (mounted) setState(() => _packageError = _reason(e));
      return;
    }
    if (picked == null || !mounted) return;
    final l10n = context.l10n;
    FirmwarePackage? package;
    String? error;
    try {
      package = FirmwarePackage.parse(picked.bytes);
      if (!package.bootloaderKeepsRadioDfu) {
        package = null;
        error = l10n.gdfu_removesRadioDfu;
      }
    } on FirmwarePackageException catch (e) {
      error = l10n.gdfu_badFile(e.message);
    }
    final name = picked.name;
    setState(() {
      _fileName = name;
      _package = package;
      _packageError = error;
    });
  }

  Future<void> _start(DiscoveredTarget target, FirmwarePackage package) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.gdfu_confirmTitle),
        content: Text(l10n.gdfu_confirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.gdfu_start),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    _poll?.cancel();
    final session = DfuSession(
      proxy: _proxy!,
      target: target,
      package: package,
      timeouts: widget.timeouts,
    );
    setState(() {
      _session = session;
      _progress = null;
      _result = null;
    });
    final sub = session.progress.listen((p) {
      if (mounted) setState(() => _progress = p);
    });
    String result;
    var success = false;
    try {
      await session.run();
      result = l10n.gdfu_success;
      success = true;
    } on DfuCancelledException {
      result = l10n.gdfu_cancelled;
    } catch (e) {
      result = l10n.gdfu_failed(_reason(e));
    }
    await sub.cancel();
    if (!mounted) return;
    setState(() {
      _session = null;
      _result = result;
      _resultOk = success;
      _selectedId = null;
    });
    _startPolling();
  }

  String _reason(Object e) => switch (e) {
    GdfuException(:final message, errorCode: final code?) =>
      '$message: ${gdfuErrorMessage(code)}',
    GdfuException(:final message) => message,
    FirmwarePackageException(:final message) => message,
    _ => '$e',
  };

  String _phaseLabel(DfuPhase phase) {
    final l10n = context.l10n;
    return switch (phase) {
      DfuPhase.checking => l10n.gdfu_phaseChecking,
      DfuPhase.selecting => l10n.gdfu_phaseSelecting,
      DfuPhase.starting => l10n.gdfu_phaseStarting,
      DfuPhase.init || DfuPhase.streaming => l10n.gdfu_phaseSending,
      DfuPhase.finishing => l10n.gdfu_phaseFinishing,
      DfuPhase.verifying => l10n.gdfu_phaseVerifying,
      DfuPhase.success => l10n.gdfu_success,
      DfuPhase.failed || DfuPhase.cancelled => '',
    };
  }

  static String _kb(int bytes) => (bytes / 1024).toStringAsFixed(0);

  static String _band(GdfuProfile p) => '${p.frequencyHz ~/ 1000000} MHz';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !_running,
      child: EmberBackdrop(
        scene: EmberScene.more,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
            title: Text(l10n.gdfu_title),
          ),
          body: ListView(
            padding: const EdgeInsets.only(bottom: MeshSpace.xxl),
            children: [
              _note(l10n.gdfu_intro),
              InstrumentLabel(l10n.gdfu_proxyTitle),
              ..._proxySection(),
              InstrumentLabel(l10n.gdfu_firmwareTitle),
              _firmwareSection(),
              if (_proxy != null) ...[
                InstrumentLabel(l10n.gdfu_repeatersTitle),
                _note(l10n.gdfu_bootloaderHint),
                ..._targetSection(),
              ],
              if (_running) _progressSection(),
              if (_result case final result?)
                MeshCard(
                  borderColor: _resultOk
                      ? MeshPalette.accentLine
                      : MeshPalette.alertLine,
                  child: Text(
                    result,
                    style: TextStyle(
                      color: _resultOk ? MeshPalette.ink : MeshPalette.alert,
                    ),
                  ),
                ),
              _actions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _note(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(
      MeshSpace.lg,
      MeshSpace.sm,
      MeshSpace.lg,
      0,
    ),
    child: Text(text, style: TextStyle(color: MeshPalette.ink3, fontSize: 12)),
  );

  List<Widget> _proxySection() {
    final l10n = context.l10n;
    final caps = _caps;
    if (_proxy == null || caps == null) {
      return [
        for (final c in _candidates)
          MeshCard(
            key: ValueKey('gdfu-proxy-${c.id}'),
            onTap: _connectingId == null ? () => _connect(c) : null,
            child: InstrumentRow(
              icon: Icons.bluetooth,
              title: c.name.isEmpty ? l10n.common_unknownDevice : c.name,
              subtitle: '${c.rssi} dBm',
              trailing: _connectingId == c.id
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.common_connect),
              divider: false,
            ),
          ),
        if (!_scanning && _candidates.isEmpty && _proxyError == null)
          _note(l10n.gdfu_proxyHint),
        if (_proxyError case final error?)
          MeshCard(
            borderColor: MeshPalette.alertLine,
            child: Text(error, style: TextStyle(color: MeshPalette.alert)),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: MeshSpace.lg),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: _scanning || _connectingId != null ? null : _scan,
              icon: _scanning
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.bluetooth_searching),
              label: Text(
                _scanning ? l10n.gdfu_searching : l10n.gdfu_findProxy,
              ),
            ),
          ),
        ),
      ];
    }
    return [
      MeshCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InstrumentRow(
              icon: Icons.settings_input_antenna,
              title: _proxyName ?? l10n.common_unknownDevice,
              subtitle: l10n.gdfu_proxyFirmware(_proxyVersion ?? ''),
              trailing: TextButton(
                onPressed: _running ? null : _disconnect,
                child: Text(l10n.common_disconnect),
              ),
              divider: false,
            ),
            const SizedBox(height: MeshSpace.sm),
            Text(l10n.gdfu_band, style: TextStyle(color: MeshPalette.ink3)),
            const SizedBox(height: MeshSpace.xs),
            SegmentedButton<GdfuProfile>(
              key: const ValueKey('gdfu-band'),
              emptySelectionAllowed: true,
              segments: [
                for (final p in GdfuProfile.values)
                  ButtonSegment(
                    value: p,
                    label: Text(_band(p)),
                    enabled: caps.supportsProfile(p),
                  ),
              ],
              selected: {?_profile},
              onSelectionChanged: _running || _radioBusy
                  ? null
                  : (s) {
                      if (s.isNotEmpty) _setProfile(s.first);
                    },
            ),
            const SizedBox(height: MeshSpace.md),
            Text(
              l10n.gdfu_txPower(_txPower.round()),
              style: TextStyle(color: MeshPalette.ink3),
            ),
            Slider(
              value: _txPower,
              min: gdfuMinTxPowerDbm.toDouble(),
              max: gdfuMaxTxPowerDbm.toDouble(),
              divisions: gdfuMaxTxPowerDbm - gdfuMinTxPowerDbm,
              label: '${_txPower.round()} dBm',
              onChanged: _running || _radioBusy
                  ? null
                  : (v) => setState(() => _txPower = v),
              onChangeEnd: _running || _radioBusy ? null : _setTxPower,
            ),
            Text(
              l10n.gdfu_txPowerHint,
              style: TextStyle(color: MeshPalette.ink3, fontSize: 12),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _firmwareSection() {
    final l10n = context.l10n;
    final package = _package;
    final String? subtitle = switch (package) {
      null => _packageError,
      _ when package.isApplication => l10n.gdfu_packageApp(
        _kb(package.image.length),
      ),
      _ => l10n.gdfu_packageBootloader(_kb(package.image.length)),
    };
    return MeshCard(
      key: const ValueKey('gdfu-firmware'),
      onTap: _running ? null : _pickFirmware,
      borderColor: _packageError == null ? null : MeshPalette.alertLine,
      child: InstrumentRow(
        icon: Icons.folder_zip_outlined,
        title: _fileName ?? l10n.gdfu_chooseFile,
        subtitle: subtitle,
        titleColor: _packageError == null ? null : MeshPalette.alert,
        trailing: Icon(Icons.chevron_right, color: MeshPalette.ink3),
        divider: false,
      ),
    );
  }

  List<Widget> _targetSection() {
    final l10n = context.l10n;
    if (_targets.isEmpty) {
      return [
        MeshCard(
          child: Text(
            l10n.gdfu_noRepeaters,
            style: TextStyle(color: MeshPalette.ink3),
          ),
        ),
      ];
    }
    return [
      for (final t in _targets)
        MeshCard(
          key: ValueKey('gdfu-target-${t.targetId}'),
          borderColor: t.targetId == _selectedId ? MeshPalette.accent : null,
          onTap: _running || t.profile != _profile
              ? null
              : () => setState(() => _selectedId = t.targetId),
          child: InstrumentRow(
            icon: t.targetId == _selectedId
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked,
            iconColor: t.targetId == _selectedId ? MeshPalette.accent : null,
            title: t.boardName ?? l10n.gdfu_unknownBoard,
            subtitle: [
              t.idHex,
              '${t.rssi} dBm',
              if (t.profile != _profile) l10n.gdfu_otherBand,
            ].join(' · '),
            divider: false,
          ),
        ),
    ];
  }

  Widget _progressSection() {
    final l10n = context.l10n;
    final p = _progress;
    return MeshCard(
      key: const ValueKey('gdfu-progress'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            p == null ? l10n.gdfu_phaseChecking : _phaseLabel(p.phase),
            style: TextStyle(color: MeshPalette.ink),
          ),
          const SizedBox(height: MeshSpace.sm),
          LinearProgressIndicator(
            value: p == null || p.phase.index < DfuPhase.streaming.index
                ? null
                : p.fraction,
          ),
          if (p != null && p.totalBytes > 0) ...[
            const SizedBox(height: MeshSpace.xs),
            Text(
              [
                l10n.gdfu_progressBytes(
                  _kb(p.confirmedBytes),
                  _kb(p.totalBytes),
                ),
                if (p.ackRssi case final rssi?) '$rssi dBm',
              ].join(' · '),
              style: MeshTheme.mono(fontSize: 12, color: MeshPalette.ink3),
            ),
          ],
          const SizedBox(height: MeshSpace.xs),
          Text(
            l10n.gdfu_keepOpen,
            style: TextStyle(color: MeshPalette.ink3, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _actions() {
    final l10n = context.l10n;
    final session = _session;
    final package = _package;
    final target = _targets.where((t) => t.targetId == _selectedId).firstOrNull;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MeshSpace.lg,
        MeshSpace.md,
        MeshSpace.lg,
        0,
      ),
      child: session != null
          ? OutlinedButton(
              onPressed: session.cancel,
              child: Text(l10n.common_cancel),
            )
          : FilledButton.icon(
              key: const ValueKey('gdfu-start'),
              onPressed: _proxy == null || package == null || target == null
                  ? null
                  : () => _start(target, package),
              icon: const Icon(Icons.system_update_alt),
              label: Text(l10n.gdfu_start),
            ),
    );
  }
}
