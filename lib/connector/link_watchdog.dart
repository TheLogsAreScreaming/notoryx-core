import 'dart:async';

/// Whether a connected radio is still talking to the app.
enum LinkHealth {
  /// Frames are arriving, or the link hasn't been quiet long enough to ask.
  ok,

  /// Quiet for a while; the radio has been asked something and the answer
  /// is awaited.
  probing,

  /// Connected on paper, but the radio answers nothing.
  silent,
}

/// Notices a link that is up but silent: the phone still reports the radio
/// as connected, yet nothing arrives, not even the answer to a question.
///
/// This is about the link between the app and its own radio, over
/// Bluetooth, USB or TCP alike. It is not the "quiet radio" alert, which is
/// about the radio hearing no mesh traffic: a healthy link on a quiet mesh
/// still answers, so it never counts as silent here.
///
/// When nothing has arrived for [quietAfter], [probe] asks the radio for
/// something cheap. If [probes] questions in a row each go unanswered for
/// [probeTimeout], the link is [LinkHealth.silent] until a frame arrives.
class LinkWatchdog {
  LinkWatchdog({
    required this.probe,
    required this.onChanged,
    this.quietAfter = const Duration(minutes: 2),
    this.probeTimeout = const Duration(seconds: 10),
    this.probes = 2,
    this.checkEvery = const Duration(seconds: 5),
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now;

  /// Asks the radio for something it always answers.
  final Future<void> Function() probe;

  /// Called whenever [health] changes.
  final void Function() onChanged;

  /// How long nothing may arrive before the radio is asked. Changing it
  /// takes effect on the next check.
  Duration quietAfter;
  final Duration probeTimeout;
  final int probes;
  final Duration checkEvery;
  final DateTime Function() _now;

  Timer? _timer;
  LinkHealth _health = LinkHealth.ok;
  DateTime? _lastHeardAt;
  DateTime? _silentSince;
  int _probesSent = 0;

  /// Time since the last frame, and since the last question, counted in
  /// timer ticks. The wall clock isn't used: it can jump, and time the
  /// phone spent asleep is not time the radio spent ignoring the app.
  Duration _quiet = Duration.zero;
  Duration _waited = Duration.zero;

  LinkHealth get health => _health;

  /// When the last frame arrived on this connection.
  DateTime? get lastHeardAt => _lastHeardAt;

  /// When the link was found silent, or null while it isn't.
  DateTime? get silentSince => _silentSince;

  bool get running => _timer != null;

  /// Starts watching a link that has just connected.
  void start() {
    _timer?.cancel();
    _lastHeardAt = _now();
    _reset();
    _timer = Timer.periodic(checkEvery, (_) => check());
  }

  /// Stops watching: the link is down, or being torn down.
  void stop() {
    _timer?.cancel();
    _timer = null;
    _lastHeardAt = null;
    _reset();
  }

  void _reset() {
    _quiet = Duration.zero;
    _waited = Duration.zero;
    _probesSent = 0;
    _silentSince = null;
    _set(LinkHealth.ok);
  }

  /// Call for every frame that arrives from the radio.
  void heard() {
    if (_timer == null) return;
    _lastHeardAt = _now();
    _reset();
  }

  /// Runs one check, as if [checkEvery] had passed. The timer calls this.
  void check() {
    if (_timer == null || _health == LinkHealth.silent) return;
    if (_health == LinkHealth.ok) {
      _quiet += checkEvery;
      if (quietAfter <= Duration.zero || _quiet < quietAfter) return;
      _ask();
      _set(LinkHealth.probing);
      return;
    }
    _waited += checkEvery;
    if (_waited < probeTimeout) return;
    if (_probesSent < probes) {
      _ask();
      return;
    }
    _silentSince = _now();
    _set(LinkHealth.silent);
  }

  void _ask() {
    _waited = Duration.zero;
    _probesSent++;
    // A send that throws is itself a sign of a dead link; the timeout
    // decides, so the error is dropped here.
    unawaited(probe().catchError((Object _) {}));
  }

  void _set(LinkHealth value) {
    if (_health == value) return;
    _health = value;
    onChanged();
  }
}
