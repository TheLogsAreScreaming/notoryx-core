import 'dart:async';

import 'package:flutter/foundation.dart';

import '../connector/meshcore_connector.dart';
import '../models/radio_rx_packet.dart';

/// Warns when a connected radio has heard nothing for a while, which can mean
/// the app or the radio stopped receiving.
///
/// The alert is handed to the OS ahead of time and pushed back whenever a
/// packet arrives, so it still shows if the phone suspends the app.
class QuietRadioService {
  QuietRadioService(
    this.connector, {
    required this.settings,
    required this.quietMinutes,
    required this.schedule,
    required this.cancel,
    Stream<RadioRxPacket>? packets,
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now {
    connector.addListener(_sync);
    settings.addListener(_sync);
    _packets = (packets ?? connector.rxPackets).listen((_) => _heard());
    _sync();
  }

  /// Packets closer together than this don't move the alert again.
  static const minReschedule = Duration(minutes: 1);

  final MeshCoreConnector connector;
  final Listenable settings;

  /// The current setting; 0 turns the alert off.
  final int Function() quietMinutes;
  final Future<void> Function(DateTime at, int minutes) schedule;
  final Future<void> Function() cancel;
  final DateTime Function() _now;
  late final StreamSubscription<RadioRxPacket> _packets;

  /// The quiet time the pending alert was set with; 0 when there is none.
  int _active = 0;
  DateTime? _scheduledAt;
  Future<void> _queue = Future.value();

  void _sync() {
    final wanted = connector.isConnected && !connector.isDemoRadio
        ? quietMinutes()
        : 0;
    if (wanted == _active) return;
    _active = wanted;
    if (wanted == 0) {
      _scheduledAt = null;
      _enqueue(cancel);
    } else {
      _push();
    }
  }

  void _heard() {
    if (_active == 0) return;
    final last = _scheduledAt;
    if (last != null && _now().difference(last).abs() < minReschedule) return;
    _push();
  }

  void _push() {
    final now = _now();
    final minutes = _active;
    _scheduledAt = now;
    _enqueue(() => schedule(now.add(Duration(minutes: minutes)), minutes));
  }

  /// Runs in order, so a cancel can't be overtaken by an earlier schedule.
  void _enqueue(Future<void> Function() action) {
    _queue = _queue.then((_) => action()).catchError((Object e) {
      debugPrint('Quiet radio alert: $e');
    });
  }

  void dispose() {
    connector.removeListener(_sync);
    settings.removeListener(_sync);
    unawaited(_packets.cancel());
    if (_active != 0) _enqueue(cancel);
  }
}
