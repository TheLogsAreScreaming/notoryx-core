import 'services/app_lock_service.dart';
import 'widgets/app_lock_gate.dart';
import 'services/node_telemetry_store.dart';
import 'services/sensor_history_store.dart';
import 'helpers/sensor_labels.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import 'l10n/app_localizations.dart';

import 'package:provider/provider.dart';

import 'screens/chrome_required_screen.dart';
import 'utils/platform_info.dart';

import 'connector/meshcore_connector.dart';
import 'connector/meshcore_protocol.dart';
import 'connector/radio_manager.dart';

import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';

import 'models/app_settings.dart';
import 'models/image_codec_support.dart';
import 'models/mqtt_mesh_packet.dart';
import 'models/mqtt_observer_status.dart';
import 'models/radio_rx_packet.dart';
import 'screens/bastion_home_screen.dart';
import 'services/sentinel_service.dart';
import 'services/regional_preset_service.dart';
import 'services/read_aloud_service.dart';
import 'services/app_shortcuts.dart';
import 'services/auto_connect_service.dart';
import 'services/link_router.dart';
import 'services/notification_router.dart';
import 'services/home_widget_sync.dart';
import 'services/sensor_subscription_service.dart';
import 'services/mqtt_broker_service.dart';
import 'services/mqtt_client_transport.dart';
import 'services/network_monitor.dart';
import 'services/secure_mqtt_credentials_store.dart';
import 'services/sos_relay_service.dart';
import 'services/image_chunk_transport.dart';
import 'services/image_codec_service.dart';
import 'services/image_codec_settings_store.dart';
import 'services/received_image_blob_store_factory.dart';
import 'services/received_image_store.dart';
import 'services/storage_service.dart';
import 'services/message_retry_service.dart';
import 'services/bot_service.dart';
import 'services/favorite_return_service.dart';
import 'services/quiet_radio_service.dart';
import 'services/field_ops_service.dart';
import 'services/path_history_service.dart';
import 'services/app_settings_service.dart';
import 'services/bookmark_service.dart';
import 'services/tak_feed_service.dart';
import 'services/message_filter/message_filter_service.dart';
import 'services/team_tracking_service.dart';
import 'services/waypoint_store.dart';
import 'services/node_journal_service.dart';
import 'services/network_change_service.dart';
import 'screens/network_changes_screen.dart' show networkChangeText;
import 'services/battery_check_service.dart';
import 'services/repeater_battery_history.dart';
import 'services/fleet_controller.dart';
import 'services/fleet_radio.dart';
import 'services/fleet_store.dart';
import 'services/repeater_status_history.dart';
import 'services/automation_service.dart';
import 'services/position_history_service.dart';
import 'services/notification_service.dart';
import 'services/offline_outbox.dart';
import 'services/ble_debug_log_service.dart';
import 'services/app_debug_log_service.dart';
import 'services/background_service.dart';
import 'services/map_tile_cache_service.dart';
import 'services/chat_text_scale_service.dart';
import 'services/translation_service.dart';
import 'services/ui_view_state_service.dart';
import 'services/timeout_prediction_service.dart';
import 'storage/db/contact_db_import.dart';
import 'storage/prefs_manager.dart';
import 'storage/secure_prefs.dart';
import 'theme/mesh_theme.dart';
import 'utils/app_logger.dart';
import 'widgets/image_send_codec_binding.dart';
import 'services/direct_repeater_service.dart';
import 'services/mqtt_uploaders_service.dart';
import 'services/checklist_store.dart';
import 'services/coverage_hex_service.dart';
import 'services/phone_location.dart';
import 'services/send_gap_log.dart';
import 'services/channel_discovery_service.dart';
import 'services/corescope.dart';
import 'services/corescope_chat_feed.dart';
import 'services/my_sensors_service.dart';
import 'services/network_scan_service.dart';
import 'services/rx_log_service.dart';
import 'services/network_stats_sharing_service.dart';
import 'services/rx_signal_stats_service.dart';
import 'services/wardrive_service.dart';
import 'services/timeline_service.dart';
import 'services/track_log_service.dart';
import 'services/follow_service.dart';
import 'services/encrypted_backup_service.dart';
import 'services/position_watch_service.dart';
import 'screens/zone_alerts_screen.dart';
import 'services/weather_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  runApp(await buildApp());
}

/// Sets up the app's services and returns its root widget, as a cold start
/// does. Split from [main] so the whole-app smoke test runs the same wiring.
/// [tileCacheManager] replaces the map tile cache, which needs a database
/// that only exists on a device.
Future<Widget> buildApp({BaseCacheManager? tileCacheManager}) async {
  await PrefsManager.initialize();
  await SecurePrefs.initialize();
  // A settings restore the app didn't finish is undone, not left half-way.
  await EncryptedBackupService.recoverInterruptedRestore();
  // After that undo, which could otherwise remove what this brings in.
  await importContactDb();
  final storage = StorageService();
  final connector = MeshCoreConnector();
  // Assigned once the shared services exist; see below.
  late final RadioManager radios;
  final pathHistoryService = PathHistoryService(storage);
  final retryService = MessageRetryService();
  final appSettingsService = AppSettingsService();
  final bleDebugLogService = BleDebugLogService();
  final appDebugLogService = AppDebugLogService();
  final backgroundService = BackgroundService();
  final mapTileCacheService = MapTileCacheService(
    appSettingsService: appSettingsService,
    cacheManager: tileCacheManager,
  );
  final chatTextScaleService = ChatTextScaleService();
  final translationService = TranslationService(appSettingsService);
  final uiViewStateService = UiViewStateService();
  final timeoutPredictionService = TimeoutPredictionService(storage);
  await appSettingsService.loadSettings();
  final imageCodecService = ImageCodecService(
    appSettingsService,
    settingsStore: AppSettingsImageCodecStore(appSettingsService),
  );
  final receivedImageStore = ReceivedImageStore(
    blobs: createReceivedImageBlobStore(),
    decoder: ImageCodecServiceDecoder(imageCodecService),
    processAutomatically: appSettingsService.settings.imageProcessAutomatically,
  );
  appSettingsService.addListener(() {
    receivedImageStore.processAutomatically =
        appSettingsService.settings.imageProcessAutomatically;
  });
  void syncNotificationPreview() => NotificationService().preview =
      appSettingsService.settings.notificationPreview;
  syncNotificationPreview();
  appSettingsService.addListener(syncNotificationPreview);
  imageCodecService.addListener(receivedImageStore.notifyDecoderChanged);
  final imageReassembler = ImageStreamReassembler(store: receivedImageStore);
  final imageTransport = ImageChunkTransport(
    reassembler: imageReassembler,
    send: (blob, channelIndex) => radios.active.sendImageChunks(
      <Uint8List>[blob],
      channelIndex: channelIndex,
      interChunkDelay: Duration.zero,
    ),
    senderPrefix: 0,
  );
  appLogger.initialize(
    appDebugLogService,
    enabled: appSettingsService.settings.appDebugLogEnabled,
  );
  final notificationService = NotificationService();
  await notificationService.initialize();
  await backgroundService.initialize();
  backgroundService.setLanguageOverrideProvider(
    () => appSettingsService.settings.languageOverride,
  );
  _registerThirdPartyLicenses();
  await chatTextScaleService.initialize();
  await translationService.refreshDownloadedModels();
  await imageCodecService.refreshDownloadedModels();
  await receivedImageStore.load();
  await uiViewStateService.initialize();
  await timeoutPredictionService.initialize();
  // One channel message filter for every radio, so a copy re-synced by a
  // second radio is recognised as the same message, not a repeat.
  final messageFilterService = MessageFilterService();
  await messageFilterService.load();
  final bookmarkService = BookmarkService()..load();
  // Each radio gets its own retry service, since it calls back into one
  // connection, and its own hold on the shared background service.
  MeshCoreConnector setUpRadio(
    MeshCoreConnector radio,
    MessageRetryService radioRetries,
  ) {
    radio.initialize(
      retryService: radioRetries,
      pathHistoryService: pathHistoryService,
      appSettingsService: appSettingsService,
      translationService: translationService,
      bleDebugLogService: bleDebugLogService,
      appDebugLogService: appDebugLogService,
      backgroundService: backgroundService.forRadio(radio.slot),
      timeoutPredictionService: timeoutPredictionService,
      imageCodecService: imageCodecService,
      imageTransport: imageTransport,
      messageFilterService: messageFilterService,
      onImageSenderPrefix: (prefix) => imageReassembler.selfPrefix = prefix,
    );
    return radio;
  }

  setUpRadio(connector, retryService);
  radios = RadioManager(
    connector,
    create: (slot) =>
        setUpRadio(MeshCoreConnector(slot: slot), MessageRetryService()),
    prefs: PrefsManager.instance,
  );
  final appLock = AppLockService(PrefsManager.instance);
  final takFeed = TakFeedService(connector: () => radios.active)..load();
  // One outbox per radio for the app's whole life, so messages queued on a
  // radio still go out while another radio is in use.
  final outboxes = <MeshCoreConnector, OfflineOutbox>{};
  OfflineOutbox outboxFor(MeshCoreConnector radio) =>
      outboxes.putIfAbsent(radio, () => OfflineOutbox(radio));
  // "Connect to my radio automatically", for every radio, when it's on.
  // Extra radios start a few seconds apart so the phone isn't opening
  // several Bluetooth links at once.
  final autoConnects = <MeshCoreConnector, AutoConnectService>{};
  void autoConnectFor(MeshCoreConnector radio) => autoConnects.putIfAbsent(
    radio,
    () => AutoConnectService(
      radio,
      appSettingsService,
      delays: AutoConnectService.staggered(radios.numberOf(radio) - 1),
    )..start(),
  );
  void syncRadioServices() {
    for (final radio in radios.radios) {
      outboxFor(radio);
      autoConnectFor(radio);
    }
    final gone = outboxes.keys.where((r) => !radios.radios.contains(r));
    for (final radio in gone.toList()) {
      outboxes.remove(radio)?.dispose();
      autoConnects.remove(radio)?.dispose();
    }
  }

  syncRadioServices();
  radios.addListener(syncRadioServices);
  await connector.loadContactCache();
  await connector.loadChannelSettings();
  await connector.loadCachedChannels();
  await connector.loadAllChannelMessages();
  await connector.loadUnreadState();
  // The app's services follow the active radio: switching radios rebuilds
  // them for the new one, while the others stay connected.
  return ListenableBuilder(
    listenable: radios,
    builder: (context, _) => MeshCoreApp(
      key: ValueKey(radios.active.slot),
      connector: radios.active,
      radios: radios,
      appLock: appLock,
      outbox: outboxFor(radios.active),
      retryService: radios.active.retryService ?? retryService,
      pathHistoryService: pathHistoryService,
      storage: storage,
      appSettingsService: appSettingsService,
      bleDebugLogService: bleDebugLogService,
      appDebugLogService: appDebugLogService,
      mapTileCacheService: mapTileCacheService,
      chatTextScaleService: chatTextScaleService,
      translationService: translationService,
      uiViewStateService: uiViewStateService,
      timeoutPredictionService: timeoutPredictionService,
      imageCodecService: imageCodecService,
      receivedImageStore: receivedImageStore,
      imageReassembler: imageReassembler,
      messageFilterService: messageFilterService,
      bookmarkService: bookmarkService,
      takFeed: takFeed,
    ),
  );
}

class ImageCodecServiceDecoder implements ReceivedImageDecoder {
  final ImageCodecService service;
  const ImageCodecServiceDecoder(this.service);
  @override
  ImageCodecAvailability get availability => service.availability;
  @override
  bool get isBusy => service.isBusy;
  @override
  Future<ImageCodecResult?> decodeBitstream({
    required Uint8List bitstream,
    required AeicRatePoint ratePoint,
    required int resolution,
  }) => service.decodeBitstream(
    bitstream: bitstream,
    ratePoint: ratePoint,
    resolution: resolution,
  );
  @override
  void cancelCodecJob() => service.cancelCodecJob();
}

class AppSettingsImageCodecStore implements ImageCodecSettingsStore {
  final AppSettingsService _service;
  const AppSettingsImageCodecStore(this._service);
  @override
  ImageCodecPreferences get preferences => _service.settings.imageCodec;
  @override
  Future<void> load() async {}
  @override
  Future<void> save(ImageCodecPreferences preferences) =>
      _service.setImageCodecPreferences(preferences);
}

class ImageStreamReassembler extends ImageReassembler {
  final ReceivedImageStore store;
  int? _selfPrefix;
  ImageStreamReassembler({required this.store})
    : super(onFailed: ((failure) => unawaited(store.handleFailure(failure))));
  @override
  int? get selfPrefix => _selfPrefix;
  set selfPrefix(int? value) => _selfPrefix = value;
  @override
  ImageChunkOutcome addChunk(
    Uint8List blob, {
    int channelIndex = 0,
    DateTime? now,
  }) {
    final outcome = super.addChunk(blob, channelIndex: channelIndex, now: now);
    unawaited(store.handleOutcome(outcome, channelIndex: channelIndex));
    return outcome;
  }
}

void _registerThirdPartyLicenses() {
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      <String>['Open-Meteo Elevation API Data'],
      '''Data used by LOS elevation lookups is provided by Open-Meteo.\n\nhttps://open-meteo.com/en/terms\n''',
    );
  });
}

class MeshCoreApp extends StatefulWidget {
  final MeshCoreConnector connector;
  final RadioManager radios;
  final AppLockService appLock;

  /// The active radio's outbox; it outlives switching radios.
  final OfflineOutbox outbox;
  final MessageRetryService retryService;
  final PathHistoryService pathHistoryService;
  final StorageService storage;
  final AppSettingsService appSettingsService;
  final BleDebugLogService bleDebugLogService;
  final AppDebugLogService appDebugLogService;
  final MapTileCacheService mapTileCacheService;
  final ChatTextScaleService chatTextScaleService;
  final TranslationService translationService;
  final UiViewStateService uiViewStateService;
  final TimeoutPredictionService timeoutPredictionService;
  final ImageCodecService imageCodecService;
  final ReceivedImageStore receivedImageStore;
  final ImageStreamReassembler imageReassembler;
  final TakFeedService takFeed;
  final MessageFilterService messageFilterService;
  final BookmarkService bookmarkService;
  const MeshCoreApp({
    super.key,
    required this.connector,
    required this.radios,
    required this.appLock,
    required this.outbox,
    required this.retryService,
    required this.pathHistoryService,
    required this.storage,
    required this.appSettingsService,
    required this.bleDebugLogService,
    required this.appDebugLogService,
    required this.mapTileCacheService,
    required this.chatTextScaleService,
    required this.translationService,
    required this.uiViewStateService,
    required this.timeoutPredictionService,
    required this.imageCodecService,
    required this.receivedImageStore,
    required this.imageReassembler,
    required this.takFeed,
    required this.messageFilterService,
    required this.bookmarkService,
  });
  @override
  State<MeshCoreApp> createState() => _MeshCoreAppState();
}

const Duration _kImageSweepInterval = Duration(seconds: 5);

class _MeshCoreAppState extends State<MeshCoreApp> with WidgetsBindingObserver {
  Timer? _imageSweepTimer;
  Timer? _channelPruneTimer;
  late final BotService _botService;
  late final AutomationService _automation;
  late final PositionHistoryService _positionHistory;
  late final WeatherService _weather;
  late final FieldOpsService _fieldOps;
  late final RegionalPresetService _regionalPresets;
  late final SentinelService _sentinel;
  late final DirectRepeaterService _directRepeaters;
  late final WaypointStore _waypoints;
  late final TimelineService _timeline;
  late final AppLockService _appLock;
  late final ChecklistStore _checklists;
  late final TrackLogService _trackLog;
  late final FollowService _follow;
  late final ChannelDiscoveryService _channelDiscovery;
  late final AnalyzerService _analyzer;
  late final CoreScopeChatFeed _coreScopeChat;
  late final NodeTelemetryStore _telemetry;
  late final SensorHistoryStore _sensorHistory;
  late final RepeaterBatteryHistory _batteryHistory;
  late final RepeaterStatusHistory _statusHistory;
  late final FleetStore _fleetStore;
  late final FleetController _fleet;
  late final BatteryCheckService _batteryChecks;
  late final MySensorsService _mySensors;
  late final WardriveService _wardrive;
  late final NetworkScanService _networkScan;
  late final RxLogService _rxLog;
  late final RxSignalStatsService _rxSignalStats;
  late final NetworkStatsSharingService _networkStatsSharing;
  late final FavoriteReturnService _favoriteReturn;
  late final QuietRadioService _quietRadio;
  late final PositionWatchService _positionWatch;
  late final NetworkChangeService _networkChanges;
  late final NodeJournalService _nodeJournal;
  late final SosRelayService _sosRelay;
  late final TeamTrackingService _teamTracking;
  late final CoverageHexService _coverageHex;
  late final SendGapLog _sendGaps;
  late final ReadAloudService _readAloud;
  final _navigatorKey = GlobalKey<NavigatorState>();
  AppShortcuts? _shortcuts;
  HomeWidgetSync? _homeWidget;
  late final OfflineOutbox _outbox;
  late final NotificationRouter _notificationRouter;
  late final LinkRouter _linkRouter;
  StreamSubscription<String>? _notificationTaps;
  StreamSubscription<NotificationReply>? _notificationReplies;
  StreamSubscription<String>? _notificationMarkReads;
  String? _shortcutLanguage;
  late final SensorSubscriptionService _sensorSubscriptions;
  late final MqttBrokerService _mqtt;
  late final MqttUploadersService _uploaders;
  StreamSubscription<MqttMeshPacket>? _mqttPackets;
  StreamSubscription<RadioRxPacket>? _radioRxPackets;
  @override
  void initState() {
    super.initState();
    _weather = WeatherService(widget.connector);
    unawaited(_weather.load());
    _botService = BotService(widget.connector, weather: _weather);
    unawaited(_botService.load());
    _automation = AutomationService(widget.connector);
    _positionHistory = PositionHistoryService(widget.connector);
    _fieldOps = FieldOpsService(widget.connector);
    unawaited(_fieldOps.load());
    _regionalPresets = RegionalPresetService(widget.connector);
    unawaited(_regionalPresets.start());
    _sentinel = SentinelService();
    unawaited(_sentinel.start());
    _directRepeaters = DirectRepeaterService(widget.connector);
    _waypoints = WaypointStore(PrefsManager.instance);
    _timeline = TimelineService(
      widget.connector,
      prefs: PrefsManager.instance,
      waypoints: _waypoints,
    );
    _appLock = widget.appLock;
    // The duress PIN opens the app like any PIN and alerts the team with
    // nothing shown; the owner's own PIN brings a hidden SOS into view.
    _appLock.onDuress = (action, message) => unawaited(
      action == DuressAction.sos
          ? _fieldOps.startSilentSos()
          : _fieldOps.sendSilentAlert(message),
    );
    _appLock.onOwnerPin = () => unawaited(_fieldOps.revealSos());
    _checklists = ChecklistStore(PrefsManager.instance);
    _outbox = widget.outbox;
    _trackLog = TrackLogService(widget.connector);
    _follow = FollowService(widget.connector);
    _channelDiscovery = ChannelDiscoveryService(widget.connector);
    unawaited(_channelDiscovery.load());
    _analyzer = AnalyzerService()..load();
    _coreScopeChat = CoreScopeChatFeed(
      analyzer: _analyzer,
      onPacket: widget.connector.ingestCoreScopeRawPacket,
    )..load();
    _telemetry = NodeTelemetryStore(PrefsManager.instance);
    _sensorHistory = SensorHistoryStore(
      PrefsManager.instance,
      onAlert: _showSensorAlert,
    );
    _telemetry.onRecorded = _sensorHistory.recordReadings;
    widget.connector.telemetryStore = _telemetry;
    _batteryHistory = RepeaterBatteryHistory(PrefsManager.instance);
    _statusHistory = RepeaterStatusHistory(PrefsManager.instance);
    _fleetStore = FleetStore(PrefsManager.instance);
    _fleet = FleetController(
      store: _fleetStore,
      passwords: FleetPasswordStore.platform(),
      radio: ConnectorFleetRadio(widget.connector),
      contactFor: (key) {
        for (final c in widget.connector.allContactsUnfiltered) {
          if (c.publicKeyHex == key) return c;
        }
        return null;
      },
      onStatus: (key, s) => _statusHistory.recordStatus(
        key,
        StatusSample(
          at: s.at,
          batteryMv: s.batteryMv,
          rssi: s.lastRssi,
          snr: s.lastSnr,
          noiseFloor: s.noiseFloor,
          uptimeSecs: s.uptimeSecs,
        ),
      ),
    );
    widget.connector.batteryHistory = _batteryHistory;
    _batteryChecks = BatteryCheckService(
      connector: widget.connector,
      history: _batteryHistory,
      prefs: PrefsManager.instance,
      chemistryFor: widget.appSettingsService.batteryChemistryForRepeater,
      alert: _showBatteryAlert,
    )..start();
    _syncTelemetryScope();
    widget.connector.addListener(_syncTelemetryScope);
    _mySensors = MySensorsService(widget.connector);
    _wardrive = WardriveService(widget.connector)..load();
    _networkScan = NetworkScanService(
      widget.connector,
      sosActive: () => _fieldOps.sos.active,
      tripActive: () => _fieldOps.trip.active,
    )..load();
    _sosRelay = SosRelayService.forConnector(widget.connector)..load();
    _teamTracking = TeamTrackingService(
      connector: widget.connector,
      trip: _fieldOps,
      tripActive: () => _fieldOps.trip.active,
      prefs: PrefsManager.instance,
    );
    _rxLog = RxLogService(widget.connector.rxPackets);
    _rxSignalStats = RxSignalStatsService(widget.connector.rxPackets);
    _networkStatsSharing = NetworkStatsSharingService(
      widget.connector.rxPackets,
      enabled: () => widget.appSettingsService.settings.shareNetworkStats,
    );
    _favoriteReturn = FavoriteReturnService(
      widget.connector,
      quietHours: () => widget.appSettingsService.settings.favoriteReturnHours,
      notify: (back) async {
        if (!widget.appSettingsService.settings.notificationsEnabled) return;
        await NotificationService().showFavoriteReturn(
          contactId: back.key,
          name: back.name,
          quietHours: back.quiet.inHours,
        );
      },
    );
    _quietRadio = QuietRadioService(
      widget.connector,
      settings: widget.appSettingsService,
      quietMinutes: () {
        final settings = widget.appSettingsService.settings;
        return settings.notificationsEnabled ? settings.quietRadioMinutes : 0;
      },
      schedule: (at, minutes) => NotificationService().scheduleQuietRadioAlert(
        widget.connector.slot,
        at,
        minutes,
      ),
      cancel: () =>
          NotificationService().cancelQuietRadioAlert(widget.connector.slot),
    );
    _positionWatch = PositionWatchService(
      widget.connector,
      prefs: PrefsManager.instance,
      selfName: () =>
          widget.connector.selfName ?? NotificationService().l10n.zones_you,
      trails: () => [
        for (final r in _waypoints.routes)
          if (r.points.length >= 2)
            TrailOption(
              ref: 'route:${r.id}',
              name: r.name,
              points: [for (final p in r.points) LatLng(p.lat, p.lon)],
            ),
        for (final t in _trackLog.tracks.reversed)
          if (t.points.length >= 2)
            TrailOption(
              ref: 'track:${t.id}',
              name: NotificationService().l10n.zones_trackName(
                DateFormat.yMMMd().add_Hm().format(t.started.toLocal()),
                t.distanceKm.toStringAsFixed(1),
              ),
              points: [for (final p in t.points) p.latLng],
            ),
      ],
      notify: (alert) async {
        final settings = widget.appSettingsService.settings;
        if (!settings.notificationsEnabled) return;
        final notifications = NotificationService();
        final text = positionAlertText(
          notifications.l10n,
          alert,
          trailName: _positionWatch.trail?.name,
          imperial: settings.unitSystem == UnitSystem.imperial,
        );
        await notifications.showPositionAlert(
          id: '${alert.kind.name}:${alert.key}:${alert.zone?.id ?? ''}',
          title: text.title,
          body: text.body,
        );
      },
    );
    _networkChanges = NetworkChangeService(
      widget.connector,
      prefs: PrefsManager.instance,
      quietHours: () => widget.appSettingsService.settings.repeaterQuietHours,
      newNearby: () => widget.appSettingsService.settings.newRepeaterAlerts,
      notify: (change) async {
        if (!widget.appSettingsService.settings.notificationsEnabled) return;
        final notifications = NotificationService();
        final l10n = notifications.l10n;
        await notifications.showNetworkChange(
          repeaterKey: change.key,
          body: networkChangeText(l10n, change),
        );
      },
    );
    _nodeJournal = NodeJournalService(
      widget.connector,
      prefs: PrefsManager.instance,
    );
    _coverageHex = CoverageHexService(widget.connector);
    unawaited(_coverageHex.load());
    _sendGaps = SendGapLog(
      outcomes: widget.connector.sendOutcomes,
      indexer: _coverageHex.indexer,
      prefs: PrefsManager.instance,
      position: _gapPosition,
    );
    unawaited(_sendGaps.load());
    unawaited(_trackLog.load());
    _readAloud = ReadAloudService(widget.connector, widget.appSettingsService);
    _applyBatterySaver();
    widget.appSettingsService.addListener(_applyBatterySaver);
    if (PlatformInfo.isMobile) {
      final shortcuts = _shortcuts = AppShortcuts(_navigatorKey);
      unawaited(
        shortcuts.install().catchError((Object e) {
          debugPrint('App shortcuts unavailable: $e');
        }),
      );
    }
    if (PlatformInfo.isAndroid) {
      final homeWidget = _homeWidget = HomeWidgetSync(
        widget.connector,
        _navigatorKey,
        onStatus: BackgroundService.showStatus,
      );
      unawaited(
        homeWidget.start().catchError((Object e) {
          debugPrint('Home widget unavailable: $e');
        }),
      );
    }
    // Clicking a notification opens what it's about.
    _notificationRouter = NotificationRouter(
      _navigatorKey,
      widget.connector,
      isLocked: () => _appLock.locked,
    );
    _syncQuickReply();
    _appLock.addListener(_syncQuickReply);
    _linkRouter = LinkRouter(_navigatorKey, widget.connector)..start();
    _notificationTaps = NotificationService().taps.listen(_openNotification);
    final launchPayload = NotificationService().takeLaunchPayload();
    if (launchPayload != null) _openNotification(launchPayload);
    _notificationReplies = NotificationService().replies.listen(_sendReply);
    _notificationMarkReads = NotificationService().markReads.listen(
      _markNotificationRead,
    );
    final launchReply = NotificationService().takeLaunchReply();
    if (launchReply != null) _sendReply(launchReply);
    // A notification from another radio switched to this one; finish it.
    final handOff = widget.radios.takeHandOff();
    if (handOff != null) {
      final reply = handOff.reply;
      if (reply == null) {
        _openNotification(handOff.payload);
      } else {
        _sendReply(NotificationReply(handOff.payload, reply));
      }
    }
    _sensorSubscriptions = SensorSubscriptionService(widget.connector);
    _mqtt = MqttBrokerService(
      prefs: PrefsManager.instance,
      credentials: createMqttCredentialsStore(),
      transportFactory: createMqttClientTransport,
      networkMonitor: ConnectivityNetworkMonitor(),
      backlogStore: FileMqttBacklogStore('main'),
    );
    unawaited(_mqtt.load());
    _uploaders = MqttUploadersService(
      prefs: PrefsManager.instance,
      credentials: (namespace) =>
          createMqttCredentialsStore(namespace: namespace),
      transportFactory: createMqttClientTransport,
      networkMonitor: ConnectivityNetworkMonitor.new,
    );
    unawaited(_uploaders.load().then((_) => _syncMqttObserverIdentity()));
    unawaited(
      PackageInfo.fromPlatform()
          .then((info) {
            final version = 'notoryx-core/${info.version}';
            _uploaders.clientVersion = version;
            return _mqtt.clientVersion = version;
          })
          .catchError((Object _) => _mqtt.clientVersion),
    );
    _mqttPackets = _mqtt.packets.listen((packet) {
      if (_mqtt.deliverChannelMessages &&
          packet.payloadType == payloadTypeGRPTXT) {
        widget.connector.ingestMqttRawPacket(packet.raw);
      }
    });
    _radioRxPackets = widget.connector.rxPackets.listen((packet) {
      _mqtt.publishRadioPacket(packet);
      _uploaders.publishRadioPacket(packet);
    });
    _syncMqttObserverIdentity();
    widget.connector.addListener(_syncMqttObserverIdentity);
    WidgetsBinding.instance.addObserver(this);
    // Channel message auto-delete runs on load and then hourly.
    _channelPruneTimer = Timer.periodic(
      const Duration(hours: 1),
      (_) => unawaited(widget.connector.pruneOldChannelMessages()),
    );
    _imageSweepTimer = Timer.periodic(
      _kImageSweepInterval,
      (_) => widget.imageReassembler.evictExpired(),
    );
  }

  @override
  void dispose() {
    _rxLog.dispose();
    _rxSignalStats.dispose();
    _networkStatsSharing.dispose();
    _favoriteReturn.dispose();
    _quietRadio.dispose();
    _positionWatch.dispose();
    _networkChanges.dispose();
    _nodeJournal.dispose();
    _botService.dispose();
    _automation.dispose();
    _positionHistory.dispose();
    _weather.dispose();
    widget.appSettingsService.removeListener(_applyBatterySaver);
    _fieldOps.dispose();
    _regionalPresets.dispose();
    _sentinel.dispose();
    _directRepeaters.dispose();
    _timeline.dispose();
    _waypoints.dispose();
    _trackLog.dispose();
    _follow.dispose();
    _channelDiscovery.dispose();
    _coreScopeChat.dispose();
    _analyzer.dispose();
    _mySensors.dispose();
    widget.connector.removeListener(_syncTelemetryScope);
    widget.connector.telemetryStore = null;
    _telemetry.onRecorded = null;
    _telemetry.dispose();
    _sensorHistory.dispose();
    _batteryChecks.dispose();
    widget.connector.batteryHistory = null;
    _batteryHistory.dispose();
    _statusHistory.dispose();
    _fleet.dispose();
    _fleetStore.dispose();
    _wardrive.dispose();
    _linkRouter.dispose();
    _networkScan.dispose();
    _sosRelay.dispose();
    _teamTracking.dispose();
    _coverageHex.dispose();
    _sendGaps.dispose();
    _checklists.dispose();
    _readAloud.dispose();
    _sensorSubscriptions.dispose();
    unawaited(_notificationTaps?.cancel());
    unawaited(_notificationReplies?.cancel());
    unawaited(_notificationMarkReads?.cancel());
    _appLock.removeListener(_syncQuickReply);
    _appLock.onDuress = null;
    _appLock.onOwnerPin = null;
    unawaited(_mqttPackets?.cancel());
    unawaited(_radioRxPackets?.cancel());
    widget.connector.removeListener(_syncMqttObserverIdentity);
    _mqtt.dispose();
    _homeWidget?.dispose();
    _uploaders.dispose();
    _imageSweepTimer?.cancel();
    _channelPruneTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _syncTelemetryScope() {
    _telemetry.setScope(widget.connector.selfPublicKeyHex);
    _sensorHistory.setScope(widget.connector.selfPublicKeyHex);
    _batteryHistory.setScope(widget.connector.selfPublicKeyHex);
    _statusHistory.setScope(widget.connector.selfPublicKeyHex);
    _batteryChecks.setScope(widget.connector.selfPublicKeyHex);
  }

  Future<void> _showSensorAlert(SensorAlert alert) async {
    if (!widget.appSettingsService.settings.notificationsEnabled) return;
    final notifications = NotificationService();
    final l10n = notifications.l10n;
    final name =
        widget.connector.allContactsUnfiltered
            .where((c) => c.publicKeyHex.toLowerCase() == alert.nodeKey)
            .firstOrNull
            ?.name ??
        l10n.sensorHistory_unknownNode;
    final what = sensorTypeLabel(l10n, alert.type);
    final value = formatSensorValue(alert.type, alert.value);
    final limit = formatSensorValue(alert.type, alert.limit);
    await notifications.showSensorAlert(
      id: '${alert.nodeKey}|${alert.metricId}',
      body: alert.above
          ? l10n.sensorHistory_alertAbove(name, what, value, limit)
          : l10n.sensorHistory_alertBelow(name, what, value, limit),
    );
  }

  Future<void> _showBatteryAlert(BatteryAlert alert) async {
    if (!widget.appSettingsService.settings.notificationsEnabled) return;
    final notifications = NotificationService();
    final l10n = notifications.l10n;
    final name =
        widget.connector.allContactsUnfiltered
            .where((c) => c.publicKeyHex == alert.repeaterKey)
            .firstOrNull
            ?.name ??
        l10n.batteryWatch_unknownRepeater;
    final latest = alert.trend.latest;
    final days = alert.trend.daysToEmpty;
    final body = switch (alert.kind) {
      BatteryAlertKind.low => l10n.batteryWatch_alertLow(
        name,
        alert.trend.percent ?? 0,
        ((latest?.millivolts ?? 0) / 1000).toStringAsFixed(2),
      ),
      BatteryAlertKind.falling => l10n.batteryWatch_alertFalling(
        name,
        days == null || days < 1 ? '<1' : days.round().toString(),
      ),
      BatteryAlertKind.silent => l10n.batteryWatch_alertSilent(
        name,
        alert.failures,
      ),
    };
    await notifications.showBatteryAlert(
      repeaterKey: alert.repeaterKey,
      body: body,
    );
  }

  void _syncQuickReply() {
    NotificationService().quickReplyEnabled = !_appLock.enabled;
  }

  /// The radio a notification [payload] belongs to, if it's a radio in
  /// the background; null when it's for the radio in use or for none.
  MeshCoreConnector? _backgroundRadioFor(String payload) {
    final slot = NotificationService.untag(payload).radio;
    if (slot == null || slot == widget.connector.slot) return null;
    return widget.radios.radioIn(slot);
  }

  void _openNotification(String payload) {
    final radio = _backgroundRadioFor(payload);
    if (radio != null) {
      widget.radios.switchFor(radio, payload);
      return;
    }
    _notificationRouter.open(NotificationService.untag(payload).payload);
  }

  /// Mark as read from a notification (shade, watch or Android Auto).
  void _markNotificationRead(String payload) {
    final untagged = NotificationService.untag(payload);
    final connector = _backgroundRadioFor(payload) ?? widget.connector;
    final split = untagged.payload.indexOf(':');
    if (split < 0) return;
    final id = untagged.payload.substring(split + 1);
    switch (untagged.payload.substring(0, split)) {
      case 'message':
        connector.markContactRead(id);
      case 'channel':
        final index = int.tryParse(id);
        if (index != null) connector.markChannelRead(index);
    }
  }

  void _sendReply(NotificationReply reply) {
    final radio = _backgroundRadioFor(reply.payload);
    if (radio != null) {
      widget.radios.switchFor(radio, reply.payload, reply: reply.text);
      return;
    }
    final payload = NotificationService.untag(reply.payload).payload;
    unawaited(
      _notificationRouter.reply(payload, reply.text).catchError((Object e) {
        debugPrint('Quick reply failed: $e');
      }),
    );
  }

  void _syncMqttObserverIdentity() {
    final connector = widget.connector;
    _mqtt.setObserverIdentity(
      publicKeyHex: connector.selfPublicKey == null
          ? null
          : connector.selfPublicKeyHex,
      name: connector.selfName,
      details: MqttObserverDetails(
        radio: MqttObserverDetails.radioFrom(
          freqHz: connector.currentFreqHz,
          bwHz: connector.currentBwHz,
          sf: connector.currentSf,
          cr: connector.currentCr,
        ),
        model: connector.manufacturerName,
        firmwareVersion: connector.firmwareVersionString,
      ),
    );
    // Token sign-in asks the radio to sign; its private key stays there.
    _mqtt.setRadioSigner(
      connector.isConnected ? connector.signWithRadio : null,
    );
    _uploaders.setRadioIdentity(
      RadioIdentity(
        publicKeyHex: connector.selfPublicKey == null
            ? null
            : connector.selfPublicKeyHex,
        name: connector.selfName,
        details: MqttObserverDetails(
          radio: MqttObserverDetails.radioFrom(
            freqHz: connector.currentFreqHz,
            bwHz: connector.currentBwHz,
            sf: connector.currentSf,
            cr: connector.currentCr,
          ),
          model: connector.manufacturerName,
          firmwareVersion: connector.firmwareVersionString,
        ),
        signer: connector.isConnected ? connector.signWithRadio : null,
      ),
    );
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // A dark-mode theme follows the device's light/dark setting.
    if (widget.appSettingsService.settings.darkModeTheme.isNotEmpty &&
        mounted) {
      setState(() {});
    }
  }

  String _activeThemeId(AppSettings settings) => activeThemeId(
    appTheme: settings.appTheme,
    darkModeTheme: settings.darkModeTheme,
    platformBrightness:
        WidgetsBinding.instance.platformDispatcher.platformBrightness,
  );

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Seasonal follows the date, so check it again when the app comes back.
    if (state == AppLifecycleState.resumed &&
        BastionTheme.fromId(
              _activeThemeId(widget.appSettingsService.settings),
            ) ==
            BastionTheme.seasonal &&
        mounted) {
      setState(() {});
    }
    _fieldOps.setForeground(state == AppLifecycleState.resumed);
    _readAloud.foreground = state == AppLifecycleState.resumed;
    _coreScopeChat.foreground = state == AppLifecycleState.resumed;
    widget.receivedImageStore.setForeground(state == AppLifecycleState.resumed);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(_telemetry.flush());
      unawaited(_sensorHistory.flush());
      unawaited(_batteryHistory.flush());
      unawaited(_statusHistory.flush());
      unawaited(_fleetStore.flush());
      unawaited(widget.connector.flushDiscoveredContacts());
      unawaited(widget.imageCodecService.handleMemoryPressure());
      unawaited(widget.receivedImageStore.handleMemoryPressure());
    }
  }

  @override
  void didHaveMemoryPressure() {
    super.didHaveMemoryPressure();
    unawaited(widget.imageCodecService.handleMemoryPressure());
    unawaited(widget.receivedImageStore.handleMemoryPressure());
  }

  @override
  Widget build(BuildContext context) {
    final connector = widget.connector;
    final storage = widget.storage;
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _botService),
        ChangeNotifierProvider.value(value: _sentinel),
        ChangeNotifierProvider.value(value: _automation),
        ChangeNotifierProvider.value(value: _positionHistory),
        ChangeNotifierProvider<WeatherService?>.value(value: _weather),
        ChangeNotifierProvider.value(value: _fieldOps),
        ChangeNotifierProvider<WaypointStore>.value(value: _waypoints),
        ChangeNotifierProvider<TimelineService?>.value(value: _timeline),
        ChangeNotifierProvider<AppLockService>.value(value: _appLock),
        ChangeNotifierProvider.value(value: _checklists),
        ChangeNotifierProvider<OfflineOutbox?>.value(value: _outbox),
        ChangeNotifierProvider<NetworkChangeService?>.value(
          value: _networkChanges,
        ),
        ChangeNotifierProvider<DirectRepeaterService?>.value(
          value: _directRepeaters,
        ),
        ChangeNotifierProvider.value(value: _trackLog),
        ChangeNotifierProvider<FollowService?>.value(value: _follow),
        ChangeNotifierProvider<PositionWatchService?>.value(
          value: _positionWatch,
        ),
        ChangeNotifierProvider<ChannelDiscoveryService?>.value(
          value: _channelDiscovery,
        ),
        ChangeNotifierProvider<AnalyzerService?>.value(value: _analyzer),
        ChangeNotifierProvider<CoreScopeChatFeed?>.value(value: _coreScopeChat),
        ChangeNotifierProvider<MySensorsService?>.value(value: _mySensors),
        ChangeNotifierProvider<NodeTelemetryStore?>.value(value: _telemetry),
        ChangeNotifierProvider<SensorHistoryStore?>.value(
          value: _sensorHistory,
        ),
        ChangeNotifierProvider<RepeaterBatteryHistory?>.value(
          value: _batteryHistory,
        ),
        ChangeNotifierProvider<RepeaterStatusHistory?>.value(
          value: _statusHistory,
        ),
        ChangeNotifierProvider<FleetStore?>.value(value: _fleetStore),
        ChangeNotifierProvider<FleetController?>.value(value: _fleet),
        ChangeNotifierProvider<BatteryCheckService?>.value(
          value: _batteryChecks,
        ),
        ChangeNotifierProvider.value(value: _wardrive),
        ChangeNotifierProvider.value(value: _networkScan),
        ChangeNotifierProvider.value(value: _rxLog),
        ChangeNotifierProvider.value(value: _rxSignalStats),
        ChangeNotifierProvider.value(value: _sosRelay),
        ChangeNotifierProvider.value(value: _teamTracking),
        ChangeNotifierProvider.value(value: _coverageHex),
        ChangeNotifierProvider.value(value: _sendGaps),
        ChangeNotifierProvider<NodeJournalService?>.value(value: _nodeJournal),
        ChangeNotifierProvider<RegionalPresetService?>.value(
          value: _regionalPresets,
        ),
        Provider.value(value: _readAloud),
        ChangeNotifierProvider.value(value: _sensorSubscriptions),
        ChangeNotifierProvider.value(value: _mqtt),
        ChangeNotifierProvider<MqttUploadersService?>.value(value: _uploaders),
        ChangeNotifierProvider.value(value: connector),
        ChangeNotifierProvider.value(value: widget.radios),
        ChangeNotifierProvider.value(value: widget.retryService),
        ChangeNotifierProvider.value(value: widget.pathHistoryService),
        ChangeNotifierProvider.value(value: widget.appSettingsService),
        ChangeNotifierProvider.value(value: widget.takFeed),
        ChangeNotifierProvider.value(value: widget.messageFilterService),
        ChangeNotifierProvider.value(value: widget.bookmarkService),
        ChangeNotifierProvider.value(value: widget.bleDebugLogService),
        ChangeNotifierProvider.value(value: widget.appDebugLogService),
        ChangeNotifierProvider.value(value: widget.chatTextScaleService),
        ChangeNotifierProvider.value(value: widget.translationService),
        ChangeNotifierProvider.value(value: widget.uiViewStateService),
        Provider.value(value: storage),
        ChangeNotifierProvider.value(value: widget.mapTileCacheService),
        ChangeNotifierProvider.value(value: widget.timeoutPredictionService),
        ChangeNotifierProvider.value(value: widget.imageCodecService),
        ChangeNotifierProvider.value(value: widget.receivedImageStore),
      ],
      child: Consumer<AppSettingsService>(
        builder: (context, settingsService, child) {
          final palette = _applyTheme(settingsService.settings);
          return MaterialApp(
            navigatorKey: _navigatorKey,
            title: 'NOTORYX Core',
            debugShowCheckedModeBanner: false,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: _localeFromSetting(
              settingsService.settings.languageOverride,
            ),
            theme: MeshTheme.forPalette(palette),
            darkTheme: MeshTheme.forPalette(palette),
            themeMode: palette.brightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light,
            builder: (context, child) {
              final locale = Localizations.localeOf(context);
              NotificationService().setLocale(locale);
              _relabelShortcuts(locale);
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: _systemUiOverlayStyle(context),
                child: AppLockGate(child: child ?? const SizedBox.shrink()),
              );
            },
            home: (PlatformInfo.isWeb && !PlatformInfo.isChrome)
                ? const ChromeRequiredScreen()
                : const BastionHomeScreen(),
          );
        },
      ),
    );
  }

  void _relabelShortcuts(Locale locale) {
    final shortcuts = _shortcuts;
    if (shortcuts == null || locale.languageCode == _shortcutLanguage) return;
    _shortcutLanguage = locale.languageCode;
    _homeWidget?.setLabels(lookupAppLocalizations(locale));
    unawaited(
      shortcuts.setLabels(lookupAppLocalizations(locale)).catchError((
        Object e,
      ) {
        debugPrint('App shortcuts not retitled: $e');
      }),
    );
  }

  /// Where the phone is for the send gap log: a recent phone fix, the
  /// coverage mapper's fix, or the radio's own position.
  Future<({double lat, double lon})?> _gapPosition() async {
    const fresh = Duration(minutes: 10);
    final now = DateTime.now();
    try {
      final phone = await lastKnownPhoneFix();
      if (phone != null && now.difference(phone.time) < fresh) {
        return (lat: phone.lat, lon: phone.lon);
      }
    } catch (_) {
      // No phone GPS here; try the others.
    }
    final fix = _coverageHex.fix;
    if (fix != null && now.difference(fix.time) < fresh) {
      return (lat: fix.lat, lon: fix.lon);
    }
    final lat = widget.connector.selfLatitude;
    final lon = widget.connector.selfLongitude;
    return lat == null || lon == null ? null : (lat: lat, lon: lon);
  }

  void _applyBatterySaver() {
    final settings = widget.appSettingsService.settings;
    final on = settings.batterySaver;
    widget.connector.setPollScale(switch (settings.refreshRate) {
      'fast' => 0.5,
      'slow' => 3,
      _ => 1,
    });
    widget.connector.setBatterySaver(on);
    _fieldOps.setBatterySaver(on);
  }

  /// Points [MeshPalette] at the chosen theme. Screens read the palette
  /// directly, so after a switch every widget is rebuilt once, in place, so
  /// nothing (open screens, scroll position) is lost.
  BastionPalette _applyTheme(AppSettings settings) {
    final palette = resolveThemePalette(
      _activeThemeId(settings),
      seasonalOverride: settings.seasonalOverride,
      seasonalHolidays: settings.seasonalHolidays,
    );
    if (!identical(MeshPalette.current, palette)) {
      MeshPalette.current = palette;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final root = WidgetsBinding.instance.rootElement;
        if (root == null) return;
        void mark(Element e) {
          e.markNeedsBuild();
          e.visitChildren(mark);
        }

        mark(root);
      });
    }
    return palette;
  }

  SystemUiOverlayStyle _systemUiOverlayStyle(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final iconBrightness = isDark ? Brightness.light : Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: iconBrightness,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: colorScheme.surface,
      systemNavigationBarIconBrightness: iconBrightness,
      systemNavigationBarDividerColor: colorScheme.surface,
      systemNavigationBarContrastEnforced: false,
    );
  }

  Locale? _localeFromSetting(String? languageCode) {
    if (languageCode == null) return null;
    return Locale(languageCode);
  }
}
