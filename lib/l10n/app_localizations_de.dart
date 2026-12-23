// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'NOTORYX Core';

  @override
  String get nav_contacts => 'Kontakte';

  @override
  String get nav_channels => 'Kanäle';

  @override
  String get nav_map => 'Karte';

  @override
  String get nav_messages => 'Nachrichten';

  @override
  String get nav_nodes => 'Knoten';

  @override
  String get nav_radio => 'Funk';

  @override
  String get messages_title => 'Nachrichten';

  @override
  String get messages_filterAll => 'Alle';

  @override
  String get messages_filterDirect => 'Direkt';

  @override
  String get messages_filterChannels => 'Kanäle';

  @override
  String messages_filterWithUnread(String label, int count) {
    return '$label · $count';
  }

  @override
  String get messages_search => 'Nachrichten durchsuchen';

  @override
  String get messages_searchHint => 'Unterhaltungen durchsuchen';

  @override
  String get messages_closeSearch => 'Suche schließen';

  @override
  String get messages_manageChannels => 'Kanäle verwalten';

  @override
  String get messages_new => 'Neu';

  @override
  String get messages_newDirect => 'Einem Knoten schreiben';

  @override
  String get messages_newChannel => 'Kanal hinzufügen oder beitreten';

  @override
  String get messages_empty => 'Noch keine Unterhaltungen';

  @override
  String get messages_emptyHint =>
      'Nachrichten von Knoten und Kanälen erscheinen hier.';

  @override
  String get messages_noMatches =>
      'Keine Unterhaltungen passen zu deiner Suche';

  @override
  String messages_you(String text) {
    return 'Du: $text';
  }

  @override
  String get messages_yesterday => 'Gestern';

  @override
  String messages_unreadCount(int count) {
    return '$count ungelesen';
  }

  @override
  String get reachability_twoWay => 'Beidseitig';

  @override
  String get reachability_theyHeardYou => 'Hat dich gehört';

  @override
  String get reachability_noAnswerYet => 'Noch keine Antwort';

  @override
  String get chats_jumpToUnread => 'Zum ersten Ungelesenen';

  @override
  String radioStatus_connectedVia(String transport) {
    return 'Verbunden über $transport';
  }

  @override
  String get radioStatus_bluetooth => 'Bluetooth';

  @override
  String get radioStatus_usb => 'USB';

  @override
  String get radioStatus_tcp => 'WLAN (TCP)';

  @override
  String radioStatus_battery(int percent) {
    return 'Akku $percent %';
  }

  @override
  String get radioStatus_openRadio => 'Funkgerätdetails öffnen';

  @override
  String get radioOverview_battery => 'Akku';

  @override
  String radioOverview_firmware(String version) {
    return 'Firmware $version';
  }

  @override
  String get radioOverview_sendAdvert => 'Advert senden';

  @override
  String get radioOverview_stats => 'Funkstatistik';

  @override
  String get accessControl_title => 'Zugriffskontrolle';

  @override
  String get accessControl_hubSubtitle =>
      'Wer sich ohne Passwort anmelden kann';

  @override
  String get accessControl_explainRepeater =>
      'Personen auf dieser Liste melden sich ohne Passwort an. Admins können Einstellungen ändern; Nur lesen und Lesen & Schreiben erhalten zusätzlich die vollständige Telemetrie.';

  @override
  String get accessControl_explainRoom =>
      'Admins auf dieser Liste melden sich ohne Passwort an und können den Raum verwalten. Raummitglieder treten stattdessen mit dem Raumpasswort bei.';

  @override
  String get accessControl_roleReadOnly => 'Nur lesen';

  @override
  String get accessControl_roleReadWrite => 'Lesen & Schreiben';

  @override
  String get accessControl_roleAdmin => 'Admin';

  @override
  String get accessControl_you => 'Du';

  @override
  String get accessControl_unknownNode => 'Unbekannter Knoten';

  @override
  String get accessControl_add => 'Hinzufügen';

  @override
  String get accessControl_addTitle => 'Zur Zugriffsliste hinzufügen';

  @override
  String get accessControl_pickContact => 'Kontakt auswählen';

  @override
  String get accessControl_noContacts =>
      'Keine Kontakte zum Hinzufügen. Knoten erscheinen hier, sobald du ihr Advert empfangen hast.';

  @override
  String get accessControl_changeRole => 'Rolle ändern';

  @override
  String get accessControl_remove => 'Zugriff entfernen';

  @override
  String accessControl_removeConfirm(String name) {
    return '$name von der Zugriffsliste entfernen? Zum Anmelden wird dann das Passwort benötigt.';
  }

  @override
  String get accessControl_removeSelfWarning =>
      'Das bist du. Wenn du dich selbst entfernst, brauchst du das Admin-Passwort, um diesen Knoten wieder zu verwalten.';

  @override
  String get accessControl_unknownKeyNote =>
      'Nicht in deinen Kontakten. Zum Ändern der Rolle ist neuere Knoten-Firmware nötig; Entfernen funktioniert immer.';

  @override
  String get accessControl_prefixUnsupported =>
      'Die Firmware dieses Knotens kann die Rolle von jemandem, der nicht in deinen Kontakten ist, nicht ändern. Entfernen ist weiterhin möglich.';

  @override
  String get accessControl_empty => 'Niemand steht auf der Zugriffsliste';

  @override
  String get accessControl_emptyHint =>
      'Füge Personen hinzu, damit sie sich ohne Passwort anmelden können.';

  @override
  String get accessControl_loading =>
      'Zugriffsliste wird vom Knoten abgefragt…';

  @override
  String get accessControl_timeout =>
      'Der Knoten hat nicht geantwortet. Prüfe den Pfad und versuche es erneut.';

  @override
  String get accessControl_maybeIncomplete =>
      'Dieser Knoten hat eine volle Seite gesendet und seine Firmware kann nicht mehr senden, daher fehlen möglicherweise Einträge.';

  @override
  String get accessControl_saved => 'Zugriffsliste aktualisiert';

  @override
  String accessControl_failed(String reply) {
    return 'Der Knoten hat die Änderung abgelehnt: $reply';
  }

  @override
  String get companionCli_title => 'Kommandozeile';

  @override
  String get companionCli_tileSubtitle =>
      'Befehle auf deinem Funkgerät ausführen';

  @override
  String get companionCli_warning =>
      'Befehle laufen auf deinem verbundenen Funkgerät und können seine Einstellungen ändern oder es neu starten.';

  @override
  String get companionCli_hint => 'Befehl eingeben, z. B. ver';

  @override
  String get companionCli_send => 'Befehl ausführen';

  @override
  String get companionCli_noReply =>
      'Keine Antwort. Das Funkgerät startet möglicherweise neu.';

  @override
  String get companionCli_empty =>
      'Probiere einen der Befehle oben oder gib einen eigenen ein.';

  @override
  String get wifi_title => 'WLAN';

  @override
  String get wifi_tileSubtitle => 'Verbinde dein Funkgerät mit einem WLAN';

  @override
  String get wifi_unsupported =>
      'Die Firmware dieses Funkgeräts enthält kein WLAN.';

  @override
  String get wifi_enabled => 'WLAN verwenden';

  @override
  String get wifi_status => 'Status';

  @override
  String get wifi_connected => 'Verbunden';

  @override
  String wifi_connectedIp(String ip) {
    return 'Verbunden · $ip';
  }

  @override
  String get wifi_disconnected => 'Nicht verbunden';

  @override
  String get wifi_network => 'Netzwerkname (SSID)';

  @override
  String get wifi_password => 'Passwort';

  @override
  String get wifi_passwordKeep =>
      'Leer lassen, um das aktuelle Passwort zu behalten';

  @override
  String get wifi_save => 'Speichern';

  @override
  String get wifi_forget => 'Netzwerk vergessen';

  @override
  String get wifi_forgetConfirm =>
      'Gespeichertes Netzwerk und Passwort vom Funkgerät entfernen?';

  @override
  String get wifi_rebootNeeded =>
      'Gespeichert. Starte das Funkgerät neu, um die WLAN-Änderungen zu übernehmen.';

  @override
  String get wifi_rebootNow => 'Funkgerät neu starten';

  @override
  String get wifi_rebootConfirm =>
      'Funkgerät jetzt neu starten? Die App trennt die Verbindung und du musst dich neu verbinden.';

  @override
  String get wifi_loadFailed =>
      'Die WLAN-Einstellungen konnten nicht vom Funkgerät gelesen werden.';

  @override
  String get wifi_retry => 'Erneut versuchen';

  @override
  String wifi_saveFailed(String reply) {
    return 'Das Funkgerät hat die Änderung nicht angenommen: $reply';
  }

  @override
  String get accessControl_refresh => 'Aktualisieren';

  @override
  String get common_cancel => 'Abbrechen';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Verbinden';

  @override
  String get common_unknownDevice => 'Unbekanntes Gerät';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_delete => 'Löschen';

  @override
  String get common_deleteAll => 'Alles löschen';

  @override
  String get common_close => 'Schließen';

  @override
  String get common_done => 'Fertig';

  @override
  String get common_edit => 'Bearbeiten';

  @override
  String get common_add => 'Hinzufügen';

  @override
  String get common_settings => 'Einstellungen';

  @override
  String get common_disconnect => 'Trennen';

  @override
  String get common_connected => 'Verbunden';

  @override
  String get common_disconnected => 'Getrennt';

  @override
  String get common_create => 'Erstellen';

  @override
  String get common_continue => 'Fortfahren';

  @override
  String get common_share => 'Teilen';

  @override
  String get common_copy => 'Kopieren';

  @override
  String get common_retry => 'Wiederholen';

  @override
  String get common_hide => 'Ausblenden';

  @override
  String get common_remove => 'Entfernen';

  @override
  String get common_enable => 'Aktivieren';

  @override
  String get common_disable => 'Deaktivieren';

  @override
  String get common_undo => 'Rückgängig machen';

  @override
  String get messageStatus_sent => 'Gesendet';

  @override
  String get messageStatus_delivered => 'Zugestellt';

  @override
  String get messageStatus_pending => 'Wird gesendet';

  @override
  String get messageStatus_failed => 'Senden fehlgeschlagen';

  @override
  String get messageStatus_repeated => 'Mehrfach gehört';

  @override
  String get urlImage_enable => 'URL-Bilder anzeigen';

  @override
  String get urlImage_possible =>
      'Mögliches URL-Bild; in den Einstellungen aktivieren.';

  @override
  String get common_reboot => 'Neustart';

  @override
  String get common_loading => 'Lädt...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_voltageValue(String volts) {
    return '$volts V';
  }

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatische Aktualisierung';

  @override
  String get common_interval => 'Intervall';

  @override
  String get scanner_title => 'NOTORYX Core';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Verbinden über TCP';

  @override
  String get tcpHostLabel => 'Endpunkt';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Endpunkt eingeben und verbinden';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Verbindung zu $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Ein Endpunkt ist erforderlich.';

  @override
  String get tcpErrorPortInvalid =>
      'Die Portnummer muss zwischen 1 und 65535 liegen.';

  @override
  String get tcpErrorUnsupported =>
      'TCP wird auf dieser Plattform nicht unterstützt.';

  @override
  String get tcpErrorTimedOut => 'Die TCP-Verbindung ist abgelaufen.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP-Verbindung fehlgeschlagen: $error';
  }

  @override
  String get usbScreenTitle => 'Über USB verbinden';

  @override
  String get usbScreenSubtitle =>
      'Wählen Sie ein erkanntes serielles Gerät aus und verbinden Sie es direkt mit Ihrem MeshCore-Knoten.';

  @override
  String get usbScreenStatus => 'Wählen Sie ein USB-Gerät aus';

  @override
  String get usbScreenNote =>
      'USB-Seriell ist auf unterstützten Android-Geräten und Desktop-Plattformen verfügbar.';

  @override
  String get usbScreenEmptyState =>
      'Keine USB-Geräte gefunden. Schließen Sie eines an und aktualisieren Sie.';

  @override
  String get usbErrorPermissionDenied =>
      'Die USB-Berechtigung wurde abgelehnt.';

  @override
  String get usbErrorDeviceMissing =>
      'Das ausgewählte USB-Gerät ist nicht mehr verfügbar.';

  @override
  String get usbErrorInvalidPort => 'Wählen Sie ein gültiges USB-Gerät aus.';

  @override
  String get usbErrorBusy =>
      'Eine weitere Anfrage für eine USB-Verbindung ist bereits in Bearbeitung.';

  @override
  String get usbErrorNotConnected => 'Es ist kein USB-Gerät angeschlossen.';

  @override
  String get usbErrorOpenFailed =>
      'Das ausgewählte USB-Gerät konnte nicht geöffnet werden.';

  @override
  String get usbErrorConnectFailed =>
      'Mit dem ausgewählten USB-Gerät konnte keine Verbindung hergestellt werden.';

  @override
  String get usbErrorUnsupported =>
      'USB-Seriell wird auf dieser Plattform nicht unterstützt.';

  @override
  String get usbErrorAlreadyActive =>
      'Eine USB-Verbindung ist bereits hergestellt.';

  @override
  String get usbErrorNoDeviceSelected => 'Kein USB-Gerät wurde ausgewählt.';

  @override
  String get usbErrorPortClosed => 'Die USB-Verbindung ist nicht aktiv.';

  @override
  String get usbErrorConnectTimedOut =>
      'Verbindung konnte nicht hergestellt werden. Stellen Sie sicher, dass das Gerät über USB-Companion-Firmware verfügt.';

  @override
  String get usbFallbackDeviceName => 'Web-Serial-Gerät';

  @override
  String get usbStatus_notConnected => 'Wählen Sie ein USB-Gerät aus';

  @override
  String get usbStatus_connecting =>
      'Verbindung zum USB-Gerät wird hergestellt...';

  @override
  String get usbStatus_searching => 'Suche nach USB-Geräten...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB-Verbindung fehlgeschlagen: $error';
  }

  @override
  String get scanner_scanning => 'Suche nach Geräten...';

  @override
  String get scanner_connecting => 'Verbinde...';

  @override
  String get scanner_disconnecting => 'Trenne...';

  @override
  String get scanner_notConnected => 'Nicht verbunden';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Verbunden mit $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Suche nach MeshCore-Geräten...';

  @override
  String get scanner_tapToScan =>
      'Tippen Sie auf Scannen, um MeshCore-Geräte zu finden.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String get scanner_stop => 'Stopp';

  @override
  String get scanner_scan => 'Scannen';

  @override
  String get scanner_bluetoothOff => 'Bluetooth ist deaktiviert.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Bitte aktivieren Sie Bluetooth, um nach Geräten zu suchen.';

  @override
  String get scanner_chromeRequired => 'Chrome Browser erforderlich';

  @override
  String get scanner_chromeRequiredMessage =>
      'Diese Webanwendung erfordert Google Chrome oder einen Chromium-basierten Browser für die Bluetooth-Unterstützung.';

  @override
  String get scanner_enableBluetooth => 'Bluetooth aktivieren';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth ist im Browser nicht verfügbar. Verwenden Sie stattdessen eine USB-Verbindung.';

  @override
  String get device_quickSwitch => 'Schnellwechsel';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Einstellungen';

  @override
  String get settingsHub_radio => 'Funkgerät und Knoten';

  @override
  String get settingsHub_messaging => 'Chats und Nachrichten';

  @override
  String get settingsHub_locationSharing => 'Standort und Teilen';

  @override
  String get settingsHub_notificationsBattery => 'Benachrichtigungen und Akku';

  @override
  String get settingsHub_appearance => 'Darstellung und Sprache';

  @override
  String get settingsHub_backupExport => 'Sicherung und Export';

  @override
  String get settingsHub_diagnostics => 'Diagnose';

  @override
  String get settingsHub_all => 'Alle Einstellungen';

  @override
  String get settings_deviceInfo => 'Geräteinformationen';

  @override
  String get settings_appSettings => 'App-Einstellungen';

  @override
  String get settings_appSettingsSubtitle =>
      'Benachrichtigungen, Nachrichten und Karten-Einstellungen';

  @override
  String get settings_nodeSettings => 'Knoteneinstellungen';

  @override
  String get settings_nodeName => 'Knotenname';

  @override
  String get settings_nodeNameNotSet => 'Nicht festgelegt';

  @override
  String get settings_nodeNameHint => 'Geben Sie den Knotennamen ein';

  @override
  String get settings_nodeNameUpdated => 'Name aktualisiert';

  @override
  String get settings_radioSettings => 'Funk-Einstellungen';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequenz, Leistung, Spreading-Faktor';

  @override
  String get settings_radioSettingsUpdated => 'Funkparameter aktualisiert';

  @override
  String get settings_regionSettings => 'Regionen';

  @override
  String get settings_regionSettingsSubtitle =>
      'Gespeicherte Regionen verwalten';

  @override
  String get settings_corridorRegion => 'Korridor-Region';

  @override
  String get settings_corridorRegionDefault => '#corridor (Standard)';

  @override
  String get settings_corridorRegionHelp =>
      'Flood-Korridor-Pakete werden mit dieser Region markiert. Repeater ohne Korridor-Firmware leiten sie nur weiter, wenn sie diese Region erlauben. Leer lassen für den Standard-Tag #corridor.';

  @override
  String get settings_corridorRegionHint => 'Regionsname';

  @override
  String get settings_corridorRegionUseDefault => 'Standard verwenden';

  @override
  String get settings_corridorRegionUpdated => 'Korridor-Region aktualisiert';

  @override
  String get settings_corridorRegionFailed =>
      'Korridor-Region konnte nicht aktualisiert werden';

  @override
  String get settings_regionManagement_screenTitle => 'Regions-Verwaltung';

  @override
  String get regionsDirectory_title => 'Regionen und Verzeichnis';

  @override
  String get regionsDirectory_subtitle =>
      'Deine Regionen, Repeater-Regionen und das Kanalverzeichnis';

  @override
  String get regionsDirectory_none => 'Keine';

  @override
  String regionsDirectory_saved(int count) {
    return '$count gespeichert';
  }

  @override
  String get regionsDirectory_setupHint =>
      'Einem Repeater die Regionen geben, die er weiterleiten soll';

  @override
  String get settings_regionNameHint => 'Regions-Namen eingeben';

  @override
  String get settings_regionAddRegion => 'Region hinzufügen';

  @override
  String get settings_regionFetchRegions => 'Regionen von Wiederholern abrufen';

  @override
  String get settings_regionFetchRegionsFail =>
      'Es wurden keine Regionen gefunden.';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Diese Region wurde bereits hinzugefügt';

  @override
  String get settings_regionName => 'Regions-Name';

  @override
  String get settings_regionDeleted => 'Region entfernt';

  @override
  String get settings_deleteRegion => 'Region entfernen';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Region \"$region\" aus der Liste entfernen?';
  }

  @override
  String get settings_location => 'Ort';

  @override
  String get settings_locationSubtitle => 'GPS-Koordinaten';

  @override
  String get settings_locationUpdated =>
      'Standort und GPS-Einstellungen aktualisiert';

  @override
  String get settings_locationBothRequired =>
      'Bitte geben Sie sowohl Breiten- als auch Längengrad ein.';

  @override
  String get settings_locationInvalid => 'Ungültiger Breiten- oder Längengrad.';

  @override
  String get settings_locationGPSEnable => 'GPS aktivieren';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Ermöglicht GPS, den Standort automatisch zu aktualisieren.';

  @override
  String get settings_locationIntervalSec => 'GPS-Intervall (Sekunden)';

  @override
  String get settings_locationIntervalInvalid =>
      'Das Intervall muss mindestens 60 Sekunden und weniger als 86400 Sekunden betragen.';

  @override
  String get settings_latitude => 'Breitengrad';

  @override
  String get settings_longitude => 'Längengrad';

  @override
  String get settings_contactSettings => 'Kontakteinstellungen';

  @override
  String get settings_contactSettingsSubtitle =>
      'Einstellungen für das Hinzufügen von Kontakten';

  @override
  String get settings_privacyMode => 'Privatsphärenmodus';

  @override
  String get settings_privacyModeSubtitle =>
      'Name und Standort in Ankündigungen verbergen';

  @override
  String get settings_privacyModeToggle =>
      'Privatsphärenmodus aktivieren, um Namen und Standort in Ankündigungen zu verbergen.';

  @override
  String get settings_privacyModeEnabled => 'Privatsphärenmodus aktiviert';

  @override
  String get settings_privacyModeDisabled => 'Privatsphärenmodus deaktiviert';

  @override
  String get settings_privacy => 'Datenschutzeinstellungen';

  @override
  String get settings_privacySubtitle =>
      'Steuern Sie, welche Informationen freigegeben werden.';

  @override
  String get settings_privacySettingsDescription =>
      'Wählen Sie aus, welche Informationen Ihr Gerät mit anderen teilt.';

  @override
  String get settings_denyAll => 'Alles verweigern';

  @override
  String get settings_allowByContact => 'Nach Kontakt-Flags zulassen';

  @override
  String get settings_allowAll => 'Alles zulassen';

  @override
  String get settings_telemetryBaseMode => 'Telemetrie-Basismodus';

  @override
  String get settings_telemetryLocationMode => 'Telemetrie-Standortmodus';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetrie-Umgebungsmodus';

  @override
  String get settings_advertLocation => 'Standort in Ankündigung';

  @override
  String get settings_advertLocationSubtitle =>
      'Standort in die Ankündigung einschließen.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatische Zero-Hop-Ankündigung bei GPS-Update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Wenn sich der GPS-Standort ändert, eine Zero-Hop-Ankündigung senden (erfordert Standort in der Ankündigung).';

  @override
  String get settings_multiAck => 'Mehrfach-ACKs';

  @override
  String get settings_telemetryModeUpdated => 'Telemetriemodus aktualisiert';

  @override
  String get settings_actions => 'Aktionen';

  @override
  String get settings_deleteAllPaths => 'Alle Pfade löschen';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Alle Pfaddaten aus den Kontakten entfernen.';

  @override
  String get settings_sendAdvertisement => 'Ankündigung senden';

  @override
  String get settings_sendAdvertisementSubtitle => 'Präsenz jetzt senden';

  @override
  String get settings_advertisementSent => 'Ankündigung gesendet';

  @override
  String get settings_syncTime => 'Zeit synchronisieren';

  @override
  String get settings_syncTimeSubtitle =>
      'Geräteuhr auf die Zeit des Telefons setzen';

  @override
  String get settings_timeSynchronized => 'Zeit synchronisiert';

  @override
  String get settings_refreshContacts => 'Kontakte aktualisieren';

  @override
  String get settings_refreshContactsSubtitle =>
      'Kontaktliste vom Gerät neu laden';

  @override
  String get settings_rebootDevice => 'Gerät neu starten';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore-Gerät neu starten';

  @override
  String get settings_rebootDeviceConfirm =>
      'Sind Sie sicher, dass Sie das Gerät neu starten möchten? Sie werden getrennt.';

  @override
  String get settings_debug => 'Fehlerbehebung';

  @override
  String get settings_companionDebugLog =>
      'Debug-Protokoll für die Begleitsoftware';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB-Befehle, Antworten und Rohdaten';

  @override
  String get settings_appDebugLog => 'App-Debug-Protokoll';

  @override
  String get settings_appDebugLogSubtitle => 'App-Debug-Nachrichten';

  @override
  String get settings_about => 'Über';

  @override
  String settings_aboutVersion(String version) {
    return 'NOTORYX Core v$version';
  }

  @override
  String get settings_aboutLegalese =>
      'NOTORYX Core • Erstellt mit quelloffenen MeshCore-Open-Komponenten';

  @override
  String get settings_aboutDescription =>
      'Ein Open-Source-Flutter-Client für MeshCore LoRa-Meshnetzwerkgeräte.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-Höhendaten: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Name';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Akku';

  @override
  String get settings_infoPublicKey => 'Öffentlicher Schlüssel';

  @override
  String get settings_infoContactsCount => 'Kontakte';

  @override
  String get settings_infoChannelCount => 'Kanäle';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Voreinstellungen';

  @override
  String get settings_frequency => 'Frequenz (MHz)';

  @override
  String get settings_frequencyHelper => '300,0 - 2500,0';

  @override
  String get settings_frequencyInvalid => 'Ungültige Frequenz (300-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbreite';

  @override
  String get settings_spreadingFactor => 'Spreading-Faktor';

  @override
  String get settings_codingRate => 'Kodierungsrate';

  @override
  String get settings_txPower => 'Sendeleistung (dBm)';

  @override
  String get settings_txPowerHelper => '0 – 22';

  @override
  String get settings_txPowerInvalid => 'Ungültige Sendeleistung (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Weiterleitung ohne Netzstrom';

  @override
  String get settings_clientRepeatSubtitle =>
      'Dieses Gerät kann Mesh-Pakete für andere weiterleiten';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Weiterleitung ohne Netzstrom erfordert 433, 869 oder 918 MHz';

  @override
  String settings_error(String message) {
    return 'Fehler: $message';
  }

  @override
  String get appSettings_title => 'App-Einstellungen';

  @override
  String get appSettings_appearance => 'Erscheinungsbild';

  @override
  String get appSettings_theme => 'Design';

  @override
  String get appSettings_themeSystem => 'Systemstandard';

  @override
  String get appSettings_themeLight => 'Hell';

  @override
  String get appSettings_themeDark => 'Dunkel';

  @override
  String get appSettings_language => 'Sprache';

  @override
  String get appSettings_languageSystem => 'Systemstandard';

  @override
  String get appSettings_languageEn => 'Englisch';

  @override
  String get appSettings_languageFr => 'Französisch';

  @override
  String get appSettings_languageEs => 'Spanisch';

  @override
  String get appSettings_languageDe => 'Deutsch';

  @override
  String get appSettings_languagePl => 'Polnisch';

  @override
  String get appSettings_languageSl => 'Slowenisch';

  @override
  String get appSettings_languagePt => 'Portugiesisch';

  @override
  String get appSettings_languageIt => 'Italienisch';

  @override
  String get appSettings_languageZh => 'Chinesisch';

  @override
  String get appSettings_languageSv => 'Schwedisch';

  @override
  String get appSettings_languageNl => 'Niederländisch';

  @override
  String get appSettings_languageSk => 'Slowakisch';

  @override
  String get appSettings_languageBg => 'Bulgarisch';

  @override
  String get appSettings_languageRu => 'Russisch';

  @override
  String get appSettings_languageUk => 'Ukrainisch';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 Byte';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 Bytes';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 Bytes';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 Bytes';

  @override
  String get appSettings_enableMessageTracing =>
      'Nachrichtenverfolgung aktivieren';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Detaillierte Routing- und Zeitmetadaten für Nachrichten anzeigen';

  @override
  String get appSettings_notifications => 'Benachrichtigungen';

  @override
  String get appSettings_enableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Benachrichtigungen für Nachrichten und Ankündigungen erhalten';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Benachrichtigungsberechtigung verweigert';

  @override
  String get appSettings_notificationsEnabled => 'Benachrichtigungen aktiviert';

  @override
  String get appSettings_notificationsDisabled =>
      'Benachrichtigungen deaktiviert';

  @override
  String get appSettings_messageNotifications =>
      'Direktnachrichten-Benachrichtigungen';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Direktnachrichten eingehen';

  @override
  String get appSettings_channelMessageNotifications =>
      'Kanalnachrichten-Benachrichtigungen';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Kanalnachrichten eingehen';

  @override
  String digest_body(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Nachrichten in diesem belebten Kanal',
      one: '1 weitere Nachricht in diesem belebten Kanal',
    );
    return '$_temp0';
  }

  @override
  String get appSettings_channelDigest => 'Belebte Kanäle zusammenfassen';

  @override
  String get appSettings_channelDigestSubtitle =>
      'Nach 5 Meldungen in 10 Minuten sendet ein Kanal alle 15 Minuten eine Zusammenfassung. Erwähnungen, SOS, Check-ins und Direktnachrichten melden sich immer.';

  @override
  String get appSettings_advertisementNotifications =>
      'Ankündigungsbenachrichtigungen';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Knoten entdeckt werden';

  @override
  String get appSettings_messaging => 'Nachrichten';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Pfad bei maximalen Wiederholungsversuchen löschen';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Kontaktpfade nach 5 fehlgeschlagenen Sendeversuchen zurücksetzen';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Pfade werden nach 5 fehlgeschlagenen Wiederholungen gelöscht.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Pfade werden nicht automatisch gelöscht.';

  @override
  String get appSettings_autoRouteRotation => 'Automatische Routenrotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Zwischen den besten Pfaden und dem Flood-Modus wechseln';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatische Routenrotation aktiviert';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatische Routenrotation deaktiviert';

  @override
  String get appSettings_maxRouteWeight => 'Maximale Gesamtstreckenlänge';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximales Gewicht, das ein Weg durch erfolgreiche Lieferungen erreichen kann.';

  @override
  String get appSettings_initialRouteWeight => 'Anfangs-Streckengewicht';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Ausgangsgewicht für neu entdeckte Pfade';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Erhöhung des Erfolgsgewichts';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Gewicht, das einem Pfad nach erfolgreicher Lieferung hinzugefügt wird.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Reduzierung des Gewichts bei Fehlern';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Gewicht, das nach einem fehlgeschlagenen Versand von einem Weg entfernt wurde';

  @override
  String get appSettings_maxMessageRetries =>
      'Maximale Anzahl an Wiederholungsversuchen';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Anzahl der Versuche, eine Nachricht erneut zu senden, bevor sie als fehlgeschlagen markiert wird.';

  @override
  String get appSettings_battery => 'Akku';

  @override
  String get appSettings_batteryChemistry => 'Batteriechemie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Pro Gerät festgelegt ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Zum Auswählen mit einem Gerät verbinden';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0–4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0–4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0–4,35 V)';

  @override
  String get appSettings_mapDisplay => 'Kartendarstellung';

  @override
  String get appSettings_showRepeaters => 'Repeater anzeigen';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Repeater-Knoten auf der Karte anzeigen';

  @override
  String get appSettings_showChatNodes => 'Chat-Knoten anzeigen';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Chat-Knoten auf der Karte anzeigen';

  @override
  String get appSettings_showOtherNodes => 'Andere Knoten anzeigen';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Andere Knotentypen auf der Karte anzeigen';

  @override
  String get appSettings_timeFilter => 'Zeitfilter';

  @override
  String get appSettings_timeFilterShowAll => 'Alle Knoten anzeigen';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Knoten der letzten $hours Stunden anzeigen';
  }

  @override
  String get appSettings_mapTimeFilter => 'Karten-Zeitfilter';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Zeige Knoten, die innerhalb von:';

  @override
  String get appSettings_allTime => 'Gesamter Zeitraum';

  @override
  String get appSettings_lastHour => 'Letzte Stunde';

  @override
  String get appSettings_last6Hours => 'Letzte 6 Stunden';

  @override
  String get appSettings_last24Hours => 'Letzte 24 Stunden';

  @override
  String get appSettings_lastWeek => 'Letzte Woche';

  @override
  String get appSettings_rasterTileSource => 'Quelle für Rasterkacheln';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-Endpunkt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia-API-Schlüssel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Für die Nutzung von Stadia Maps erforderlich';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfiguriert: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Geben Sie Ihren Stadia-Maps-API-Schlüssel ein. Die App verwendet ihn für Rasterkachel-Anfragen.';

  @override
  String get appSettings_offlineMapCache => 'Offline-Karten-Cache';

  @override
  String get appSettings_unitsTitle => 'Einheiten';

  @override
  String get appSettings_unitsMetric => 'Metrisch (m/km/°C)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft/mi/°F)';

  @override
  String get appSettings_noAreaSelected => 'Kein Bereich ausgewählt';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Bereich ausgewählt (Zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Debug';

  @override
  String get appSettings_appDebugLogging => 'App-Debug-Protokollierung';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'App-Debug-Nachrichten zur Fehlerbehebung protokollieren';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'App-Debug-Protokollierung aktiviert';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App-Debug-Protokollierung deaktiviert';

  @override
  String get contacts_title => 'Kontakte';

  @override
  String get contacts_noContacts => 'Noch keine Kontakte';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakte werden angezeigt, wenn Geräte Ankündigungen senden.';

  @override
  String get contacts_unread => 'Ungelesen';

  @override
  String get contacts_searchContactsNoNumber => 'Kontakte suchen...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Kontakte suchen...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Suche $number$str Favoriten...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Suche $number$str Benutzer...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Suche $number$str Repeater...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Suche $number$str Raumserver...';
  }

  @override
  String get contacts_noUnreadContacts => 'Keine ungelesenen Kontakte';

  @override
  String get contacts_noContactsFound =>
      'Keine Kontakte oder Gruppen gefunden.';

  @override
  String get contacts_deleteContact => 'Kontakt löschen';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName aus den Kontakten entfernen?';
  }

  @override
  String get contacts_manageRepeater => 'Repeater verwalten';

  @override
  String get contacts_manageRoom => 'Raumserver verwalten';

  @override
  String get contacts_roomLogin => 'Raumserver-Login';

  @override
  String get contacts_openChat => 'Chat öffnen';

  @override
  String get contacts_editGroup => 'Gruppe bearbeiten';

  @override
  String get contacts_deleteGroup => 'Gruppe löschen';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Gruppe \"$groupName\" löschen?';
  }

  @override
  String get contacts_newGroup => 'Neue Gruppe';

  @override
  String get contacts_moreOptions => 'Weitere Optionen';

  @override
  String get contacts_searchOpen => 'Suche öffnen';

  @override
  String get contacts_searchClose => 'Suche schließen';

  @override
  String get contacts_groupName => 'Gruppenname';

  @override
  String get contacts_groupNameRequired => 'Der Gruppenname ist erforderlich.';

  @override
  String get contacts_groupNameReserved => 'Dieser Gruppenname ist reserviert';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Die Gruppe \"$name\" existiert bereits.';
  }

  @override
  String get contacts_filterContacts => 'Kontakte filtern...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Keine Kontakte passen zu Ihrem Filter';

  @override
  String get contacts_noMembers => 'Keine Mitglieder';

  @override
  String get contacts_lastSeenNow => 'gerade eben';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes Min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 Std.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours Std.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 Tag';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days Tage';
  }

  @override
  String get contact_info => 'Kontaktinformationen';

  @override
  String get contact_settings => 'Kontakteinstellungen';

  @override
  String get contact_telemetry => 'Telemetrie';

  @override
  String get contact_lastSeen => 'Zuletzt gesehen';

  @override
  String get contact_clearChat => 'Chat löschen';

  @override
  String get contact_teleBase => 'Telemetriebasis';

  @override
  String get contact_teleBaseSubtitle =>
      'Erlauben des Freigebens des Batteriestands und der grundlegenden Telemetrie';

  @override
  String get contact_teleLoc => 'Telemetrieort';

  @override
  String get contact_teleLocSubtitle => 'Teilen von Standortdaten zulassen';

  @override
  String get contact_teleEnv => 'Telemetrieumgebung';

  @override
  String get contact_teleEnvSubtitle =>
      'Teilen von Umgebungsensordaten zulassen';

  @override
  String get channels_title => 'Kanäle';

  @override
  String get channels_noChannelsConfigured => 'Keine Kanäle konfiguriert';

  @override
  String get channels_addPublicChannel => 'Öffentlichen Kanal hinzufügen';

  @override
  String get channels_searchChannels => 'Kanäle suchen...';

  @override
  String get channels_noChannelsFound => 'Keine Kanäle gefunden';

  @override
  String channels_channelIndex(int index) {
    return 'Kanal $index';
  }

  @override
  String get channels_public => 'Öffentlich';

  @override
  String channels_via(String path) {
    return 'über $path';
  }

  @override
  String get channels_viaMqtt => 'über MQTT';

  @override
  String get channels_viaMqttSemantics =>
      'Über MQTT empfangen, nicht von deinem Funkgerät gehört';

  @override
  String get channels_private => 'Privat';

  @override
  String get channels_editChannel => 'Kanal bearbeiten';

  @override
  String get channels_muteChannel => 'Kanal stummschalten';

  @override
  String get channels_unmuteChannel => 'Kanal Stummschaltung aufheben';

  @override
  String get channels_notifyMode => 'Benachrichtigungen';

  @override
  String get channels_notifyAll => 'Alle Nachrichten';

  @override
  String get channels_notifyMentions => 'Nur wenn ich erwähnt werde';

  @override
  String get channels_notifyMuted => 'Stumm';

  @override
  String get channels_deleteChannel => 'Kanal löschen';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Kanal \"$name\" löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kanal $name konnte nicht gelöscht werden';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanal \"$name\" gelöscht';
  }

  @override
  String get channels_addChannel => 'Kanal hinzufügen';

  @override
  String get channels_channelIndexLabel => 'Kanalindex';

  @override
  String get channels_channelName => 'Kanalname';

  @override
  String get channels_usePublicChannel => 'Öffentlichen Kanal verwenden';

  @override
  String get channels_standardPublicPsk => 'Öffentlicher Standard-PSK';

  @override
  String get channels_pskHex => 'PSK (Hexadezimal)';

  @override
  String get channels_generateRandomPsk => 'Zufälligen PSK generieren';

  @override
  String get channels_enterChannelName =>
      'Bitte geben Sie einen Kanalnamen ein';

  @override
  String get channels_pskMustBe32Hex =>
      'Der PSK muss 32 hexadezimale Zeichen haben.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanal \"$name\" hinzugefügt';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Kanal $index bearbeiten';
  }

  @override
  String get channels_smazCompression => 'SMAZ-Komprimierung';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat-Komprimierung';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Ersetzt beim Senden einige kyrillische Zeichen durch lateinische Zeichen.';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat-Einstellungen';

  @override
  String get channels_cyr2latSettingsSubheading => 'Ersetzungsliste';

  @override
  String get channels_cyr2latSettingsDscr =>
      'JSON-Konfiguration für Zeichenersetzungen bearbeiten';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-Ersetzungstabelle';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Ungültiges JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanal \"$name\" aktualisiert';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat-Profil hinzufügen';

  @override
  String get settings_cyr2latProfileName => 'Profilname';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Der Profilname darf nicht leer sein';

  @override
  String get settings_cyr2latProfileAdded => 'Profil erfolgreich hinzugefügt';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil erfolgreich aktualisiert';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat-Profil bearbeiten';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat-Profil löschen';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil erfolgreich gelöscht';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Möchten Sie das Profil \"$name\" wirklich löschen?';
  }

  @override
  String get channels_publicChannelAdded => 'Öffentlicher Kanal hinzugefügt';

  @override
  String get channels_sortBy => 'Sortieren nach';

  @override
  String get channels_sortManual => 'Manuell';

  @override
  String get channels_sortAZ => 'A bis Z';

  @override
  String get channels_sortLatestMessages => 'Neueste Nachrichten';

  @override
  String get channels_sortUnread => 'Ungelesen';

  @override
  String get channels_createPrivateChannel => 'Erstelle einen privaten Kanal';

  @override
  String get channels_createPrivateChannelDesc =>
      'Verschlüsselt mit einem geheimen Schlüssel.';

  @override
  String get channels_joinPrivateChannel =>
      'Treten Sie einem privaten Kanal bei';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Manuelle Eingabe eines geheimen Schlüssels.';

  @override
  String get channels_joinPublicChannel => 'Tritt dem öffentlichen Kanal bei';

  @override
  String get channels_joinPublicChannelDesc =>
      'Jeder kann diesem Kanal beitreten.';

  @override
  String get channels_joinHashtagChannel =>
      'Treten Sie einem Hashtag-Kanal bei';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Jeder kann sich bei Hashtag-Kanälen beteiligen.';

  @override
  String get channels_scanQrCode => 'Scannen Sie einen QR-Code';

  @override
  String get channels_scanQrCodeComingSoon => 'Bald verfügbar';

  @override
  String get channels_enterHashtag => 'Gib Hashtag ein';

  @override
  String get channels_hashtagHint => 'z.B. #team';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_scopeWholeMesh => 'Ganzes Mesh';

  @override
  String get channels_scopeExplainer =>
      'Nur Repeater, die auf die Region eines Kanals eingestellt sind, leiten seine Nachrichten weiter. Bei „Ganzes Mesh“ tut das jeder Repeater, der sie hört.';

  @override
  String get channels_noRegionsYet =>
      'Noch keine Regionen. Füge in den Regionseinstellungen eine hinzu und wähle sie dann hier.';

  @override
  String get channels_regionSaveFailed =>
      'Die Region des Kanals konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get channels_regionNotSet => 'Region: keine';

  @override
  String get channels_regionSelect_Title => 'Region auswählen';

  @override
  String get channels_clearRegion => 'Region zurücksetzen';

  @override
  String get chat_noMessages => 'Noch keine Nachrichten.';

  @override
  String get chat_sendMessage => 'Nachricht senden';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Nachricht an $contactName senden';
  }

  @override
  String get chat_sendMessageToStart =>
      'Senden Sie eine Nachricht, um zu beginnen.';

  @override
  String get chat_originalMessageNotFound => 'Originalnachricht nicht gefunden';

  @override
  String chat_replyingTo(String name) {
    return 'Antworten an $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String get chat_location => 'Ort';

  @override
  String get chat_typeMessage => 'Nachricht eingeben...';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Nachricht zu lang (max. $maxBytes Bytes).';
  }

  @override
  String chat_airtimeEstimate(String seconds) {
    return '≈$seconds s Sendezeit';
  }

  @override
  String get chat_messageCopied => 'Nachricht kopiert';

  @override
  String get chat_messageDeleted => 'Nachricht gelöscht';

  @override
  String get chat_retryingMessage => 'Nachricht wird erneut gesendet.';

  @override
  String chat_retryCount(int current, int max) {
    return 'Wiederholen $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Sendeaktion auswählen';

  @override
  String get chat_sendGif => 'GIF senden';

  @override
  String get chat_limitToArea => 'Auf ein Gebiet begrenzen';

  @override
  String get chat_limitToAreaTitle => 'Nur senden innerhalb von…';

  @override
  String get chat_limitToAreaHelp =>
      'Repeater mit Flood-Corridor-Firmware leiten die Nachricht nur innerhalb dieses Gebiets weiter. Andere Repeater verwerfen sie, außer sie erlauben deine Korridor-Region.';

  @override
  String chat_limitToAreaRadius(int km) {
    return '$km km um dich';
  }

  @override
  String chat_limitToAreaActive(int km) {
    return 'Nur im Umkreis von $km km';
  }

  @override
  String get chat_limitToAreaOff => 'Keine Begrenzung';

  @override
  String get chat_limitToAreaNeedsPosition =>
      'Lege die Position deines Funkgeräts fest, um Nachrichten auf ein Gebiet zu begrenzen.';

  @override
  String get chat_sendImageLora => 'Bild über MeshCore senden';

  @override
  String get chat_imagePickFailed => 'Konnte dieses Bild nicht öffnen.';

  @override
  String get chat_receivedGif => 'Erhalten eines GIF';

  @override
  String get chat_reply => 'Antworten';

  @override
  String get chat_addReaction => 'Reaktion hinzufügen';

  @override
  String get chat_me => 'Ich';

  @override
  String get reaction_report => 'Emoji-Reaktionen';

  @override
  String get emojiCategorySmileys => 'Emoticons';

  @override
  String get emojiCategoryGestures => 'Gesten';

  @override
  String get emojiCategoryHearts => 'Herz';

  @override
  String get emojiCategoryObjects => 'Objekte';

  @override
  String get gifPicker_title => 'Wähle ein GIF';

  @override
  String get gifPicker_searchHint => 'Suche nach GIFs...';

  @override
  String get gifPicker_poweredBy => 'Bereitgestellt von GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Keine GIFs gefunden';

  @override
  String get gifPicker_failedLoad => 'GIF-Datei konnten nicht geladen werden.';

  @override
  String get gifPicker_failedSearch => 'Suche nach GIFs fehlgeschlagen';

  @override
  String get gifPicker_noInternet => 'Keine Internetverbindung';

  @override
  String get debugLog_appTitle => 'App-Debug-Protokoll';

  @override
  String get debugLog_bleTitle => 'BLE-Debug-Protokoll';

  @override
  String get debugLog_copyLog => 'Kopieren des Protokolls';

  @override
  String get debugLog_clearLog => 'Protokoll löschen';

  @override
  String get debugLog_copied => 'Debug-Protokoll kopiert';

  @override
  String get debugLog_bleCopied => 'BLE-Protokoll kopiert';

  @override
  String get debugLog_noEntries => 'Noch keine Debug-Protokolle vorhanden';

  @override
  String get debugLog_enableInSettings =>
      'App-Debug-Protokollierung in den Einstellungen aktivieren';

  @override
  String get debugLog_frames => 'Rahmen';

  @override
  String get debugLog_rawLogRx => 'Roh-Log-RX';

  @override
  String get debugLog_noBleActivity => 'Bisher keine BLE-Aktivität';

  @override
  String debugFrame_length(int count) {
    return 'Rahmenlänge: $count Bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Befehl: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Textnachrichten Frame:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Ziel-Public-Schlüssel: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Zeitstempel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flaggen: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Textart: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Befehlszeilen-Schnittstelle';

  @override
  String get debugFrame_textTypePlain => 'Einfach';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex-Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprünge',
      one: 'Sprung',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Pfad entfernen';

  @override
  String get chat_noPathHistoryYet =>
      'Keine Pfadhistorie vorhanden.\nSende eine Nachricht, um Pfade zu entdecken.';

  @override
  String get chat_pathCleared =>
      'Pfad zurückgesetzt. Nächste Nachricht wird Route neu entdecken.';

  @override
  String get chat_fullPath => 'Vollständiger Pfad';

  @override
  String get routing_title => 'Routenplanung';

  @override
  String get routing_modeAuto => 'Automatisch';

  @override
  String get routing_modeFlood => 'Flut';

  @override
  String get routing_modeManual => 'Manuell';

  @override
  String get routing_modeAutoHint =>
      'Wählt automatisch den besten bekannten Pfad und wechselt auf Flut, wenn keiner bekannt ist.';

  @override
  String get routing_modeFloodHint =>
      'Über alle Repeater senden. Am zuverlässigsten, aber mit höherem Funkzeitbedarf.';

  @override
  String get routing_modeManualHint =>
      'Sendet immer genau den von Ihnen festgelegten Pfad.';

  @override
  String get routing_currentRoute => 'Aktuelle Route';

  @override
  String get routing_directNoHops => 'Direkt - keine Repeater-Sprünge';

  @override
  String get routing_noPathYet =>
      'Noch kein Pfad gefunden. Die nächste Nachricht wird geflutet, bis eine Route entdeckt ist.';

  @override
  String get routePick_open => 'Routenansicht und -auswahl';

  @override
  String get routePick_openHint =>
      'Linkqualität jedes Hops anzeigen und eine zuverlässigere Route wählen';

  @override
  String routePick_title(String name) {
    return 'Route zu $name';
  }

  @override
  String get routePick_current => 'Aktuelle Route';

  @override
  String get routePick_flooding =>
      'Keine feste Route: Nachrichten fluten das Mesh, bis eine Route gelernt ist.';

  @override
  String get routePick_direct => 'Direkt';

  @override
  String routePick_hopUnknown(String id) {
    return 'Repeater $id';
  }

  @override
  String get routePick_notMeasured => 'Noch nicht gemessen';

  @override
  String get routePick_measure => 'Diese Route messen';

  @override
  String get routePick_measuring => 'Trace läuft…';

  @override
  String get routePick_measured => 'Gerade gemessen.';

  @override
  String get routePick_noAnswer =>
      'Keine Antwort auf den Trace. Ein Repeater auf der Route ist eventuell außer Reichweite.';

  @override
  String get routePick_floodDone =>
      'Route gelöscht. Die nächste Nachricht flutet, um eine neue zu finden.';

  @override
  String get routePick_suggested => 'Empfohlen';

  @override
  String routePick_suggestBody(String route, int score) {
    return 'Eine zuverlässigere Route: $route (Wert $score).';
  }

  @override
  String get routePick_use => 'Verwenden';

  @override
  String routePick_useLabel(String route) {
    return 'Route $route verwenden';
  }

  @override
  String get routePick_options => 'Wählbare Routen';

  @override
  String get routePick_optionsHint =>
      'Jede für diesen Kontakt gehörte Route, bewertet von 0–100 nach Linksignal, Zustellbilanz, Länge und Aktualität.';

  @override
  String get routePick_none =>
      'Noch keine Routen gehört. Sende eine Nachricht, um eine zu finden.';

  @override
  String get routePick_other => 'Weitere Möglichkeiten';

  @override
  String get routePick_build => 'Route zusammenstellen';

  @override
  String get routePick_flood => 'Das Mesh eine Route finden lassen';

  @override
  String get routePick_explainer =>
      'Beim Messen geht ein Trace die Route entlang und zurück, so wird jede Verbindung zwischen Repeatern in beide Richtungen gemessen. Die letzte Verbindung zum Kontakt kann nicht getraced werden. Messwerte bleiben 30 Tage und zählen für jede Route mit derselben Verbindung.';

  @override
  String routePick_score(int score) {
    return 'Wert $score von 100';
  }

  @override
  String routePick_hopLabel(
    int number,
    String name,
    String quality,
    String out,
    String back,
  ) {
    return 'Hop $number: $name. Verbindung $quality, hin $out Dezibel, zurück $back Dezibel.';
  }

  @override
  String get routePick_lastLink =>
      'Letzte Verbindung zum Kontakt: per Trace nicht messbar';

  @override
  String routePick_linkLine(String out, String back) {
    return 'Hin $out dB · zurück $back dB';
  }

  @override
  String routePick_optionLine(int score, int hops) {
    return 'Wert $score · Hops: $hops';
  }

  @override
  String routePick_record(int ok, int tries) {
    return '$ok von $tries zugestellt';
  }

  @override
  String routePick_weakest(String snr) {
    return 'schwächste Verbindung $snr dB';
  }

  @override
  String get routePick_inUse => 'In Verwendung';

  @override
  String get routing_floodBroadcast => 'Über alle Repeater senden';

  @override
  String get routing_editPath => 'Pfad bearbeiten';

  @override
  String get routing_forgetPath => 'Pfad vergessen';

  @override
  String get routing_knownPaths => 'Bekannte Pfade';

  @override
  String get routing_knownPathsHint =>
      'Tippen Sie auf einen Pfad, um zu ihm zu wechseln.';

  @override
  String get routing_inUse => 'In Verwendung';

  @override
  String get routing_qualityStrong => 'Starker erster Hop';

  @override
  String get routing_qualityGood => 'Guter erster Hop';

  @override
  String get routing_qualityFair => 'Ausreichender erster Hop';

  @override
  String get routing_qualityWorked => 'Hat zugestellt';

  @override
  String get routing_qualityFlood => 'Per Flood gehört';

  @override
  String get routing_qualityUntested => 'Nicht getestet';

  @override
  String routing_lastWorked(String when) {
    return 'funktionierte $when';
  }

  @override
  String get routing_neverWorked => 'nie bestätigt';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes zugestellt, $failures fehlgeschlagen';
  }

  @override
  String get routing_floodDelivery => 'Flood-Zustellung';

  @override
  String get pathEditor_title => 'Pfad erstellen';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count von 64 Sprüngen';
  }

  @override
  String get pathEditor_noHops =>
      'Noch keine Sprünge hinzugefügt. Tippen Sie unten auf Repeater, um sie in Reihenfolge hinzuzufügen, oder speichern Sie ohne Sprünge, um direkt zu senden.';

  @override
  String get pathEditor_addHops => 'Sprünge in Reihenfolge hinzufügen';

  @override
  String get pathEditor_searchRepeaters => 'Repeater suchen';

  @override
  String get pathEditor_advancedHex => 'Erweitert: roher Hex-Pfad';

  @override
  String get pathEditor_hexLabel => 'Hex-Präfixe';

  @override
  String get pathEditor_hexHelper =>
      'Zwei Hex-Zeichen pro Sprung, durch Kommas getrennt';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ungültig: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximal 64 Sprünge';

  @override
  String get pathEditor_usePath => 'Diesen Pfad verwenden';

  @override
  String get pathEditor_removeHop => 'Sprung entfernen';

  @override
  String get pathEditor_unknownHop => 'Unbekannter Repeater';

  @override
  String get chat_pathSavedLocally =>
      'Lokal Gespeichert. Bitte Verbinden zum Synchronisieren.';

  @override
  String get chat_pathDeviceConfirmed => 'Gerät bestätigt.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Gerät noch nicht bestätigt.';

  @override
  String get chat_type => 'Gebe ein';

  @override
  String get chat_path => 'Pfad';

  @override
  String get chat_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get chat_compressOutgoingMessages =>
      'Komprimieren ausgehender Nachrichten';

  @override
  String get chat_floodForced => 'Geflutet (erzwungen)';

  @override
  String get chat_directForced => 'Direkt (erzwungen)';

  @override
  String chat_hopsForced(int count) {
    return '$count Sprünge (erzwungen)';
  }

  @override
  String get chat_floodAuto => 'Geflutet (automatisch)';

  @override
  String get chat_direct => 'Direkt';

  @override
  String get chat_poiShared => 'Geteilter POI';

  @override
  String chat_unread(int count) {
    return 'Ungelesen: $count';
  }

  @override
  String get chat_markAsUnread => 'Als ungelesen markieren';

  @override
  String get chat_newMessages => 'Neue Nachrichten';

  @override
  String get chat_openLink => 'Link öffnen?';

  @override
  String get chat_openLinkConfirmation =>
      'Möchten Sie diesen Link in Ihrem Browser öffnen?';

  @override
  String get chat_open => 'Öffnen';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Link konnte nicht geöffnet werden: $url';
  }

  @override
  String get chat_invalidLink => 'Ungültiges Link-Format';

  @override
  String get map_title => 'Karte';

  @override
  String get map_searchHint => 'Nach Knotenname oder ID suchen';

  @override
  String get map_activity => 'Aktivität';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Kürzlich';

  @override
  String get map_stale => 'Veraltet';

  @override
  String get map_visible => 'Sichtbar';

  @override
  String get map_hidden => 'Versteckt';

  @override
  String get map_centerOnNode => 'Auf Knoten zentrieren';

  @override
  String get map_details => 'Details';

  @override
  String get map_noGps => 'Kein GPS';

  @override
  String get map_noResults => 'Keine passenden Knoten gefunden';

  @override
  String get map_lineOfSight => 'Sichtlinie';

  @override
  String get map_losScreenTitle => 'Sichtlinie';

  @override
  String get map_noNodesWithLocation => 'Keine Knoten mit Standortdaten';

  @override
  String get map_nodesNeedGps =>
      'Knoten müssen ihre GPS-Koordinaten teilen,\num auf der Karte zu erscheinen.';

  @override
  String map_nodesCount(int count) {
    return 'Knoten: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Nadeln: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Raumserver';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Pin (Kontakt)';

  @override
  String get map_pinPrivate => 'Pin (Channel)';

  @override
  String get map_pinPublic => 'Kennzeichnung (Öffentlich)';

  @override
  String get map_lastSeen => 'Zuletzt gesehen';

  @override
  String get map_disconnectConfirm =>
      'Sind Sie sicher, dass Sie sich von diesem Gerät trennen möchten?';

  @override
  String get map_from => 'Von';

  @override
  String get map_source => 'Quelle';

  @override
  String get map_flags => 'Flaggen';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Pfad';

  @override
  String get map_location => 'Standort';

  @override
  String get map_estLocation => 'Geschätzter Standort';

  @override
  String get map_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get map_publicKeyPrefixHint => 'z. B. ab12';

  @override
  String get map_shareMarkerHere => 'Marker hier teilen';

  @override
  String get map_setAsMyLocation => 'Als meine aktuelle Position festlegen';

  @override
  String get floodCorridor_title => 'Flood-Korridor';

  @override
  String get floodCorridor_previewToHere =>
      'Flood-Korridor bis hierher anzeigen';

  @override
  String get floodCorridor_requesting =>
      'Korridor wird beim Funkgerät angefragt…';

  @override
  String get floodCorridor_unsupported =>
      'Die Firmware deines Funkgeräts unterstützt keine Flood-Korridore.';

  @override
  String get floodCorridor_noProposal =>
      'Dein Funkgerät konnte keinen Korridor vorschlagen. Stelle sicher, dass eine Position gesetzt ist.';

  @override
  String floodCorridor_circleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kreise',
      one: '1 Kreis',
    );
    return '$_temp0';
  }

  @override
  String floodCorridor_repeatersInside(int inside, int total) {
    return '$inside von $total bekannten Repeatern innerhalb';
  }

  @override
  String get floodCorridor_straightLine =>
      'Gerade Linie: keine bekannten Repeater auf dem Weg';

  @override
  String get floodCorridor_followsRepeaters =>
      'Folgt deinen bekannten Repeatern';

  @override
  String get floodCorridor_horizonLimited =>
      'Bekannte Repeater reichen nicht bis zum Ziel; der Rest ist eine gerade Linie';

  @override
  String get floodCorridor_thinStretch =>
      'Ein Teil des Korridors hat wenige bekannte Repeater';

  @override
  String get floodCorridor_moreCoverage => 'Mehr Repeater-Abdeckung verlangen';

  @override
  String get floodCorridor_previewNote =>
      'Nur Vorschau. Repeater ohne Korridor-Firmware wenden keine Korridore an.';

  @override
  String get map_pinLabel => 'Pin-Beschriftung';

  @override
  String get map_label => 'Beschriftung';

  @override
  String get map_pointOfInterest => 'Punkt von Interesse';

  @override
  String get map_sendToContact => 'An Kontakt senden';

  @override
  String get map_sendToChannel => 'An Kanal senden';

  @override
  String get map_noChannelsAvailable => 'Keine Kanäle verfügbar';

  @override
  String get map_publicLocationShare => 'Öffentliche Standortfreigabe';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Sie sind dabei, einen Standort in $channelLabel zu teilen. Dieser Kanal ist öffentlich und jeder mit dem PSK kann ihn sehen.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Mit einem Gerät verbinden, um Marker zu teilen';

  @override
  String get map_filterNodes => 'Knoten filtern';

  @override
  String get map_nodeTypes => 'Knotentypen';

  @override
  String get map_chatNodes => 'Chat-Knoten';

  @override
  String get map_repeaters => 'Repeater';

  @override
  String get map_otherNodes => 'Andere Knoten';

  @override
  String get map_showOverlaps => 'Repeater-Schlüsselüberlappungen';

  @override
  String get map_keyPrefix => 'Schlüsselpräfix';

  @override
  String get map_filterByKeyPrefix => 'Nach Schlüsselpräfix filtern';

  @override
  String get map_publicKeyPrefix => 'Präfix des öffentlichen Schlüssels';

  @override
  String get map_markers => 'Marker';

  @override
  String get map_showSharedMarkers => 'Gemeinsam genutzte Marker anzeigen';

  @override
  String get map_showGuessedLocations => 'Vermutete Knotenstandorte anzeigen';

  @override
  String get map_showDiscoveryContacts => 'Entdeckte Kontakte anzeigen';

  @override
  String get map_guessedLocation => 'Vermuteter Standort';

  @override
  String get map_lastSeenTime => 'Letzte Sichtung';

  @override
  String get map_sharedPin => 'Gemeinsamer Pin';

  @override
  String get map_sharedAt => 'Geteilt am';

  @override
  String get map_joinRoom => 'Raum beitreten';

  @override
  String get map_manageRepeater => 'Repeater verwalten';

  @override
  String get map_tapToAdd =>
      'Tippen Sie auf Knoten, um sie zum Pfad hinzuzufügen.';

  @override
  String get map_runTrace => 'Pfadverlauf ausführen';

  @override
  String get map_runTraceWithReturnPath =>
      'Auf dem gleichen Pfad zurückkehren.';

  @override
  String get map_removeLast => 'Letztes entfernen';

  @override
  String get map_pathTraceCancelled => 'Pfadverfolgung abgebrochen.';

  @override
  String get mapCache_title => 'Offline-Karten-Cache';

  @override
  String get mapCache_selectAreaFirst =>
      'Wählen Sie zuerst einen Bereich zum Zwischenspeichern aus.';

  @override
  String get mapCache_noTilesToDownload =>
      'Keine Kacheln für diese Region zum Herunterladen verfügbar.';

  @override
  String get mapCache_downloadTilesTitle => 'Kacheln herunterladen';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '$count Kacheln für die Offline-Nutzung herunterladen?';
  }

  @override
  String get mapCache_downloadAction => 'Herunterladen';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count Kacheln zwischengespeichert';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded Kacheln zwischengespeichert ($failed fehlgeschlagen)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline-Cache leeren';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Alle zwischengespeicherten Kartenkacheln entfernen?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline-Cache gelöscht';

  @override
  String get mapCache_noAreaSelected => 'Kein Bereich ausgewählt';

  @override
  String get mapCache_cacheArea => 'Bereich zwischenspeichern';

  @override
  String get mapCache_useCurrentView => 'Aktuelle Ansicht verwenden';

  @override
  String get mapCache_zoomRange => 'Zoombereich';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Geschätzte Kacheln: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Heruntergeladen $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Kacheln herunterladen';

  @override
  String get mapCache_clearCacheButton => 'Cache leeren';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Fehlgeschlagene Downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Übersicht der zwischengespeicherten Kacheln';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline-Massendownloads sind für $source deaktiviert.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline-Massendownloads sind für $source in dieser App-Konfiguration deaktiviert.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Zwischengespeicherte Kacheln für die Quelle: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Im gewählten Bereich/Zoom zwischengespeichert: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Ungefähre Cachegröße: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, W $west';
  }

  @override
  String get time_justNow => 'Gerade eben';

  @override
  String time_minutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String time_daysAgo(int days) {
    return 'vor $days Tagen';
  }

  @override
  String get time_hour => 'Stunde';

  @override
  String get time_hours => 'Stunden';

  @override
  String get time_day => 'Tag';

  @override
  String get time_days => 'Tage';

  @override
  String get time_week => 'Woche';

  @override
  String get time_weeks => 'Wochen';

  @override
  String get time_month => 'Monat';

  @override
  String get time_months => 'Monate';

  @override
  String get time_minutes => 'Minuten';

  @override
  String get time_allTime => 'Ganzer Zeitraum';

  @override
  String get dialog_disconnect => 'Trennen';

  @override
  String get dialog_disconnectConfirm =>
      'Sind Sie sicher, dass Sie sich von diesem Gerät trennen möchten?';

  @override
  String get login_repeaterLogin => 'Beim Repeater anmelden';

  @override
  String get login_roomLogin => 'Raum-Login';

  @override
  String get login_password => 'Passwort';

  @override
  String get login_enterPassword => 'Passwort eingeben';

  @override
  String get login_savePassword => 'Passwort speichern';

  @override
  String get login_savePasswordSubtitle =>
      'Das Passwort wird auf diesem Gerät sicher gespeichert.';

  @override
  String get login_repeaterDescription =>
      'Geben Sie das Repeater-Passwort ein, um auf Einstellungen und Status zuzugreifen.';

  @override
  String get login_roomDescription =>
      'Geben Sie das Raumkennwort ein, um auf die Einstellungen und den Status zuzugreifen.';

  @override
  String get login_routing => 'Routen';

  @override
  String get login_routingMode => 'Routenmodus';

  @override
  String get login_autoUseSavedPath =>
      'Automatisch (gespeicherten Pfad verwenden)';

  @override
  String get login_forceFloodMode => 'Flut-Modus erzwingen';

  @override
  String get login_managePaths => 'Pfadverwaltung';

  @override
  String get login_login => 'Anmelden';

  @override
  String login_attempt(int current, int max) {
    return 'Versuche $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get login_failedMessage =>
      'Anmeldung fehlgeschlagen. Entweder ist das Passwort falsch oder der Repeater ist nicht erreichbar.';

  @override
  String relogin_done(String name) {
    return 'Funkgerät wieder verbunden: erneut bei $name angemeldet.';
  }

  @override
  String relogin_failed(String name) {
    return 'Funkgerät wieder verbunden, aber $name hat auf die neue Anmeldung nicht geantwortet. Melde dich erneut an, bevor du Einstellungen änderst.';
  }

  @override
  String get login_failRadioOffline =>
      'Dein Funkgerät ist nicht verbunden, daher wurde die Anmeldung nicht gesendet. Verbinde es und versuche es erneut.';

  @override
  String get login_failSend =>
      'Dein Funkgerät hat die Anmeldeanfrage nicht angenommen. Verbinde es neu und versuche es erneut.';

  @override
  String login_failNoAnswerPath(int hops, String option, String section) {
    return 'Keine Antwort über den gespeicherten Pfad ($hops Hops). Der Pfad ist vielleicht veraltet: Schalte unter $section „$option“ ein und versuche es erneut. Auch ein falsches Passwort bleibt unbeantwortet.';
  }

  @override
  String get login_failRejected =>
      'Der Repeater hat geantwortet und das Passwort abgelehnt.';

  @override
  String get login_failNoAnswerFlood =>
      'Keine Antwort per Flood. Der Repeater ist vielleicht außer Reichweite, aus oder beschäftigt, oder das Passwort ist falsch (darauf antworten Repeater nicht). Versuche es näher dran erneut.';

  @override
  String get common_reload => 'Neu laden';

  @override
  String get common_clear => 'Leeren';

  @override
  String get path_currentPathLabel => 'Aktueller Pfad';

  @override
  String get path_noRepeatersFound =>
      'Keine Repeater oder Raumserver gefunden.';

  @override
  String get repeater_management => 'Repeater-Verwaltung';

  @override
  String get room_management => 'Raum-Server-Verwaltung';

  @override
  String get repeater_guest => 'Informationen zu Repeatern';

  @override
  String get room_guest => 'Informationen zum Room Server';

  @override
  String get repeater_managementTools => 'Verwaltungstools';

  @override
  String get repeater_guestTools => 'Gastwerkzeuge';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Repeater-Status, Statistiken und Nachbarn anzeigen';

  @override
  String get repeater_telemetry => 'Telemetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Telemetriedaten und Systemstatistiken anzeigen';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Befehle an den Repeater senden';

  @override
  String get repeater_neighbors => 'Nachbarn';

  @override
  String get repeater_neighborsSubtitle => 'Anzahl der Hop-Nachbarn anzeigen.';

  @override
  String get repeater_settings => 'Einstellungen';

  @override
  String get repeater_settingsSubtitle => 'Repeater-Parameter konfigurieren';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Uhrzeit-Synchronisation nach dem Anmelden';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Automatisch \"Uhrzeit-Synchronisierung\" nach erfolgreicher Anmeldung senden.';

  @override
  String repeater_cliLateReply(String command, String reply) {
    return 'Verspätete Antwort auf „$command“: $reply';
  }

  @override
  String repeater_clockWrongNotice(String name) {
    return 'Die Uhr von $name geht falsch. Seine Meldungen wirken dadurch alt.';
  }

  @override
  String get repeater_clockSyncAction => 'Abgleichen';

  @override
  String repeater_clockSyncDone(String name) {
    return 'Die Uhr von $name stimmt jetzt mit Ihrem Telefon überein.';
  }

  @override
  String repeater_clockAhead(String name) {
    return 'Die Uhr von $name geht vor und kann nicht zurückgestellt werden.';
  }

  @override
  String repeater_clockSyncFailed(String name) {
    return 'Die Uhr von $name konnte nicht gestellt werden. Versuchen Sie Einstellungen → Uhr jetzt synchronisieren.';
  }

  @override
  String get repeater_statusTitle => 'Repeater-Status';

  @override
  String get repeater_routingMode => 'Routing-Modus';

  @override
  String get repeater_refresh => 'Aktualisieren';

  @override
  String get repeater_autoCheck => 'Alle 15 Minuten prüfen, solange geöffnet';

  @override
  String get repeater_autoCheckStarted =>
      'Status wird alle 15 Minuten geprüft, solange dieser Bildschirm offen bleibt. Jede Prüfung ist eine Anfrage über Funk.';

  @override
  String get repeater_autoCheckStopped => 'Automatische Prüfung beendet.';

  @override
  String get repeater_statusRequestTimeout => 'Statusanfrage abgelaufen.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fehler beim Laden des Status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeminformationen';

  @override
  String get repeater_battery => 'Akku';

  @override
  String get repeater_clockAtLogin => 'Uhr (bei Anmeldung)';

  @override
  String get repeater_uptime => 'Betriebszeit';

  @override
  String get repeater_queueLength => 'Warteschlangenlänge';

  @override
  String get repeater_debugFlags => 'Debug-Flags';

  @override
  String get repeater_radioStatistics => 'Funkstatistiken';

  @override
  String get repeater_lastRssi => 'Letzter RSSI';

  @override
  String get repeater_lastSnr => 'Letzter SNR';

  @override
  String get repeater_noiseFloor => 'Rauschpegel';

  @override
  String get repeater_txAirtime => 'TX Airtime';

  @override
  String get repeater_rxAirtime => 'RX Airtime';

  @override
  String get repeater_chanUtil => 'Nutzung des Kanals';

  @override
  String get repeater_packetStatistics => 'Paketstatistiken';

  @override
  String get repeater_sent => 'Gesendet';

  @override
  String get repeater_received => 'Empfangen';

  @override
  String get repeater_duplicates => 'Duplikate';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days Tage ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Gesamt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Gesamt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Gesamt: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeater-Einstellungen';

  @override
  String get repeater_basicSettings => 'Grundeinstellungen';

  @override
  String get repeater_repeaterName => 'Repeatername';

  @override
  String get repeater_repeaterNameHelper => 'Anzeigename für diesen Repeater';

  @override
  String get repeater_adminPassword => 'Admin-Passwort';

  @override
  String get repeater_adminPasswordHelper => 'Passwort für Vollzugriff';

  @override
  String get repeater_guestPassword => 'Gast-Passwort';

  @override
  String get repeater_guestPasswordHelper => 'Passwort für Lesezugriff';

  @override
  String get repeater_radioSettings => 'Funk-Einstellungen';

  @override
  String get repeater_frequencyMhz => 'Frequenz (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Sendeleistung';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbreite';

  @override
  String get repeater_spreadingFactor => 'Spreading-Faktor';

  @override
  String get repeater_codingRate => 'Kodierungsrate';

  @override
  String get repeater_locationSettings => 'Standorteinstellungen';

  @override
  String get repeater_latitude => 'Breitengrad';

  @override
  String get repeater_latitudeHelper => 'Dezimalgrad (z.B. 37,7749)';

  @override
  String get repeater_longitude => 'Längengrad';

  @override
  String get repeater_longitudeHelper => 'Dezimalgrad (z.B. -122,4194)';

  @override
  String get repeater_features => 'Funktionen';

  @override
  String get repeater_packetForwarding => 'Paketweiterleitung';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Den Repeater aktivieren, um Pakete weiterzuleiten';

  @override
  String get repeater_guestAccess => 'Gastzugriff';

  @override
  String get repeater_guestAccessSubtitle => 'Nur-Lese-Gastzugriff erlauben';

  @override
  String get repeater_privacyMode => 'Privatsphärenmodus';

  @override
  String get repeater_privacyModeSubtitle =>
      'Name und Standort in Ankündigungen verbergen';

  @override
  String get repeater_advertisementSettings => 'Ankündigungseinstellungen';

  @override
  String get repeater_localAdvertInterval => 'Lokales Ankündigungsintervall';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood-Ankündigungsintervall';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours Stunden';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Verschlüsseltes Ankündigungsintervall';

  @override
  String get repeater_dangerZone => 'Gefahrenzone';

  @override
  String get repeater_rebootRepeater => 'Repeater neu starten';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Repeater-Gerät neu starten';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Sind Sie sicher, dass Sie diesen Repeater neu starten möchten?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Identitätsschlüssel neu erzeugen';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Neues öffentlich-privates Schlüsselpaar erzeugen';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Dies erzeugt eine neue Identität für den Repeater. Fortfahren?';

  @override
  String get repeater_eraseFileSystem => 'Dateisystem löschen';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Das Dateisystem des Repeaters formatieren';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WARNUNG: Dies löscht alle Daten auf dem Repeater. Dies kann nicht rückgängig gemacht werden!';

  @override
  String get repeater_eraseSerialOnly =>
      'Löschen ist nur über die serielle Konsole verfügbar.';

  @override
  String repeater_commandSent(String command) {
    return 'Befehl gesendet: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fehler beim Senden des Befehls: $error';
  }

  @override
  String get repeater_confirm => 'Bestätigen';

  @override
  String get repeater_settingsSaved => 'Einstellungen erfolgreich gespeichert';

  @override
  String get repeater_settingsConfirmed =>
      'Einstellungen gespeichert und vom Repeater bestätigt';

  @override
  String repeater_settingsUnconfirmed(int count) {
    return 'Einstellungen gespeichert, aber $count ließen sich nicht zur Bestätigung zurücklesen';
  }

  @override
  String repeater_readBackMismatch(String key, String value) {
    return '$key wird als $value zurückgelesen';
  }

  @override
  String get repeater_rxGain => 'Verstärkter RX-Gewinn';

  @override
  String get repeater_rxGainHelper =>
      'Höhere Empfindlichkeit, höherer Stromverbrauch (nur SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Verstärkten RX-Gewinn aktualisieren';

  @override
  String get repeater_multiAcks => 'Mehrfach-ACKs';

  @override
  String get repeater_multiAcksSubtitle =>
      'Nachrichten über mehrere Pfade bestätigen, um die Zustellung zu verbessern';

  @override
  String get repeater_refreshMultiAcks => 'Mehrfach-ACKs aktualisieren';

  @override
  String get repeater_networkHealth => 'Netzwerkzustand';

  @override
  String get repeater_loopDetect => 'Schleifenerkennung';

  @override
  String get repeater_loopDetectHelper =>
      'Flood-Pakete verwerfen, die wie Routing-Schleifen aussehen';

  @override
  String get repeater_loopDetectOff => 'Aus';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'mäßig';

  @override
  String get repeater_loopDetectStrict => 'Streng';

  @override
  String get repeater_dutyCycle => 'Duty-Cycle';

  @override
  String get repeater_dutyCycleHelper =>
      'Höchster zulässiger Prozentsatz der Sendefläche';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Betreiberinformationen';

  @override
  String get repeater_ownerInfoHelper =>
      'Öffentliche Metadaten für diesen Repeater';

  @override
  String get repeater_refreshOwnerInfo =>
      'Betreiberinformationen aktualisieren';

  @override
  String get repeater_floodMax => 'Maximale Flood-Sprünge';

  @override
  String get repeater_floodMaxHelper =>
      'Maximale Anzahl von Sprüngen, die ein Flood-Paket zurücklegen darf (0-64)';

  @override
  String get repeater_advancedSettings => 'Erweitert';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Feinabstimmung für erfahrene Betreiber';

  @override
  String get repeater_pathHashMode => 'Hash-Modus für Pfade';

  @override
  String get repeater_pathHashModeHelper =>
      'Bytes, die zur Kodierung der ID dieses Repeaters in Flood-Pfad-/Schleifen-Erkennung-Tags verwendet werden. 0 = 1 Byte (256 IDs, bis zu 64 Hops), 1 = 2 Bytes (65.000 IDs, bis zu 32 Hops), 2 = 3 Bytes (16 Millionen IDs, bis zu 21 Hops). Firmware-Versionen 1.13 und älter verwenden mehrstellige Pfade – ab Version 1.14+ wird nur ein Pfad erstellt, sobald das Netzwerk aktiv ist.';

  @override
  String get repeater_keySettings => 'Identitätsschlüssel ändern';

  @override
  String get repeater_keySettingsSubtitle =>
      'Ändern Sie das öffentliche/private Schlüsselpaar';

  @override
  String get repeater_prvKey => 'Privatschlüssel';

  @override
  String get repeater_prvKeyHelper =>
      'Ein neuer privater Schlüssel für den Repeater, eine 128-stellige Hexadezimalzeichenkette.';

  @override
  String get repeater_generatePrvKey =>
      'Generiere ein zufälliges Schlüsselpaar';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Suchvorgang für Schlüsselpaar unterbrechen';

  @override
  String get repeater_pubKey => 'Öffentlicher Schlüssel';

  @override
  String get repeater_pubKeyHelper =>
      'Dies ist der öffentliche Schlüssel, der zum generierten privaten Schlüssel gehört. Sie können dies nicht direkt festlegen.';

  @override
  String get repeater_pubKeyPrefix => 'Gewünschtes Präfix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Suchen Sie einen öffentlichen Schlüssel, der mit diesen Hexadezimalziffern beginnt. Erwartete Versuche: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood-TX-Verzögerung';

  @override
  String get repeater_txDelayHelper =>
      'Abstand für Flood-Verkehr als Faktor der Paket-Sendezeit (0-2, Standard 0,5). Höher = weniger Kollisionen, aber langsamere Zustellung.';

  @override
  String get repeater_directTxDelay => 'Direkte TX-Verzögerung';

  @override
  String get repeater_directTxDelayHelper =>
      'Abstand für direkten (Nicht-Flood-)Verkehr als Faktor der Paket-Sendezeit (0-2, Standard 0,3).';

  @override
  String get repeater_intThresh => 'Interferenzschwelle';

  @override
  String get repeater_intThreshHelper =>
      'Schwelle für die Rauschboden-Kalibrierung des Radios; ignoriert Interferenzen oberhalb dieses Werts. 0 deaktiviert - nur erhöhen, wenn in einem lauten Band RX-Fehler auftreten.';

  @override
  String get repeater_agcResetInterval => 'AGC-Reset-Intervall';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Wie oft die automatische Verstärkungsregelung zurückgesetzt werden soll, um aus einem festgefahrenen Verstärkungszustand zu kommen. Sekunden, auf ein Vielfaches von 4 abgerundet. 0 deaktiviert periodische Resets.';

  @override
  String get repeater_actionsTitle => 'Aktionen';

  @override
  String get repeater_sendAdvert => 'Flood-Ankündigung senden';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Eine Flood-Ankündigung über das Netzwerk senden';

  @override
  String get repeater_sendAdvertZeroHop => 'Zero-Hop-Ankündigung senden';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Eine Ein-Hop-Ankündigung ohne Weiterleiter senden';

  @override
  String get repeater_clockSync => 'Uhr jetzt synchronisieren';

  @override
  String get repeater_clockSyncSubtitle =>
      'Die Zeit Ihres Telefons an den Repeater übertragen';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action erfolgreich';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action fehlgeschlagen: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Einstellungen gespeichert - starten Sie den Repeater neu, um sie anzuwenden';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Einige Einstellungen sind fehlgeschlagen: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fehler beim Speichern der Einstellungen: $error';
  }

  @override
  String get repeater_refreshBasicSettings =>
      'Grundeinstellungen aktualisieren';

  @override
  String get repeater_refreshRadioSettings =>
      'Funk-Einstellungen aktualisieren';

  @override
  String get repeater_refreshTxPower => 'Sendeleistung aktualisieren';

  @override
  String get repeater_refreshPacketForwarding =>
      'Paketweiterleitung aktualisieren';

  @override
  String get repeater_refreshGuestAccess => 'Gastzugriff aktualisieren';

  @override
  String get repeater_refreshPrivacyMode => 'Privatsphärenmodus aktualisieren';

  @override
  String repeater_refreshed(String label) {
    return '$label aktualisiert';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fehler beim Aktualisieren von $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater-CLI';

  @override
  String get repeater_debugNextCommand => 'Nächsten Befehl debuggen';

  @override
  String get repeater_commandHelp => 'Befehls-Hilfe';

  @override
  String get repeater_clearHistory => 'Verlauf löschen';

  @override
  String get repeater_noCommandsSent => 'Noch keine Befehle gesendet';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Geben Sie unten einen Befehl ein oder verwenden Sie die Schnellbefehle';

  @override
  String get repeater_enterCommandHint => 'Befehl eingeben...';

  @override
  String get repeater_previousCommand => 'Vorheriger Befehl';

  @override
  String get repeater_nextCommand => 'Nächster Befehl';

  @override
  String get repeater_enterCommandFirst => 'Geben Sie zuerst einen Befehl ein';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI-Befehlsframe';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Name abrufen';

  @override
  String get repeater_cliQuickGetRadio => 'Funkdaten abrufen';

  @override
  String get repeater_cliQuickGetTx => 'TX abrufen';

  @override
  String get repeater_cliQuickNeighbors => 'Nachbarn';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Ankündigen';

  @override
  String get repeater_cliQuickClock => 'Uhr';

  @override
  String get repeater_cliQuickClockSync => 'Uhr synchronisieren';

  @override
  String get repeater_cliQuickDiscovery => 'Nachbarn entdecken';

  @override
  String get repeater_cliHelpAdvert => 'Sendet eine Ankündigung';

  @override
  String get repeater_cliHelpReboot =>
      'Startet das Gerät neu. (Beachten Sie, dass es möglicherweise zu einer \'Timeout\'-Situation kommt, was normal ist.)';

  @override
  String get repeater_cliHelpClock =>
      'Zeigt die aktuelle Uhrzeit pro Gerät an.';

  @override
  String get repeater_cliHelpPassword =>
      'Legt ein neues Administrator-Passwort für das Gerät fest.';

  @override
  String get repeater_cliHelpVersion =>
      'Zeigt die Geräteversion und das Datum des Firmware-Builds an.';

  @override
  String get repeater_cliHelpClearStats =>
      'Setzt verschiedene Statistikberechnungen auf Null zurück.';

  @override
  String get repeater_cliHelpSetAf => 'Legt den Luftzeitfaktor fest.';

  @override
  String get repeater_cliHelpSetTx =>
      'Legt die LoRa-Sendeleistung in dBm fest. (Neustart erforderlich, um die Änderungen anzuwenden)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Aktiviert oder deaktiviert die Repeater-Rolle für diesen Knoten.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Raumspeicher) Wenn \'an\', dann wird die Anmeldung mit einem leeren Passwort erlaubt sein, aber es kann nicht in den Raum gesendet werden. (nur lesen möglich).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Legt die maximale Anzahl an Sprüngen für eingehende Flood-Pakete fest (wenn >= max, wird das Paket nicht weitergeleitet)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Legt den Interferenzeniveau (in dB) fest. Der Standardwert ist 14. Auf 0 setzen, um die Erkennung von Kanalinterferenzen zu deaktivieren.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Legt das Intervall für das Zurücksetzen des Auto Gain Controllers fest. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Aktiviert oder deaktiviert die Funktion \'Doppel-ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Legt das Timer-Intervall in Minuten fest, um ein lokales (ohne-Weiterleitung) Ankündigungspaket zu senden. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Legt das Timer-Intervall in Stunden für den Versand eines Flut-Ankündigungspacket fest. Auf 0 setzen, um es zu deaktivieren.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Legt/aktualisiert das Gastpasswort fest. (für Repeater können Gast-Logins die \"Get Stats\"-Anfrage senden)';

  @override
  String get repeater_cliHelpSetName => 'Legt den Anzeigenamen fest.';

  @override
  String get repeater_cliHelpSetLat =>
      'Legt die Breitengrad der Ankündigung fest. (dezimale Grad)';

  @override
  String get repeater_cliHelpSetLon =>
      'Legt die Längengrade der Ankündigung fest. (dezimale Grad)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Legt komplett neue Radio-Parameter fest und speichert diese als Präferenzen. Benötigt einen \"Reboot\"-Befehl, um sie anzuwenden.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Fügt eine leichte Verzögerung bei empfangenen Paketen hinzu, basierend auf Signalstärke/Punktzahl. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Legt einen Faktor fest, der mit der Sendezeit eines Flood-Mode-Pakets und mit einem zufälligen Slot-System multipliziert wird, um dessen Weiterleitung zu verzögern (um Kollisionen zu vermeiden).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Ähnlich wie txdelay, aber zum Anwenden einer zufälligen Verzögerung bei der Weiterleitung von Direktmodus-Paketen.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Brücke aktivieren/deaktivieren.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Setze Verzögerung vor erneuter Übertragung von Paketen.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Wählen Sie, ob über die Brücke empfangene oder gesendete Pakete erneut übertragen soll.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Setze die serielle Link-Baudrate für RS232-Brücken.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Richte das Brückenpassword ein.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Legt einen benutzerdefinierten Faktor zur Anpassung der gemeldeten Batteriewirkspannung fest (nur auf ausgewählten Boards unterstützt).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Legt vorübergehende Funkparameter für die angegebene Anzahl von Minuten fest und kehrt anschließend zu den ursprünglichen Funkparametern zurück (wird nicht in den Einstellungen gespeichert).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Ändert die ACL. Entfernt das passende Eintragen (durch Pubkey-Präfix), wenn \"permissions\" auf 0 steht. Fügt ein neues Eintragen hinzu, wenn die Pubkey-Hex-Länge vollständig ist und nicht bereits in der ACL vorhanden ist. Aktualisiert das Eintragen anhand des übereinstimmenden Pubkey-Präfix. Berechtigungsbits variieren je nach Firmware-Rolle, aber die unteren 2 Bits sind: 0 (Gast), 1 (Nur Lesen), 2 (Lesen/Schreiben), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Ruft Brückentyp: none, rs232, espnow ab.';

  @override
  String get repeater_cliHelpLogStart =>
      'Beginnt die Paketprotokollierung in das Dateisystem.';

  @override
  String get repeater_cliHelpLogStop =>
      'Stoppt das Paketprotokollieren in das Dateisystem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Löscht die Paketprotokolle aus dem Dateisystem.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Zeigt eine Liste anderer Repeater-Knoten an, die über Zero-Hop-Ankündigung gehört wurden. Jede Zeile ist id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Entfernt das erste übereinstimmende Element (über Pubkey-Präfix (hex)) aus der Liste der Nachbarn.';

  @override
  String get repeater_cliHelpRegion => 'Listet alle definierten Regionen auf.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'Hinweis: Dies ist ein spezieller Mehrbefehl-Aufruf. Jeder nachfolgende Befehl ist ein Regionsname (eingerückt mit Leerzeichen zur Angabe der übergeordneten Hierarchie, mit mindestens einem Leerzeichen). Beendet durch das Senden einer Leerzeile.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Sucht die Region mit dem gegebenen Namenspräfix (oder \"\\\" für den globalen Scope) und antwortet mit \"-> region-name (parent-name) \'F\'\".';

  @override
  String get repeater_cliHelpRegionPut =>
      'Fügt eine Region-Definition mit dem angegebenen Namen hinzu oder aktualisiert diese.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Löscht eine Regiondefinition mit dem angegebenen Namen. (muss genau übereinstimmen und keine Kindregionen haben)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Legt die \'Flut\'-Berechtigung für die angegebene Region fest. (\'\' für den globalen/legacy-Bereich)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Entfernt die \"F\"lood-Berechtigung für die angegebene Region. (ANMERKUNG: in dieser Phase wird nicht empfohlen, dies auf dem globalen/legacy-Bereich zu verwenden!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Antwortet mit der aktuellen \'Home\'-Region. (Hinweis wurde bisher nirgendwo angewendet, für zukünftige Zwecke reserviert)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Legt die \'Home\'-Region fest.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Speichert die Regionenliste/Karte in den Speicher.';

  @override
  String get repeater_cliHelpGps =>
      'Zeigt GPS-Status an. Wenn GPS deaktiviert ist, antwortet es nur mit \"aus\", wenn es eingeschaltet ist, antwortet es mit \"an\", \"Status\", \"Fix\" und Satellitenanzahl.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Schaltet die GPS-Leistung ein/aus.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronisiert die Knotenzeit mit der GPS-Uhr.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Setze die Position des Knotens auf GPS-Koordinaten und speichere die Präferenzen.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Gibt Konfiguration für die Standortanzeige des Knotens:\n- none: Standort nicht in Anzeigen einbeziehen\n- share: GPS-Standort teilen (von SensorManager)\n- prefs: Standort aus Einstellungen anzeigen';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Legt die Standort-Anzeigekonfiguration fest.';

  @override
  String get repeater_commandsListTitle => 'Befehlsliste';

  @override
  String get repeater_commandsListNote =>
      'ACHTUNG: Für die verschiedenen „set ...“-Befehle gibt es auch einen „get ...“-Befehl.';

  @override
  String get repeater_general => 'Allgemein';

  @override
  String get repeater_settingsCategory => 'Einstellungen';

  @override
  String get repeater_bridge => 'Brücke';

  @override
  String get repeater_logging => 'Protokollierung';

  @override
  String get repeater_neighborsRepeaterOnly => 'Nachbarn (nur Repeater)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regionenverwaltung (nur Repeater)';

  @override
  String get repeater_regionNote =>
      'Region-Befehle wurden eingeführt, um Region-Definitionen und Berechtigungen zu verwalten.';

  @override
  String get repeater_gpsManagement => 'GPS-Verwaltung';

  @override
  String get repeater_gpsNote =>
      'Der GPS-Befehl wurde eingeführt, um Standortbezogene Themen zu verwalten.';

  @override
  String get repeater_getCategory => 'Werte erhalten';

  @override
  String get repeater_powerMgmt => 'Energieverwaltung';

  @override
  String get repeater_sensors => 'Sensoren';

  @override
  String get repeater_cliHelpPowerOff =>
      'Schaltet das Gerät aus. (keine Antwort erwartet)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Setzt die Uhr auf einen bekannten Zeitpunkt zurück und startet das Gerät neu.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Sendet eine Werbeanzeige, die nur an unmittelbare Nachbarn gesendet wird (ohne Zwischenstation).';

  @override
  String get repeater_cliHelpStartOta =>
      'Startet ein Firmware-Update über Funk, das auf unterstützten Boards durchgeführt wird.';

  @override
  String get repeater_cliHelpTime =>
      'Stellt die Gerätuhr auf die angegebene Unix-Epoche in Sekunden ein. Die Uhr kann nicht rückwärts laufen.';

  @override
  String get repeater_cliHelpBoard =>
      'Zeigt den Hersteller/die Hardware-Kennung an.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Sendet eine Anfrage zur Entdeckung von Nachbarn in der Nähe. (Nur bei Repeatern)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Zeigt an, ob der Energiesparmodus aktiviert oder deaktiviert ist.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Aktiviert oder deaktiviert den Energiesparmodus (falls unterstützt).';

  @override
  String get repeater_cliHelpErase =>
      '(Nur für serielle Schnittstellen) Formatiert das Dateisystem des Geräts. Löscht alle Einstellungen und Kontakte.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Legt den maximal zulässigen Übertragungszyklus als Prozentsatz fest (1-100). Passt den Zeitfaktor intern an.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Nur für serielle Anwendungen) Ersetzt den privaten Schlüssel zur Geräteidentifizierung. Nach der Anwendung ist ein Neustart erforderlich. Generiert einen neuen öffentlichen Schlüssel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Nur für SX126x) Schaltet die verstärkte RX-Verstärkung ein, um die Empfindlichkeit bei höherem Stromverbrauch zu verbessern.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definiert den String mit den Kontaktinformationen des Eigentümers, der in den Anzeigen enthalten ist. Verwenden Sie \'|\' für Zeilenumbrüche.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Legt den Modus für die Pfad-Hashes fest. 0 = ältere Version, 1 = Standard, 2 = streng. Beeinflusst, wie Routing-Pfade abgeglichen werden.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Legt die Empfindlichkeit der Schleifenerkennung fest: aus, minimal, moderat oder streng.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Nur für die serielle Schnittstelle) Ermöglicht die schnelle Einstellung der Frequenz. Nach der Einstellung ist ein Neustart erforderlich. Für die vollständige Einstellung aller Radio-Parameter wird die Option \"Radio einstellen\" empfohlen.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Nur für ESPNow-Brücke) Legt den verwendeten WLAN-Kanal (1-14) für die Brücke fest.';

  @override
  String get repeater_cliHelpGetName =>
      'Zeigt den konfigurierten Knotenamen an.';

  @override
  String get repeater_cliHelpGetRole =>
      'Zeigt die Funktion der Firmware an (Repeater, Raumserver usw.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Zeigt den öffentlichen Schlüssel des Geräts an.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Nur für serielle Kommunikation) Zeigt den privaten Schlüssel des Geräts an. Behandeln Sie diesen als ein Geheimnis.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Zeigt an, ob die Weiterleitung von Paketen (als Repeater) aktiviert oder deaktiviert ist.';

  @override
  String get repeater_cliHelpGetTx =>
      'Zeigt die aktuelle Sendeleistung in dBm an.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Zeigt die konfigurierte Funkfrequenz in MHz an.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Zeigt alle Funkparameter an: Frequenz, Bandbreite, Spreading-Faktor, Codierungsrate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Nur für SX126x) Zeigt den Zustand des verstärkten Empfangs (RX).';

  @override
  String get repeater_cliHelpGetAf => 'Zeigt den aktuellen Zeitfaktor an.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Zeigt den aktuellen zulässigen Schaltzyklus als Prozentsatz an.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Zeigt den Grenzwert für Kanalüberlagerung in dB an.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Zeigt das Intervall für die Rücksetzung des AGC in Sekunden an.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Zeigt an, ob der Modus \"doppelte ACK\"-Funktion aktiviert (1) oder deaktiviert (0) ist.';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Zeigt an, ob der Zugriff für Gäste nur in Lesemodus erlaubt ist.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Zeigt die Dauer des lokalen Werbeintervalls in Minuten an.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Zeigt die Dauer der Werbeunterbrechung in Stunden an.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Zeigt das konfigurierte Gast-Passwort an.';

  @override
  String get repeater_cliHelpGetLat => 'Zeigt die konfigurierte Breitengrade.';

  @override
  String get repeater_cliHelpGetLon => 'Zeigt die konfigurierte Länge an.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Zeigt den Basiswert für die Verzögerungszeit an.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Zeigt den Faktor für die Übertragungsverzögerung im Notfallmodus an.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Zeigt den Faktor für die Verzögerung im Direktmodus an.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Zeigt die maximale Anzahl von Sprüngen für Flood-Pakete an.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Zeigt die Zeichenkette mit den Kontaktinformationen des Eigentümers an.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Zeigt den Pfad-Hash-Modus (0/1/2) an.';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Zeigt die Empfindlichkeit der Schleifenerkennung an.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Nur für serielle Kommunikation) Zeigt die Zugriffskontrolleinträge auf einem Repeater an.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Zeigt an, ob die Brücke aktiviert ist.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Zeigt die Verzögerung der Brücke in Millisekunden an.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Zeigt, ob die Brücke RX- oder TX-Pakete empfängt oder sendet.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Nur für RS232-Verbindungen) Zeigt die Baudrate der Verbindung an.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Nur für ESPNow-Brücke) Zeigt den WLAN-Kanal der Brücke an.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Nur für ESPNow-Brücke) Zeigt das gemeinsam genutzte Geheimnis der Brücke.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Nur für NRF52) Zeigt die Version des Bootloaders an.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Zeigt den ADC-Verstärker (Spannungs-Skalierung) an.';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Gibt an, ob der Verwaltungsrat die Funktion zur Energieverwaltung unterstützt.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Zeigt die aktuelle Stromquelle an: extern oder Batterie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Zeigt die aktuellsten Gründe für einen Neustart und Herunterfahren an.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Zeigt die Batteriespannung beim Start in Millivolt (mV) an.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Liest eine benutzerdefinierte Sensoreinstellung über eine Taste.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Erstellt eine benutzerdefinierte Sensoreinstellung.';

  @override
  String get repeater_cliHelpSensorList =>
      'Zeigt alle benutzerdefinierten Sensoreinstellungen an, wobei die Seitennummerierung optional von einem Startindex abhängt.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Zeigt den aktuellen Standard-Region-Bereich an.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Definiert den Standard-Regionenbereich. Verwenden Sie \"<null>\", um diesen zu löschen.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Nennt die Regionen, die Flood-Verkehr zulassen.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Nennt die Regionen, die Flood-Verkehr verbieten.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Nur für serielle Verbindungen) Zeigt Statistiken auf Paketebene.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Nur für Serien) Zeigt Radiostatistiken an.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Nur für serielle Schnittstellen) Zeigt grundlegende Firmware-Statistiken.';

  @override
  String get telemetry_receivedData => 'Empfangene Telemetriedaten';

  @override
  String get telemetry_requestTimeout =>
      'Telemetry-Anfrage hat zu lange gedauert.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Fehler beim Laden der Telemetrie: $error';
  }

  @override
  String get telemetry_noData => 'Keine Telemetriedaten verfügbar.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Akku';

  @override
  String get telemetry_voltageLabel => 'Spannung';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU Temperatur';

  @override
  String get telemetry_temperatureLabel => 'Temperatur';

  @override
  String get telemetry_currentLabel => 'Aktuell';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$volts Volt';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '${amps}A';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Digitaleingang';

  @override
  String get telemetry_digitalOutputLabel => 'Digitalausgang';

  @override
  String get telemetry_analogInputLabel => 'Analogeingang';

  @override
  String get telemetry_analogOutputLabel => 'Analogausgang';

  @override
  String get telemetry_genericLabel => 'Allgemeiner Sensor';

  @override
  String get telemetry_luminosityLabel => 'Helligkeit';

  @override
  String get telemetry_presenceLabel => 'Anwesenheit';

  @override
  String get telemetry_humidityLabel => 'Luftfeuchtigkeit';

  @override
  String get telemetry_accelerometerLabel => 'Beschleunigungsmesser';

  @override
  String get telemetry_pressureLabel => 'Druck';

  @override
  String get telemetry_altitudeLabel => 'Höhe';

  @override
  String get telemetry_frequencyLabel => 'Frequenz';

  @override
  String get telemetry_percentageLabel => 'Prozentsatz';

  @override
  String get telemetry_concentrationLabel => 'Konzentration';

  @override
  String get telemetry_powerLabel => 'Leistung';

  @override
  String get telemetry_distanceLabel => 'Entfernung';

  @override
  String get telemetry_energyLabel => 'Energie';

  @override
  String get telemetry_directionLabel => 'Richtung';

  @override
  String get telemetry_timeLabel => 'Zeit';

  @override
  String get telemetry_gyrometerLabel => 'Gyroskop';

  @override
  String get telemetry_colourLabel => 'Farbe';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Schalter';

  @override
  String get telemetry_polylineLabel => 'Polylinie';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Hz';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa hPa';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux lx';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts W';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours kWh';
  }

  @override
  String telemetry_directionValue(String degrees) {
    return '$degrees°';
  }

  @override
  String telemetry_concentrationValue(String ppm) {
    return '$ppm ppm';
  }

  @override
  String telemetry_percentageValue(String percent) {
    return '$percent%';
  }

  @override
  String telemetry_analogValue(String value) {
    return '$value';
  }

  @override
  String get telemetry_autoFetchQuantity => 'Anzahl der Anfragen';

  @override
  String get telemetry_error => 'Daten konnten nicht abgerufen werden';

  @override
  String get neighbors_receivedData => 'Empfangene Nachbarsdaten';

  @override
  String get neighbors_requestTimedOut =>
      'Anfrage durch Timeout fehlgeschlagen.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fehler beim Laden der Nachbarn: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Nachbarn';

  @override
  String get neighbors_noData => 'Keine Nachbarsdaten verfügbar.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Unbekannt $pubkey';
  }

  @override
  String get neighbors_heardUnknown => 'Heard: before clock was set';

  @override
  String neighbors_heardAgo(String time) {
    return 'Gehört vor: $time';
  }

  @override
  String get channelPath_title => 'Paketpfad';

  @override
  String get channelPath_viewMap => 'Karte anzeigen';

  @override
  String get channelPath_otherObservedPaths => 'Sonstige beobachtete Pfade';

  @override
  String get channelPath_repeaterHops => 'Repeater-Sprünge';

  @override
  String get channelPath_noHopDetails =>
      'Die Detailangaben für dieses Paket sind nicht verfügbar.';

  @override
  String get channelPath_sourceLabel => 'Quelle';

  @override
  String get channelPath_sourceMqtt => 'MQTT';

  @override
  String get channelPath_viaMqttNoRfPath =>
      'Diese Nachricht kam über MQTT. Dein Funkgerät hat sie nicht empfangen, daher gibt es keinen Funkpfad von deinem Funkgerät.';

  @override
  String get channelPath_messageDetails => 'Nachrichtendetails';

  @override
  String get channelPath_senderLabel => 'Sender';

  @override
  String get channelPath_timeLabel => 'Zeit';

  @override
  String get channelPath_repeatsLabel => 'Wiederholungen';

  @override
  String channelPath_pathLabel(int index) {
    return 'Pfad $index';
  }

  @override
  String get channelPath_observedLabel => 'Beobachtet';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Beobachteter Pfad $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Keine Standortdaten';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Unbekannt';

  @override
  String get channelPath_floodPath => 'Geflutet';

  @override
  String get channelPath_directPath => 'Direkt';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 von $total Sprüngen';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed von $total Sprüngen';
  }

  @override
  String get channelPath_mapTitle => 'Pfadkarte';

  @override
  String get channelPath_noRepeaterLocations =>
      'Für diesen Pfad stehen keine Repeater-Positionen zur Verfügung.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Pfad $index (Primär)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Pfad';

  @override
  String get channelPath_observedPathHeader => 'Beobachteter Pfad';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Keine Informationen zu dieser Paketroute verfügbar.';

  @override
  String get channelPath_unknownRepeater => 'Unbekannter Repeater';

  @override
  String get community_title => 'Gemeinschaft';

  @override
  String get community_create => 'Erstelle Community';

  @override
  String get community_createDesc =>
      'Erstelle eine neue Community und teile sie über den QR-Code.';

  @override
  String get community_join => 'Beitreten';

  @override
  String get community_joinTitle => 'Tritt der Community bei';

  @override
  String community_joinConfirmation(String name) {
    return 'Möchten Sie sich der Community \"$name\" anschließen?';
  }

  @override
  String get community_scanQr => 'Scannen Sie die Community QR-Code';

  @override
  String get community_scanInstructions =>
      'Richten Sie die Kamera auf einen Community-QR-Code.';

  @override
  String get community_showQr => 'Zeige QR-Code';

  @override
  String get community_publicChannel => 'Community Öffentlich';

  @override
  String get community_hashtagChannel => 'Gemeinschaftlicher Hashtag';

  @override
  String get community_name => 'Name der Gemeinde';

  @override
  String get community_enterName => 'Bitte Community-Name eingeben';

  @override
  String community_created(String name) {
    return 'Community \"$name\" wurde erstellt';
  }

  @override
  String community_joined(String name) {
    return 'Community \"$name\" beigetreten';
  }

  @override
  String get community_qrTitle => 'Teile Community';

  @override
  String community_qrInstructions(String name) {
    return 'Scannen Sie diesen QR-Code, um sich \"$name\" anzuschließen.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community-Hashtag-Kanäle können nur von Mitgliedern der Community betreten werden';

  @override
  String get community_invalidQrCode => 'Ungültiger Community-QR-Code';

  @override
  String get community_alreadyMember => 'Bereits registriert';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Sie sind bereits Mitglied von \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Füge einen öffentlichen Community-Kanal hinzu';

  @override
  String get community_addPublicChannelHint =>
      'Automatisch den öffentlichen Kanal für diese Community hinzufügen';

  @override
  String get community_noCommunities => 'Noch keiner Community beigetreten';

  @override
  String get community_scanOrCreate =>
      'Scannen Sie einen QR-Code oder eine Community erstellen, um loszulegen.';

  @override
  String get community_manageCommunities => 'Verwalten von Communities';

  @override
  String get community_delete => 'Verlasse Community';

  @override
  String community_deleteConfirm(String name) {
    return '\"$name\" verlassen?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Dies löscht auch $count Kanal/Kanäle und deren Nachrichten.';
  }

  @override
  String community_deleted(String name) {
    return 'Community \"$name\" verlassen';
  }

  @override
  String get community_regenerateSecret => 'Neugenerierung des Schlüssels';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Nehmen Sie den geheimen Schlüssel für \"$name\" neu auf? Alle Mitglieder müssen den neuen QR-Code scannen, um die Kommunikation fortzusetzen.';
  }

  @override
  String get community_regenerate => 'Neu generieren';

  @override
  String community_secretRegenerated(String name) {
    return 'Wiederherstellung des Schlüssels für \"$name\" erfolgreich';
  }

  @override
  String get community_updateSecret => 'Aktualisieren Sie den Schlüssel';

  @override
  String community_secretUpdated(String name) {
    return 'Schlüssel für \"$name\" aktualisiert';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scannen Sie den neuen QR-Code, um das Geheimnis für \"$name\" zu aktualisieren.';
  }

  @override
  String get community_addHashtagChannel =>
      'Füge einen Community-Hashtag hinzu';

  @override
  String get community_addHashtagChannelDesc =>
      'Füge einen Hashtag-Kanal für diese Community hinzu';

  @override
  String get community_selectCommunity => 'Wählen Sie eine Community';

  @override
  String get community_regularHashtag => 'Regulärer Hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Öffentlicher Hashtag (jeder kann teilnehmen)';

  @override
  String get community_communityHashtag => 'Gemeinschaftlicher Hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Nur für Mitglieder der Community';

  @override
  String community_forCommunity(String name) {
    return 'Für $name';
  }

  @override
  String get listFilter_tooltip => 'Filteren und sortieren';

  @override
  String get listFilter_sortBy => 'Sortiere nach';

  @override
  String get listFilter_latestMessages => 'Letzte Nachrichten';

  @override
  String get listFilter_heardRecently => 'Kürzlich gehört';

  @override
  String get listFilter_az => 'Von A bis Z';

  @override
  String get listFilter_fewestHops => 'Wenigste Hops';

  @override
  String get contacts_sectionLive => 'Live (unter 15 Min.)';

  @override
  String get contacts_sectionToday => 'Heute';

  @override
  String get contacts_sectionThisWeek => 'Diese Woche';

  @override
  String get contacts_sectionOlder => 'Älter';

  @override
  String get listFilter_filters => 'Filtere';

  @override
  String get listFilter_all => 'Alle';

  @override
  String get listFilter_favorites => 'Favoriten';

  @override
  String get listFilter_addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get listFilter_removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get listFilter_users => 'Benutzer';

  @override
  String get listFilter_repeaters => 'Repeater';

  @override
  String get listFilter_roomServers => 'Raumserver';

  @override
  String get listFilter_unreadOnly => 'Nicht gelesen';

  @override
  String get listFilter_newGroup => 'Neue Gruppe';

  @override
  String get traceCard_title => 'Trace-Karte';

  @override
  String get traceCard_open => 'Trace-Karte teilen';

  @override
  String traceCard_from(String name) {
    return 'Von $name';
  }

  @override
  String traceCard_to(String name) {
    return 'An $name';
  }

  @override
  String traceCard_sentAt(String time) {
    return 'Gesendet $time';
  }

  @override
  String traceCard_roundTrip(String seconds) {
    return 'Hin und zurück $seconds s';
  }

  @override
  String traceCard_hops(int count) {
    return 'Hops: $count';
  }

  @override
  String get traceCard_backToYou => 'Zurück bei dir';

  @override
  String traceCard_distance(String distance) {
    return 'Strecke $distance';
  }

  @override
  String traceCard_weakest(String snr) {
    return 'Schwächste Verbindung $snr';
  }

  @override
  String get traceCard_noMap =>
      'Für diese Strecke sind keine Positionen bekannt, daher gibt es keine Karte.';

  @override
  String get traceCard_guessed => 'geschätzte Position';

  @override
  String get traceCard_mapLabel => 'Karte von Hin- und Rückweg';

  @override
  String get traceCard_shareImage => 'Bild teilen';

  @override
  String get traceCard_shareText => 'Text teilen';

  @override
  String get traceCard_shareFailed =>
      'Die Trace-Karte konnte nicht geteilt werden.';

  @override
  String get traceCard_snrUnknown => 'kein SNR';

  @override
  String get pathTrace_you => 'Du';

  @override
  String get pathTrace_failed => 'Pfadverfolgung fehlgeschlagen.';

  @override
  String get pathTrace_notAvailable => 'Pfadverfolgung nicht verfügbar.';

  @override
  String get pathTrace_refreshTooltip => 'Path Trace aktualisieren.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Bei einer oder mehreren Knoten fehlt der Standort!';

  @override
  String get pathTrace_clearTooltip => 'Pfad löschen';

  @override
  String get losSelectStartEnd =>
      'Wählen Sie Start- und Endknoten für LOS aus.';

  @override
  String losRunFailed(String error) {
    return 'Sichtlinienprüfung fehlgeschlagen: $error';
  }

  @override
  String get losClearAllPoints => 'Löschen Sie alle Punkte';

  @override
  String get losRunToViewElevationProfile =>
      'Führen Sie LOS aus, um das Höhenprofil anzuzeigen';

  @override
  String get losMenuTitle => 'LOS-Menü';

  @override
  String get losMenuSubtitle =>
      'Tippen Sie auf Knoten oder drücken Sie lange auf die Karte, um benutzerdefinierte Punkte anzuzeigen';

  @override
  String get losShowDisplayNodes => 'Anzeigeknoten anzeigen';

  @override
  String get losCustomPoints => 'Benutzerdefinierte Punkte';

  @override
  String losCustomPointLabel(int index) {
    return 'Benutzerdefiniert $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B: $value $unit';
  }

  @override
  String get losRun => 'Führen Sie LOS aus';

  @override
  String get losNoElevationData => 'Keine Höhendaten';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, freie Sichtlinie, Mindestabstand $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blockiert durch $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: Überprüfen...';

  @override
  String get losStatusNoData => 'LOS: keine Daten';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'Sichtlinie: $clear/$total frei, $blocked blockiert, $unknown unbekannt';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Für eine oder mehrere Proben sind keine Höhendaten verfügbar.';

  @override
  String get losErrorInvalidInput =>
      'Ungültige Punkte/Höhendaten für die LOS-Berechnung.';

  @override
  String get losRenameCustomPoint =>
      'Benennen Sie den benutzerdefinierten Punkt um';

  @override
  String get losPointName => 'Punktname';

  @override
  String get losShowPanelTooltip => 'LOS-Panel anzeigen';

  @override
  String get losHidePanelTooltip => 'LOS-Panel ausblenden';

  @override
  String get losElevationAttribution => 'Höhendaten: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Funkhorizont';

  @override
  String get losLegendLosBeam => 'Sichtlinie';

  @override
  String get losLegendTerrain => 'Gelände';

  @override
  String get losLegendFresnel => 'Fresnel-Zone';

  @override
  String losFresnelClear(int percent) {
    return 'Fresnel-Zone an der engsten Stelle zu $percent% frei. Ab 60% ist gut.';
  }

  @override
  String losFresnelPartial(int percent) {
    return 'Fresnel-Zone an der engsten Stelle nur zu $percent% frei. Ziel sind 60% oder mehr: Antenne höher setzen oder einen Punkt verschieben.';
  }

  @override
  String get losFresnelBlocked =>
      'Gelände ragt in die Fresnel-Zone und den Strahl. Antenne höher setzen oder einen Punkt verschieben.';

  @override
  String get compass_openHint => 'Zeig mir den Weg';

  @override
  String get compass_onTarget => 'Geradeaus';

  @override
  String compass_turnRight(int degrees) {
    return '$degrees° nach rechts drehen';
  }

  @override
  String compass_turnLeft(int degrees) {
    return '$degrees° nach links drehen';
  }

  @override
  String compass_bearing(int degrees, String point) {
    return 'Peilung $degrees° $point';
  }

  @override
  String get compass_noSensor =>
      'Dieses Gerät hat keinen Kompass, daher zeigt der Pfeil mit Norden nach oben.';

  @override
  String get compass_calibrate =>
      'Der Kompass ist ungenau. Bewege das Handy ein paar Mal in einer Acht, um ihn zu kalibrieren.';

  @override
  String get compass_magneticNote =>
      'Richtung nach magnetisch Nord, bis deine Position bekannt ist.';

  @override
  String get compass_noPosition =>
      'Deine Position ist noch unbekannt. Erlaube den Handy-Standort oder lege die Position des Funkgeräts fest.';

  @override
  String get compass_noNodePosition =>
      'Dieser Knoten hat keine Position geteilt, daher gibt es kein Ziel.';

  @override
  String get compass_usePhoneLocation => 'Handy-Standort verwenden';

  @override
  String get compass_sourcePhone => 'Deine Position kommt vom GPS des Handys.';

  @override
  String get compass_sourceRadio => 'Deine Position kommt vom Funkgerät.';

  @override
  String get nodeLook_menu => 'Foto oder Farbe';

  @override
  String nodeLook_title(String name) {
    return 'Aussehen von $name';
  }

  @override
  String get nodeLook_hint =>
      'Nur auf diesem Handy. Wird nie über das Mesh gesendet.';

  @override
  String get nodeLook_choosePhoto => 'Foto auswählen';

  @override
  String get nodeLook_removePhoto => 'Foto entfernen';

  @override
  String get nodeLook_clear => 'Standardaussehen verwenden';

  @override
  String nodeLook_colorN(int index) {
    return 'Farbe $index';
  }

  @override
  String get nodeLook_photoFailed =>
      'Dieses Foto ließ sich nicht verwenden. Versuch ein anderes.';

  @override
  String get bg_title => 'Hintergrund';

  @override
  String get bg_kindTheme => 'Themen-Glühen';

  @override
  String get bg_kindSolid => 'Farbe';

  @override
  String get bg_kindLinear => 'Verlauf';

  @override
  String get bg_kindMesh => 'Farbwolken';

  @override
  String get bg_kindPhoto => 'Foto';

  @override
  String get bg_color1 => 'Erste Farbe';

  @override
  String get bg_color2 => 'Zweite Farbe';

  @override
  String bg_colorN(int index) {
    return 'Farbe $index';
  }

  @override
  String get bg_dim => 'Abdunkeln';

  @override
  String get bg_blur => 'Unschärfe';

  @override
  String get bg_choosePhoto => 'Foto auswählen';

  @override
  String get bg_reset => 'Zurück zum Themen-Hintergrund';

  @override
  String get bg_hint =>
      'Karten liegen als Milchglas darüber. Erhöhe das Abdunkeln, wenn Text schwer lesbar ist.';

  @override
  String get bg_previewTitle => 'Vorschau';

  @override
  String get bg_previewBody => 'So sieht Text auf einer Glaskarte aus.';

  @override
  String get bg_photoNotBackedUp =>
      'Das Foto bleibt auf diesem Handy und ist nicht in Backups enthalten.';

  @override
  String get bg_photoFailed =>
      'Dieses Foto ließ sich nicht verwenden. Versuch ein anderes.';

  @override
  String get losBlockedSpotsTitle => 'Reservierte Plätze';

  @override
  String get losBlockedSpotsHint =>
      'Klicken Sie auf einen blockierten Bereich, um ihn auf der Karte hervorzuheben.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance • $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle => 'Ausgewählte Behinderung';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blockiert durch $obstruction in einer Höhe von $heightUnit, $distanceFromA von A und $distanceFromB von B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequenz';

  @override
  String get losFrequencyInfoTooltip => 'Details zur Berechnung anzeigen';

  @override
  String get losFrequencyDialogTitle => 'Berechnung des Funkhorizonts';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Ausgehend von k=$baselineK bei $baselineFreq MHz passt die Berechnung den k-Faktor für das aktuelle $frequencyMHz MHz-Band an, das die gekrümmte Funkhorizontobergrenze definiert.';
  }

  @override
  String get contacts_pathTrace => 'Pfadverfolgung';

  @override
  String get contacts_ping => 'Pingen';

  @override
  String get contacts_repeaterPathTrace => 'Pfadverfolgung zum Repeater';

  @override
  String get contacts_repeaterPing => 'Repeater pingen';

  @override
  String get contacts_roomPathTrace => 'Pfadverfolgung zum Raumserver';

  @override
  String get contacts_roomPing => 'Raumserver anpingen';

  @override
  String get contacts_chatTraceRoute => 'Pfadverfolgungsroute';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Route nach $name verfolgen';
  }

  @override
  String get contacts_clipboardEmpty => 'Die Zwischenablage ist leer.';

  @override
  String get contacts_pasteNotContact =>
      'Das ist kein MeshCore-Kontakt. Kopiere einen meshcore://-Kontaktlink oder ein Advert und versuche es erneut.';

  @override
  String get contacts_invalidAdvertFormat => 'Ungültige Kontaktdaten';

  @override
  String get contacts_contactImported => 'Kontakt wurde importiert.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt konnte nicht importiert werden';

  @override
  String get contacts_zeroHopAdvert => 'Zero-Hop-Ankündigung';

  @override
  String get contacts_floodAdvert => 'Flut-Ankündigung';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Ankündigung in die Zwischenablage kopieren';

  @override
  String get contacts_addContactFromClipboard =>
      'Kontakt aus Zwischenablage hinzufügen';

  @override
  String get contacts_ShareContact => 'Kontakt in die Zwischenablage kopieren';

  @override
  String get contacts_ShareContactZeroHop => 'Kontakt über Anzeige teilen';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Kontakt über Anzeige gesendet';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Kontakt konnte nicht gesendet werden.';

  @override
  String get contacts_contactAdvertCopied =>
      'Anzeige in die Zwischenablage kopiert.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopieren der Ankündigung in die Zwischenablage fehlgeschlagen.';

  @override
  String get notification_activityTitle => 'MeshCore Aktivität';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nachrichten',
      one: 'Nachricht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kanalnachrichten',
      one: 'Kanalnachricht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'neue Knoten',
      one: 'neuer Knoten',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Neuer $contactType entdeckt';
  }

  @override
  String get notification_receivedNewMessage => 'Neue Nachricht empfangen';

  @override
  String get settings_gpxExportRepeaters =>
      'Repeater und Raumserver als GPX exportieren';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exportiert Repeater und Raumserver mit einem Standort in eine GPX-Datei.';

  @override
  String get settings_gpxExportContacts => 'Kontakte als GPX exportieren';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exportiert Kontakte mit einem Ort in eine GPX-Datei.';

  @override
  String get settings_gpxExportAll => 'Alle Knoten als GPX exportieren';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exportiert alle Knoten mit einem Standort in eine GPX-Datei.';

  @override
  String get settings_gpxExportSuccess => 'GPX-Datei erfolgreich exportiert.';

  @override
  String get settings_gpxExportNoContacts => 'Keine Kontakte zum Exportieren.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Nicht auf Ihrem Gerät/Betriebssystem unterstützt';

  @override
  String get settings_gpxExportError =>
      'Beim Export ist ein Fehler aufgetreten.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater- und Raumserver-Standorte';

  @override
  String get settings_gpxExportChat => 'Kontaktstandorte';

  @override
  String get settings_gpxExportAllContacts => 'Alle Kontaktstandorte';

  @override
  String get settings_gpxExportShareText =>
      'GPX-Kartendaten aus NOTORYX Core exportiert';

  @override
  String get settings_gpxExportShareSubject =>
      'GPX-Kartendaten aus NOTORYX Core exportieren';

  @override
  String get snrIndicator_nearByRepeaters => 'In der Nähe befindliche Repeater';

  @override
  String get snrIndicator_lastSeen => 'Zuletzt gesehen';

  @override
  String get contactsSettings_title => 'Kontakteinstellungen';

  @override
  String get contactsSettings_autoAddTitle => 'Automatische Erkennung';

  @override
  String get contactsSettings_otherTitle =>
      'Weitere Einstellungen zu Kontakten';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Automatische Hinzufügung von Benutzern';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Benutzer hinzuzufügen';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Automatisch Repeater hinzufügen';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Repeater hinzuzufügen.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Automatisch Raumservers hinzufügen';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Ermöglichen Sie dem Begleiter, entdeckte Raumserver automatisch hinzuzufügen';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automatisch Sensoren hinzufügen';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Sensoren hinzuzufügen';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Überschreiben des Ältesten';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Wenn die Kontaktliste voll ist, wird der älteste nicht favorisierte Kontakt ersetzt.';

  @override
  String get discoveredContacts_Title => 'Entdeckte Kontakte';

  @override
  String get discoveredContacts_noMatching => 'Keine passenden Kontakte';

  @override
  String get discoveredContacts_searchHint => 'Entdeckte Kontakte suchen';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt hinzugefügt';

  @override
  String get discoveredContacts_addContact => 'Kontakt hinzufügen';

  @override
  String get discoveredContacts_copyContact =>
      'Kontakt in die Zwischenablage kopieren';

  @override
  String get discoveredContacts_deleteContact => 'Kontakt löschen';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Alle entdeckten Kontakte löschen';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Sind Sie sicher, dass Sie alle gefundenen Kontakte löschen möchten?';

  @override
  String get chat_sendCooldown =>
      'Bitte warten Sie einen Moment, bevor Sie erneut senden.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Zum ältesten, nicht gelesenen Eintrag springen';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Wenn Sie ein Chatfenster öffnen, in dem Nachrichten vorhanden sind, die noch nicht gelesen wurden, scrollen Sie zu der ersten unlesenen Nachricht, anstatt zur neuesten.';

  @override
  String get appSettings_languageHu => 'Ungarisch';

  @override
  String get appSettings_languageJa => 'Japanisch';

  @override
  String get appSettings_languageKo => 'Koreanisch';

  @override
  String get radioStats_tooltip => 'Daten zu Radio- und Mesh-Netzwerken';

  @override
  String get radioStats_screenTitle => 'Senderinformationen';

  @override
  String get radioStats_notConnected =>
      'Verbinden Sie ein Gerät, um Radiostatistiken anzuzeigen.';

  @override
  String get radioStats_firmwareTooOld =>
      'Für die Verwendung der Funkstatistiken ist die Firmware-Version 8 oder höher erforderlich.';

  @override
  String get radioStats_waiting => 'Warte auf Daten…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Rauschpegel: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Letzter RSSI-Wert: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Letzter SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Gesamt-TX-Zeit: $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Gesamt-RX-Zeit: $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Rauschpegel (dBm) basierend auf den letzten Messwerten.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Rauschpegel: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Abrufen von Radiostatus…';

  @override
  String get radioStats_settingsTile => 'Senderinformationen';

  @override
  String get radioStats_settingsSubtitle =>
      'Rauschpegel, RSSI, Signal-Rausch-Verhältnis (SNR) und Nutzzeit';

  @override
  String get translation_title => 'Übersetzung';

  @override
  String get imageMessages_enableTitle => 'Bildnachrichten aktivieren';

  @override
  String get imageMessages_enableSubtitle =>
      'Bilder über das Netzwerk senden. Einmaliges Herunterladen eines Bildmodells erforderlich.';

  @override
  String get imageMessages_modelSectionTitle => 'Bildmodell';

  @override
  String get imageMessages_downloadModel => 'Herunterladen';

  @override
  String get imageMessages_cancelDownload => 'Stornieren';

  @override
  String get imageMessages_removeModel => 'Modell entfernen';

  @override
  String get imageMessages_modelReady => 'Bereit';

  @override
  String get imageMessages_modelNotPublished =>
      'Noch nicht veröffentlicht – dieser Build kann es nicht herunterladen.';

  @override
  String get imageMessages_downloadFailed =>
      'Das Bildmodell konnte nicht heruntergeladen werden.';

  @override
  String get imageMessages_autoProcessTitle => 'Automatisch Bilder verarbeiten';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Rekonstruiere jedes Bild sofort nach dem Eintreffen. Verbraucht etwa 2 GB Arbeitsspeicher für jede zweite Wiederherstellung; deaktiviere die automatische Rekonstruktion mit einem Tippen.';

  @override
  String get translation_enableTitle => 'Aktivieren Sie die Übersetzung';

  @override
  String get translation_enableSubtitle =>
      'Nachrichten empfangen und übersetzen sowie die Möglichkeit bieten, Nachrichten vor dem Versenden zu übersetzen.';

  @override
  String get translation_composerTitle => 'Übersetzen Sie vor dem Versenden';

  @override
  String get translation_composerSubtitle =>
      'Steuert den Standardzustand des Icons für die Übersetzung des Komponisten.';

  @override
  String get translation_autoIncomingTitle =>
      'Nachrichten automatisch übersetzen';

  @override
  String get translation_autoIncomingSubtitle =>
      'Übersetzt Nachrichten für Benachrichtigungen sowie für Chats oder Kanäle automatisch.';

  @override
  String get translation_translateMessage => 'Nachricht übersetzen';

  @override
  String get translation_targetLanguage => 'Zielsprache';

  @override
  String get translation_useAppLanguage => 'Verwenden Sie die App-Sprache';

  @override
  String get translation_downloadedModelLabel => 'Heruntergeladenes Modell';

  @override
  String get translation_presetModelLabel =>
      'Vordefinierter Hugging Face-Modell';

  @override
  String get translation_manualUrlLabel => 'URL für das manuelle Modell';

  @override
  String get translation_downloadModel => 'Modell herunterladen';

  @override
  String get translation_downloading => 'Herunterladen...';

  @override
  String get translation_working => 'Arbeiten...';

  @override
  String get translation_stop => 'Stopp';

  @override
  String get translation_mergingChunks =>
      'Zusammenführen der heruntergeladenen Teile in die finale Datei...';

  @override
  String get translation_downloadedModels => 'Heruntergeladene Modelle';

  @override
  String get translation_deleteModel => 'Modell löschen';

  @override
  String get translation_modelDownloaded =>
      'Übersetzungsmotor heruntergeladen.';

  @override
  String get translation_downloadStopped => 'Herunterladen abgebrochen.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download fehlgeschlagen: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Geben Sie zunächst die URL eines Modells ein.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN anzeigen';

  @override
  String get scanner_linuxPairingHidePin => 'PIN ausblenden';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth-Paarungs-PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Geben Sie die PIN für $deviceName ein (leer lassen, falls keine).';
  }

  @override
  String get translation_messageTranslation => 'Nachricht übersetzen';

  @override
  String get translation_translateBeforeSending =>
      'Übersetzen Sie vor dem Versenden';

  @override
  String get translation_composerEnabledHint =>
      'Die Nachrichten werden vor dem Versenden übersetzt.';

  @override
  String get translation_composerDisabledHint =>
      'Nachrichten in der ursprünglichen, getippten Sprache senden.';

  @override
  String translation_translateTo(String language) {
    return 'Übersetzen Sie auf $language';
  }

  @override
  String get translation_translationOptions => 'Übersetzungsmöglichkeiten';

  @override
  String get translation_systemLanguage => 'Sprache des Systems';

  @override
  String get background_serviceTitle => 'MeshCore läuft';

  @override
  String get background_serviceText => 'BLE-Verbindung bleibt aktiv';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Übersetzungsmodell $name gelöscht';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Löschen fehlgeschlagen: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Kanal konnte nicht aktualisiert werden: $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Raumserver';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Unbekannt';

  @override
  String get map_zoomIn => 'Vergrößern';

  @override
  String get map_zoomOut => 'Verkleinern';

  @override
  String get map_centerMap => 'Karte zentrieren';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth benötigt einen Chromium-Browser.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS bestätigt';

  @override
  String get pathTrace_legendInferred => 'Abgeleitete Position';

  @override
  String get pathMap_viewSingle => 'Einzeln';

  @override
  String get pathMap_viewCombined => 'Kombiniert';

  @override
  String get pathMap_play => 'Abspielen';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Erneut abspielen';

  @override
  String get pathMap_stepBack => 'Vorheriger Sprung';

  @override
  String get pathMap_stepForward => 'Nächster Sprung';

  @override
  String get pathMap_animationOn => 'Paketanimation anzeigen';

  @override
  String get pathMap_animationOff => 'Paketanimation ausblenden';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current von $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Beobachtete Pfade: $count';
  }

  @override
  String get pathMap_primary => 'Primär';

  @override
  String pathMap_alternate(int index) {
    return 'Alternative $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sprünge',
      one: '1 Sprung',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Gemeinsamer Abschnitt';

  @override
  String get pathMap_legendEstimated => 'Geschätzter Abschnitt';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Verwendet von $count Pfaden';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Sprünge haben keinen Standort - der angezeigte Pfad ist unvollständig',
      one:
          '1 Sprung hat keinen Standort - der angezeigte Pfad ist unvollständig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Alle anzeigen';

  @override
  String get pathMap_hidePath => 'Pfad ausblenden';

  @override
  String get pathMap_showPath => 'Pfad anzeigen';

  @override
  String get pathMap_collapsePanel => 'Panel einklappen';

  @override
  String get pathMap_expandPanel => 'Panel ausklappen';

  @override
  String get pathMap_noLocation => 'Keine Standortdaten';

  @override
  String get pathMap_followPacket => 'Ansicht auf Paket fixieren';

  @override
  String get pathMap_unfollowPacket => 'Fixierung aufheben';

  @override
  String get imageSend_title => 'Bild senden';

  @override
  String get imageSend_cropNote =>
      'Für 512 × 512 skaliert · Seitenverhältnis nicht erhalten';

  @override
  String get imageSend_originalSize =>
      'Originaltext:\n\nThe quick brown fox jumps over the lazy dog.\n\nÜbersetzung:\n\nDer schnelle braune Fuchs springt über den faulen Hund.';

  @override
  String get imageSend_onAirSize => 'On air';

  @override
  String get imageSend_quality => 'Qualität';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Hoch';

  @override
  String get imageSend_packetsLabel => 'Pakete';

  @override
  String get imageSend_airtimeLabel => 'Sendezeit';

  @override
  String get imageSend_sizeLabel => 'Nutzlast';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min–$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => 'Radioeinstellungen unbekannt';

  @override
  String get imageSend_radioUnknownBody =>
      'Verbinden Sie das Gerät, damit die Sendezeit berechnet werden kann.';

  @override
  String get imageSend_longSendTitle => 'Lange Übertragung';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Dies hält den Kanal für etwa $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flutweiterleitung: Jeder Repeater im Bereich leitet jedes Paket weiter, wodurch der Kanal länger als dieser Zeitraum beschäftigt bleibt.';

  @override
  String get imageSend_parityTitle => 'Wiederherstellungspaket';

  @override
  String get imageSend_paritySubtitle =>
      'Ein zusätzliches Paket. Gruppen-Nachrichten werden nicht bestätigt, daher kann der Empfänger das Bild rekonstruieren, falls ein Paket verloren geht.';

  @override
  String get imageSend_send => 'Senden';

  @override
  String get imageSend_cancel => 'Stornieren';

  @override
  String get imageSend_encodeFailed =>
      'Dieses Bild konnte nicht kodiert werden.';

  @override
  String get imageSend_codecDownloading =>
      'Das Bildmodell wird noch heruntergeladen.';

  @override
  String get imageSend_codecUnavailable =>
      'Bildversand ist auf diesem Gerät nicht verfügbar.';

  @override
  String get imageSend_codecDisabled =>
      'Bildnachrichten sind in den Einstellungen deaktiviert.';

  @override
  String get imageSend_deviceUnsupported =>
      'Dieses Radio kann keine Bildpakete senden. Verbinden Sie ein Gerät mit der Companion-Firmware-Version 13 oder neuer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Bilder werden als Gruppendaten übertragen, daher können sie nur an einen Kanal gesendet werden – nicht per Direktnachricht.';

  @override
  String get imageSend_tooLarge =>
      'Dieses Bild wurde in mehr Pakete kodiert, als das Mesh-Format zulässt.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
    );
    return 'Bild gesendet als $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Das Bild konnte nicht gesendet werden: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Bildversand — Paket $sent von $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Kritisch: Diese Platzhalter $prefix beibehalten.';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received von $total Paketen';
  }

  @override
  String get receivedImage_queued => 'Warten auf die Entschlüsselung';

  @override
  String get receivedImage_tapToDecode => 'Tippen Sie, um zu entschlüsseln';

  @override
  String get receivedImage_decoding => 'Rekonstruktion… ca. 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Bild unvollständig — $received von $total Paketen eingetroffen';
  }

  @override
  String get receivedImage_corrupt =>
      'Das Bild konnte nicht rekonstruiert werden.';

  @override
  String get receivedImage_decoderMissing =>
      'Bild empfangen — Bilddekodierung fehlgeschlagen';

  @override
  String get receivedImage_evicted => 'Bild nicht mehr gespeichert';

  @override
  String get receivedImage_retry => 'Versuchen Sie es erneut';

  @override
  String get receivedImage_decodeAgain => 'Entschlüsseln Sie es erneut';

  @override
  String get receivedImage_openSettings => 'Einrichten';

  @override
  String get receivedImage_tapToProcess => 'Klicken Sie, um fortzufahren';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
    );
    return '$bytes Bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes Min $seconds Sek';
  }

  @override
  String get bastion_tagline => 'Kommunikation ohne Infrastruktur.';

  @override
  String get bastion_nodes => 'Knoten';

  @override
  String get bastion_repeaters => 'Repeater';

  @override
  String get bastion_active1h => 'Aktiv 1 Std.';

  @override
  String get bastion_mapCoverage => 'Karte + Abdeckung';

  @override
  String get bastion_routeIntelligence => 'Routenanalyse';

  @override
  String get bastion_repeaterTools => 'Repeater-Werkzeuge';

  @override
  String get bastion_fieldStats => 'Feldstatistik';

  @override
  String get bastion_fieldOps => 'Tour + Feldeinsatz';

  @override
  String get bastion_coverageCapture => 'Abdeckungserfassung';

  @override
  String get bastion_mapAttribution =>
      'Kartendaten © OpenStreetMap-Mitwirkende; Kacheln vom gewählten Anbieter';

  @override
  String bastion_observationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Beobachtungen',
      one: '1 Beobachtung',
    );
    return '$_temp0';
  }

  @override
  String bastion_uniqueNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eindeutige Knoten',
      one: '1 eindeutiger Knoten',
    );
    return '$_temp0';
  }

  @override
  String bastion_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hops',
      one: '1 Hop',
    );
    return '$_temp0';
  }

  @override
  String bastion_minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get sos_holdHint =>
      '2 Sekunden halten. Sendet deine Position wiederholt an deine Tourkontakte, bis jemand antwortet.';

  @override
  String sos_holdHintChannel(String channel) {
    return '2 Sekunden halten. Sendet deine Position wiederholt an deine Tourkontakte und $channel, bis jemand antwortet.';
  }

  @override
  String sos_notSent(String error) {
    return 'SOS nicht gesendet: $error';
  }

  @override
  String sos_acknowledged(String name) {
    return 'Bestätigt von $name. Wiederholungen gestoppt.';
  }

  @override
  String get sos_waitingForRadio => 'Warte darauf, dass das Funkgerät sendet…';

  @override
  String get sos_active => 'SOS AKTIV';

  @override
  String get sos_stop => 'STOPP';

  @override
  String get sos_imSafe => 'ICH BIN IN SICHERHEIT';

  @override
  String get sos_holdSemantics => 'SOS. Zum Senden gedrückt halten.';

  @override
  String get sos_readerSemantics =>
      'SOS. Doppeltippen, dann zum Senden bestätigen.';

  @override
  String get sos_confirmPrompt => 'SOS jetzt senden?';

  @override
  String get sos_confirmSend => 'SOS SENDEN';

  @override
  String get sos_keepHolding => 'WEITER HALTEN…';

  @override
  String get sos_holdForSos => 'FÜR SOS HALTEN';

  @override
  String get sos_blockStorage =>
      'Behebe zuerst den Speicherfehler des Feldprotokolls.';

  @override
  String get sos_blockNotConnected =>
      'Verbinde dein MeshCore-Funkgerät, um ein SOS zu senden.';

  @override
  String get sos_blockNoTarget =>
      'Wähle unter „Tour planen“ Tourkontakte oder einen SOS-Kanal.';

  @override
  String get checkIn_labelOk => 'Mir geht\'s gut';

  @override
  String get checkIn_labelAtCamp => 'Im Lager';

  @override
  String get checkIn_labelDelayed => 'Verspätet';

  @override
  String get checkIn_labelHeadingBack => 'Auf dem Rückweg';

  @override
  String get checkIn_blockLoading => 'Deine Tour wird geladen…';

  @override
  String get checkIn_blockStorage =>
      'Behebe vor dem Senden den Speicherfehler des Feldprotokolls.';

  @override
  String get checkIn_blockBusy => 'Ein Check-in wird gesendet. Bitte warten.';

  @override
  String get checkIn_blockNoContacts =>
      'Wähle unter „Tour planen“ Tourkontakte.';

  @override
  String get checkIn_blockRosterIncomplete =>
      'Einige Tourkontakte sind nicht verfügbar. Prüfe deine Liste.';

  @override
  String get checkIn_blockNotConnected =>
      'Verbinde dein MeshCore-Funkgerät, um einzuchecken.';

  @override
  String get checkIn_blockNotActive =>
      'Starte deine Tour, um Check-ins zu aktivieren.';

  @override
  String get checkIn_notSent => 'Nicht gesendet';

  @override
  String checkIn_deliveredToOne(String name) {
    return 'Zugestellt an $name';
  }

  @override
  String checkIn_deliveredToAll(int count) {
    return 'Zugestellt an alle $count Kontakte';
  }

  @override
  String checkIn_deliveredSome(String delivered, String total) {
    return 'Zugestellt an $delivered von $total';
  }

  @override
  String checkIn_notDeliveredTo(String names) {
    return 'Nicht zugestellt: $names';
  }

  @override
  String get checkIn_waitingForRest => 'Warte auf die übrigen';

  @override
  String get checkIn_aContact => 'einen Kontakt';

  @override
  String get checkIn_statusPending => 'Ausstehend';

  @override
  String get checkIn_statusSent => 'Gesendet';

  @override
  String get checkIn_statusDelivered => 'Zugestellt';

  @override
  String get checkIn_statusFailed => 'Fehlgeschlagen';

  @override
  String get checkIn_explainPending =>
      'Lokal in der Warteschlange. Das bestätigt weder Funkübertragung noch Empfang.';

  @override
  String get checkIn_explainSent =>
      'Das Funkgerät hat den Versand angenommen. Es wurde keine Zustellbestätigung erfasst.';

  @override
  String get checkIn_explainDelivered =>
      'Die App hat eine Zustellbestätigung erfasst. Das beweist nicht, dass die Person sie gelesen hat.';

  @override
  String get checkIn_explainFailed =>
      'Keine bestätigte Zustellung. Prüfe Funkverbindung, Erreichbarkeit des Empfängers und Wiederholungsverlauf.';

  @override
  String get checkIn_explainUnknown =>
      'Zustellstatus nicht verfügbar. Geh nicht davon aus, dass diese Nachricht angekommen ist.';

  @override
  String get tripBrief_heading => 'NOTORYX • MeshCore-Tourübersicht';

  @override
  String tripBrief_trip(String name) {
    return 'Tour: $name';
  }

  @override
  String tripBrief_status(String status) {
    return 'Status: $status';
  }

  @override
  String get tripBrief_active => 'Aktiv';

  @override
  String get tripBrief_stopped => 'Gestoppt';

  @override
  String tripBrief_contacts(String names) {
    return 'Kontakte: $names';
  }

  @override
  String get tripBrief_noneSelected => 'Keine ausgewählt';

  @override
  String get tripBrief_unavailableContact =>
      'Nicht verfügbarer Kontakt (Liste prüfen)';

  @override
  String tripBrief_overdueAfter(int minutes) {
    return 'Aktivität überfällig nach: $minutes Minuten (dieses Telefon warnt, wenn ein Kontakt still wird)';
  }

  @override
  String tripBrief_reminder(String value) {
    return 'Check-in-Erinnerung: $value';
  }

  @override
  String tripBrief_reminderEvery(int minutes) {
    return 'alle $minutes Minuten ohne Check-in';
  }

  @override
  String tripBrief_choices(String choices) {
    return 'Check-in-Optionen: $choices';
  }

  @override
  String tripBrief_position(String value) {
    return 'Funkposition in Check-ins: $value';
  }

  @override
  String get tripBrief_includedMayBeStale => 'Enthalten; evtl. veraltet';

  @override
  String tripBrief_battery(String value) {
    return 'Funkgerät-Akku in Check-ins: $value';
  }

  @override
  String get tripBrief_included => 'Enthalten';

  @override
  String get tripBrief_off => 'Aus';

  @override
  String get tripBrief_review =>
      'Prüfe Empfänger und Nachricht, bevor du ein Check-in sendest.';

  @override
  String get tripBrief_noProof =>
      'In der Warteschlange oder gesendet beweist keine Zustellung. Eine Bestätigung beweist nicht, dass sie gelesen wurde.';

  @override
  String get tripBrief_overdueMeaning =>
      'Überfällig bedeutet keine aktuelle Kontaktaktivität; es ist kein bestätigter Notfall.';

  @override
  String get tripBrief_automations =>
      'Feldautomatisierungen laufen nur, solange die App aktiv ist. Vereinbart einen separaten Plan für verpassten Kontakt.';

  @override
  String get tripBrief_sharesOnly =>
      'Diese Übersicht teilt nur Informationen; sie sendet keine Funknachricht und startet keine Tour.';

  @override
  String get fieldOps_title => 'NOTORYX-Core-Feldeinsatz';

  @override
  String get fieldOps_tabTrip => 'Tour';

  @override
  String get fieldOps_tabReady => 'Bereit';

  @override
  String get fieldOps_tabLog => 'Protokoll';

  @override
  String get fieldOps_tabAuto => 'Auto';

  @override
  String get fieldOps_tabCoverage => 'Abdeckung';

  @override
  String get fieldOps_tabConnection => 'Verbindung';

  @override
  String get fieldOps_diagnostics => 'Diagnose';

  @override
  String get fieldOps_storageLoadError =>
      'Felddaten konnten nicht geladen werden. Gespeicherte Daten wurden beibehalten; Automatisierungen bleiben aus.';

  @override
  String get fieldOps_storageSaveError =>
      'Felddaten konnten nicht gespeichert werden. Automatisierungen gestoppt; vorhandene gespeicherte Daten bleiben erhalten.';

  @override
  String get fieldOps_regionHint =>
      'Wähle unter „Offline-Karten“ ein Gebiet und Zoomstufen.';

  @override
  String fieldOps_regionLabel(String source, String minZoom, String maxZoom) {
    return '$source • Zoom $minZoom–$maxZoom';
  }

  @override
  String fieldOps_mapVerifyFailed(String error) {
    return 'Kartengebiet konnte nicht geprüft werden: $error';
  }

  @override
  String fieldOps_tripActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tour aktiv • $count Kontakte',
      one: 'Tour aktiv • 1 Kontakt',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_tripStopped =>
      'Tour gestoppt. Starte sie, wenn du bereit bist.';

  @override
  String fieldOps_reminderAt(String time) {
    return 'Check-in-Erinnerung um $time';
  }

  @override
  String fieldOps_quietTooLong(String names) {
    return 'Zu lange still: $names';
  }

  @override
  String get fieldOps_planTrip => 'Tour planen';

  @override
  String get fieldOps_endTrip => 'Tour beenden';

  @override
  String get fieldOps_startTrip => 'Tour starten';

  @override
  String get fieldOps_tripBrief => 'Tourübersicht';

  @override
  String get fieldOps_connectRadio => 'Funkgerät verbinden';

  @override
  String get fieldOps_previewedCheckIns => 'Check-ins mit Vorschau';

  @override
  String get fieldOps_previewedCheckInsHint =>
      'Wähle einen Status, prüfe die tatsächlichen Empfänger und die Nachricht und sende dann. In der Warteschlange heißt nicht zugestellt.';

  @override
  String get fieldOps_tripRoster => 'Tourliste';

  @override
  String get fieldOps_rosterEmpty =>
      'Wähle unter „Tour planen“ bis zu sechs bekannte Chat-Kontakte.';

  @override
  String get fieldOps_rosterCaveat =>
      '„Zuletzt gehört“ belegt vergangene Aktivität. Es belegt keine aktuelle Erreichbarkeit. Überfällig-Markierungen bedeuten keine aktuelle Kontaktaktivität, keinen bestätigten Notfall.';

  @override
  String get fieldOps_offlineMaps => 'Offline-Karten';

  @override
  String get fieldOps_checkingTiles => 'Gespeicherte Kacheln werden geprüft…';

  @override
  String fieldOps_cachedTiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gespeicherte Kacheln.',
      one: '1 gespeicherte Kachel.',
    );
    return '$_temp0 Das garantiert nicht, dass deine gesamte Route abgedeckt ist.';
  }

  @override
  String get fieldOps_downloadAreas => 'Offline-Gebiete herunterladen / prüfen';

  @override
  String fieldOps_lastCheckIn(String time) {
    return 'Letztes Check-in, $time';
  }

  @override
  String fieldOps_deliveryChip(String name, String status) {
    return '$name: $status';
  }

  @override
  String get fieldOps_contactFallback => 'Kontakt';

  @override
  String fieldOps_resendFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'An $count nicht Zugestellte erneut senden',
      one: 'An 1 nicht Zugestellten erneut senden',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_memberUnavailable =>
      'Ausgewählter Kontakt nicht verfügbar';

  @override
  String get fieldOps_memberUnavailableHint =>
      'Prüfe diese Tour vor dem Senden.';

  @override
  String fieldOps_lastActivity(int minutes) {
    return 'Letzte Aktivität vor $minutes Min.';
  }

  @override
  String fieldOps_lastActivityOverdue(int minutes) {
    return 'Letzte Aktivität vor $minutes Min. • überfällig';
  }

  @override
  String get fieldOps_noCheckInRecorded =>
      'Kein Check-in in diesem Protokoll erfasst.';

  @override
  String get fieldOps_tripMap => 'Tourkarte';

  @override
  String get fieldOps_tripMapEmpty =>
      'Noch keine ausgewählten Kontakte haben Koordinaten gesendet.';

  @override
  String get fieldOps_lastPositions => 'Zuletzt gesendete Positionen';

  @override
  String get fieldOps_positionsCaveat =>
      'Positionen können veraltet sein. Diese Karte verfolgt kein Telefon-GPS und beweist nicht, dass Mitglieder gerade hier sind.';

  @override
  String get fieldOps_briefPreviewTitle => 'Vorschau der Tourübersicht';

  @override
  String get fieldOps_briefPreviewHint =>
      'Enthält Tour- und Kontaktnamen. Vor dem Teilen prüfen. Koordinaten, Schlüssel und Nachrichtenverlauf sind nicht enthalten.';

  @override
  String get fieldOps_shareBrief => 'Übersicht teilen';

  @override
  String get fieldOps_briefSubject => 'NOTORYX-Core-Tourübersicht';

  @override
  String get fieldOps_tripName => 'Tourname';

  @override
  String get fieldOps_defaultTripName => 'Meine Tour';

  @override
  String get fieldOps_includePosition => 'Gesendete Funkposition einbeziehen';

  @override
  String get fieldOps_includePositionHint =>
      'Kann veraltet sein; Teilen ist standardmäßig aus.';

  @override
  String get fieldOps_includeBattery => 'Funkgerät-Akku einbeziehen';

  @override
  String get fieldOps_overdueLabel => 'Warnen, wenn ein Kontakt still ist seit';

  @override
  String get fieldOps_reminderLabel => 'Mich ans Einchecken erinnern';

  @override
  String get fieldOps_reminderHelper =>
      'Eine Telefonbenachrichtigung, auch wenn NOTORYX Core geschlossen ist.';

  @override
  String get fieldOps_reminderOff => 'Aus';

  @override
  String fieldOps_reminderAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count Minuten ohne Check-in',
      one: 'Nach 1 Minute ohne Check-in',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_sosChannelLabel => 'SOS geht auch an Kanal';

  @override
  String get fieldOps_sosChannelNone => 'Keiner';

  @override
  String get fieldOps_selectContacts =>
      'Wähle bis zu sechs bekannte Chat-Kontakte';

  @override
  String get fieldOps_sendCheckInTitle => 'Check-in senden?';

  @override
  String fieldOps_recipients(String names) {
    return 'An: $names';
  }

  @override
  String get fieldOps_sendCheckInHint =>
      'Dies nutzt normale Direktnachrichten. Die Zustellung wird im Feldprotokoll verfolgt.';

  @override
  String get fieldOps_send => 'Senden';

  @override
  String get sosRelay_title => 'SOS-Weiterleitung';

  @override
  String get sosRelay_enable =>
      'SOS weiterleiten, die kein Repeater übernommen hat';

  @override
  String get sosRelay_needsFirmware =>
      'Benötigt Funkgeräte-Firmware v1.16 oder neuer';

  @override
  String get sosRelay_noneYet => 'Noch kein SOS weitergeleitet';

  @override
  String sosRelay_relayedCount(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SOS-Pakete weitergeleitet, zuletzt um $time',
      one: '1 SOS-Paket weitergeleitet, zuletzt um $time',
    );
    return '$_temp0';
  }

  @override
  String get sosRelay_explainer =>
      'Wenn dein Funkgerät ein SOS direkt vom Absender hört und es innerhalb von etwa 15 Sekunden kein Repeater weitergibt, sendet NOTORYX es unverändert noch einmal, damit es einen Repeater erreicht, den du hörst, der Absender aber nicht. Nur SOS in deinen Kanälen werden weitergeleitet. Kostet etwas Akku und Sendezeit, daher standardmäßig aus.';

  @override
  String get fieldOps_beforeYouLeave => 'Bevor du aufbrichst';

  @override
  String get fieldOps_radioConnected => 'Funkgerät verbunden';

  @override
  String get fieldOps_connectHint => 'Über Bluetooth, USB oder TCP verbinden.';

  @override
  String get fieldOps_radioBattery => 'Funkgerät-Akku';

  @override
  String get fieldOps_batteryUnknown => 'Unbekannt; prüfe das Funkgerät.';

  @override
  String fieldOps_batteryDetail(String percent) {
    return '$percent % • für deine geplante Tour laden.';
  }

  @override
  String get fieldOps_tripContacts => 'Tourkontakte';

  @override
  String fieldOps_tripContactsDetail(String available, String selected) {
    return '$available/$selected verfügbar. Prüfe, ob sie kompatible Funkgeräte und Kanäle haben.';
  }

  @override
  String get fieldOps_offlineArea => 'Ausgewähltes Offline-Kartengebiet';

  @override
  String get fieldOps_checkingFiles => 'Lokale Dateien werden geprüft…';

  @override
  String fieldOps_regionStatus(
    String available,
    String expected,
    String missing,
  ) {
    return '$available/$expected Kacheldateien verfügbar; $missing fehlen. Dies ist eine Momentaufnahme; öffne das Gebiet vor dem Aufbruch offline.';
  }

  @override
  String get fieldOps_locationChoice => 'Standortfreigabe';

  @override
  String get fieldOps_locationOptedIn =>
      'Aktiviert: gesendete Funkkoordinaten können veraltet sein.';

  @override
  String get fieldOps_locationOff =>
      'Freigabe ist aus. Deine Check-ins enthalten keine Koordinaten.';

  @override
  String get fieldOps_automationAvailability =>
      'Verfügbarkeit der Automatisierung';

  @override
  String get fieldOps_automationAvailabilityDetail =>
      'Läuft nur, solange diese App aktiv ist. Ruhezustand, Schließen oder Verlust des Funkgeräts können geplante Aktionen verhindern.';

  @override
  String get fieldOps_readinessCaveat =>
      'Bereitschaftsprüfungen sind Empfehlungen; sie beweisen weder Funkreichweite noch garantieren sie die Zustellung.';

  @override
  String get fieldOps_radio => 'Funkgerät';

  @override
  String get fieldOps_refreshChecks => 'Prüfungen aktualisieren';

  @override
  String get fieldOps_searchLog => 'Feldprotokoll durchsuchen';

  @override
  String get fieldOps_kindAll => 'Alle';

  @override
  String get fieldOps_kindCheckIn => 'Check-in';

  @override
  String get fieldOps_kindReceived => 'Empfangen';

  @override
  String get fieldOps_kindNote => 'Notiz';

  @override
  String get fieldOps_kindDeadZone => 'Funkloch';

  @override
  String get fieldOps_kindRadio => 'Funk';

  @override
  String get fieldOps_kindAutomation => 'Automatisierung';

  @override
  String get fieldOps_kindMissed => 'Verpasst';

  @override
  String get fieldOps_kindSos => 'SOS';

  @override
  String get fieldOps_kindTrip => 'Tour';

  @override
  String get fieldOps_kindOverdue => 'Überfällig';

  @override
  String get fieldOps_addNote => 'Notiz hinzufügen';

  @override
  String get fieldOps_exportJson => 'JSON exportieren';

  @override
  String get fieldOps_deleteLog => 'Protokoll löschen';

  @override
  String get fieldOps_logSubject => 'NOTORYX-Core-Feldprotokoll';

  @override
  String get fieldOps_logCaveat =>
      'Lokal gespeichert, bis zu 1.000 Einträge. Exporte können Kontaktschlüssel, Nachrichten und Standorte enthalten; vor dem Teilen prüfen.';

  @override
  String get fieldOps_noEntries => 'Keine passenden Einträge.';

  @override
  String get fieldOps_tripUnspecified => 'Tour nicht angegeben';

  @override
  String fieldOps_entryStatus(String status, String explanation) {
    return '$status: $explanation';
  }

  @override
  String fieldOps_entryPosition(String latitude, String longitude) {
    return 'Erfasste gesendete Funkposition $latitude, $longitude (evtl. veraltet)';
  }

  @override
  String get fieldOps_noteTitle => 'Feldbeobachtung';

  @override
  String get fieldOps_noteLabel => 'Was hast du beobachtet?';

  @override
  String get fieldOps_deadZone => 'Gemeldetes Funkloch';

  @override
  String get fieldOps_deadZoneHint =>
      'Deine Beobachtung, keine geprüfte Abdeckungsvorhersage.';

  @override
  String get fieldOps_savePosition => 'Gesendete Funkposition speichern';

  @override
  String fieldOps_positionDetail(String latitude, String longitude) {
    return '$latitude, $longitude • evtl. veraltet; kein Telefon-GPS';
  }

  @override
  String get fieldOps_noPosition => 'Keine verwendbaren gesendeten Koordinaten';

  @override
  String get fieldOps_deleteLogTitle => 'Feldprotokoll löschen?';

  @override
  String get fieldOps_deleteLogBody =>
      'Dies entfernt alle gespeicherten Einträge auf diesem Telefon. Toureinstellungen bleiben erhalten.';

  @override
  String get fieldOps_localAutomations => 'Lokale Automatisierungen';

  @override
  String get fieldOps_enableForTrip => 'Für diese Tour aktivieren';

  @override
  String get fieldOps_automationsCaveat =>
      'Nach jedem App-Neustart aus. Regeln laufen nur, solange die App aktiv ist. Verpasste geplante Aktionen erscheinen im Feldprotokoll und werden nie gesammelt nachgeholt. Automatische Check-ins sind auf einen Durchgang pro 10 Minuten begrenzt.';

  @override
  String get fieldOps_openBotMode => 'NOTORYX-Bot-Modus öffnen';

  @override
  String get fieldOps_ruleEnabled => 'Regel aktiviert';

  @override
  String get fieldOps_dryRun => 'Probelauf';

  @override
  String get fieldOps_dryRunHint =>
      'Die Aktion erfassen, ohne zu senden oder zu benachrichtigen.';

  @override
  String get fieldOps_then => 'Dann';

  @override
  String get fieldOps_actionLog => 'Ins Feldprotokoll schreiben';

  @override
  String get fieldOps_actionNotify => 'Lokale Benachrichtigung anzeigen';

  @override
  String get fieldOps_actionCheckIn => '„I\'m OK“ an Tourkontakte senden';

  @override
  String get fieldOps_batteryThreshold => 'Akku bei oder unter';

  @override
  String fieldOps_nextDue(String time) {
    return 'Nächste Fälligkeit: $time';
  }

  @override
  String get fieldOps_nextDueNone => 'Nächste Fälligkeit: nicht geplant';

  @override
  String get fieldOps_previewInLog => 'Vorschau im Protokoll';

  @override
  String get fieldOps_allowNotifications => 'Benachrichtigungen erlauben';

  @override
  String get fieldOps_triggerReconnect =>
      'WENN das Funkgerät sich neu verbindet';

  @override
  String get fieldOps_triggerDisconnect =>
      'WENN das Funkgerät die Verbindung trennt';

  @override
  String get fieldOps_triggerLowBattery =>
      'WENN der Funkgerät-Akku den Schwellenwert unterschreitet';

  @override
  String get fieldOps_triggerNewNode => 'WENN ein neuer Knoten hinzukommt';

  @override
  String get fieldOps_triggerRepeater => 'WENN ein neuer Repeater hinzukommt';

  @override
  String get fieldOps_triggerScheduled =>
      'WENN ein geplantes Check-in fällig ist';

  @override
  String get fieldOps_explainConnection => 'Meine Verbindung erklären';

  @override
  String fieldOps_connectionState(String state, String transport) {
    return 'Status: $state • $transport';
  }

  @override
  String get fieldOps_connectedCaveat =>
      'Das Telefon hat eine Funkverbindung. Das allein belegt keine Route zu deinen Empfängern.';

  @override
  String get fieldOps_disconnectedHint =>
      'Keine aktive Funkverbindung. Prüfe Bluetooth-Berechtigungen, Stromversorgung und Reichweite des Funkgeräts; USB/TCP gibt es unter „Funkgerät verbinden“.';

  @override
  String fieldOps_awaitingConfirmation(int count) {
    return 'Tour-Check-ins, die auf Bestätigung warten: $count';
  }

  @override
  String get fieldOps_staleCaveat =>
      'Zuletzt-gesehen-Zeiten und gesendete Positionen von Knoten können veraltet sein. Die Routenanalyse zeigt aus beobachteten Versuchen gelernte Routen; sie erfindet keine Pfade.';

  @override
  String get fieldOps_routeIntelligence => 'Routenanalyse';

  @override
  String get fieldOps_coverageIntelligence => 'Abdeckungsanalyse';

  @override
  String get fieldOps_coverageIntelligenceHint =>
      'Vergleiche erfasste Beobachtungen zweier Feldsitzungen. Punkte markieren gesendete Funkpositionen des Aufzeichnenden, an denen Knoten gehört wurden. Sie bedeuten keine durchgehende Abdeckung. RSSI/SNR-Momentaufnahmen sind keine Messungen pro Knoten.';

  @override
  String get fieldOps_captureSession => 'Sitzung erfassen';

  @override
  String get fieldOps_refreshHistory => 'Verlauf aktualisieren';

  @override
  String get fieldOps_noCoverageSessions =>
      'Noch keine gespeicherten Abdeckungssitzungen.';

  @override
  String get fieldOps_sessionA => 'Sitzung A • Türkis';

  @override
  String get fieldOps_sessionB => 'Sitzung B • Bernstein';

  @override
  String fieldOps_uniqueCompare(String a, String b) {
    return 'A: $a eindeutige Knoten • B: $b eindeutige Knoten';
  }

  @override
  String fieldOps_overlap(String shared, String onlyA, String onlyB) {
    return 'Gemeinsam: $shared • Nur A: $onlyA • Nur B: $onlyB';
  }

  @override
  String get fieldOps_compareCaveat =>
      'Einen Knoten in einer Sitzung nicht zu hören, belegt kein Funkloch. Bedingungen und Beobachtungsdauer unterscheiden sich.';

  @override
  String get fieldOps_heardTooltip =>
      'Beobachtung eines gehörten Knotens; kein Beweis für eine erfolgreiche Verbindung';

  @override
  String get fieldOps_noteTooltip =>
      'Lokale Notiz an gesendeten Funkkoordinaten; evtl. veraltet.';

  @override
  String get bastionHome_aboutTooltip => 'Über NOTORYX Core';

  @override
  String get bastionHome_getStarted => 'Loslegen';

  @override
  String get bastionHome_getStartedHint =>
      'Verbinde dein Funkgerät und prüfe deine erste Nachricht';

  @override
  String get bastionHome_planYourTrip => 'Plane deine Tour';

  @override
  String get bastionHome_tripActive => 'Tour aktiv';

  @override
  String get bastionHome_tripStopped => 'Tour gestoppt';

  @override
  String bastionHome_tripSummary(String state, String contacts, String unread) {
    return '$state • $contacts Kontakte • $unread ungelesene Nachrichten';
  }

  @override
  String get bastionHome_checkInOk => 'Einchecken: mir geht\'s gut';

  @override
  String get bastionHome_checkInHint =>
      'Prüfe Kontakte und Nachricht vor dem Senden. Verfolge Bestätigungen im Feldprotokoll.';

  @override
  String bastionHome_lastCheckIn(String summary) {
    return 'Letztes Check-in: $summary';
  }

  @override
  String get bastionHome_connectRadio => 'Funkgerät verbinden';

  @override
  String get bastionHome_connectRadioHint =>
      'MeshCore-Verbindungen über Bluetooth, USB und TCP';

  @override
  String get bastionHome_liveDiagnostics => 'Live-Diagnose';

  @override
  String get bastionHome_liveDiagnosticsHint =>
      'Funkzustand, Signal, Gerät und Frame-Werkzeuge';

  @override
  String get bastionHome_meshDiscovery => 'Mesh-Erkundung';

  @override
  String get bastionHome_meshDiscoveryHint =>
      'Finde Knoten und untersuche das Mesh um dich herum';

  @override
  String get bastionHome_fieldOpsHint =>
      'Tourübersicht, Bereitschaft, Feldprotokoll, Automatisierungen und Abdeckungsvergleich';

  @override
  String get bastionHome_fieldTools => 'NOTORYX-Feldwerkzeuge';

  @override
  String get bastionHome_statusActive => 'AKTIV';

  @override
  String get bastionHome_consoleOnline => 'Feldkonsole online';

  @override
  String get bastionHome_consoleReady => 'Feldkonsole bereit';

  @override
  String get bastionHome_consoleHint =>
      'Verbinde ein Funkgerät, um das Live-Dashboard zu aktivieren.';

  @override
  String bastionHome_battery(String value) {
    return 'Akku $value';
  }

  @override
  String get bastionTools_title => 'Feldwerkzeuge';

  @override
  String get bastionTools_backup => 'Verschlüsselte Sicherung';

  @override
  String get bastionTools_backupHint =>
      'Einstellungen, Kontakte und Schlüssel speichern, optional mit Chatverlauf';

  @override
  String get bastionTools_fieldOpsHint =>
      'Check-ins, Bereitschaft, Feldprotokoll, Automatisierungen und Vergleiche';

  @override
  String get bastionTools_pathAnalysis => 'Pfadanalyse';

  @override
  String get bastionTools_pathHint => 'Routen, Erkundung und Pfadanalyse';

  @override
  String get bastionTools_repeaterHint =>
      'Status, Anmeldung, Telemetrie, Nachbarn und Verwaltung';

  @override
  String get bastionTools_statsHint => 'Live-Mesh-Zahlen und Kontaktaktivität';

  @override
  String get bastionTools_diagnostics => 'Diagnose';

  @override
  String get bastionTools_diagnosticsHint =>
      'Funkzustand, Geräteinformationen, Roh-Frames und Export';

  @override
  String get bastionTools_about => 'Info + Danksagungen';

  @override
  String get bastionTools_aboutHint =>
      'NOTORYX-Core-Version, Unabhängigkeitserklärung und Open-Source-Lizenzen';

  @override
  String get bastionAbout_title => 'Info + Danksagungen';

  @override
  String get bastionAbout_intro =>
      'Eine unabhängige Community-Begleit-App für MeshCore-Netze. NOTORYX Core ist keine offizielle MeshCore-App, und die Aufnahme von Community-Ressourcen bedeutet keine Partnerschaft oder Billigung.';

  @override
  String get bastionAbout_version => 'Version';

  @override
  String get bastionAbout_openSource => 'Open-Source-Grundlage';

  @override
  String get bastionAbout_openSourceBody =>
      'NOTORYX Core basiert auf Open-Source-Code von MeshCore Open unter der MIT-Lizenz und verändert ihn. Die Arbeit am Abdeckungsablauf würdigt außerdem, wo zutreffend, die MIT-lizenzierte MeshMapper Flutter App.';

  @override
  String get bastionAbout_community => 'Community zuerst';

  @override
  String get bastionAbout_communityBody =>
      'Ressourcen Dritter bleiben Eigentum ihrer jeweiligen Urheber. Es wird weder Eigentum noch Partnerschaft impliziert.';

  @override
  String get bastionAbout_legalese =>
      'NOTORYX Core • Unabhängiger MeshCore-Begleiter';

  @override
  String get bastionAbout_licenses => 'Open-Source-Lizenzen';

  @override
  String get whatsNew_title => 'Neuigkeiten';

  @override
  String get whatsNew_new => 'Neu';

  @override
  String get whatsNew_fixed => 'Behoben';

  @override
  String get whatsNew_installed => 'Installiert';

  @override
  String get whatsNew_englishOnly => 'Die Versionshinweise sind auf Englisch.';

  @override
  String get whatsNew_unavailable =>
      'Die Versionshinweise konnten nicht geladen werden.';

  @override
  String get bastionSetup_title => 'Erste Schritte mit NOTORYX Core';

  @override
  String get bastionSetup_intro =>
      'Verbinden, einen Kontakt wählen, dann eine Nachricht prüfen. Du kannst jederzeit vom Dashboard zu dieser Anleitung zurückkehren.';

  @override
  String get bastionSetup_step1 => '1. Verbinde dein MeshCore-Funkgerät';

  @override
  String bastionSetup_connectedTo(String device, String transport) {
    return 'Verbunden mit $device über $transport.';
  }

  @override
  String get bastionSetup_noRadio => 'Noch kein Funkgerät verbunden.';

  @override
  String get bastionSetup_step1Power =>
      'Schalte ein MeshCore-Begleitfunkgerät ein. Öffne „Funkgerät verbinden“ und wähle Bluetooth, USB oder TCP. Erlaube die für deine Verbindung angeforderten Berechtigungen.';

  @override
  String get bastionSetup_step1Bluetooth =>
      'Wenn die Bluetooth-Suche leer ist, prüfe, ob Bluetooth aktiviert ist und NOTORYX Core in den Android-App-Einstellungen die Berechtigung „Geräte in der Nähe“ hat. Folge allen weiteren Berechtigungsanfragen des Scanners.';

  @override
  String get bastionSetup_connectionDiagnostics => 'Verbindungsdiagnose';

  @override
  String get bastionSetup_step2 => '2. Wähle einen Chat-Kontakt';

  @override
  String get bastionSetup_step2Body =>
      'Bitte einen Partner in der Nähe mit kompatiblen MeshCore-Funkeinstellungen, seinen Knoten anzukündigen. Wähle unten einen bekannten Chat-Kontakt; Repeater werden separat verwaltet.';

  @override
  String get bastionSetup_noContacts =>
      'Keine Chat-Kontakte verfügbar. Verbinde dein Funkgerät und öffne die Mesh-Erkundung.';

  @override
  String get bastionSetup_testRecipient => 'Testempfänger';

  @override
  String get bastionSetup_meshDiscovery => 'Mesh-Erkundung';

  @override
  String get bastionSetup_step3 => '3. Sende und prüfe eine Nachricht';

  @override
  String get bastionSetup_step3Body =>
      'Öffne den Chat, schreibe eine kurze Testnachricht, prüfe den Empfänger und tippe auf Senden. Kehre hierher zurück, um die neueste seit dem Öffnen dieser Anleitung erfasste ausgehende Nachricht zu sehen.';

  @override
  String get bastionSetup_openTestChat => 'Test-Chat öffnen';

  @override
  String get bastionSetup_connectFirst =>
      'Verbinde dein Funkgerät, um den Test-Chat zu öffnen.';

  @override
  String get bastionSetup_chooseRecipient => 'Wähle zuerst einen Empfänger.';

  @override
  String get bastionSetup_noTestMessage =>
      'In dieser Anleitungssitzung wurde keine ausgehende Testnachricht erfasst.';

  @override
  String bastionSetup_latestMessage(String status, String time) {
    return 'Neueste Nachricht: $status • $time';
  }

  @override
  String get bastionSetup_confirmReceipt =>
      'Bitte deinen Partner, den Empfang zu bestätigen oder zu antworten. Eine erfasste Bestätigung beweist nicht, dass sie gelesen wurde. Prüfe Verbindung und Empfänger, wenn eine Nachricht fehlschlägt.';

  @override
  String get bastionSetup_step4 => '4. Bereite dich auf den Einsatz vor';

  @override
  String get bastionSetup_step4Body =>
      'Plane deine Tourkontakte und prüfe heruntergeladene Kartengebiete. Bot-Modus und Feldautomatisierungen sind anfangs aus; Feldautomatisierungen laufen nur, solange die App aktiv ist.';

  @override
  String get bastionSetup_tripTools => 'Tour- und Bereitschaftswerkzeuge';

  @override
  String get bastionDiag_title => 'Diagnose';

  @override
  String get bastionDiag_export => 'Diagnose exportieren';

  @override
  String get diagTimeline_title => 'Verbindungsverlauf';

  @override
  String get diagTimeline_empty =>
      'Seit dem App-Start keine Verbindungsänderungen.';

  @override
  String get diagTimeline_causeUser => 'von dir angefordert';

  @override
  String get diagTimeline_causeLinkLost => 'Verbindung abgebrochen';

  @override
  String get diagTimeline_causeReconnect => 'automatischer Neuversuch';

  @override
  String get diagTimeline_causeAutoConnect => 'automatisch verbunden';

  @override
  String get diagTimeline_causeApp => 'von der App geschlossen';

  @override
  String get bastionDiag_channels => 'Kanäle';

  @override
  String get bastionDiag_radio => 'Funk';

  @override
  String get bastionDiag_frequency => 'Frequenz';

  @override
  String get bastionDiag_bandwidth => 'Bandbreite';

  @override
  String get bastionDiag_spreadingFactor => 'Spreizfaktor';

  @override
  String get bastionDiag_codingRate => 'Coderate';

  @override
  String get bastionDiag_txPower => 'Sendeleistung';

  @override
  String get bastionDiag_noiseFloor => 'Grundrauschen';

  @override
  String get bastionDiag_device => 'Gerät';

  @override
  String get bastionDiag_name => 'Name';

  @override
  String get bastionDiag_manufacturer => 'Hersteller';

  @override
  String get bastionDiag_firmware => 'Firmware';

  @override
  String get bastionDiag_battery => 'Akku';

  @override
  String get bastionDiag_transport => 'Verbindungsart';

  @override
  String get bastionDiag_deepTools => 'Tiefere Werkzeuge';

  @override
  String get bastionDiag_liveStats => 'Live-Funkstatistik';

  @override
  String get bastionDiag_liveStatsHint => 'Rauschen, RSSI, SNR und Sendezeit';

  @override
  String get bastionDiag_frameDebug => 'Frame- / BLE-Debug';

  @override
  String get bastionDiag_frameDebugHint =>
      'Dekodierte und rohe empfangene Frames untersuchen';

  @override
  String get bastionDiag_appLog => 'App-Debug-Protokoll';

  @override
  String get bastionDiag_appLogHint => 'Diagnoseereignisse der App ansehen';

  @override
  String get rxSignalStats_title => 'Signalwerte seit dem Start';

  @override
  String get rxSignalStats_subtitle => 'RSSI und SNR aller empfangenen Pakete';

  @override
  String rxSignalStats_packets(int count) {
    return '$count Pakete';
  }

  @override
  String get rxSignalStats_empty => 'Noch keine Pakete empfangen';

  @override
  String get rxSignalStats_emptyHint =>
      'Lass die App geöffnet und das Funkgerät an, um Werte zu sammeln.';

  @override
  String get bastionDiag_online => 'Funkgerät online';

  @override
  String get bastionDiag_offline => 'Funkgerät offline';

  @override
  String get bastionDiag_offlineHint =>
      'Verbinde einen MeshCore-Begleiter, um die Live-Diagnose zu füllen.';

  @override
  String get coverage_title => 'Abdeckungserfassung';

  @override
  String get coverage_leaveBlocked =>
      'Beende und speichere die Sitzung, bevor du gehst.';

  @override
  String get coverage_savedSessions => 'Gespeicherte Sitzungen';

  @override
  String get coverage_caveat =>
      'RSSI/SNR sind Funk-Momentaufnahmen und können zu einem anderen Paket gehören. Positionen sind gesendete Funkkoordinaten, kein Telefon-GPS und kein Abdeckungsbeweis. Cyan: Aufzeichnender; Bernstein: gesendeter Knoten. Es wird nicht interpoliert.';

  @override
  String get coverage_captureActive => 'Erfassung aktiv';

  @override
  String get coverage_fieldSession => 'Feld-Abdeckungssitzung';

  @override
  String get coverage_connectedBody =>
      'NOTORYX Core erfasst in dieser Sitzung neu gehörte Knoten, einschließlich Routendaten, Knoten-/Standort-Metadaten und der nächstgelegenen verfügbaren RSSI/SNR-Momentaufnahme des Funkgeräts.';

  @override
  String get coverage_disconnectedBody =>
      'Verbinde vor dem Start ein Funkgerät. Die Abdeckungserfassung zeichnet Live-Mesh-Beobachtungen des verbundenen Begleitfunkgeräts auf.';

  @override
  String get coverage_observations => 'Beobachtungen';

  @override
  String get coverage_uniqueNodes => 'Eindeutige Knoten';

  @override
  String get coverage_elapsed => 'Verstrichen';

  @override
  String get coverage_radioConnected => 'Funkgerät verbunden';

  @override
  String get coverage_noRadio => 'Kein Funkgerät';

  @override
  String get coverage_gpsReady => 'Funk-GPS bereit';

  @override
  String get coverage_noGps => 'Kein Funk-GPS';

  @override
  String get coverage_stopSave => 'Beenden + Sitzung speichern';

  @override
  String get coverage_start => 'Abdeckungssitzung starten';

  @override
  String get coverage_exportJson => 'JSON exportieren';

  @override
  String get coverage_exportCsv => 'CSV exportieren';

  @override
  String get coverage_liveObservations => 'Live-Beobachtungen';

  @override
  String get coverage_waiting => 'Warte auf Mesh-Aktivität';

  @override
  String get coverage_waitingBody =>
      'Starte eine Sitzung, und neu gehörte aktive Knoten erscheinen hier. RSSI/SNR-Werte sind Funk-Momentaufnahmen und lassen sich nicht immer eindeutig einem bestimmten Paket zuordnen.';

  @override
  String get coverage_signalNa => 'Signal k. A.';

  @override
  String get coverage_snrNa => 'SNR k. A.';

  @override
  String get coverage_gpsUnavailable => 'Funk-GPS nicht verfügbar';

  @override
  String coverage_pathLine(String path, String location) {
    return 'Pfad: $path  •  $location';
  }

  @override
  String get coverage_pathFlood => 'Flood';

  @override
  String get coverage_pathDirect => 'direkt';

  @override
  String get coverage_shareSubject => 'NOTORYX-Core-Abdeckungssitzung';

  @override
  String get coverage_shareText =>
      'NOTORYX-Core-Export der Abdeckungserfassung';

  @override
  String get coverage_historyTitle => 'Gespeicherte Abdeckungssitzungen';

  @override
  String coverage_loadFailed(String error) {
    return 'Sitzungen konnten nicht geladen werden: $error';
  }

  @override
  String get coverage_deleteTitle => 'Gespeicherte Sitzung löschen?';

  @override
  String coverage_deleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Beobachtungen werden von diesem Gerät entfernt.',
      one: '1 Beobachtung wird von diesem Gerät entfernt.',
    );
    return '$_temp0';
  }

  @override
  String coverage_deleteFailed(String error) {
    return 'Sitzung konnte nicht gelöscht werden: $error';
  }

  @override
  String get coverage_retention =>
      'Die neuesten 20 abgeschlossenen Sitzungen werden behalten. Teile Sitzungen, die du behalten willst. Unterbrochene Erfassungen können unten wieder geöffnet werden.';

  @override
  String get coverage_noSessions =>
      'Noch keine gespeicherten Sitzungen. Beende eine Erfassung, um sie zu speichern.';

  @override
  String get coverage_interrupted => 'Unterbrochene Erfassung';

  @override
  String get coverage_saved => 'Gespeichert';

  @override
  String get coverage_deleteTooltip => 'Sitzung löschen';

  @override
  String coverage_exportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get coverage_sessionTitle => 'Abdeckungssitzung';

  @override
  String get coverage_shareJson => 'JSON teilen';

  @override
  String get coverage_shareCsv => 'CSV teilen';

  @override
  String coverage_snapshotDetail(String rssi, String snr, String age) {
    return '$rssi dBm • SNR $snr dB • Alter der Momentaufnahme $age ms';
  }

  @override
  String get coverage_unknown => 'unbekannt';

  @override
  String coverage_pathValue(String path) {
    return 'Pfad $path';
  }

  @override
  String get coverage_recorder => 'Aufzeichnender';

  @override
  String get coverage_noCoordinates =>
      'Keine verwendbaren Koordinaten in dieser Sitzung. Die Beobachtungen bleiben unten verfügbar.';

  @override
  String get coverage_osmAttribution =>
      '© OpenStreetMap-Mitwirkende • Online-Basiskarte';

  @override
  String get fieldStats_title => 'Feldanalyse';

  @override
  String get fieldStats_chatNodes => 'Chat-Knoten';

  @override
  String get fieldStats_rooms => 'Räume';

  @override
  String get fieldStats_sensors => 'Sensoren';

  @override
  String get fieldStats_direct => 'Direkt';

  @override
  String get mapHub_captureHint =>
      'Eine Feld-Abdeckungssitzung starten und beenden';

  @override
  String get mapHub_badgeNew => 'NEU';

  @override
  String get mapHub_liveMap => 'Live-Mesh-Karte';

  @override
  String get mapHub_liveMapHint =>
      'Knoten, Repeater, Positionen, Routen und Kartenwerkzeuge';

  @override
  String get mapHub_badgeLive => 'LIVE';

  @override
  String get mapHub_offlinePacks => 'Offline-Kartenpakete';

  @override
  String get mapHub_offlinePacksHint =>
      'Kartenkacheln für Touren und Gebiete ohne Netz zwischenspeichern';

  @override
  String get mapHub_badgeOffline => 'OFFLINE';

  @override
  String get mapHub_regions => 'Regionsprofile';

  @override
  String get mapHub_regionsHint =>
      'Regionale Mesh-Definitionen verwalten und abrufen';

  @override
  String get replay_title => 'Tag abspielen';

  @override
  String get replay_entryHint =>
      'Zeigt, wo das Team an einem Tag unterwegs war';

  @override
  String get replay_badge => 'Verlauf';

  @override
  String get replay_day => 'Tag';

  @override
  String get replay_team => 'Team';

  @override
  String get replay_everyone => 'Alle';

  @override
  String get replay_emptyTeam =>
      'An diesem Tag keine Teampositionen. Teammitglieder erscheinen, wenn sie verfolgte Positionen in einem Kanal teilen. Probiere Alle für Knoten-Adverts.';

  @override
  String get replay_emptyEveryone =>
      'An diesem Tag keine Positionen aufgezeichnet. Dieses Telefon zeichnet ab jetzt die von Knoten gesendeten Positionen auf, solange die App offen ist.';

  @override
  String replay_mapSummary(String time, int count) {
    return 'Karte um $time: $count angezeigt';
  }

  @override
  String get replay_play => 'Abspielen';

  @override
  String get replay_pause => 'Pause';

  @override
  String get replay_speed => 'Geschwindigkeit';

  @override
  String replay_speedValue(int minutes) {
    return '$minutes Min. pro Sekunde';
  }

  @override
  String replay_showNode(String name) {
    return '$name ein- oder ausblenden';
  }

  @override
  String get replay_notYet => 'Zu dieser Zeit noch nicht gesehen';

  @override
  String replay_lastSeen(String time, String lat, String lon) {
    return 'Zuletzt gesehen $time bei $lat, $lon';
  }

  @override
  String get replay_explainer =>
      'Teampositionen stammen aus verfolgten Positionen, die Teammitglieder in Kanälen teilen. Alle ergänzt die von Knoten gesendeten Positionen, die dieses Telefon bei offener App aufzeichnet und 30 Tage behält. Es wird nichts gesendet.';

  @override
  String get mapHub_badgeRegions => 'REGIONEN';

  @override
  String get routes_title => 'Routenanalyse';

  @override
  String get routes_headline =>
      'Sieh, wie sich der Verkehr durch das Mesh bewegt.';

  @override
  String get routes_body =>
      'NOTORYX Core ordnet gespeicherte Routen anhand des Pfadverlaufs, der bereits aus echten Nachrichtenversuchen und Erkundungen gelernt wurde.';

  @override
  String get routes_routes => 'Routen';

  @override
  String get routes_success => 'Erfolg';

  @override
  String get routes_failed => 'Fehlgeschlagen';

  @override
  String get routes_routeMap => 'Routenkarte';

  @override
  String get routes_routeMapHint => 'Knoten und Pfade untersuchen';

  @override
  String get routes_discover => 'Erkunden';

  @override
  String get routes_discoverHint => 'Neue Routen finden';

  @override
  String get routes_learned => 'Gelernte Routen';

  @override
  String get routes_none => 'Noch kein Routenverlauf';

  @override
  String get routes_noneBody =>
      'Nutze das Mesh normal oder starte eine Erkundung. NOTORYX Core zeigt hier gelernte Routen an, sobald Pfadverlauf verfügbar ist.';

  @override
  String get routes_direct => 'DIREKT';

  @override
  String routes_routeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Routen',
      one: '1 Route',
    );
    return '$_temp0';
  }

  @override
  String routes_best(String path) {
    return 'BESTE  $path';
  }

  @override
  String routes_bestDetail(
    String hops,
    String weight,
    String success,
    String fail,
  ) {
    return '$hops  •  Gewicht $weight  •  $success Erfolg / $fail Fehlschlag';
  }

  @override
  String routes_fastest(String ms) {
    return 'Schnellste bekannte: $ms ms';
  }

  @override
  String routes_flood(String success, String fail) {
    return 'Flood: $success Erfolg / $fail Fehlschlag';
  }

  @override
  String get repeaterTools_unnamed => 'Unbenannter Repeater';

  @override
  String get repeaterTools_empty =>
      'Noch keine Repeater gefunden. Verbinde ein Funkgerät und erkunde zuerst das Mesh.';

  @override
  String get rptTest_title => 'Test naher Repeater';

  @override
  String get rptTest_subtitle => 'Ein Tipp: welche Repeater dich direkt hören';

  @override
  String get rptTest_start => 'Jetzt testen';

  @override
  String get rptTest_listening => 'Warte auf Antworten…';

  @override
  String rptTest_wait(int seconds) {
    return 'Nächster Test in $seconds s';
  }

  @override
  String rptTest_found(int count) {
    return 'Antwortende Repeater: $count';
  }

  @override
  String get rptTest_none =>
      'Kein Repeater in direkter Reichweite hat geantwortet. Versuche es von höher gelegener Stelle oder in einer Minute erneut. Repeater mit älterer Firmware antworten auf diesen Test nicht.';

  @override
  String get rptTest_strong => 'Stark';

  @override
  String get rptTest_usable => 'Brauchbar';

  @override
  String get rptTest_weak => 'Schwach';

  @override
  String rptTest_unknown(String prefix) {
    return 'Repeater $prefix';
  }

  @override
  String rptTest_line(String there, String here, String rssi) {
    return 'Hörte dich mit $there dB · du hörtest ihn mit $here dB, $rssi dBm';
  }

  @override
  String rptTest_rowLabel(
    String name,
    String quality,
    String there,
    String here,
    String rssi,
  ) {
    return '$name, $quality. Er hörte dich mit $there Dezibel. Du hörtest ihn mit $here Dezibel, $rssi dBm.';
  }

  @override
  String get rptTest_notConnected =>
      'Verbinde dein Funkgerät, um den Test zu starten.';

  @override
  String get rptTest_explainer =>
      'Sendet eine Discover-Anfrage ohne Hops, daher antworten nur Repeater, die dein Funkgerät direkt hören. Die erste Zahl zeigt, wie gut der Repeater dich hörte, die zweite, wie gut du ihn hörtest. Zwischen Tests liegen 30 Sekunden, weil Repeater nur begrenzt oft antworten.';

  @override
  String get notification_fieldAlertTitle => 'NOTORYX-Feldwarnung';

  @override
  String get notification_checkInReminderTitle =>
      'NOTORYX-Core-Check-in-Erinnerung';

  @override
  String notification_checkInReminderBody(int minutes, String trip) {
    return 'Seit $minutes Minuten kein Check-in auf $trip. Öffne NOTORYX Core, um einzuchecken.';
  }

  @override
  String notification_overdueBody(String name, int minutes) {
    return '$name seit $minutes Minuten nicht gehört. Dies ist kein bestätigter Notfall.';
  }

  @override
  String get notification_aTripContact => 'Ein Tourkontakt';

  @override
  String notification_checkInNotDelivered(String name) {
    return 'Check-in an $name nicht zugestellt. Du kannst es unter „Tour“ erneut senden.';
  }

  @override
  String notification_sosAcknowledged(String name) {
    return 'SOS bestätigt von $name';
  }

  @override
  String get settings_batterySaver => 'Energiesparmodus';

  @override
  String get settings_batterySaverOn =>
      'An: Funkgerät-Akku alle 10 Min., GPS alle 5 Min., Statistik höchstens einmal pro Minute, Tourprüfung alle 1–2 Min. Nachrichten, Warnungen und SOS bleiben unverändert.';

  @override
  String get settings_batterySaverOff =>
      'Funkgerät und Tour seltener prüfen, um Telefon- und Funkgerät-Akku zu sparen. Nachrichten, Warnungen und SOS bleiben unverändert.';

  @override
  String get settings_readAloud => 'Neue Nachrichten vorlesen';

  @override
  String get settings_readAloudHelper =>
      'Solange NOTORYX Core geöffnet ist. Stummgeschaltete Kanäle bleiben still. Jede Nachricht kann auch über ihr Menü vorgelesen werden.';

  @override
  String get settings_readAloudOff => 'Aus';

  @override
  String get settings_readAloudDirect => 'Direktnachrichten';

  @override
  String get settings_readAloudAll => 'Direkt- und Kanalnachrichten';

  @override
  String get chat_readAloud => 'Vorlesen';

  @override
  String get messageSearch_title => 'Nachrichten durchsuchen';

  @override
  String get messageSearch_intro =>
      'Durchsuche alle auf diesem Telefon gespeicherten Direkt- und Kanalnachrichten.';

  @override
  String messageSearch_noResults(String query) {
    return 'Keine Nachricht enthält „$query“.';
  }

  @override
  String messageSearch_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Treffer',
      one: '1 Treffer',
    );
    return '$_temp0';
  }

  @override
  String messageSearch_capped(int count) {
    return 'Die neuesten $count Treffer werden angezeigt';
  }

  @override
  String get shortcuts_checkIn => 'Einchecken';

  @override
  String qsTile_unread(String status, int count) {
    return '$status · $count ungelesen';
  }

  @override
  String get shortcuts_trip => 'Tour';

  @override
  String get shortcuts_chats => 'Chats';

  @override
  String get shortcuts_map => 'Karte';

  @override
  String get sensor_liveUpdates => 'Live-Updates';

  @override
  String get sensor_intro =>
      'Lass den Sensor Messwerte selbst senden, wenn sie sich ändern, statt jedes Mal nachzufragen. Erfordert eine Anmeldung mit Lesezugriff.';

  @override
  String get sensor_watch => 'Auf Änderungen achten';

  @override
  String get sensor_loadFirst =>
      'Lade zuerst die Telemetrie, um Messwerte auszuwählen.';

  @override
  String sensor_watching(String readings, String time) {
    return 'Beobachte $readings bis $time.';
  }

  @override
  String sensor_watchingRegion(String readings, String time, String region) {
    return 'Beobachte $readings bis $time • Region $region.';
  }

  @override
  String get sensor_noChanges => 'Noch keine Änderungen gemeldet.';

  @override
  String sensor_lastUpdate(String time, int count) {
    return 'Letztes Update $time • $count empfangen';
  }

  @override
  String get sensor_stop => 'Live-Updates beenden';

  @override
  String sensor_stopUnconfirmed(String error) {
    return 'Hier beendet; der Sensor hat nicht bestätigt und hört auf, wenn die Zeit abläuft. $error';
  }

  @override
  String get sensor_dialogBody =>
      'Der Sensor prüft etwa einmal pro Minute und sendet ein Update, wenn sich ein gewählter Messwert stärker als sein Schwellenwert ändert.';

  @override
  String sensor_readingTitle(String label, String channel) {
    return '$label (Kanal $channel)';
  }

  @override
  String sensor_readingValue(String label, String channel, String value) {
    return '$label (Kanal $channel): $value';
  }

  @override
  String sensor_watchItem(String label, String channel, String delta) {
    return '$label (Kanal $channel) ±$delta';
  }

  @override
  String sensor_updateOn(String delta) {
    return 'Update bei einer Änderung um $delta';
  }

  @override
  String get sensor_changeThreshold => 'Schwellenwert ändern';

  @override
  String sensor_capacity(int max, String used) {
    return 'Der Sensor kann bis zu $max Byte an Messwerten beobachten ($used belegt).';
  }

  @override
  String get sensor_for => 'Dauer';

  @override
  String sensor_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get sensor_start => 'Starten';

  @override
  String sensor_thresholdTitle(String label) {
    return 'Schwellenwert für $label';
  }

  @override
  String get sensor_typeTemperature => 'Temperatur';

  @override
  String get sensor_typeHumidity => 'Luftfeuchtigkeit';

  @override
  String get sensor_typePressure => 'Luftdruck';

  @override
  String get sensor_typeVoltage => 'Spannung';

  @override
  String get sensor_typeCurrent => 'Strom';

  @override
  String get sensor_typeLight => 'Licht';

  @override
  String get sensor_typeConcentration => 'Konzentration';

  @override
  String get sensor_typePercentage => 'Prozent';

  @override
  String get sensor_typeAnalogInput => 'Analogeingang';

  @override
  String get sensor_typeAltitude => 'Höhe';

  @override
  String get setupWizard_title => 'Funkgerät verbinden';

  @override
  String get setupWizard_choose => '1. Verbindung wählen';

  @override
  String get setupWizard_prepare => '2. Funkgerät vorbereiten';

  @override
  String get setupWizard_intro =>
      'Wähle, wie sich dieses Telefon oder dieser Computer mit deinem Funkgerät verbindet. Das Funkgerät überträgt Nachrichten über das Mesh.';

  @override
  String get setupWizard_bluetooth =>
      'Drahtlose Verbindung zu einem kompatiblen Funkgerät in der Nähe.';

  @override
  String get setupWizard_noBluetooth =>
      'Bluetooth ist in diesem Browser nicht verfügbar. Nutze die native App oder eine unterstützte USB-Verbindung.';

  @override
  String get setupWizard_usb => 'Kabelverbindung über ein USB-Datenkabel.';

  @override
  String get setupWizard_noUsb =>
      'USB-Seriell ist hier nicht verfügbar. Nutze eine unterstützte Desktop- oder Android-App oder Chrome mit Web Serial.';

  @override
  String get setupWizard_bluetoothSteps =>
      'Schalte dein Funkgerät ein und halte es in der Nähe. Aktiviere Bluetooth und erlaube der App den Zugriff. Schließe andere mit dem Funkgerät verbundene Apps, öffne dann die Geräteliste und suche.';

  @override
  String get setupWizard_usbSteps =>
      'Verbinde ein eingeschaltetes Funkgerät mit einem USB-Datenkabel; ein reines Ladekabel funktioniert nicht. Schließe andere serielle Apps. Öffne die USB-Geräteliste, wähle dein Funkgerät und erlaube den Zugriff, falls gefragt.';

  @override
  String get setupWizard_firmwareTitle =>
      'Vor dem Firmware-Wechsel die Kompatibilität prüfen';

  @override
  String get setupWizard_firmware =>
      'Dein Funkgerät braucht MeshCore-Companion-Firmware, die die gewählte Verbindung unterstützt. Die Unterstützung hängt von Board und Firmware-Build ab; eine USB-Buchse allein bedeutet noch keine USB-Seriell-Unterstützung. Prüfe die Anleitung für dein genaues Board und den installierten Build. Repeater- oder Room-Server-Firmware ist kein Companion. Eine fehlgeschlagene Verbindung heißt nicht automatisch, dass du neu flashen musst.';

  @override
  String get setupWizard_settings =>
      'Diese Anleitung flasht keine Firmware und ändert keine Funkeinstellungen. Nutze nach dem Verbinden die Einstellungen für Region, Frequenz und erweiterte Optionen. Stimme Einstellungen mit deinem lokalen Mesh ab, bevor du sie änderst.';

  @override
  String get setupWizard_openBluetooth => 'Bluetooth-Geräte öffnen';

  @override
  String get setupWizard_openUsb => 'USB-Geräte öffnen';

  @override
  String get setupWizard_change => 'Verbindungsart ändern';

  @override
  String get setupWizard_later => 'Später einrichten';

  @override
  String get setupWizard_bluetoothError =>
      'Verbindung zum Funkgerät fehlgeschlagen. Lass es eingeschaltet und in der Nähe, prüfe die Bluetooth-Berechtigungen und schließe andere verbundene Apps. Suche dann erneut.';

  @override
  String get setupWizard_scanError =>
      'Suche nach Funkgeräten fehlgeschlagen. Schalte Bluetooth ein und erlaube in den Systemeinstellungen den Zugriff auf Bluetooth bzw. Geräte in der Nähe, dann suche erneut.';

  @override
  String get setupWizard_usbError =>
      'USB-Verbindung fehlgeschlagen. Prüfe das Datenkabel und das gewählte Gerät, erlaube den USB-Zugriff und schließe andere serielle Apps. Stecke das Kabel neu ein und versuche es erneut.';

  @override
  String get connections_title => 'Verbindungen';

  @override
  String get connections_radioTitle => 'Funkverbindung';

  @override
  String get connections_bluetoothOffNotice =>
      'Bluetooth ist aus. Schalte es ein, um neu zu verbinden; die App versucht es erneut, sobald es wieder an ist.';

  @override
  String get connections_transport => 'Verbindungsart';

  @override
  String connections_lastError(String error) {
    return 'Letzter Fehler: $error';
  }

  @override
  String get connections_disconnectRadio => 'Funkgerät trennen';

  @override
  String connections_reconnectTo(String name) {
    return 'Neu verbinden mit $name';
  }

  @override
  String get connections_forgetRadio => 'Funkgerät vergessen';

  @override
  String get connections_connectAnother => 'Anderes Funkgerät verbinden';

  @override
  String get connections_usbSerial => 'USB-Seriell';

  @override
  String get connections_tcpIp => 'TCP/IP';

  @override
  String get connections_device => 'Gerät';

  @override
  String get connections_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get connections_firmware => 'Firmware';

  @override
  String connections_firmwareProtocol(String code) {
    return 'Protokoll v$code';
  }

  @override
  String get connections_battery => 'Akku';

  @override
  String get connections_lastRx => 'Letzter Empfang';

  @override
  String get connections_reconnectFailed =>
      'Neuverbindung mit dem Funkgerät fehlgeschlagen';

  @override
  String get connections_statusBluetoothOff => 'Bluetooth ist aus';

  @override
  String get connections_statusConnected => 'Verbunden';

  @override
  String get connections_statusConnecting => 'Verbinde…';

  @override
  String get connections_statusDisconnecting => 'Trenne…';

  @override
  String get connections_statusScanning => 'Suche nach Funkgeräten…';

  @override
  String get connections_statusReconnectingSoon => 'Neuverbindung gleich…';

  @override
  String get connections_statusNotConnected => 'Nicht verbunden';

  @override
  String get mqtt_cardTitle => 'MQTT-Verbindung';

  @override
  String get mqtt_statusNotConfigured => 'Nicht eingerichtet';

  @override
  String get mqtt_statusDisconnected => 'Getrennt';

  @override
  String get mqtt_statusConnecting => 'Verbinde';

  @override
  String get mqtt_statusConnected => 'Verbunden';

  @override
  String get mqtt_statusReconnecting => 'Verbinde neu';

  @override
  String get mqtt_statusError => 'Verbindungsfehler';

  @override
  String mqtt_broker(String host, int port, String transport) {
    return 'Broker: $host:$port ($transport)';
  }

  @override
  String get mqtt_tokenSignIn => 'Anmeldung mit vom Funkgerät signiertem Token';

  @override
  String mqtt_tokenSignInAs(String username) {
    return 'Anmeldung mit vom Funkgerät signiertem Token als $username…';
  }

  @override
  String get mqtt_connectRadioToSignIn =>
      'Verbinde dein Funkgerät, um dich anzumelden';

  @override
  String mqtt_tokenRenewsAt(String time) {
    return 'Token wird um $time erneuert';
  }

  @override
  String mqtt_signedInAs(String username) {
    return 'Angemeldet als $username';
  }

  @override
  String mqtt_listeningOn(String topic) {
    return 'Empfange auf $topic';
  }

  @override
  String mqtt_packetCounts(int accepted, int duplicate, int invalid) {
    return 'Pakete: $accepted neu, $duplicate doppelt, $invalid ungültig';
  }

  @override
  String mqtt_retryCount(int attempt, int max) {
    return 'Versuch $attempt von $max';
  }

  @override
  String get mqtt_sharingWaitsForRadio =>
      'Teilen wartet auf eine Funkverbindung';

  @override
  String mqtt_sharingOn(String topic) {
    return 'Teile auf $topic';
  }

  @override
  String mqtt_willShareOn(String topic) {
    return 'Wird auf $topic teilen';
  }

  @override
  String mqtt_onlineStatusOn(String topic) {
    return 'Online-Status auf $topic';
  }

  @override
  String mqtt_sharedCounts(int shared, int held) {
    return 'Geteilt $shared, zurückgehalten $held';
  }

  @override
  String get mqtt_addBrokerHint =>
      'Füge einen Broker hinzu, um MeshCore-Verkehr über das Internet zu verbinden. Die Funkverbindung funktioniert unabhängig davon.';

  @override
  String get mqtt_disconnect => 'MQTT trennen';

  @override
  String get mqtt_connect => 'MQTT verbinden';

  @override
  String get mqtt_packetFeed => 'Paket-Feed';

  @override
  String get mqtt_setUpBroker => 'Broker einrichten';

  @override
  String get mqtt_brokerSettings => 'Broker-Einstellungen';

  @override
  String get mqtt_settingsTitle => 'MQTT-Broker-Einstellungen';

  @override
  String get mqtt_presetLabel => 'Mit einer Vorlage beginnen';

  @override
  String get mqtt_presetCustom => 'Eigener Broker';

  @override
  String get mqtt_presetLocal => 'Lokaler Broker (Adresse eintragen)';

  @override
  String get mqtt_presetLetsMeshUs => 'LetsMesh-Analyzer (USA, Community)';

  @override
  String get mqtt_presetLetsMeshEu => 'LetsMesh-Analyzer (EU, Community)';

  @override
  String get mqtt_presetLetsMeshNote =>
      'LetsMesh ist ein von der Community betriebener MeshCore-Paketanalyzer, kein Teil von NOTORYX und nicht von NOTORYX empfohlen. Teilen braucht ein verbundenes Funkgerät und bleibt aus, bis du es einschaltest.';

  @override
  String get mqtt_hostname => 'Broker-Hostname';

  @override
  String get mqtt_port => 'Port';

  @override
  String get mqtt_useTls => 'TLS verwenden';

  @override
  String get mqtt_allowCleartext => 'Klartext zu einem lokalen Broker erlauben';

  @override
  String get mqtt_allowCleartextHint =>
      'Nur localhost, .local und private 10.x- / 192.168.x-Hosts.';

  @override
  String get mqtt_useWebSocket => 'WebSocket verwenden';

  @override
  String get mqtt_webSocketPath => 'WebSocket-Pfad';

  @override
  String get mqtt_topicPrefix => 'Topic-Präfix';

  @override
  String get mqtt_region => 'Region (optional)';

  @override
  String get mqtt_regionHelp =>
      'Regionscode des Beobachters, z. B. PHL. Leer lassen für alle.';

  @override
  String get mqtt_deliverChannel =>
      'Über MQTT gehörte Kanalnachrichten hinzufügen';

  @override
  String get mqtt_deliverChannelHint =>
      'Nachrichten in deinen Kanälen, die Beobachter gehört haben, erscheinen in deinen Chats. Sie werden nicht über dein Funkgerät gesendet.';

  @override
  String get mqtt_sharingTitle => 'Als Beobachter teilen';

  @override
  String get mqtt_share => 'Pakete teilen, die mein Funkgerät hört';

  @override
  String get mqtt_shareHint =>
      'Veröffentlicht Adverts und Kanalverkehr, die dein Funkgerät empfängt, mit seinem öffentlichen Schlüssel, der Signalstärke und der Region. Kanalnachrichten bleiben verschlüsselt. Braucht eine Region.';

  @override
  String get mqtt_shareDirect => 'Direktnachrichten-Verkehr einschließen';

  @override
  String get mqtt_shareDirectHint =>
      'Anfragen, Antworten und Direktnachrichten. Die Inhalte bleiben verschlüsselt, aber es zeigt, welche Knoten miteinander kommunizieren.';

  @override
  String get mqtt_shareOwn =>
      'Meine eigenen Nachrichten und Adverts einschließen';

  @override
  String get mqtt_signInTitle => 'Anmeldung';

  @override
  String get mqtt_authPassword => 'Benutzername und Passwort';

  @override
  String get mqtt_authToken => 'Vom Funkgerät signiertes Token';

  @override
  String get mqtt_tokenExplain =>
      'Dein Funkgerät signiert mit seinem eigenen Schlüssel ein einstündiges Anmeldetoken, und die App erneuert es, bevor es abläuft. Der Schlüssel verlässt das Funkgerät nie. Der Benutzername ist v1_ plus der öffentliche Schlüssel deines Funkgeräts.';

  @override
  String get mqtt_radioReady => 'Funkgerät verbunden: bereit zur Anmeldung.';

  @override
  String get mqtt_radioNeeded =>
      'Verbinde dein Funkgerät, um dich anzumelden. MQTT wartet darauf.';

  @override
  String get mqtt_username => 'Benutzername (optional)';

  @override
  String get mqtt_password => 'Passwort';

  @override
  String get mqtt_keepPassword =>
      'Leer lassen, um das gespeicherte Passwort zu behalten.';

  @override
  String get mqtt_credentialsWeb =>
      'Im Browser werden Zugangsdaten nur behalten, bis die Seite geschlossen wird.';

  @override
  String get mqtt_credentialsKeychain =>
      'Zugangsdaten werden im Schlüsselbund des Systems gespeichert, nie in App-Einstellungen oder Logs.';

  @override
  String get mqtt_saveSettings => 'Einstellungen speichern';

  @override
  String get mqtt_feedTitle => 'MQTT-Paket-Feed';

  @override
  String get mqtt_feedConnect =>
      'Verbinde dich mit einem Broker, um Pakete von Beobachtern zu sehen.';

  @override
  String mqtt_feedWaiting(String topic) {
    return 'Warte auf Pakete auf $topic';
  }

  @override
  String get mqtt_feedUnknownObserver => 'Unbekannter Beobachter';

  @override
  String mqtt_feedHeardBy(String observer) {
    return 'Gehört von $observer';
  }

  @override
  String mqtt_feedHopsBytes(int hops, int bytes) {
    return '$hops Hops · $bytes Bytes';
  }

  @override
  String get mqtt_packetRequest => 'Anfrage';

  @override
  String get mqtt_packetResponse => 'Antwort';

  @override
  String get mqtt_packetDirectMessage => 'Direktnachricht';

  @override
  String get mqtt_packetAck => 'Bestätigung';

  @override
  String get mqtt_packetAdvert => 'Advert';

  @override
  String get mqtt_packetChannelMessage => 'Kanalnachricht';

  @override
  String get mqtt_packetChannelData => 'Kanaldaten';

  @override
  String get mqtt_packetAnonymousRequest => 'Anonyme Anfrage';

  @override
  String get mqtt_packetPath => 'Pfad';

  @override
  String get mqtt_packetTrace => 'Trace';

  @override
  String get mqtt_packetMultipart => 'Mehrteilig';

  @override
  String get mqtt_packetControl => 'Steuerung';

  @override
  String mqtt_packetType(int type) {
    return 'Typ $type';
  }

  @override
  String get mqtt_routeTransportFlood => 'Transport-Flood';

  @override
  String get mqtt_routeFlood => 'Flood';

  @override
  String get mqtt_routeDirect => 'Direkt';

  @override
  String get mqtt_routeTransportDirect => 'Transport-Direkt';

  @override
  String get mqtt_noticeInvalidHost =>
      'Gib einen Hostnamen oder eine IPv4-Adresse ohne Schema oder Port ein.';

  @override
  String get mqtt_noticeInvalidPort =>
      'Der Port muss zwischen 1 und 65535 liegen.';

  @override
  String get mqtt_noticeInvalidWebSocketPath =>
      'Der WebSocket-Pfad muss mit / beginnen und darf keine Query oder kein Fragment enthalten.';

  @override
  String get mqtt_noticeInvalidTopicPrefix =>
      'Das Topic-Präfix muss ein nicht leerer MQTT-Pfad ohne Platzhalter sein.';

  @override
  String get mqtt_noticeInvalidRegion =>
      'Die Region muss aus 2–8 Buchstaben oder Ziffern bestehen, z. B. PHL.';

  @override
  String get mqtt_noticeTlsRequired =>
      'TLS ist Pflicht, außer der unsichere Zugriff auf einen lokalen Broker ist ausdrücklich erlaubt.';

  @override
  String get mqtt_noticeCleartextLocalOnly =>
      'Klartext-MQTT ist nur für ausdrücklich erlaubte lokale Hosts möglich.';

  @override
  String get mqtt_noticeRegionNeededToShare =>
      'Lege eine Region fest, um Pakete als Beobachter zu teilen.';

  @override
  String mqtt_noticePasswordNeeded(String username) {
    return 'Gib das Passwort für $username ein.';
  }

  @override
  String get mqtt_noticeNoNetwork =>
      'Keine Netzwerkverbindung. MQTT verbindet sich neu, sobald sie wieder da ist.';

  @override
  String get mqtt_noticeSubscriptionRefused =>
      'Der Broker hat das Paket-Abonnement abgelehnt.';

  @override
  String get mqtt_noticeBadCredentials =>
      'Der Broker hat Benutzername oder Passwort abgelehnt.';

  @override
  String get mqtt_noticeNotAuthorized =>
      'Dieses Konto ist auf dem Broker nicht berechtigt.';

  @override
  String get mqtt_noticeConnectionRefused =>
      'Der Broker hat die Verbindung abgelehnt.';

  @override
  String get mqtt_noticeUnreachable => 'Der Broker war nicht erreichbar.';

  @override
  String get mqtt_noticeTlsFailed =>
      'Die sichere (TLS-)Verbindung konnte nicht aufgebaut werden.';

  @override
  String get mqtt_noticeWebSocketOnly =>
      'Diese Plattform unterstützt MQTT nur über WebSocket.';

  @override
  String get mqtt_noticeRadioNotConnected =>
      'Verbinde dein Funkgerät, um dich mit seinem Schlüssel anzumelden.';

  @override
  String get mqtt_noticeSigningUnsupported =>
      'Die Firmware dieses Funkgeräts kann nicht mit seinem Schlüssel signieren.';

  @override
  String get mqtt_noticeSigningTimeout =>
      'Das Funkgerät hat auf die Signieranfrage nicht geantwortet. Seine Firmware unterstützt das Signieren möglicherweise nicht.';

  @override
  String get mqtt_noticeSigningTooLong =>
      'Die Daten sind zu lang, als dass das Funkgerät sie signieren könnte.';

  @override
  String get mqtt_noticeSigningRejected =>
      'Das Funkgerät hat das Signieren der Daten abgelehnt.';

  @override
  String get scanner_signalStrong => 'Stark';

  @override
  String get scanner_signalGood => 'Gut';

  @override
  String get scanner_signalFair => 'Mittel';

  @override
  String get scanner_signalWeak => 'Schwach';

  @override
  String get scanner_nearbyRadios => 'Funkgeräte in der Nähe';

  @override
  String get scanner_lastRadio => 'Letztes Funkgerät';

  @override
  String get scanner_reconnect => 'Neu verbinden';

  @override
  String get scanner_tcpHint =>
      'Ein Funkgerät mit WLAN-Firmware in deinem Netzwerk.';

  @override
  String get scanner_tryDemo => 'Demo ausprobieren';

  @override
  String get scanner_tryDemoHint =>
      'Ein simuliertes Funkgerät und Mesh. Es wird nichts gesendet.';

  @override
  String get scanner_otherWays => 'Andere Verbindungswege';

  @override
  String scanner_radiosFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Funkgeräte in der Nähe',
      one: '1 Funkgerät in der Nähe',
    );
    return '$_temp0';
  }

  @override
  String get scanner_searchingTitle => 'Suche nach Funkgeräten…';

  @override
  String get scanner_findTitle => 'Finde dein Funkgerät';

  @override
  String get scanner_heroHint =>
      'Schalte dein Funkgerät ein und halte es in wenigen Metern Nähe. Es braucht MeshCore-Companion-Firmware.';

  @override
  String get scanner_tipsTitle => 'Funkgerät nicht zu sehen?';

  @override
  String get scanner_tipPower => 'Prüfe, ob es eingeschaltet und aktiv ist.';

  @override
  String get scanner_tipFirmware =>
      'Es braucht MeshCore-Companion-Firmware. Repeater und Room-Server erscheinen hier nicht.';

  @override
  String get scanner_tipOtherDevice =>
      'Ein Funkgerät verbindet sich immer nur mit einem Gerät. Trenne es von anderen Telefonen oder Computern.';

  @override
  String get connections_internetBridge => 'Internet-Brücke';

  @override
  String get connections_noRadio => 'Kein Funkgerät';

  @override
  String get connections_radioSettings => 'Funkeinstellungen';

  @override
  String get connections_viewDashboard => 'Verbindungsübersicht anzeigen';

  @override
  String get radios_title => 'Funkgeräte';

  @override
  String radios_number(int number) {
    return 'Funkgerät $number';
  }

  @override
  String get radios_active => 'In Verwendung';

  @override
  String get radios_switch => 'Dieses Funkgerät verwenden';

  @override
  String get radios_add => 'Funkgerät hinzufügen';

  @override
  String get radios_switcher => 'Funkgerät wechseln';

  @override
  String get radios_hint =>
      'Du kannst mit mehreren Funkgeräten verbunden bleiben, etwa einem Handgerät und einer Basisstation. Die App zeigt und sendet über das Funkgerät in Verwendung. Die anderen bleiben verbunden, und ihre Nachrichten werden für den Wechsel gespeichert.';

  @override
  String get radios_switchNote =>
      'Beim Wechsel des Funkgeräts kehrst du zum Startbildschirm zurück. Bots, Automatisierung, Hinweise, Tracking und SOS-Weiterleitung laufen auf dem Funkgerät in Verwendung.';

  @override
  String radios_removeTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get radios_removeBody =>
      'Damit wird das Funkgerät getrennt und vergessen. Seine Nachrichten und Kontakte bleiben gespeichert.';

  @override
  String radios_unread(int count) {
    return '$count ungelesen';
  }

  @override
  String radios_backgroundUnread(int count) {
    return '$count ungelesen auf anderen Funkgeräten';
  }

  @override
  String get radios_continueOn => 'Mit anderem Funkgerät fortsetzen';

  @override
  String radios_continueOnName(String name) {
    return 'Mit $name fortsetzen';
  }

  @override
  String get radios_routeDirect => 'Direkt';

  @override
  String radios_routeHops(int count) {
    return 'Sprünge: $count';
  }

  @override
  String get radios_routeFlood => 'Keine bekannte Route';

  @override
  String get channelDirectory_title => 'Kanalverzeichnis';

  @override
  String get channelDirectory_subtitle =>
      'Öffentliche Hashtag-Kanäle in deiner Nähe finden';

  @override
  String get channelDirectory_search => 'Kanäle oder Orte suchen';

  @override
  String get channelDirectory_nearYou => 'In deiner Nähe';

  @override
  String get channelDirectory_all => 'Alle Kanäle';

  @override
  String get channelDirectory_catAll => 'Alle';

  @override
  String get channelDirectory_catEmergency => 'Notfall';

  @override
  String get channelDirectory_catLocal => 'Lokal';

  @override
  String get channelDirectory_catGeneral => 'Allgemein';

  @override
  String get channelDirectory_catInterest => 'Interessen';

  @override
  String get channelDirectory_catTest => 'Test';

  @override
  String get channelDirectory_join => 'Beitreten';

  @override
  String get channelDirectory_joined => 'Beigetreten';

  @override
  String get channelDirectory_noMatches =>
      'Keine Kanäle passen zu deiner Suche.';

  @override
  String get channelDirectory_connectFirst =>
      'Verbinde dein Funkgerät, um Kanälen beizutreten.';

  @override
  String get channelDirectory_slotsFull =>
      'Alle Kanalplätze deines Funkgeräts sind belegt. Entferne zuerst einen Kanal.';

  @override
  String get channelDirectory_joinFailed =>
      'Kanal konnte nicht hinzugefügt werden. Versuche es erneut.';

  @override
  String get channelDirectory_addHint =>
      'Fehlt ein Kanal? Jeder kann einen vorschlagen, indem er die gemeinsame Liste auf GitLab bearbeitet.';

  @override
  String get prefixTool_title => 'Repeater-IDs';

  @override
  String get prefixTool_subtitle =>
      'Wer eine ID nutzt, welche IDs kollidieren und freie IDs für einen neuen Repeater';

  @override
  String get prefixTool_width => 'Größe der Pfad-ID';

  @override
  String prefixTool_widthBytes(int bytes) {
    return '$bytes Byte';
  }

  @override
  String get prefixTool_includeCompanions =>
      'Companions und Sensoren einbeziehen';

  @override
  String prefixTool_summary(int nodes, int used, int shared) {
    return '$nodes Knoten bekannt · $used IDs belegt · $shared geteilt';
  }

  @override
  String prefixTool_freeOfSpace(int free, int space) {
    return '$free von $space IDs frei';
  }

  @override
  String get prefixTool_lookupHint => 'ID nachschlagen, z. B. 3D';

  @override
  String prefixTool_lookupFree(String id) {
    return 'Kein bekannter Knoten nutzt $id.';
  }

  @override
  String prefixTool_lookupUsed(int count, String id) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Knoten nutzen $id',
      one: '1 Knoten nutzt $id',
    );
    return '$_temp0';
  }

  @override
  String get prefixTool_shared => 'Geteilte IDs';

  @override
  String get prefixTool_sharedHint =>
      'Pfade über diese IDs sehen gleich aus, solange das Mesh keine längeren IDs nutzt.';

  @override
  String get prefixTool_noShared =>
      'Keine geteilten IDs unter deinen bekannten Knoten.';

  @override
  String get prefixTool_free => 'Freie IDs';

  @override
  String get prefixTool_shuffle => 'Weitere Vorschläge';

  @override
  String get prefixTool_makeKey => 'Schlüssel erzeugen';

  @override
  String get prefixTool_onlyKnown =>
      'Nur auf Basis der Knoten, die dein Funkgerät gehört hat. Eine hier freie ID kann trotzdem zu einem Repeater gehören, den du nicht gehört hast.';

  @override
  String prefixTool_inUseWarning(String id, String name) {
    return '$id wird bereits von $name genutzt.';
  }

  @override
  String get prefixTool_pickFree => 'Freie ID wählen';

  @override
  String keyGen_title(String id) {
    return 'Schlüssel für ID $id';
  }

  @override
  String keyGen_searching(int tries) {
    return 'Suche… $tries Schlüssel probiert';
  }

  @override
  String get keyGen_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get keyGen_privateKey => 'Privater Schlüssel';

  @override
  String get keyGen_copy => 'Kopieren';

  @override
  String get keyGen_copied => 'Kopiert';

  @override
  String get keyGen_secretWarning =>
      'Halte den privaten Schlüssel geheim. Wer ihn hat, kann sich als dieser Knoten ausgeben.';

  @override
  String get keyGen_howToUse =>
      'Für einen Repeater: Öffne seine Einstellungen, füge ihn als privaten Schlüssel ein und speichere. Companion-Funkgeräte brauchen Firmware, die Schlüsselimport erlaubt.';

  @override
  String get keyGen_tryAgain => 'Noch einen erzeugen';

  @override
  String get regionSetup_title => 'Regionen einrichten';

  @override
  String get regionSetup_hubSubtitle =>
      'Diesen Repeater in den Regionsbaum deiner Gegend einordnen';

  @override
  String get regionSetup_intro =>
      'Regionen halten eine Nachricht in einem Gebiet, statt das ganze Mesh zu fluten. Ein Repeater leitet Nachrichten einer Region nur weiter, wenn er diese Region trägt. Gib ihm also seine eigene Region und alle darüber.';

  @override
  String get regionSetup_where => 'Wo steht der Repeater?';

  @override
  String get regionSetup_tree => 'Regionsbaum';

  @override
  String get regionSetup_custom => 'Eigene';

  @override
  String get regionSetup_region => 'Lokalste Region';

  @override
  String get regionSetup_customLabel => 'Regionen, die weiteste zuerst';

  @override
  String regionSetup_invalidName(String name) {
    return '„$name“ ist kein gültiger Regionsname. Nutze Kleinbuchstaben, Ziffern und Bindestriche, höchstens 29 Zeichen.';
  }

  @override
  String regionSetup_tooMany(int max) {
    return 'Ein Repeater kann höchstens $max Regionen tragen.';
  }

  @override
  String get regionSetup_options => 'Optionen';

  @override
  String get regionSetup_setDefault => 'Lokalste Region als Standard';

  @override
  String get regionSetup_setDefaultBody =>
      'Die eigenen Adverts des Repeaters bleiben in dieser Region.';

  @override
  String get regionSetup_legacy => 'Firmware 1.14';

  @override
  String get regionSetup_legacyBody =>
      'Fügt nach jeder Region region allowf hinzu. Ab 1.15 nicht nötig.';

  @override
  String get regionSetup_denyUnscoped =>
      'Nachrichten ohne Region nicht weiterleiten';

  @override
  String get regionSetup_denyUnscopedBody =>
      'Nur einschalten, wenn deine ganze Gegend Regionen nutzt, sonst kommen Nachrichten älterer Apps nicht durch.';

  @override
  String get regionSetup_commands => 'Befehle';

  @override
  String get regionSetup_copyAll => 'Alle kopieren';

  @override
  String get regionSetup_copied => 'Kopiert';

  @override
  String get regionSetup_pickFirst =>
      'Wähle eine Region, um die Befehle zu sehen.';

  @override
  String regionSetup_sendTo(String name) {
    return 'An $name senden';
  }

  @override
  String get regionSetup_howToSend =>
      'Melde dich zum Senden beim Repeater an und öffne „Regionen einrichten“ in seinem Menü, oder füge die Befehle in seine Kommandozeile ein.';

  @override
  String get regionSetup_noReply => 'Keine Antwort. Hier abgebrochen.';

  @override
  String get regionSetup_addToMine =>
      'Diese Regionen zu meiner Liste hinzufügen';

  @override
  String regionSetup_addedToMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Regionen zu deiner Liste hinzugefügt',
      one: '1 Region zu deiner Liste hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get trackLog_title => 'Streckenaufzeichnung';

  @override
  String get trackLog_subtitle =>
      'Eine Spur aus dem GPS deines Funkgeräts aufzeichnen';

  @override
  String get trackLog_recording => 'Aufzeichnung läuft';

  @override
  String get trackLog_notRecording => 'Keine Aufzeichnung';

  @override
  String get trackLog_noGps =>
      'Dein Funkgerät meldet keine GPS-Position. Die Aufzeichnung braucht ein Funkgerät mit eingeschaltetem GPS.';

  @override
  String get trackLog_start => 'Aufzeichnung starten';

  @override
  String get trackLog_stop => 'Aufzeichnung beenden';

  @override
  String get trackLog_howItWorks =>
      'Nutzt die Position, die dein Funkgerät etwa einmal pro Minute meldet, solange NOTORYX Core geöffnet ist. Ein Punkt kommt nach 25 m Bewegung hinzu, oder alle 15 Minuten, wenn du stehst.';

  @override
  String get trackLog_snap => 'Positionen auf etwa 100 m runden';

  @override
  String get trackLog_snapBody =>
      'Für mehr Privatsphäre beim Teilen einer Strecke.';

  @override
  String get trackLog_saved => 'Gespeicherte Strecken';

  @override
  String get trackLog_none => 'Noch keine Strecken.';

  @override
  String get trackLog_export => 'Als GPX exportieren';

  @override
  String get trackLog_exportFailed => 'Strecke konnte nicht exportiert werden.';

  @override
  String get trackLog_deleteTitle => 'Diese Strecke löschen?';

  @override
  String get trackLog_deleteBody =>
      'Sie wird von diesem Gerät entfernt. Exportierte GPX-Dateien bleiben erhalten.';

  @override
  String trackLog_stats(String km, String duration, int points) {
    return '$km km · $duration · $points Punkte';
  }

  @override
  String trackLog_gpxName(String when) {
    return 'NOTORYX-Strecke $when';
  }

  @override
  String get routes_nearbyTitle => 'Beste Repeater in deiner Nähe';

  @override
  String get routes_nearbyEmptyTitle => 'Noch keine Repeater gehört';

  @override
  String get routes_nearbyEmpty =>
      'Repeater, die dein Funkgerät direkt hört, erscheinen hier, die stärksten zuerst, sobald es Verkehr empfängt. Die Liste umfasst die letzte Stunde.';

  @override
  String get routes_unknownRepeater => 'Unbekannter Repeater';

  @override
  String routes_nearbyDetail(int count, String ago) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal gehört',
      one: 'einmal gehört',
    );
    return '$_temp0 · $ago';
  }

  @override
  String routes_minutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'vor $minutes Min.',
      one: 'vor 1 Min.',
      zero: 'gerade eben',
    );
    return '$_temp0';
  }

  @override
  String routes_via(String names) {
    return 'über $names';
  }

  @override
  String get nav_home => 'Start';

  @override
  String get nav_chats => 'Chats';

  @override
  String get nav_tools => 'Werkzeuge';

  @override
  String get nav_settings => 'Einstellungen';

  @override
  String get nav_more => 'Mehr';

  @override
  String get tools_groupApp => 'App & Einstellungen';

  @override
  String get tools_groupField => 'Im Gelände';

  @override
  String get tools_groupMaps => 'Karten & Abdeckung';

  @override
  String get tools_groupRouting => 'Routen & Repeater';

  @override
  String get tools_pathGraph => 'Pfadgraph';

  @override
  String get tools_pathGraphHint =>
      'Wie Nachrichten dich erreichen: jeder gehörte Pfad, mit den aktivsten Repeatern';

  @override
  String get tools_antenna => 'Antennenabdeckung';

  @override
  String get tools_antennaHint =>
      'Schätze, wie weit eine Antenne über das Gelände reicht';

  @override
  String routes_repeaterWithId(String id) {
    return 'Repeater $id';
  }

  @override
  String get signedCov_section => 'Signierte Berichte';

  @override
  String get signedCov_share => 'Signierten Bericht teilen';

  @override
  String get signedCov_shareHint =>
      'Jedes Sechseck wird mit dem Abdeckungsschlüssel dieses Telefons signiert, sodass veränderte oder erfundene erkennbar sind. Nichts verlässt das Telefon, außer du teilst es.';

  @override
  String get signedCov_check => 'Bericht prüfen';

  @override
  String get signedCov_checkHint =>
      'Signierten Bericht einfügen und sehen, welche Beobachtungen echt sind';

  @override
  String get signedCov_paste => 'Signierter Bericht (JSON)';

  @override
  String get signedCov_verify => 'Prüfen';

  @override
  String signedCov_yourKey(String fingerprint) {
    return 'Dein Abdeckungsschlüssel: $fingerprint';
  }

  @override
  String signedCov_result(int accepted, int rejected) {
    return '$accepted Beobachtungen bestätigt, $rejected abgelehnt';
  }

  @override
  String signedCov_signer(String fingerprint) {
    return 'Signiert mit Schlüssel $fingerprint';
  }

  @override
  String get signedCov_unreadable =>
      'Das ist kein signierter Abdeckungsbericht.';

  @override
  String signedCov_rBadSignature(int count) {
    return '$count mit fehlender oder falscher Signatur';
  }

  @override
  String signedCov_rMalformed(int count) {
    return '$count beschädigt';
  }

  @override
  String signedCov_rImpossible(int count) {
    return '$count mit unmöglichen Signalwerten';
  }

  @override
  String signedCov_rFuture(int count) {
    return '$count mit Datum in der Zukunft';
  }

  @override
  String get signedCov_empty => 'Noch keine Abdeckungsproben zum Teilen.';

  @override
  String get signedCov_shareFailed =>
      'Der Bericht konnte nicht geteilt werden.';

  @override
  String get coverageHex_title => 'Abdeckungs-Sechsecke';

  @override
  String get gapFinder_title => 'Lückenfinder';

  @override
  String get gapFinder_hint =>
      'Jede gesendete Direktnachricht zählt als zugestellt oder fehlgeschlagen im Sechseck, in dem du warst (etwa 0,9 km). Aus normaler Nutzung über 30 Tage; gespeichert werden nur Sechseck und Tag, und nichts verlässt dieses Telefon.';

  @override
  String get gapFinder_empty =>
      'Noch keine Sendungen gezählt. Direktnachrichten mit bekannter Position erscheinen hier.';

  @override
  String get gapFinder_clear => 'Verlauf löschen';

  @override
  String get gapFinder_clearBody =>
      'Alle gezählten Sendungen auf diesem Telefon vergessen?';

  @override
  String get gapFinder_legendGap => 'Lücke: Hälfte oder mehr fehlgeschlagen';

  @override
  String get gapFinder_legendPatchy => 'Lückenhaft';

  @override
  String get gapFinder_legendGood => 'Kommt durch';

  @override
  String get gapFinder_legendFew => 'Zu wenige Sendungen';

  @override
  String get gapFinder_worst => 'Schlechteste Sechsecke';

  @override
  String get gapFinder_notEnough => 'Noch kein Sechseck mit zwei Sendungen.';

  @override
  String gapFinder_cellLine(int failed, int total, int percent) {
    return '$failed von $total fehlgeschlagen ($percent %)';
  }

  @override
  String gapFinder_summary(int gaps, int cells) {
    return '$gaps Lücken in $cells Sechsecken';
  }

  @override
  String get coverageHex_toolSubtitle =>
      'Kartiere, wo dein Funkgerät das Mesh hört, und teile es';

  @override
  String get coverageHex_mapCoverage => 'Abdeckung kartieren';

  @override
  String get coverageHex_statusOff =>
      'Aus. Schalte es beim Fahren oder Gehen ein, um zu kartieren, wo dein Funkgerät das Mesh hört.';

  @override
  String get coverageHex_waitingGps => 'Warte auf GPS…';

  @override
  String coverageHex_gpsTooRough(String meters) {
    return 'GPS-Genauigkeit $meters m: zu ungenau, keine Aufzeichnung.';
  }

  @override
  String coverageHex_recording(String meters) {
    return 'Aufzeichnung läuft. GPS-Genauigkeit $meters m.';
  }

  @override
  String get coverageHex_hexagons => 'Sechsecke';

  @override
  String get coverageHex_samples => 'Proben';

  @override
  String get coverageHex_privacyNote =>
      'Nutzt das GPS des Telefons, solange dieser Schalter an ist. Geteilt werden nur Sechseck-IDs (etwa 0,9 km breit), nie deine genaue Position.';

  @override
  String get coverageHex_uploadSection => 'Auf Abdeckungskarten hochladen';

  @override
  String get coverageHex_wifiOnly => 'Nur über WLAN hochladen';

  @override
  String get coverageHex_wifiOnlyHint =>
      'Proben warten auf dem Telefon (bis zu 7 Tage) auf WLAN.';

  @override
  String coverageHex_waiting(String count) {
    return '$count wartend';
  }

  @override
  String get coverageHex_addMap => 'Abdeckungskarte hinzufügen';

  @override
  String get coverageHex_addMapHint =>
      'Jeder HTTPS-Endpunkt, der Abdeckungs-Uploads annimmt.';

  @override
  String get coverageHex_uploadNow => 'Jetzt hochladen';

  @override
  String get coverageHex_mapDialogTitle => 'Abdeckungskarte';

  @override
  String get coverageHex_nameMissing => 'Gib ihr einen Namen.';

  @override
  String get coverageHex_url => 'Upload-URL';

  @override
  String get coverageHex_urlInvalid => 'Muss eine https://-URL sein.';

  @override
  String get coverageHex_apiKey => 'API-Schlüssel (optional)';

  @override
  String get coverageHex_apiKeyHint => 'Wird als X-API-Key gesendet.';

  @override
  String get coverageHex_format => 'Format';

  @override
  String get coverageHex_formatHex => 'Sechseck-IDs (NOTORYX)';

  @override
  String get coverageHex_formatMeshMapper => 'MeshMapper-kompatibel';

  @override
  String get coverageHex_privacy => 'Datenschutz';

  @override
  String get coverageHex_privacyLive => 'Live';

  @override
  String get coverageHex_privacyDelayed => 'Verzögert 3 Std.';

  @override
  String get coverageHex_privacyAnonymous => 'Anonym, 24 Std.';

  @override
  String get coverageHex_privacyLiveHint =>
      'Wird innerhalb von etwa 15 Minuten gesendet.';

  @override
  String get coverageHex_privacyDelayedHint =>
      '3 Stunden zurückgehalten, damit die Karte nicht zeigt, wo du gerade bist.';

  @override
  String get coverageHex_privacyAnonymousHint =>
      '24 Stunden zurückgehalten, nur mit Tagesdatum und ohne Signatur, damit Uploads nicht verknüpft werden können.';

  @override
  String get coverageHex_uploadsOn => 'Uploads an';

  @override
  String coverageHex_sent(String count, String time) {
    return '$count Zellen um $time gesendet.';
  }

  @override
  String coverageHex_httpError(String code) {
    return 'Die Karte antwortete mit $code; neuer Versuch folgt.';
  }

  @override
  String get coverageHex_unreachable =>
      'Karte nicht erreichbar; neuer Versuch folgt.';

  @override
  String get coverageHex_noPermission =>
      'Standortberechtigung wurde nicht erteilt.';

  @override
  String get coverageHex_noGps => 'GPS ist nicht verfügbar.';

  @override
  String get coverageHex_loadFailed =>
      'Gespeicherte Abdeckung nicht lesbar; es wird neu begonnen.';

  @override
  String get mqttExtra_wifiOnly => 'Nur über WLAN verbinden';

  @override
  String mqttExtra_backlog(String count) {
    return '$count Pakete warten auf den Upload (bis zu 72 Stunden aufbewahrt).';
  }

  @override
  String get mqttExtra_add => 'Weiteren Broker hinzufügen';

  @override
  String get mqttExtra_addBody =>
      'Teilt, was dein Funkgerät hört, mit einem weiteren MQTT-Broker neben dem Hauptbroker. Er lädt nur hoch und speist nie Pakete in die App zurück.';

  @override
  String get mqttExtra_separateKey => 'Separaten Schlüssel verwenden';

  @override
  String get mqttExtra_separateKeyHint =>
      'Meldet sich mit einem auf diesem Telefon erzeugten Schlüssel statt dem des Funkgeräts an, damit dieser Broker Uploads nicht deinem Funkgerät zuordnen kann.';

  @override
  String mqttExtra_removeTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get mqttExtra_removeBody =>
      'Trennt die Verbindung und vergisst Einstellungen, Passwort, Schlüssel und alle noch wartenden Pakete.';

  @override
  String mqttExtra_ownKey(String key) {
    return 'Meldet sich mit eigenem Schlüssel an: $key…';
  }

  @override
  String get botWx_title => 'Wetterwarnungen in einem Kanal posten';

  @override
  String get botWx_body =>
      'Prüft alle 10 Minuten beim US National Weather Service auf schwere und extreme Warnungen an der GPS-Position des Funkgeräts (auf etwa 1 km gerundet) und postet jede neue einmal. Braucht Internet auf dem Telefon.';

  @override
  String get botWx_channel => 'In Kanal posten';

  @override
  String get botWx_moderate => 'Mäßige Warnungen einschließen';

  @override
  String get botWx_moderateHint => 'Hinweise und Warnungen. Mehr Meldungen.';

  @override
  String botWx_lastChecked(String time) {
    return 'Zuletzt geprüft $time.';
  }

  @override
  String get botWx_noPosition =>
      'Das Funkgerät hat noch keine GPS-Position gemeldet.';

  @override
  String get botWx_noChannel => 'Wähle einen Kanal für die Warnungen.';

  @override
  String get botWx_channelGone => 'Der gewählte Kanal existiert nicht mehr.';

  @override
  String botWx_httpError(String code) {
    return 'Der Wetterdienst antwortete mit $code.';
  }

  @override
  String get botWx_unreachable => 'Wetterdienst nicht erreichbar.';

  @override
  String get botCmd_sun =>
      'Sonnenauf- und -untergang an der GPS-Position des Funkgeräts.';

  @override
  String get botCmd_moon => 'Mondphase und wie viel beleuchtet ist.';

  @override
  String get botCmd_weather =>
      'Aktuelles Wetter am Funkgerät (Open-Meteo). Sendet die Position, auf etwa 1 km gerundet.';

  @override
  String get botCmd_dice => 'Würfelt: dice, dice 20 oder dice 2d6.';

  @override
  String get botCmd_trace => 'Listet die Repeater, über die die Nachricht kam.';

  @override
  String get ping_title => 'Repeater-Ping';

  @override
  String get ping_toolSubtitle =>
      'Umlaufzeit und Signal in beide Richtungen zu einem nahen Repeater';

  @override
  String get ping_noRepeaters => 'Noch keine Repeater bekannt';

  @override
  String get ping_choose => 'Repeater wählen';

  @override
  String get ping_avgMs => 'ms Umlauf';

  @override
  String get ping_snrThere => 'SNR dort';

  @override
  String get ping_snrBack => 'SNR zurück';

  @override
  String get ping_loss => 'Verloren';

  @override
  String ping_running(int done, int total) {
    return 'Ping $done von $total…';
  }

  @override
  String ping_start(int count) {
    return '$count-mal pingen';
  }

  @override
  String get ping_results => 'Proben';

  @override
  String get ping_noReply => 'Keine Antwort';

  @override
  String get ping_noReplyNote =>
      'Keine Antwort beweist nicht, dass der Repeater ausgefallen ist. Die Anfrage oder ihre Antwort kann durch Rauschen oder eine Kollision verloren gehen. Versuche es erneut oder teste von einem anderen Ort.';

  @override
  String ping_resultLine(String ms, String snr) {
    return '$ms ms · SNR dort $snr';
  }

  @override
  String get ping_explainer =>
      'Jede Probe ist eine Pfadverfolgung über einen Hop: Der Repeater notiert, wie gut er dich gehört hat, und sendet es zurück. Funktioniert mit Repeatern, die dein Funkgerät direkt hört.';

  @override
  String get hunt_title => 'Antennensuche';

  @override
  String get hunt_toolSubtitle =>
      'Große Live-Signalanzeige, die schneller klickt, je stärker das Signal';

  @override
  String get whoRepeat_title => 'Funknachbarn';

  @override
  String get whoRepeat_subtitle =>
      'Jeder Knoten, den dein Funkgerät direkt hört, die stärksten zuerst';

  @override
  String get whoRepeat_emptyTitle => 'Noch keine Funknachbarn';

  @override
  String get whoRepeat_empty =>
      'Knoten, die dein Funkgerät direkt hört, erscheinen hier, sobald es Verkehr empfängt. Lass die App geöffnet, während das Funkgerät an ist, dann füllt sich die Liste.';

  @override
  String get hunt_noSignal => 'Noch kein Signal';

  @override
  String get hunt_noReply => 'Keine Antwort – bewege oder drehe die Antenne';

  @override
  String get hunt_heardHere => 'dB hier gehört';

  @override
  String get hunt_best => 'Bester';

  @override
  String get hunt_sound => 'Klicken, je stärker es wird';

  @override
  String get hunt_soundHint =>
      'Mit Vibration bei jedem Klick, damit du ohne Hinsehen ausrichten kannst.';

  @override
  String get hunt_stop => 'Stopp';

  @override
  String get hunt_start => 'Suche starten';

  @override
  String get hunt_explainer =>
      'Prüft den Repeater etwa einmal pro Sekunde. Richte eine Richtantenne aus oder geh herum: Die Zahl zeigt, wie gut dein Funkgerät ihn hört.';

  @override
  String get settings_refreshRate => 'Aktualisierungsrate';

  @override
  String get settings_refreshFast => 'Schnell';

  @override
  String get settings_refreshNormal => 'Normal';

  @override
  String get settings_refreshSlow => 'Langsam';

  @override
  String get settings_refreshFastHint =>
      'Akku jede Minute, GPS alle 30 s. Frischere Werte, mehr Akkuverbrauch.';

  @override
  String get settings_refreshNormalHint =>
      'Akku alle 2 Minuten, GPS jede Minute.';

  @override
  String get settings_refreshSlowHint =>
      'Akku alle 6 Minuten, GPS alle 3 Minuten. Spart Akku.';

  @override
  String get settings_refreshSaverOn =>
      'Der Akkusparmodus ist an und bestimmt das Tempo (Akku alle 10 Minuten).';

  @override
  String get reach_check => 'Beobachter-Reichweite prüfen';

  @override
  String get reach_title => 'Beobachter-Reichweite';

  @override
  String get reach_noHash =>
      'Diese Nachricht lässt sich noch nicht nachschlagen: Kein Repeater hat sie an dein Funkgerät zurückgesendet, daher ist die Paket-ID unbekannt.';

  @override
  String get reach_unreachable =>
      'Analysator nicht erreichbar. Prüfe die Internetverbindung oder die Analysator-Adresse in den Einstellungen.';

  @override
  String get reach_none =>
      'Noch kein Beobachter hat sie gehört. Beobachter laden kurz nach dem Empfang hoch, prüfe in einer Minute erneut.';

  @override
  String get reach_observers => 'Beobachter';

  @override
  String get reach_maxHops => 'max. Hops';

  @override
  String get reach_bestSnr => 'bester SNR';

  @override
  String reach_hops(int count) {
    return '$count Hops entfernt';
  }

  @override
  String get reach_explainer =>
      'Vom Online-Analysator: Beobachter, die dieses Paket gehört und hochgeladen haben.';

  @override
  String get reach_checkAgain => 'Erneut prüfen';

  @override
  String get analyzer_title => 'Online-Analysator';

  @override
  String get analyzer_url => 'Analysator-Adresse';

  @override
  String get analyzer_urlHint =>
      'Ein CoreScope-Analysator (https://). Nimm den für deine Region.';

  @override
  String get analyzer_reset => 'Standard';

  @override
  String get analyzer_hint =>
      'Damit wird geprüft, welche Beobachter deine Nachrichten gehört haben. Eine Prüfung sendet nur die Paket-ID.';

  @override
  String get analyzer_hopLookup => 'Unbekannte Repeater online benennen';

  @override
  String get analyzer_hopLookupHint =>
      'Wenn eine Repeater-ID nicht in deinen Kontakten ist, wird der Analysator nach dem Namen gefragt. Es werden nur die kurzen IDs gesendet. Ein Name mit „?“ bedeutet, dass sich mehrere Repeater die ID teilen.';

  @override
  String discovered_tray(int count) {
    return 'In der Nähe gehörte Kanäle: $count';
  }

  @override
  String get discovered_title => 'In der Nähe gehört, nicht beigetreten';

  @override
  String discovered_heard(int count, String time) {
    return '$count× gehört · zuletzt $time';
  }

  @override
  String get discovered_ignore => 'Ignorieren';

  @override
  String get discovered_ignoreAll => 'Alle ignorieren';

  @override
  String get discovered_joinAll => 'Allen beitreten';

  @override
  String get discovered_explainer =>
      'Das sind öffentliche Kanäle aus dem Kanalverzeichnis, auf denen dein Funkgerät Verkehr gehört hat. Jeder wurde durch Entschlüsseln einer Nachricht bestätigt. Ignorierte Kanäle bleiben ausgeblendet.';

  @override
  String get mqtt_presetMeshRank => 'MeshRank (Community)';

  @override
  String get mqtt_presetMeshRankNote =>
      'MeshRank ist eine von der Community betriebene MeshCore-Netzwerkrangliste, kein Teil von NOTORYX und nicht von ihm empfohlen. Ohne Anmeldung: Pakete werden unter dem Schlüssel und Regionscode deines Funkgeräts geteilt, erst wenn du das Teilen einschaltest.';

  @override
  String get pathFilter_title => 'Pfadbreiten-Filter';

  @override
  String get pathFilter_firmwareNote =>
      'Braucht Repeater-Firmware mit Weiterleitungsregeln (mikecarper/MeshCore). Die offizielle MeshCore-Firmware lehnt diese Befehle ab.';

  @override
  String get pathFilter_width => 'Pfadbreite';

  @override
  String get pathFilter_anyWidth => 'Jede Breite';

  @override
  String pathFilter_bytes(int n) {
    return '$n-Byte-Pfade';
  }

  @override
  String get pathFilter_twoOrMore => '2 oder 3 Byte (2+)';

  @override
  String get pathFilter_path => 'Gilt für';

  @override
  String get pathFilter_radio => 'Funk-Floods';

  @override
  String get pathFilter_bridge => 'Brücke';

  @override
  String get pathFilter_cross => 'Übergang';

  @override
  String get pathFilter_bridgeCross => 'Brücke und Übergang';

  @override
  String get pathFilter_limit => 'Begrenzen statt verwerfen';

  @override
  String get pathFilter_limitOn =>
      'Leitet bis zu einer festen Anzahl pro Minute weiter.';

  @override
  String get pathFilter_drop =>
      'Passende Floods werden verworfen, nicht weitergeleitet.';

  @override
  String get pathFilter_perMinute => 'Pro Minute';

  @override
  String get pathFilter_rateInvalid => 'Gib 1 bis 65534 ein.';

  @override
  String get pathFilter_reviewNote =>
      'Das füllt nur die Befehlszeile aus. Prüfe sie und tippe dann auf Senden. Mit „get fr“ siehst du vorher bestehende Regeln.';

  @override
  String get pathFilter_useCommand => 'Befehl übernehmen';

  @override
  String get settings_linkPreviews => 'Linkvorschauen';

  @override
  String get settings_linkPreviewsHint =>
      'Zeigt den Titel eines Links in einer Nachricht. Standardmäßig aus: Das Abrufen der Seite verrät der Website deine IP-Adresse.';

  @override
  String get settings_shareNetworkStats => 'Netzwerkstatistik teilen';

  @override
  String get settings_shareNetworkStatsHint =>
      'Sendet alle paar Minuten an meshmayhem.org, wie viele Pakete dein Funkgerät gehört hat, das beste Signal, die meisten Hops und eine kurze verschlüsselte Kennung für jeden gehörten Knoten, für die Live-Netzwerkzahlen auf der Website. Niemals Nachrichten, Namen oder Standorte. Standardmäßig aus: Beim Senden erfährt die Website deine IP-Adresse.';

  @override
  String get guide_title => 'Feldhandbuch';

  @override
  String get guide_subtitle =>
      'Grundlagen, Akkus bei Kälte, Solar und Antennen';

  @override
  String get guide_secMesh => 'Ins Mesh kommen';

  @override
  String get guide_mesh1 =>
      'Dein Telefon spricht per Bluetooth, USB oder WLAN mit dem Funkgerät; das Funkgerät per LoRa mit dem Mesh. Nachrichten gehen auch ohne Mobilfunk.';

  @override
  String get guide_mesh2 =>
      'Repeater reichen Nachrichten weiter; jede Weitergabe ist ein Hop. Weniger Hops heißt schneller und zuverlässiger.';

  @override
  String get guide_mesh3 =>
      'Halte Nachrichten kurz und flute keine vollen Kanäle: Jede Nachricht nutzt gemeinsame Sendezeit.';

  @override
  String get guide_secCold => 'Akkus bei Kälte';

  @override
  String get guide_cold1 =>
      'Lade Lithium-Akkus nicht unter dem Gefrierpunkt (0 °C): Das schädigt sie dauerhaft.';

  @override
  String get guide_cold2 =>
      'Trag das Funkgerät in der Jacke. Kälte senkt die Kapazität, die zurückkommt, sobald der Akku warm ist.';

  @override
  String get guide_cold3 =>
      'Für feste Standorte in kaltem Klima kommt LiFePO4 besser zurecht als Lithium-Ionen; eine beheizte oder isolierte Box hilft beiden.';

  @override
  String get guide_secSolar => 'Solar für Repeater';

  @override
  String get guide_solar1 =>
      'Ein Repeater braucht sehr wenig Strom, doch plane Panel und Akku für deine dunkelste Winterwoche, nicht für einen Sommertag.';

  @override
  String get guide_solar2 =>
      'Richte das Panel zum Äquator aus und neige es im Winter steil; halte Schnee und Schatten fern.';

  @override
  String get guide_secAntenna => 'Antennen und Standort';

  @override
  String get guide_ant1 =>
      'Höhe schlägt Leistung: Ein Funkgerät ein paar Meter höher reicht viel weiter als eines auf dem Tisch.';

  @override
  String get guide_ant2 =>
      'Halte die Antenne senkrecht und fern von Metall und nutze eine für dein Band (z. B. 868 MHz in Europa).';

  @override
  String get guide_secMore => 'Mehr erfahren';

  @override
  String get guide_moreMeshcore => 'Das offizielle MeshCore-Projekt';

  @override
  String get guide_moreCascadia =>
      'Community-Anleitungen: Einstieg, Wardriving, Regionen, Solar';

  @override
  String get post_signed => 'Signiert';

  @override
  String get post_unverified => 'Nicht bestätigt';

  @override
  String post_signedKnown(String name) {
    return 'Signiert von $name, einem deiner Kontakte.';
  }

  @override
  String get post_signedUnknownKey =>
      'Signiert, aber von keinem deiner Kontakte. Füge den Absender als Kontakt hinzu, um zu sehen, wer es ist.';

  @override
  String get post_unverifiedHint =>
      'Mit diesem Beitrag kam eine Signatur, die nicht passt. Der Beitrag wurde vielleicht unterwegs verändert oder stammt nicht vom angegebenen Absender.';

  @override
  String get settings_signPosts => 'Alle meine Kanalbeiträge signieren';

  @override
  String get settings_signPostsHint =>
      'Ein SOS im Kanal wird immer signiert. Damit wird jeder Beitrag signiert, sodass andere NOTORYX-Nutzer sehen, dass er wirklich von dir ist. Jede Signatur ist ein zusätzliches Paket auf Sendung.';

  @override
  String get tools_search => 'Werkzeuge und Einstellungen suchen';

  @override
  String get tools_noMatches => 'Keine Werkzeuge passen zu deiner Suche.';

  @override
  String get tools_bot => 'Bot-Modus';

  @override
  String get tools_botHint =>
      'Automatische Antworten, Befehle und Wetterwarnungen in Kanälen';

  @override
  String get botChannels_title => 'Kanäle';

  @override
  String get botChannels_hint =>
      'Der Bot beantwortet Befehle auch in den eingeschalteten Kanälen, im selben Kanal. Abwesenheitsantworten sendet er dort nie.';

  @override
  String get botChannels_none => 'Noch keine Kanäle auf diesem Funkgerät.';

  @override
  String get advert_zeroHopHint =>
      'Nur Funkgeräte, die dich direkt hören. Repeater leiten es nicht weiter.';

  @override
  String get advert_floodHint =>
      'Repeater verbreiten es im ganzen Mesh. Braucht mehr Sendezeit.';

  @override
  String get radioPresets_custom => 'Benutzerdefiniert';

  @override
  String get radioPresets_search => 'Voreinstellungen suchen';

  @override
  String get radioPresets_suggested => 'Empfohlen für deine Region';

  @override
  String get radioPresets_community => 'Community-Voreinstellungen';

  @override
  String get radioPresets_hint =>
      'Das sind die von der MeshCore-Community empfohlenen Voreinstellungen. Wähle die deines lokalen Mesh. Sie setzt Frequenz, Bandbreite, Spreizfaktor und Coderate; deine Sendeleistung bleibt.';

  @override
  String get mySensors_title => 'Sensoren';

  @override
  String get mySensors_refresh => 'Sensoren lesen';

  @override
  String get mySensors_reading => 'Sensoren des Funkgeräts werden gelesen…';

  @override
  String get mySensors_failed =>
      'Das Funkgerät hat nicht geantwortet. Tippe auf Aktualisieren.';

  @override
  String get mySensors_none => 'Keine Sensorwerte vom Funkgerät.';

  @override
  String get activeChannels_title => 'Online aktiv';

  @override
  String activeChannels_messages(int count) {
    return '$count Nachrichten';
  }

  @override
  String activeChannels_source(String host) {
    return 'Kanäle, die genutzt werden, laut den Beobachtern von $host. Wechsle den Analysator in den Einstellungen für deine Region.';
  }

  @override
  String get fieldOps_checkInChannelLabel => 'Check-ins auch an Kanal';

  @override
  String get fieldOps_checkInChannelHint =>
      'Mit dem Schlüssel deines Funkgeräts signiert, damit andere im Kanal sehen, dass es wirklich von dir ist. Reisekontakte bekommen es weiterhin direkt.';

  @override
  String get channels_regionUnknown => 'Regional';

  @override
  String channels_regionSemantics(String region) {
    return 'An Region $region gesendet';
  }

  @override
  String get channels_regionUnknownSemantics =>
      'An eine Region gesendet, die die App nicht kennt';

  @override
  String get timeline_title => 'Zeitleiste';

  @override
  String get timeline_toolSubtitle =>
      'Nachrichten, neue Knoten, Signaländerungen und Orte in einem Verlauf';

  @override
  String get timeline_refresh => 'Neu laden';

  @override
  String get timeline_search => 'Zeitleiste durchsuchen';

  @override
  String get timeline_kindMessages => 'Nachrichten';

  @override
  String get timeline_kindNodes => 'Neue Knoten';

  @override
  String get timeline_kindSignal => 'Signal';

  @override
  String get timeline_kindPlaces => 'Orte';

  @override
  String timeline_messageFrom(String sender, String where) {
    return '$sender in $where';
  }

  @override
  String timeline_nodeJoined(String name) {
    return 'Zum ersten Mal gehört: $name';
  }

  @override
  String timeline_signalUp(String name, String from, String to) {
    return '$name: Signal stieg von $from auf $to dB';
  }

  @override
  String timeline_signalDown(String name, String from, String to) {
    return '$name: Signal fiel von $from auf $to dB';
  }

  @override
  String timeline_placeSaved(String name) {
    return 'Ort gespeichert: $name';
  }

  @override
  String timeline_placeShared(String sender, String where) {
    return '$sender hat einen Ort in $where geteilt';
  }

  @override
  String get timeline_empty =>
      'Noch nichts. Hier erscheinen Nachrichten, neu gehörte Knoten, Signaländerungen und Orte.';

  @override
  String get wardrive_title => 'Wardrive';

  @override
  String get wardrive_hint =>
      'Von deinem Standort pingen und kartieren, welche Repeater dich hören';

  @override
  String get wardrive_start => 'Start';

  @override
  String get wardrive_stop => 'Stopp';

  @override
  String get wardrive_pings => 'Pings';

  @override
  String get wardrive_heard => 'gehört';

  @override
  String get wardrive_pinging => 'Pingt…';

  @override
  String get wardrive_waitPosition =>
      'Warte auf GPS-Position vom Telefon oder Funkgerät.';

  @override
  String get wardrive_waitRadio => 'Verbinde ein Funkgerät, um zu pingen.';

  @override
  String get wardrive_history => 'Verlauf';

  @override
  String get wardrive_noSessions => 'Noch keine Fahrten.';

  @override
  String wardrive_sessionSummary(int pings, int heard) {
    return '$pings Pings · $heard gehört';
  }

  @override
  String get wardrive_delete => 'Löschen';

  @override
  String get wardrive_recentre => 'Zu meiner Position';

  @override
  String get wardrive_youAreHere => 'Sie sind hier';

  @override
  String get wardrive_backToLive => 'Zurück zur laufenden Fahrt';

  @override
  String get wardrive_noReplies => 'Kein Repeater hat diesen Ping gehört.';

  @override
  String wardrive_replyDetail(String there, String here) {
    return 'Hörte dich mit $there dB · du hörtest ihn mit $here dB';
  }

  @override
  String get wardrive_explainer =>
      'Jeder Ping ist eine Discover-Anfrage ohne Weiterleitung: Nur Repeater in direkter Reichweite antworten, nichts wird in einen Kanal gepostet. Positionen kommen vom GPS des Telefons, sonst vom Funkgerät.';

  @override
  String get mapTelemetry_policy =>
      'Gespeicherte Messwerte werden nach 1 Stunde abgeblendet und nach 24 Stunden ausgeblendet. Aktualisieren sendet eine Anfrage; der Knoten muss Telemetrie erlauben und Sensoren erfordern eventuell eine Anmeldung. Die Karte fordert keine automatischen Updates an.';

  @override
  String get autoConnect_title => 'Automatisch mit meinem Funkgerät verbinden';

  @override
  String get autoConnect_hint =>
      'Beim Öffnen der App ohne Tippen wieder mit dem letzten Funkgerät verbinden. Ist es noch nicht in Reichweite, wird es mehrmals versucht.';

  @override
  String get networks_title => 'Netze';

  @override
  String get networks_hint => 'Netze in der Nähe suchen und protokollieren';

  @override
  String get networks_yourNetwork => 'Dein Netz';

  @override
  String get networks_scanTitle => 'Nach Netzen suchen';

  @override
  String get networks_scanExplainer =>
      'Dein Funkgerät hört nur Netze mit genau seinen Einstellungen. Ein Suchlauf schaltet es deshalb nacheinander auf jedes um, hört zu und schaltet zurück. Währenddessen bist du nicht in deinem Mesh.';

  @override
  String get networks_listenFor => 'Pro Netz zuhören';

  @override
  String networks_choose(int count) {
    return 'Zu suchende Netze: $count';
  }

  @override
  String get networks_suggested => 'Vorschläge';

  @override
  String get networks_start => 'Suche starten';

  @override
  String get networks_cancel => 'Suche stoppen';

  @override
  String networks_listening(String name, int step, int steps) {
    return 'Höre auf $name ($step von $steps)';
  }

  @override
  String get networks_blockNoRadio => 'Verbinde ein Funkgerät zum Suchen.';

  @override
  String get networks_blockSettings =>
      'Warte auf die Einstellungen des Funkgeräts.';

  @override
  String get networks_blockSos =>
      'Nicht während eines SOS: Ein Suchlauf nimmt dich aus dem Mesh.';

  @override
  String get networks_blockTrip =>
      'Nicht während einer Tour: Ein Suchlauf nimmt dich aus dem Mesh.';

  @override
  String get networks_nearby => 'Netze in der Nähe';

  @override
  String get networks_nothingYet =>
      'Noch keine Netze gehört. Starte einen Suchlauf.';

  @override
  String networks_heardSummary(int nodes, int packets, String snr) {
    return 'Knoten $nodes · Pakete $packets · SNR $snr dB';
  }

  @override
  String networks_lastHeard(String time) {
    return 'Zuletzt gehört $time';
  }

  @override
  String networks_timesHeard(int count) {
    return 'Mal gehört: $count';
  }

  @override
  String get networks_saved => 'Gespeicherte Netze';

  @override
  String get networks_noSaved => 'Noch keine gespeicherten Netze.';

  @override
  String get networks_add => 'Netz hinzufügen';

  @override
  String get networks_join => 'Beitreten';

  @override
  String networks_joinConfirm(String name) {
    return 'Funkgerät auf $name umstellen? Du verlässt dein aktuelles Netz. Die Sendeleistung bleibt gleich.';
  }

  @override
  String networks_joined(String name) {
    return 'Dein Funkgerät ist jetzt auf $name.';
  }

  @override
  String get networks_log => 'Netzprotokoll';

  @override
  String get networks_logEmpty => 'Noch nichts protokolliert.';

  @override
  String get networks_showMap => 'Karte';

  @override
  String get networks_exportCsv => 'CSV exportieren';

  @override
  String get networks_exportGpx => 'GPX exportieren';

  @override
  String get networks_clearLog => 'Protokoll leeren';

  @override
  String get networks_clearLogConfirm => 'Alle protokollierten Netze löschen?';

  @override
  String get networks_name => 'Name';

  @override
  String get networks_invalid =>
      'Prüfe die Einstellungen: Sie liegen außerhalb dessen, was MeshCore-Funkgeräte annehmen.';

  @override
  String get networks_nodesHeard => 'Gehörte Knoten';

  @override
  String get chat_resendNeedsRadio =>
      'Nicht gesendet: Verbinde dein Funkgerät und versuche es erneut. Die Nachricht bleibt erhalten.';

  @override
  String get quick_title => 'Schnellnachrichten';

  @override
  String get quick_ok => 'OK';

  @override
  String get quick_onMyWay => 'Bin unterwegs';

  @override
  String get quick_atCamp => 'Im Lager';

  @override
  String get quick_runningLate => 'Verspäte mich';

  @override
  String get quick_needHelp => 'Brauche Hilfe';

  @override
  String get quick_copyThat => 'Verstanden';

  @override
  String get quick_empty =>
      'Keine Schnellnachrichten. Tippe auf Bearbeiten, um eine hinzuzufügen.';

  @override
  String get quick_add => 'Neue Schnellnachricht';

  @override
  String get quick_reset => 'Auf Standard zurücksetzen';

  @override
  String get chat_stopRetrying => 'Wiederholen stoppen';

  @override
  String chat_addFirstBanner(String name) {
    return '$name kann deine Direktnachrichten erst lesen und beantworten, wenn er dich als Kontakt hinzugefügt hat. Falls nicht, sende dein Advert oder teile deinen Kontakt.';
  }

  @override
  String get map_goToMyPosition => 'Zu meiner Position';

  @override
  String get map_positionUnavailable =>
      'Deine Position ist nicht verfügbar. Schalte die Ortung ein oder setze die Position des Funkgeräts.';

  @override
  String get contact_forgetAdvert => 'Letztes Advert vergessen';

  @override
  String get contact_forgetAdvertHint =>
      'Wenn die Adverts dieses Knotens nach einem Zurücksetzen seiner Uhr nicht mehr aktualisiert werden, lässt Letztes Advert vergessen das nächste durch.';

  @override
  String get contact_forgetAdvertDone =>
      'Erledigt. Das nächste Advert dieses Knotens wird angenommen.';

  @override
  String get networks_modeQuick => 'Schnell';

  @override
  String get networks_modeThorough => 'Gründlich';

  @override
  String get networks_modeQuickHint =>
      'Sendet in jedem Netz einen kurzen Ping ohne Weiterleitung und hört ein paar Sekunden zu. Findet Netze mit einem Repeater in Reichweite.';

  @override
  String get networks_modeThoroughHint =>
      'Hört nur zu, länger pro Netz. Sendet nichts und findet auch Netze ohne Repeater in Reichweite, wenn jemand sendet.';

  @override
  String networks_estimate(String time) {
    return 'etwa $time';
  }

  @override
  String discoveredContacts_selected(int count) {
    return '$count ausgewählt';
  }

  @override
  String get discoveredContacts_selectAll => 'Alle auswählen';

  @override
  String get discoveredContacts_addSelected => 'Auswahl hinzufügen';

  @override
  String discoveredContacts_addAllShown(int count) {
    return 'Alle angezeigten hinzufügen ($count)';
  }

  @override
  String discoveredContacts_addManyTitle(int count) {
    return '$count Kontakte hinzufügen?';
  }

  @override
  String discoveredContacts_roomLeft(int room) {
    return 'Dein Funkgerät hat Platz für $room weitere Kontakte.';
  }

  @override
  String discoveredContacts_roomLimit(int room, int count) {
    return 'Dein Funkgerät hat Platz für $room weitere Kontakte, daher werden nur die ersten $room von $count hinzugefügt.';
  }

  @override
  String discoveredContacts_adding(int done, int total) {
    return 'Füge $done von $total hinzu…';
  }

  @override
  String discoveredContacts_addedMany(int count) {
    return 'Kontakte hinzugefügt: $count';
  }

  @override
  String discoveredContacts_addedSome(int added, int failed) {
    return 'Kontakte hinzugefügt: $added. Nicht hinzugefügt: $failed.';
  }

  @override
  String get discoveredContacts_radioFull =>
      'Die Kontaktliste deines Funkgeräts ist voll. Entferne zuerst einige Kontakte.';

  @override
  String get fieldIntel_radioNow => 'Funkgerät gerade';

  @override
  String get fieldIntel_noRadio => 'Verbinde dein Funkgerät für Live-Werte.';

  @override
  String get fieldIntel_noise => 'Rauschen dBm';

  @override
  String get fieldIntel_lastSnr => 'letzter SNR';

  @override
  String get fieldIntel_lastRssi => 'letzter RSSI';

  @override
  String get fieldIntel_battery => 'Akku V';

  @override
  String fieldIntel_airtime(String sent, String received) {
    return 'Sendezeit seit dem Start des Funkgeräts: gesendet $sent, empfangen $received';
  }

  @override
  String get fieldIntel_whoAround => 'Wer ist in der Nähe';

  @override
  String get fieldIntel_m15 => '15 Min.';

  @override
  String get fieldIntel_h1 => '1 Stunde';

  @override
  String get fieldIntel_h24 => '24 Stunden';

  @override
  String get fieldIntel_older => 'Älter';

  @override
  String get fieldIntel_lastHour => 'Letzte Stunde';

  @override
  String get fieldIntel_chartHint =>
      'Wann jeder Knoten zuletzt gehört wurde, stündlich über den letzten Tag. Tippe auf einen Balken, um zu sehen, wer.';

  @override
  String get fieldIntel_mix => 'Knotenarten';

  @override
  String get fieldIntel_reach => 'Reichweite';

  @override
  String get fieldIntel_hops1 => '1 Hop';

  @override
  String get fieldIntel_hops2 => '2 Hops';

  @override
  String get fieldIntel_hops3 => '3+ Hops';

  @override
  String get fieldIntel_noRoute => 'Noch keine Route';

  @override
  String get fieldIntel_distance => 'Nächste und fernste';

  @override
  String get fieldIntel_noneLocated =>
      'Keiner deiner Kontakte hat eine Position.';

  @override
  String get fieldIntel_noPosition =>
      'Dein Funkgerät hat noch keine Position, daher lassen sich keine Entfernungen berechnen.';

  @override
  String get fieldIntel_bestRepeaters => 'Beste direkt gehörte Repeater';

  @override
  String get fieldIntel_noneDirect =>
      'In den letzten 30 Minuten wurde kein Repeater direkt gehört.';

  @override
  String get fieldIntel_attention => 'Braucht Aufmerksamkeit';

  @override
  String get fieldIntel_allGood => 'Nichts braucht Aufmerksamkeit.';

  @override
  String fieldIntel_lowBattery(String volts) {
    return 'Akku schwach: $volts V';
  }

  @override
  String fieldIntel_quietFavorite(String ago) {
    return 'Favorit nicht gehört seit $ago';
  }

  @override
  String get fieldIntel_moreTools => 'Weitere Werkzeuge';

  @override
  String fieldIntel_nodeCount(int count) {
    return 'Knoten: $count';
  }

  @override
  String get fieldIntel_none => 'Keine Knoten.';

  @override
  String fieldIntel_lastHeard(String ago) {
    return 'Zuletzt gehört $ago';
  }

  @override
  String get fieldIntel_showOnMap => 'Auf Karte zeigen';

  @override
  String get fieldIntel_openChat => 'Chat öffnen';

  @override
  String get repeaterTools_login => 'Anmelden';

  @override
  String get repeaterTools_heardDirect => 'Direkt gehört';

  @override
  String get repeaterTools_filterAll => 'Alle';

  @override
  String get repeaterTools_filterLowBattery => 'Akku schwach';

  @override
  String get repeaterTools_hint =>
      'Tippe auf einen Repeater für Details und melde dich dort an für Status, Nachbarn, Telemetrie und Befehlszeile.';

  @override
  String get repeaterTools_noneMatch => 'Keine Repeater hier.';

  @override
  String get repeaterTools_toolsTitle => 'Werkzeuge';

  @override
  String get repeaterTools_regionSetupHint =>
      'Finde den Regionsbaum deiner Gegend und kopiere seine Befehle';

  @override
  String get routes_failingOnly => 'Nur fehlgeschlagene Routen';

  @override
  String get routes_contactDetails => 'Kontaktdetails';

  @override
  String get links_contactTitle => 'Kontakt hinzufügen?';

  @override
  String get links_importAdvert => 'Diesen Kontakt zum Funkgerät hinzufügen?';

  @override
  String get links_connectFirst =>
      'Verbinde zuerst dein Funkgerät und öffne den Link dann erneut.';

  @override
  String get links_added => 'Kontakt hinzugefügt';

  @override
  String get links_notContact => 'Dieser Link ist kein MeshCore-Kontakt.';

  @override
  String get radioBuzzer_title => 'Summer des Funkgeräts';

  @override
  String get radioBuzzer_hint =>
      'Das Funkgerät piept bei neuen Nachrichten. Nur bei Funkgeräten mit Summer sichtbar.';

  @override
  String get radioBuzzer_failed =>
      'Das Funkgerät hat die Änderung nicht übernommen. Versuche es erneut.';

  @override
  String get appSettings_floodAttempts => 'Flood-Versuche';

  @override
  String get appSettings_floodAttemptsSubtitle =>
      'Zusätzliche Versuche als Flood, wenn die direkten scheitern, falls sich die Route geändert hat. Jeder braucht mehr Sendezeit. 0 schaltet sie ab.';

  @override
  String get pathGraph_you => 'Du';

  @override
  String pathGraph_relayed(int count) {
    return '$count Nachrichten weitergeleitet';
  }

  @override
  String get pathGraph_ambiguousNote =>
      'Diese kurze ID passt zu mehr als einem Repeater und lässt sich keinem eindeutig zuordnen.';

  @override
  String get pathGraph_comesFrom => 'Kommt von';

  @override
  String get pathGraph_goesTo => 'Geht zu';

  @override
  String get pathGraph_repeaterDetails => 'Repeater-Details';

  @override
  String get pathGraph_days7 => '7 Tage';

  @override
  String get pathGraph_empty =>
      'In diesem Zeitraum noch keine Kanalnachrichten-Pfade. Pfade werden aus empfangenen Kanalnachrichten gesammelt, solange die Nachrichtenverfolgung an ist.';

  @override
  String pathGraph_summary(int paths, int repeaters) {
    return '$paths Pfade gehört · $repeaters Repeater';
  }

  @override
  String get pathGraph_hashOnly =>
      'Jeder Hop wird mit seinem Hash-Präfix gezeigt, oder mit dem Namen, wenn du den Repeater kennst.';

  @override
  String pathGraph_matched(int count) {
    return '$count kurze (1-Byte-)Hops über längere Pfade einem bestimmten Repeater zugeordnet.';
  }

  @override
  String pathGraph_matchedAmbiguous(int matched, int ambiguous) {
    return '$matched kurze (1-Byte-)Hops über längere Pfade einem bestimmten Repeater zugeordnet · $ambiguous weiterhin mehrdeutig (mit ? markiert).';
  }

  @override
  String get pathGraph_chartHint =>
      'Links: weiter entfernte Repeater. Rechts: du. Die Bandbreite zeigt, wie viele Nachrichten diesen Hop nahmen. Tippe auf ein Kästchen, um den Repeater zu sehen.';

  @override
  String get pathGraph_busiest => 'Meistgenutzte Repeater';

  @override
  String pathGraph_chartSemantics(String name, int count) {
    return 'Pfadgraph. Meistgenutzter Repeater $name, $count Nachrichten weitergeleitet.';
  }

  @override
  String diag_copied(String label) {
    return 'Kopiert: $label';
  }

  @override
  String get diag_noChannels => 'Keine Kanäle auf diesem Funkgerät.';

  @override
  String get diag_tapToCopy =>
      'Tippe auf einen Wert, um ihn zu kopieren. Zum Aktualisieren nach unten ziehen.';

  @override
  String get diag_storage => 'Speicher';

  @override
  String diag_storageValue(int used, int total) {
    return '$used von $total KB';
  }

  @override
  String get rxLog_title => 'RX-Protokoll';

  @override
  String get rxLog_hint => 'Jedes Paket, das dein Funkgerät empfängt, live';

  @override
  String get rxLog_empty =>
      'Noch keine Pakete. Pakete, die dein Funkgerät empfängt, erscheinen hier, sobald sie ankommen.';

  @override
  String get rxLog_note =>
      'Nur im Speicher, die letzten 2.000 Pakete. Nichts wird gespeichert oder gesendet.';

  @override
  String get rxLog_pause => 'Pause';

  @override
  String get rxLog_resume => 'Fortsetzen';

  @override
  String get rxLog_export => 'Als CSV exportieren';

  @override
  String get rxLog_clearConfirm => 'RX-Protokoll leeren?';

  @override
  String rxLog_count(int shown, int total) {
    return '$shown angezeigt · $total empfangen';
  }

  @override
  String get rxLog_paused => 'Pausiert: neue Pakete werden nicht protokolliert';

  @override
  String get rxLog_kindAll => 'Alle';

  @override
  String get rxLog_kindAdvert => 'Adverts';

  @override
  String get rxLog_kindChannel => 'Kanal';

  @override
  String get rxLog_kindDirect => 'Direkt';

  @override
  String get rxLog_kindAck => 'ACKs';

  @override
  String get rxLog_kindPath => 'Pfade';

  @override
  String get rxLog_kindTrace => 'Traces';

  @override
  String get rxLog_kindControl => 'Steuerung';

  @override
  String get rxLog_kindOther => 'Sonstige';

  @override
  String get rxLog_routeFlood => 'Flood';

  @override
  String get rxLog_routeDirect => 'Direkte Route';

  @override
  String get rxLog_heardDirectly => 'Direkt empfangen';

  @override
  String rxLog_hops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hops',
      one: '1 Hop',
    );
    return '$_temp0';
  }

  @override
  String rxLog_bytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bytes',
      one: '1 Byte',
    );
    return '$_temp0';
  }

  @override
  String get rxLog_own => 'Dein Funkgerät';

  @override
  String rxLog_signal(String snr, int rssi) {
    return 'SNR $snr · $rssi dBm';
  }

  @override
  String get rxLog_signalTitle => 'Signal';

  @override
  String get rxLog_route => 'Route';

  @override
  String get rxLog_path => 'Pfad';

  @override
  String get rxLog_payloadType => 'Nutzlasttyp';

  @override
  String get rxLog_hash => 'Paket-Hash';

  @override
  String get rxLog_raw => 'Rohpaket';

  @override
  String get rxLog_copyHex => 'Hex kopieren';

  @override
  String get deliv_title => 'Zustelldetails';

  @override
  String get deliv_note =>
      'Ermittelt aus dem, was mit dieser Nachricht gespeichert ist.';

  @override
  String get deliv_queued => 'In Warteschlange';

  @override
  String get deliv_sent => 'Von deinem Funkgerät gesendet';

  @override
  String get deliv_notSent => 'Nicht von deinem Funkgerät übernommen';

  @override
  String get deliv_attempts => 'Versuche';

  @override
  String deliv_attemptsValue(int made, int total) {
    return '$made von $total';
  }

  @override
  String deliv_plan(int direct, int flood) {
    return 'Plan: $direct direkt, dann $flood per Flood';
  }

  @override
  String get deliv_lastRoute => 'Letzte Route';

  @override
  String get deliv_routeFlood => 'Flood über alle Repeater';

  @override
  String get deliv_routeNeighbor => 'Direkt, ohne Repeater';

  @override
  String deliv_routeVia(String path) {
    return 'Direkt über $path';
  }

  @override
  String get deliv_confirmed => 'Empfang bestätigt';

  @override
  String deliv_tripTime(String seconds) {
    return 'Umlaufzeit $seconds s';
  }

  @override
  String get deliv_waiting => 'Warte auf Bestätigung';

  @override
  String get deliv_noConfirm => 'Keine Bestätigung';

  @override
  String deliv_lastHeard(String name) {
    return '$name zuletzt gehört';
  }

  @override
  String deliv_hoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'vor $hours Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String deliv_vDelivered(String name) {
    return 'Zugestellt. $name hat es bestätigt.';
  }

  @override
  String deliv_vDeliveredFlood(String name) {
    return 'Per Flood zugestellt, nachdem die direkten Versuche fehlschlugen. Die gespeicherte Route zu $name ist vielleicht veraltet.';
  }

  @override
  String deliv_vPending(int attempt, int total) {
    return 'Wird noch versucht: Versuch $attempt von $total.';
  }

  @override
  String get deliv_vNotSent =>
      'Dein Funkgerät hat diese Nachricht nie übernommen. Prüfe die Verbindung und versuche es erneut.';

  @override
  String deliv_vQuiet(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    return 'Keine Bestätigung. $name wurde seit $_temp0 nicht gehört und ist vielleicht außer Reichweite oder ausgeschaltet.';
  }

  @override
  String get deliv_vNoFlood =>
      'Keine Bestätigung über die gespeicherte Route, und Flood-Versuche sind aus. Schalte sie unter Einstellungen → App-Einstellungen → Nachrichten ein oder versuche es erneut.';

  @override
  String get deliv_vNoAck =>
      'Keine Bestätigung über irgendeine Route. Vielleicht außer Reichweite, oder die Bestätigung kam nicht bis zu dir zurück.';

  @override
  String get favReturn_setting => 'Favoriten wieder in Reichweite';

  @override
  String get favReturn_settingHint =>
      'Benachrichtigen, wenn ein Favorit nach einer Funkstille wieder zu hören ist';

  @override
  String get favReturn_off => 'Aus';

  @override
  String favReturn_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count Stunden',
      one: 'Nach 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get favReturn_title => 'Wieder in Reichweite';

  @override
  String favReturn_body(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    return '$name nach $_temp0 Funkstille wieder zu hören';
  }

  @override
  String get batteryOpt_title => 'Akku-Optimierung';

  @override
  String get batteryOpt_off =>
      'Für NOTORYX Core aus, damit Benachrichtigungen auch im Hintergrund funktionieren.';

  @override
  String get batteryOpt_on =>
      'An. Android kann die App im Hintergrund beenden, sodass SOS-, Check-in- und Nachrichtenhinweise verspätet kommen oder ausbleiben.';

  @override
  String get batteryOpt_fix => 'Ausschalten';

  @override
  String block_sender(String name) {
    return '$name blockieren';
  }

  @override
  String get block_confirmBody =>
      'Kanalnachrichten dieser Person werden auf diesem Gerät ausgeblendet und lösen keine Benachrichtigung aus. Sie sieht deine Nachrichten weiterhin. Du kannst die Blockierung in den Einstellungen aufheben.';

  @override
  String get block_action => 'Blockieren';

  @override
  String block_done(String name) {
    return '$name blockiert';
  }

  @override
  String get mention_suggestions => 'Namensvorschläge';

  @override
  String get block_listTitle => 'Blockierte Absender';

  @override
  String get block_listHint =>
      'Nachrichten von diesen Namen werden in Kanälen ausgeblendet und lösen nie eine Benachrichtigung aus.';

  @override
  String get block_listEmpty => 'Niemand ist blockiert.';

  @override
  String get block_unblock => 'Freigeben';

  @override
  String block_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blockiert',
      one: '1 blockiert',
      zero: 'Niemand blockiert',
    );
    return '$_temp0';
  }

  @override
  String contactTable_nearlyFull(int percent) {
    return 'Kontaktliste des Funkgeräts zu $percent% voll';
  }

  @override
  String get contactTable_full => 'Kontaktliste des Funkgeräts ist voll';

  @override
  String contactTable_count(int used, int max) {
    return '$used von $max Kontakten';
  }

  @override
  String get contactTable_overwriteHint =>
      'Wenn sie voll ist, ersetzt das Funkgerät den am längsten nicht gehörten Kontakt. Favoriten bleiben erhalten.';

  @override
  String get contactTable_stopHint =>
      'Wenn sie voll ist, fügt das Funkgerät keine neu gehörten Kontakte mehr hinzu.';

  @override
  String get contactTable_removeNone => 'Remove contacts';

  @override
  String get contactTable_sheetBodyShort => 'Favorites aren\'t listed.';

  @override
  String get contactTable_sortOldest => 'Oldest first';

  @override
  String get contactTable_sortName => 'Name';

  @override
  String get contactTable_sortType => 'Type';

  @override
  String get contactTable_selectOlder => 'Select not heard for:';

  @override
  String get contactTable_clearSelection => 'Clear';

  @override
  String get contactTable_autoHint =>
      'Favorites and chats with unread messages are kept.';

  @override
  String get contactTable_freeUp => 'Platz schaffen';

  @override
  String get contactTable_sheetBody =>
      'Am längsten nicht gehörte zuerst. Favoriten werden nicht aufgeführt.';

  @override
  String contactTable_lastHeard(String when) {
    return 'Zuletzt gehört $when';
  }

  @override
  String contactTable_remove(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte entfernen',
      one: '1 Kontakt entfernen',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_confirmBody =>
      'Sie werden vom Funkgerät entfernt und ihre Nachrichten auf diesem Gerät gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String contactTable_removed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kontakte entfernt',
      one: '1 Kontakt entfernt',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_noneToSuggest =>
      'Alle Kontakte sind Favoriten, daher gibt es keine Vorschläge.';

  @override
  String get adminWait_waiting => 'Warte auf Antwort';

  @override
  String adminWait_retrying(int attempt, int total) {
    return 'Noch keine Antwort. Neuer Versuch ($attempt von $total)';
  }

  @override
  String adminWait_direct(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Direkt, $hops Hops',
      one: 'Direkt, 1 Hop',
      zero: 'Direkt',
    );
    return '$_temp0';
  }

  @override
  String adminWait_upTo(int seconds) {
    return 'bis zu $seconds s';
  }

  @override
  String get theme_descBlackout =>
      'Mattschwarz, Stahl und Frost. Der NOTORYX-Look';

  @override
  String get theme_descTactical => 'Oliv, Gunmetal und Erdtöne';

  @override
  String get theme_descOkabeIto => 'Farbenblind-sicher, sehr klar';

  @override
  String get theme_descNightOps =>
      'Gedämpftes Rot auf Fast-Schwarz für wenig Licht';

  @override
  String get theme_descSeasonal => 'Wechselt mit Jahreszeiten und Feiertagen';

  @override
  String get theme_descHoliday =>
      'Weihnachtsmann, Elf, Schneemann und Freunde im Schnee';

  @override
  String get theme_selected => 'Ausgewählt';

  @override
  String get theme_customBackdropNote =>
      'Dein eigener Hintergrund ist aktiv, daher ist der Hintergrund dieses Designs verdeckt.';

  @override
  String get theme_useThemeBackdrop => 'Design-Hintergrund';

  @override
  String get seasonal_season => 'Jahreszeit';

  @override
  String seasonal_auto(String season) {
    return 'Automatisch (jetzt $season)';
  }

  @override
  String get seasonal_autoHint =>
      'Folgt dem Datum deines Geräts, mit Jahreszeiten der Nordhalbkugel';

  @override
  String get season_spring => 'Frühling';

  @override
  String get season_summer => 'Sommer';

  @override
  String get season_autumn => 'Herbst';

  @override
  String get season_winter => 'Winter';

  @override
  String get season_halloween => 'Halloween';

  @override
  String get season_christmas => 'Weihnachten';

  @override
  String get season_valentine => 'Valentinstag';

  @override
  String get seasonal_holidays => 'Feiertagsfarben';

  @override
  String get seasonal_holidaysHint =>
      'Halloween, Weihnachten und Valentinstag an ihren Daten';

  @override
  String get coords_setting => 'Koordinatenformat';

  @override
  String get coords_decimal => 'Dezimalgrad';

  @override
  String get coords_dms => 'Grad, Minuten, Sekunden';

  @override
  String get coords_utm => 'UTM';

  @override
  String get coords_mgrs => 'MGRS';

  @override
  String get coords_copyTitle => 'Position kopieren';

  @override
  String coords_copied(String format) {
    return 'Als $format kopiert';
  }

  @override
  String pathHash_badge(int width) {
    return 'Route nutzt $width-Byte-Pfad-Hashes';
  }

  @override
  String pathHash_mismatch(int width) {
    return 'Dein Funkgerät nutzt $width Byte';
  }

  @override
  String get lite_qrPasteHint =>
      'Diese Version hat keinen Kamera-Scanner. Füge stattdessen den Text des QR-Codes ein.';

  @override
  String get lite_qrPasteLabel => 'Text des QR-Codes';

  @override
  String get theme_darkMode => 'Anderes Design im Dunkelmodus';

  @override
  String get theme_darkModeHint =>
      'Ein anderes Design verwenden, solange das Gerät im Dunkelmodus ist';

  @override
  String get theme_darkModeTheme => 'Design im Dunkelmodus';

  @override
  String get batteryWatch_title => 'Akku-Überwachung';

  @override
  String get batteryWatch_toolSubtitle => 'Repeater-Akkus der letzten 30 Tage';

  @override
  String get batteryWatch_empty =>
      'Noch keine Akkuwerte von Repeatern. Öffne Status oder Telemetrie eines Repeaters, dann werden seine Werte hier 30 Tage lang aufbewahrt.';

  @override
  String get batteryWatch_note =>
      'Die Werte stammen aus Status- und Telemetrie-Antworten, die du anforderst. Es wird nichts zusätzlich gesendet.';

  @override
  String get batteryWatch_statusLow => 'Akku schwach';

  @override
  String get batteryWatch_statusFalling => 'Fällt schnell';

  @override
  String get batteryWatch_statusQuiet => 'Kein aktueller Wert';

  @override
  String get batteryWatch_statusOk => 'Sieht gut aus';

  @override
  String get batteryWatch_statusUnknown => 'Noch nicht genug Werte';

  @override
  String batteryWatch_emptyIn(String days) {
    return 'Bei diesem Tempo in etwa $days Tagen leer';
  }

  @override
  String batteryWatch_trend(String volts) {
    return '$volts V pro Tag in der letzten Woche';
  }

  @override
  String batteryWatch_lastReading(String age) {
    return 'Letzter Wert: $age';
  }

  @override
  String batteryWatch_readings(int count) {
    return 'Werte in 30 Tagen: $count';
  }

  @override
  String get batteryWatch_history => 'Akkuverlauf';

  @override
  String batteryWatch_chartLabel(int count, String low, String high) {
    return 'Akkudiagramm: $count Werte, zwischen $low V und $high V';
  }

  @override
  String get batteryWatch_clear => 'Verlauf löschen';

  @override
  String get batteryWatch_unknownRepeater => 'Unbekannter Repeater';

  @override
  String get batteryWatch_cleared => 'Verlauf gelöscht';

  @override
  String get a11y_clear => 'Leeren';

  @override
  String get a11y_showOnMap => 'Auf Karte zeigen';

  @override
  String get a11y_showHide => 'Ein- oder ausblenden';

  @override
  String get a11y_flash => 'Blitz';

  @override
  String get a11y_switchCamera => 'Kamera wechseln';

  @override
  String get a11y_photoLibrary => 'Mediathek';

  @override
  String get a11y_pauseGif => 'GIF abspielen oder anhalten';

  @override
  String get a11y_chooseGif => 'Dieses GIF wählen';

  @override
  String get privacy_title => 'Datenschutz';

  @override
  String get privacy_toolSubtitle =>
      'Was das Mesh, dieses Telefon und das Internet sehen';

  @override
  String get privacy_meshHeading => 'Im Mesh';

  @override
  String get privacy_dmTitle => 'Direktnachrichten';

  @override
  String get privacy_dmBody =>
      'Zwischen deinem und dem anderen Funkgerät verschlüsselt. Repeater leiten sie weiter, können sie aber nicht lesen. Kurze Absender- und Empfänger-IDs und die Route sind unverschlüsselt.';

  @override
  String get privacy_channelTitle => 'Kanäle';

  @override
  String get privacy_channelBody =>
      'Mit dem Kanalschlüssel verschlüsselt: Wer den Schlüssel hat, liest jede Nachricht. Schlüssel öffentlicher und Hashtag-Kanäle kennt jeder, behandle diese Kanäle also als öffentlich.';

  @override
  String get privacy_advertTitle => 'Adverts und Positionen';

  @override
  String get privacy_advertBody =>
      'Name und öffentlicher Schlüssel deines Funkgeräts und, wenn du sie teilst, seine Position werden unverschlüsselt an alle in Reichweite gesendet.';

  @override
  String get privacy_phoneHeading => 'Auf diesem Telefon';

  @override
  String get privacy_phoneBody =>
      'Nachrichten, Kontakte, Routen, Tracks, Wegpunkte, Akkuverlauf und Einstellungen bleiben im privaten Speicher der App, nur durch die Sicherheit des Telefons geschützt. Alles Exportierte kann lesen, wer die Datei hat.';

  @override
  String get privacy_netHeading => 'Über das Internet';

  @override
  String get privacy_netIntro =>
      'Nur wenn du die Funktion nutzt, die es braucht. Jede Anfrage zeigt dem Dienst deine IP-Adresse und was angefragt wurde.';

  @override
  String get privacy_netMaps =>
      'Karten: Kacheln von OpenStreetMap oder, wenn gewählt, Stadia Maps für den angezeigten Bereich.';

  @override
  String get privacy_netTerrain =>
      'Gelände: Höhendaten von Open-Meteo für Abdeckung und Sichtlinie.';

  @override
  String get privacy_netModels =>
      'Downloads: Übersetzungs- und Bildmodelle von Hugging Face.';

  @override
  String get privacy_netImages =>
      'Bilder: GIF-Suche bei Giphy und Bilder aus pyx.li-Links in Nachrichten.';

  @override
  String get privacy_netLists =>
      'Listen: regionale Voreinstellungen und das Kanalverzeichnis aus dem GitLab-Release-Repository dieser App.';

  @override
  String get privacy_netMqtt =>
      'MQTT: nur die Broker, die du hinzufügst. Wenn du das Hochladen einschaltest, werden Pakete, die dein Funkgerät hört, dort veröffentlicht. Broker-Passwörter liegen im sicheren Speicher des Telefons.';

  @override
  String get privacy_netAnalyzer =>
      'Analyzer: CoreScope-Abfragen (wer ein Paket gehört hat, Repeater-Namen), wenn du sie nutzt.';

  @override
  String get privacy_notHeading => 'Was NOTORYX nicht tut';

  @override
  String get privacy_notBody =>
      'Kein Konto, keine Analysen, keine Werbung und keine Absturzberichte. Die Entwickler erhalten nichts, außer du schickst es selbst.';

  @override
  String get team_title => 'Team-Tracking';

  @override
  String get team_hint =>
      'Teilt deine Position in einem privaten Kanal, solange die Tour aktiv ist, damit dein Team dich auf der Karte sieht. Schaltet sich am Tourende oder nach 12 Stunden ab.';

  @override
  String get team_channel => 'Kanal';

  @override
  String get team_noChannel =>
      'Lege zuerst einen privaten Kanal an. Tracking postet nie in öffentliche oder Hashtag-Kanäle.';

  @override
  String get team_every => 'Alle';

  @override
  String team_minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get team_needTrip => 'Starte die Tour, um deine Position zu teilen.';

  @override
  String team_lastShared(String age) {
    return 'Zuletzt geteilt $age';
  }

  @override
  String get team_waitingGps => 'Warte auf eine Position vom Funkgerät';

  @override
  String get checklist_title => 'Checklisten';

  @override
  String get checklist_toolSubtitle =>
      'Wiederverwendbare Checklisten für Touren und Aufbau, auch offline';

  @override
  String get checklist_empty => 'Keine Checklisten. Füge unten eine hinzu.';

  @override
  String get checklist_add => 'Neue Checkliste';

  @override
  String get checklist_edit => 'Checkliste bearbeiten';

  @override
  String get checklist_name => 'Name';

  @override
  String get checklist_items => 'Punkte, einer pro Zeile';

  @override
  String checklist_itemCount(int count) {
    return 'Punkte: $count';
  }

  @override
  String get checklist_history => 'Abgeschlossene Durchgänge';

  @override
  String get checklist_noRuns => 'Noch keine abgeschlossenen Durchgänge.';

  @override
  String get checklist_inProgress => 'Läuft';

  @override
  String checklist_progress(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String checklist_startedAt(String time) {
    return 'Begonnen $time';
  }

  @override
  String checklist_finishedAt(String time) {
    return 'Abgeschlossen $time';
  }

  @override
  String get checklist_note => 'Notiz';

  @override
  String get checklist_finish => 'Abschließen und speichern';

  @override
  String get checklist_unfinished =>
      'Nicht alle Punkte sind abgehakt. Trotzdem speichern?';

  @override
  String get checklist_saveAnyway => 'Trotzdem speichern';

  @override
  String get checklist_export => 'Exportieren oder löschen';

  @override
  String get checklist_exportText => 'Als Text teilen';

  @override
  String get checklist_exportJson => 'Als JSON teilen';

  @override
  String get checklist_exportFailed =>
      'Der Eintrag konnte nicht geteilt werden.';

  @override
  String get checklist_deleteRun => 'Eintrag löschen';

  @override
  String get checklist_deleteRunConfirm =>
      'Diesen Eintrag löschen? Das lässt sich nicht rückgängig machen.';

  @override
  String checklist_deleteConfirm(String name) {
    return '$name löschen? Abgeschlossene Einträge bleiben erhalten.';
  }

  @override
  String get checklist_preTrip => 'Vor der Tour';

  @override
  String get checklist_preTrip1 => 'Funkgerät geladen, Ersatzakku eingepackt';

  @override
  String get checklist_preTrip2 =>
      'Funkgerät mit dem Telefon gekoppelt, Testnachricht gesendet';

  @override
  String get checklist_preTrip3 => 'Offline-Karten für das Gebiet gespeichert';

  @override
  String get checklist_preTrip4 =>
      'Route und Rückkehrzeit bei jemandem hinterlassen';

  @override
  String get checklist_preTrip5 => 'Gruppenkanal und Teamkontakte geprüft';

  @override
  String get checklist_preTrip6 => 'SOS und Check-in einmal ausprobiert';

  @override
  String get checklist_deploy => 'Knoten aufstellen';

  @override
  String get checklist_deploy1 => 'Standort und Erlaubnis bestätigt';

  @override
  String get checklist_deploy2 => 'Antenne montiert, Stecker abgedichtet';

  @override
  String get checklist_deploy3 => 'Stromversorgung und Solar geprüft';

  @override
  String get checklist_deploy4 => 'Funkeinstellungen und Region bestätigt';

  @override
  String get checklist_deploy5 => 'Testnachricht über den Knoten gehört';

  @override
  String get checklist_deploy6 => 'Standort, Fotos und Notizen festgehalten';

  @override
  String get waypoints_title => 'Wegpunkte';

  @override
  String get waypoints_toolSubtitle =>
      'Gespeicherte Orte und Routen; GPX importieren oder exportieren';

  @override
  String get waypoints_importFile =>
      'Kartendatei importieren (GPX, KML, GeoJSON)';

  @override
  String get waypoints_importPaste => 'GPX, KML oder GeoJSON einfügen';

  @override
  String get waypoints_export => 'GPX exportieren';

  @override
  String get waypoints_empty =>
      'Noch keine Wegpunkte. Importiere eine GPX-Datei oder speichere einen Ort, den jemand im Chat geteilt hat.';

  @override
  String waypoints_waypoints(int count) {
    return 'Wegpunkte ($count)';
  }

  @override
  String waypoints_routes(int count) {
    return 'Routen ($count)';
  }

  @override
  String waypoints_routeSummary(int points, String km) {
    return '$points Punkte · $km km';
  }

  @override
  String get waypoints_delete => 'Löschen';

  @override
  String get waypoints_copy => 'Koordinaten kopieren';

  @override
  String get waypoints_sendToChannel => 'An einen Kanal senden';

  @override
  String get waypoints_pickChannel => 'An welchen Kanal senden?';

  @override
  String waypoints_sent(String channel) {
    return 'An $channel gesendet';
  }

  @override
  String get waypoints_importFailed =>
      'Das ist keine lesbare GPX-, KML- oder GeoJSON-Datei.';

  @override
  String get waypoints_pasteHint => 'GPX-Text hier einfügen';

  @override
  String get waypoints_import => 'Importieren';

  @override
  String waypoints_imported(int waypoints, int routes) {
    return '$waypoints Wegpunkte und $routes Routen hinzugefügt';
  }

  @override
  String get waypoints_save => 'Als Wegpunkt speichern';

  @override
  String get waypoints_unnamed => 'Geteilter Ort';

  @override
  String get waypoints_saved => 'In Wegpunkten gespeichert';

  @override
  String get waypoints_alreadySaved => 'Schon in Wegpunkten';

  @override
  String get netChange_title => 'Netzänderungen';

  @override
  String get netChange_toolSubtitle =>
      'Repeater, die in der Nähe auftauchten oder verstummten';

  @override
  String netChange_newDirect(String name) {
    return 'Neuer Repeater direkt gehört: $name';
  }

  @override
  String netChange_newHops(String name, int hops) {
    return 'Neuer Repeater $hops Hop entfernt: $name';
  }

  @override
  String netChange_wentQuiet(String name, int hours) {
    return '$name ist verstummt: seit $hours h nicht gehört';
  }

  @override
  String get netChange_empty =>
      'Noch keine Änderungen. Hier erscheinen Favoriten-Repeater, die verstummen, und neue Repeater in der Nähe.';

  @override
  String get netChange_quietSetting => 'Favoriten-Repeater verstummt';

  @override
  String get netChange_quietHint =>
      'Benachrichtigen, wenn ein Favoriten-Repeater so lange nicht gehört wurde';

  @override
  String get netChange_newSetting => 'Neuer Repeater in der Nähe';

  @override
  String get netChange_newHint =>
      'Benachrichtigen, wenn ein unbekannter Repeater innerhalb eines Hops gehört wird';

  @override
  String get netChange_clear => 'Leeren';

  @override
  String get netChange_notifTitle => 'Netzänderung';

  @override
  String get journal_title => 'Knoten-Tagebuch';

  @override
  String get journal_toolSubtitle =>
      'Jeder je gehörte Knoten, mit Verhaltenslabels, Tags und Notizen';

  @override
  String get journal_empty =>
      'Noch keine Knoten. Jeder Knoten, den dein Funkgerät hört, wird hier automatisch eingetragen.';

  @override
  String get journal_search => 'Namen, IDs, Tags und Notizen suchen';

  @override
  String get journal_filterAll => 'Alle';

  @override
  String get journal_bSteadyRelay => 'Dauerhaftes Relais';

  @override
  String get journal_bRegular => 'Stammgast';

  @override
  String get journal_bRoamer => 'Wanderer';

  @override
  String get journal_bRarelyHeard => 'Selten gehört';

  @override
  String get journal_bNewcomer => 'Neuling';

  @override
  String get journal_bGoneQuiet => 'Verstummt';

  @override
  String journal_confidence(int percent) {
    return '$percent % sicher';
  }

  @override
  String journal_eDaysHeard(int heard, int days) {
    return 'An $heard von $days Tagen gehört';
  }

  @override
  String journal_eFirstHeard(int hours) {
    return 'Zuerst vor $hours h gehört';
  }

  @override
  String journal_eSilent(int days) {
    return 'Seit $days Tagen nicht gehört';
  }

  @override
  String journal_ePlaces(int places, int km) {
    return 'An $places Orten gesehen, bis zu $km km auseinander';
  }

  @override
  String journal_eSightings(int count) {
    return 'Insgesamt $count neue Adverts';
  }

  @override
  String get journal_noLabel => 'Noch zu wenig gesehen für ein Label.';

  @override
  String journal_firstSeen(String time) {
    return 'Zuerst gehört: $time';
  }

  @override
  String journal_lastSeen(String time) {
    return 'Zuletzt gehört: $time';
  }

  @override
  String journal_hops(int min, int max) {
    return 'Gesehene Hops: $min bis $max';
  }

  @override
  String get journal_tags => 'Tags';

  @override
  String get journal_addTag => 'Tag hinzufügen';

  @override
  String get journal_tagHint => 'z. B. Wanderparkplatz, Verein, meiner';

  @override
  String journal_removeTag(String tag) {
    return 'Tag $tag entfernen';
  }

  @override
  String get journal_note => 'Notiz';

  @override
  String get journal_saveNote => 'Notiz speichern';

  @override
  String get journal_forget => 'Diesen Knoten vergessen';

  @override
  String journal_forgetConfirm(String name) {
    return '$name samt Tags und Notiz aus dem Tagebuch entfernen? Wird er wieder gehört, beginnt er neu.';
  }

  @override
  String get journal_forgotten => 'Knoten aus dem Tagebuch entfernt.';

  @override
  String journal_markLabel(String name) {
    return 'Erzeugtes Zeichen für $name';
  }

  @override
  String get trouble_title => 'Fehlersuche';

  @override
  String get trouble_toolSubtitle =>
      'Schritt-für-Schritt-Hilfe, wenn etwas nicht klappt';

  @override
  String get trouble_pick => 'Was stimmt nicht?';

  @override
  String get trouble_noDelivery => 'Nachrichten kommen nicht an';

  @override
  String get trouble_noConnect =>
      'Ich kann mich nicht mit dem Funkgerät verbinden';

  @override
  String get trouble_hearNobody => 'Ich höre niemanden';

  @override
  String get trouble_startHere => 'Hier anfangen';

  @override
  String get trouble_resultOk => 'OK';

  @override
  String get trouble_resultProblem => 'Problem';

  @override
  String get trouble_resultUnchecked => 'Nicht prüfbar';

  @override
  String get trouble_connectedNow =>
      'Du bist jetzt verbunden. Wenn die Verbindung immer wieder abbricht, helfen die Schritte unten trotzdem.';

  @override
  String get trouble_allOk =>
      'Alle Prüfungen bestanden. Wenn es trotzdem nicht klappt, lohnt sich ein Blick auf die Schritte unten.';

  @override
  String get trouble_connected => 'Dein Funkgerät ist verbunden';

  @override
  String get trouble_connectedAdvice =>
      'Verbinde zuerst dein Funkgerät: Einstellungen → Funkgerät verbinden.';

  @override
  String get trouble_routes =>
      'Zu deinen Gesprächspartnern sind Routen bekannt';

  @override
  String get trouble_routesAdvice =>
      'Nachrichten an jemanden ohne bekannte Route fluten das ganze Mesh und kommen oft nicht an. Warte auf ein Advert oder bitte darum und schreib dann noch einmal.';

  @override
  String get trouble_heardRecently =>
      'Deine Gesprächspartner wurden am letzten Tag gehört';

  @override
  String get trouble_heardRecentlyAdvice =>
      'Wer länger nicht gehört wurde, ist vielleicht außer Reichweite oder ausgeschaltet. Nachrichten können erst bestätigt werden, wenn er zurück ist.';

  @override
  String get trouble_neighbours => 'Dein Funkgerät hört andere Knoten';

  @override
  String get trouble_neighboursAdvice =>
      'Wird nichts direkt gehört, erreicht dein Funkgerät das Mesh von hier nicht. Antenne höher, höher stehen oder näher an einen Repeater.';

  @override
  String get trouble_bluetooth => 'Bluetooth ist an und die App darf es nutzen';

  @override
  String get trouble_bluetoothAdvice =>
      'Prüfe, ob Bluetooth an ist und NOTORYX Core in den Telefoneinstellungen Bluetooth (und unter Android Geräte in der Nähe) darf.';

  @override
  String get trouble_otherApp =>
      'Kein anderes Telefon und keine andere App ist verbunden';

  @override
  String get trouble_otherAppAdvice =>
      'Ein Funkgerät spricht immer nur mit einer App. Schließe andere MeshCore-Apps oder schalte Bluetooth auf anderen gekoppelten Telefonen aus.';

  @override
  String get trouble_inRange => 'Das Funkgerät ist an und in der Nähe';

  @override
  String get trouble_inRangeAdvice =>
      'Prüfe, ob das Funkgerät geladen, eingeschaltet und wenige Meter entfernt ist. Ein Neustart des Funkgeräts löst oft eine hängende Verbindung.';

  @override
  String get trouble_otherTransport => 'Andere Verbindungsart versuchen';

  @override
  String get trouble_otherTransportAdvice =>
      'Wenn Bluetooth immer wieder scheitert, verbinde per USB-Kabel oder per WLAN (TCP), falls dein Funkgerät das kann.';

  @override
  String get trouble_noise => 'Das Funkgerät geht nicht im Rauschen unter';

  @override
  String get trouble_noiseAdvice =>
      'Ein hoher Rauschpegel verdeckt schwache Signale. Halte die Antenne von Elektronik, Ladegeräten und Solarreglern fern.';

  @override
  String get trouble_region =>
      'Dein Funkgerät nutzt die Einstellungen deiner Gegend';

  @override
  String get trouble_regionAdvice =>
      'Mit anderer Frequenz, Bandbreite oder anderem Spreizfaktor als das lokale Mesh hörst du niemanden. Vergleiche Einstellungen → Funk mit dem, was in deiner Gegend genutzt wird.';

  @override
  String get trouble_antenna => 'Die Antenne ist angeschlossen';

  @override
  String get trouble_antennaAdvice =>
      'Schraub die Antenne fest an. Sende nie ohne Antenne; das kann das Funkgerät beschädigen.';

  @override
  String get mesh_title => 'Mesh-Zustand';

  @override
  String get mesh_overallGood => 'Das Mesh sieht gut aus';

  @override
  String get mesh_overallFair => 'Das Mesh funktioniert, mit Problemen';

  @override
  String get mesh_overallPoor => 'Das Mesh hat zu kämpfen';

  @override
  String get mesh_overallUnknown => 'Noch zu wenig Daten';

  @override
  String get mesh_gradeGood => 'Gut';

  @override
  String get mesh_gradeFair => 'Mittel';

  @override
  String get mesh_gradePoor => 'Schwach';

  @override
  String get mesh_gradeUnknown => 'Keine Daten';

  @override
  String get mesh_noise => 'Rauschen';

  @override
  String mesh_noiseValue(String dbm) {
    return 'Rauschpegel $dbm dBm';
  }

  @override
  String get mesh_signal => 'Letztes Signal';

  @override
  String mesh_signalValue(String db) {
    return 'SNR $db dB';
  }

  @override
  String get mesh_busy => 'Kanalauslastung';

  @override
  String mesh_busyValue(int percent) {
    return '$percent % der letzten 15 Minuten auf Sendung';
  }

  @override
  String get mesh_neighbours => 'Direkt gehört';

  @override
  String mesh_neighboursValue(int count) {
    return '$count Knoten in der letzten Stunde';
  }

  @override
  String get mesh_delivery => 'Direktnachrichten';

  @override
  String mesh_deliveryValue(int delivered, int total) {
    return '$delivered von $total am letzten Tag zugestellt';
  }

  @override
  String get mesh_tipNoise =>
      'Etwas in der Nähe stört auf dieser Frequenz. Halte die Antenne von Elektronik und Ladegeräten fern.';

  @override
  String get mesh_tipSignal =>
      'Das letzte Paket war schwach. Antenne höher oder einen höheren Standort wählen.';

  @override
  String get mesh_tipBusy =>
      'Der Kanal ist ausgelastet. Halte Nachrichten kurz und vermeide Fluten.';

  @override
  String get mesh_tipNeighbours =>
      'Nur wenige Knoten werden direkt gehört. Antenne höher oder näher an einen Repeater.';

  @override
  String get mesh_tipDelivery =>
      'Viele Nachrichten werden nicht bestätigt. Öffne eine fehlgeschlagene Nachricht, um zu sehen, wo sie hängen blieb.';

  @override
  String routeHealth_staleTitle(String name) {
    return 'Die Route zu $name ist vielleicht veraltet';
  }

  @override
  String routeHealth_weakTitle(String name) {
    return 'Die Route zu $name ist unzuverlässig';
  }

  @override
  String routeHealth_lastWorkedHours(int hours) {
    return 'zuletzt vor $hours h funktioniert';
  }

  @override
  String routeHealth_lastWorkedDays(int days) {
    return 'zuletzt vor $days Tagen funktioniert';
  }

  @override
  String routeHealth_notHeard(int days) {
    return 'seit $days Tagen nicht gehört';
  }

  @override
  String routeHealth_failures(int failures, int attempts) {
    return '$failures von $attempts Versuchen fehlgeschlagen';
  }

  @override
  String routeHealth_longPath(int hops) {
    return '$hops Hops';
  }

  @override
  String get routeHealth_useFlood => 'Neue Route suchen';

  @override
  String get routeHealth_keep => 'Route behalten';

  @override
  String get readiness_sos => 'SOS-Empfänger';

  @override
  String get readiness_sosOk => 'SOS hat Empfänger.';

  @override
  String get readiness_sosBlocked =>
      'SOS hat niemanden zu erreichen. Füge Tourkontakte aus deinen Kontakten hinzu oder lege einen SOS-Kanal fest.';

  @override
  String get readiness_routes => 'Routen zu Tourkontakten';

  @override
  String get readiness_routesOk =>
      'Zu jedem Tourkontakt ist eine Route bekannt.';

  @override
  String readiness_routesMissing(String names) {
    return 'Keine bekannte Route zu $names. Nachrichten werden geflutet, bis eine gelernt ist. Schick ihnen vor dem Aufbruch eine Nachricht.';
  }

  @override
  String get readiness_notifications => 'Benachrichtigungen';

  @override
  String get readiness_notificationsOk => 'Erlaubt.';

  @override
  String get readiness_notificationsOff =>
      'Benachrichtigungen sind aus, du hörst also keine Antworten, Check-ins oder Warnungen.';

  @override
  String get readiness_batteryOpt => 'Akkuoptimierung';

  @override
  String get readiness_batteryOptOk => 'NOTORYX Core ist ausgenommen.';

  @override
  String get readiness_batteryOptOn =>
      'Android kann die App im Hintergrund beenden. Schalte sie unter Einstellungen → App-Einstellungen → Benachrichtigungen aus.';

  @override
  String get readiness_blockedTitle => 'Tour kann noch nicht starten';

  @override
  String readiness_warnTitle(int count) {
    return '$count Punkte zu prüfen';
  }

  @override
  String get readiness_startAnyway => 'Trotzdem starten';

  @override
  String get readiness_review => 'Ansehen';

  @override
  String get readiness_summaryReady => 'Startklar';

  @override
  String readiness_summaryWarn(int count) {
    return '$count zu prüfen';
  }

  @override
  String get readiness_summaryBlocked => 'SOS erreicht niemanden';

  @override
  String get coords_maidenhead => 'Maidenhead-Locator';

  @override
  String get reactions_radioTitle => 'Reaktionen per Funk senden';

  @override
  String get reactions_radioHint =>
      'Jede Reaktion ist ein Paket in der Luft. Automatisch behält sie im EU-868-MHz-Band, wo die Sendezeit begrenzt ist, auf diesem Gerät.';

  @override
  String get reactions_radioAuto => 'Automatisch';

  @override
  String get reactions_radioOn => 'An';

  @override
  String get reactions_radioOff => 'Aus (dieses Gerät)';

  @override
  String get batteryWatch_auto => 'Automatisch prüfen';

  @override
  String get batteryWatch_autoHint =>
      'Solange ein Funkgerät verbunden ist, fragt die App diesen Repeater regelmäßig nach seinem Akku. Er antwortet nur, wenn du bei ihm angemeldet bist.';

  @override
  String get batteryWatch_interval => 'Prüfen alle';

  @override
  String batteryWatch_hours(int hours) {
    return '$hours h';
  }

  @override
  String get batteryWatch_budget =>
      'Höchstens 6 Abfragen pro Stunde für alle Repeater, mindestens 2 Minuten auseinander.';

  @override
  String get batteryWatch_add => 'Repeater hinzufügen';

  @override
  String get batteryWatch_pick => 'Repeater zum Überwachen wählen';

  @override
  String get batteryWatch_noRepeaters =>
      'Noch keine Repeater in deinen Kontakten.';

  @override
  String batteryWatch_noReply(int count) {
    return 'Keine Antwort auf die letzten $count Abfragen. Öffne den Repeater und melde dich erneut an.';
  }

  @override
  String get batteryWatch_checking => 'Wird geprüft…';

  @override
  String get batteryWatch_alertTitle => 'Repeater-Akku';

  @override
  String batteryWatch_alertLow(String name, int percent, String volts) {
    return '$name ist bei $percent % ($volts V).';
  }

  @override
  String batteryWatch_alertFalling(String name, String days) {
    return 'Der Akku von $name fällt schnell: bei diesem Tempo in etwa $days Tagen leer.';
  }

  @override
  String batteryWatch_alertSilent(String name, int count) {
    return '$name hat auf $count Akku-Abfragen nicht geantwortet.';
  }

  @override
  String get security_title => 'Sicherheit';

  @override
  String get security_toolSubtitle =>
      'App-Sperre und verschlüsselter Nachrichtenverlauf';

  @override
  String get appLock_title => 'App-Sperre';

  @override
  String get appLock_subtitle =>
      'Fragt beim Öffnen nach Fingerabdruck, Gesicht oder Bildschirmsperre. Warnungen laufen weiter, und SOS bleibt auf dem Sperrbildschirm.';

  @override
  String get appLock_reason => 'NOTORYX Core entsperren';

  @override
  String get appLock_unlock => 'Entsperren';

  @override
  String get appLock_locked => 'NOTORYX Core ist gesperrt';

  @override
  String get appLock_unavailable =>
      'Dieses Gerät hat keine Bildschirmsperre, oder sie konnte nicht bestätigt werden.';

  @override
  String get dbEncrypt_title => 'Nachrichtenverlauf verschlüsseln';

  @override
  String get dbEncrypt_subtitle =>
      'Verschlüsselt die Nachrichtendatenbank auf diesem Gerät mit einem Schlüssel im sicheren Speicher des Telefons. Geht der Schlüssel verloren, ist der Verlauf nicht wiederherstellbar; lege also eine Sicherung an.';

  @override
  String get dbEncrypt_on => 'Status: verschlüsselt';

  @override
  String get dbEncrypt_off => 'Status: nicht verschlüsselt';

  @override
  String get dbEncrypt_failed =>
      'Status: nicht möglich. Dein Verlauf ist unverändert.';

  @override
  String get dbEncrypt_restart => 'Wird beim nächsten App-Start wirksam.';

  @override
  String get map_showWaypoints => 'Gespeicherte Wegpunkte und Routen anzeigen';

  @override
  String get appLock_sosNoTarget =>
      'Entsperre zuerst und wähle, wer dein SOS erhält.';

  @override
  String get notification_replyAction => 'Antworten';

  @override
  String get notification_replyHint => 'Antwort schreiben';

  @override
  String get notification_markRead => 'Als gelesen markieren';

  @override
  String get notification_you => 'Sie';

  @override
  String outbox_waiting(int count) {
    return 'Warten auf das Funkgerät: $count';
  }

  @override
  String get outbox_cantQueue =>
      'Es war noch kein Funkgerät verbunden, daher kann dies nicht für später gespeichert werden.';

  @override
  String get chat_forward => 'Weiterleiten';

  @override
  String get forward_title => 'Weiterleiten an';

  @override
  String get schedule_tooltip => 'Halten, um später zu senden';

  @override
  String schedule_for(String time) {
    return 'Wird gesendet: $time';
  }

  @override
  String get schedule_pastTime => 'Wähle eine Zeit in der Zukunft.';

  @override
  String get report_open => 'Bericht senden';

  @override
  String get report_title => 'Feldbericht';

  @override
  String get report_salute => 'SALUTE (Beobachtung)';

  @override
  String get report_nineLine => '9-Line (medizinische Evakuierung)';

  @override
  String get report_send => 'Bericht senden';

  @override
  String report_parts(int count) {
    return 'Anzahl Nachrichten: $count';
  }

  @override
  String get report_sent => 'Bericht gesendet';

  @override
  String get contacts_addTooltip => 'Kontakt hinzufügen';

  @override
  String get dbEncrypt_covers =>
      'Umfasst auch Kontakte, Kanalschlüssel, Wegpunkte, gespeicherte Routen, Entwürfe und wartende Nachrichten.';

  @override
  String get auto_title => 'Automatisierung';

  @override
  String get auto_add => 'Regel hinzufügen';

  @override
  String get auto_intro =>
      'Regeln laufen nur, solange die App geöffnet ist. Jede löst aus, wenn ihre Bedingung eintritt, höchstens einmal alle 15 Minuten. Regeln, die Nachrichten senden, sind insgesamt auf 3 Sendungen alle 10 Minuten begrenzt und als automatisiert gekennzeichnet.';

  @override
  String get auto_trigBattery => 'Funkgerät-Akku fällt unter';

  @override
  String get auto_trigTime => 'Täglich um';

  @override
  String get auto_trigEnter => 'Ich betrete ein Gebiet';

  @override
  String get auto_trigLeave => 'Ich verlasse ein Gebiet';

  @override
  String get auto_trigHeard => 'Ein Knoten ist wieder zu hören';

  @override
  String get auto_trigQuiet => 'Ein Knoten verstummt';

  @override
  String auto_edit(String name) {
    return '$name bearbeiten';
  }

  @override
  String get auto_new => 'Neue Regel';

  @override
  String get auto_editTitle => 'Regel bearbeiten';

  @override
  String get auto_delete => 'Regel löschen';

  @override
  String get auto_needName => 'Gib der Regel einen Namen.';

  @override
  String get auto_needArea => 'Gib Breiten- und Längengrad des Gebiets ein.';

  @override
  String get auto_needNode => 'Wähle einen Knoten.';

  @override
  String get auto_needMessage => 'Schreibe die Nachricht.';

  @override
  String get auto_needTarget => 'Wähle den Empfänger.';

  @override
  String get auto_name => 'Regelname';

  @override
  String get auto_when => 'Wann';

  @override
  String auto_below(int percent) {
    return 'Unter $percent %';
  }

  @override
  String get auto_time => 'Uhrzeit';

  @override
  String get auto_latitude => 'Breitengrad';

  @override
  String get auto_longitude => 'Längengrad';

  @override
  String get auto_usePosition => 'Position des Funkgeräts verwenden';

  @override
  String auto_radius(int meters) {
    return 'Radius: $meters m';
  }

  @override
  String get auto_node => 'Knoten';

  @override
  String auto_heardWithin(int minutes) {
    return 'Gilt als gehört innerhalb von $minutes Minuten';
  }

  @override
  String get auto_notify => 'Mich benachrichtigen';

  @override
  String get auto_send => 'Nachricht senden';

  @override
  String get auto_sendTo => 'Senden an';

  @override
  String get auto_message => 'Nachricht';

  @override
  String get auto_save => 'Speichern';

  @override
  String get auto_entry => 'Automatisierungsregeln';

  @override
  String get auto_entrySub =>
      'Auslöser für Akku, Zeit, Gebiet, Knoten und Nachrichten; UND/ODER';

  @override
  String get auto_trigMessage => 'Eine Nachricht kommt an';

  @override
  String get auto_actJoin => 'Hashtag-Kanal beitreten';

  @override
  String get auto_actSound => 'Ton abspielen';

  @override
  String get auto_actWebhook => 'Webhook aufrufen';

  @override
  String get auto_outDone => 'Erledigt';

  @override
  String get auto_outNotConnected => 'Funkgerät nicht verbunden';

  @override
  String get auto_outNoTarget => 'Empfänger oder Adresse fehlt';

  @override
  String get auto_outWebOff => 'Webanfragen sind aus';

  @override
  String get auto_outWebFailed => 'Webanfrage fehlgeschlagen';

  @override
  String get auto_outNoSlot => 'Kein freier Kanalplatz';

  @override
  String get auto_outFailed => 'Fehlgeschlagen';

  @override
  String get auto_anyone => 'Jeder';

  @override
  String get auto_webSwitch => 'Webanfragen erlauben (Webhooks)';

  @override
  String get auto_webSwitchSub =>
      'Standardmäßig aus. Webhook-Aktionen brauchen Internet und werden übersprungen, solange dies aus ist. Alles andere funktioniert nur über Funk.';

  @override
  String get auto_andJoin => ' und ';

  @override
  String get auto_orJoin => ' oder ';

  @override
  String get auto_needsInternet => 'Braucht Internet';

  @override
  String get auto_recent => 'Letzte Ausführungen';

  @override
  String get auto_needCondition => 'Füge mindestens eine Bedingung hinzu.';

  @override
  String get auto_needAction => 'Füge mindestens eine Aktion hinzu.';

  @override
  String get auto_conditions => 'Bedingungen';

  @override
  String get auto_actions => 'Aktionen';

  @override
  String get auto_addCondition => 'Bedingung hinzufügen';

  @override
  String get auto_addAction => 'Aktion hinzufügen';

  @override
  String auto_remove(String item) {
    return '$item entfernen';
  }

  @override
  String get auto_combine => 'Regel ausführen, wenn';

  @override
  String get auto_combineAny => 'Eine (ODER)';

  @override
  String get auto_combineAll => 'Alle (UND)';

  @override
  String get auto_combineAnyHint =>
      'Läuft, wenn irgendeine der Bedingungen eintritt.';

  @override
  String get auto_combineAllHint =>
      'Läuft, wenn eine Bedingung eintritt und alle anderen in dem Moment gelten, z. B. „um 18:00 UND Akku unter 30 %“.';

  @override
  String get auto_editCondition => 'Bedingung';

  @override
  String get auto_editAction => 'Aktion';

  @override
  String get auto_done => 'Fertig';

  @override
  String get auto_contains => 'Nachricht enthält (optional)';

  @override
  String get auto_from => 'Von';

  @override
  String get auto_do => 'Aktion';

  @override
  String get auto_webhookHint =>
      'Braucht Internet. Sendet Regelname, Zeit, Akku, Knoten und Text als JSON. Funktioniert nur, solange Webanfragen erlaubt sind.';

  @override
  String get auto_webhookUrl => 'Webhook-Adresse (https://…)';

  @override
  String get auto_channelName => 'Hashtag-Kanal, z. B. #wandern';

  @override
  String get auto_needChannel => 'Gib den Kanalnamen ein.';

  @override
  String get auto_needUrl =>
      'Gib eine Webadresse ein, die mit https:// beginnt';

  @override
  String auto_placeholders(String list) {
    return 'Verwendbar: $list';
  }

  @override
  String get teamSetup_title => 'Team-Einrichtung';

  @override
  String get teamSetup_toolSub => 'Funkeinstellungen, Kanäle und Routen teilen';

  @override
  String get teamSetup_share => 'Teilen';

  @override
  String get teamSetup_receive => 'Empfangen';

  @override
  String get teamSetup_warning =>
      'Das enthält Kanalschlüssel. Wer diese Datei oder diesen QR-Code und die Passphrase hat, kann diese Kanäle lesen. Teile die Passphrase persönlich oder auf anderem Weg mit, nie zusammen mit der Datei.';

  @override
  String get teamSetup_radio => 'Funkeinstellungen';

  @override
  String get teamSetup_channels => 'Kanäle und ihre Schlüssel';

  @override
  String get teamSetup_notPublic => 'Nicht der öffentliche Kanal';

  @override
  String get teamSetup_places => 'Wegpunkte und Routen';

  @override
  String get teamSetup_passHint => 'Passphrase (mindestens 12 Zeichen)';

  @override
  String get teamSetup_create => 'Erstellen';

  @override
  String get teamSetup_tooBig =>
      'Zu viel für einen QR-Code. Teile es stattdessen als Datei.';

  @override
  String get teamSetup_shareFile => 'Als Datei teilen';

  @override
  String get teamSetup_scanTitle => 'Team-Einrichtung scannen';

  @override
  String get teamSetup_wrongPass =>
      'Falsche Passphrase oder beschädigte Datei.';

  @override
  String get teamSetup_notFile => 'Das ist keine gültige Team-Datei.';

  @override
  String get teamSetup_openFile => 'Datei öffnen';

  @override
  String get teamSetup_scanQr => 'QR-Code scannen';

  @override
  String get teamSetup_pass => 'Passphrase';

  @override
  String get teamSetup_open => 'Öffnen';

  @override
  String teamSetup_channelsList(String names) {
    return 'Kanäle: $names';
  }

  @override
  String teamSetup_placesCount(int waypoints, int routes) {
    return 'Wegpunkte: $waypoints, Routen: $routes';
  }

  @override
  String teamSetup_radioDetail(String details) {
    return 'Funkeinstellungen: $details';
  }

  @override
  String get teamSetup_radioWarn =>
      'Standardmäßig aus. Prüfe, ob sie bei dir zulässig sind. Eine andere Frequenz trennt dich vom aktuellen Mesh.';

  @override
  String get teamSetup_connectFirst =>
      'Verbinde ein Funkgerät, um Kanäle hinzuzufügen oder Einstellungen zu ändern.';

  @override
  String get teamSetup_apply => 'Anwenden';

  @override
  String teamSetup_done(String summary) {
    return 'Fertig: $summary.';
  }

  @override
  String teamSetup_stopped(String summary, String error) {
    return 'Teilweise abgebrochen ($summary): $error';
  }

  @override
  String teamSetup_added(int count) {
    return 'Kanäle hinzugefügt: $count';
  }

  @override
  String teamSetup_addedSkipped(int count, int left) {
    return 'Kanäle hinzugefügt: $count. Schon vorhanden oder kein Platz: $left';
  }

  @override
  String get teamSetup_radioChanged => 'Funkeinstellungen geändert';

  @override
  String get botUi_replyHint =>
      'Kurze Antworten sparen Sendezeit. Maximal 140 Bytes einschließlich Bot-Kennzeichnung.';

  @override
  String get botUi_shorterReply => 'Gib eine kürzere, nicht leere Antwort ein.';

  @override
  String get botUi_addRule => 'Antwortregel hinzufügen';

  @override
  String get botUi_editRule => 'Antwortregel bearbeiten';

  @override
  String get botUi_trigger => 'Befehl oder Stichwort';

  @override
  String get botUi_reply => 'Antwort';

  @override
  String get botUi_matchAnywhere => 'Stichwort überall erkennen';

  @override
  String get botUi_matchHint =>
      'Aus bedeutet exakte Übereinstimmung ohne Groß-/Kleinschreibung.';

  @override
  String get botUi_from => 'Von';

  @override
  String get botUi_anyContact => 'Jeder erlaubte Kontakt';

  @override
  String get botUi_prevContact => 'Zuvor gewählter Kontakt';

  @override
  String get botUi_priority =>
      'Aktivierte eingebaute Befehle haben Vorrang. Regeln laufen in Listenreihenfolge.';

  @override
  String get botUi_needTrigger =>
      'Gib einen Auslöser und eine kurze, nicht leere Antwort ein.';

  @override
  String get botUi_title => 'NOTORYX Bot-Modus';

  @override
  String get botUi_mode => 'Bot-Modus';

  @override
  String get botUi_loading => 'Einstellungen werden geladen…';

  @override
  String get botUi_off => 'Aus';

  @override
  String get botUi_onDm => 'An — wartet auf Direktnachrichten';

  @override
  String botUi_onDmChannels(int count) {
    return 'An — wartet auf Direktnachrichten und Kanäle: $count';
  }

  @override
  String get botUi_onWaiting => 'An — wartet auf Funkverbindung';

  @override
  String get botUi_intro =>
      'Kostenlos und lokal. Läuft, solange NOTORYX Core geöffnet und mit dem Funkgerät verbunden ist. Standby oder Schließen der App kann Antworten stoppen. Zwischengespeicherte Nachrichten und Rückstand beim Verbinden werden ignoriert. Antworten nutzen die normale Sendewarteschlange.';

  @override
  String get botUi_away => 'Abwesenheitsantwort automatisch';

  @override
  String get botUi_awayReply => 'Abwesenheitsantwort';

  @override
  String get botUi_info => 'Knoten-/Gruppeninformationen';

  @override
  String get botUi_infoReply => 'Informationsantwort';

  @override
  String get botUi_checkIn => 'Check-in-Antwort';

  @override
  String get botUi_commands => 'Befehle';

  @override
  String get botUi_allowWhere => 'where-Standortantworten erlauben';

  @override
  String get botUi_whereHint =>
      'Teilt die vom Funkgerät gesendeten Koordinaten mit erlaubten Kontakten. Sie können veraltet sein. Standardmäßig aus.';

  @override
  String get botUi_custom => 'Eigene Befehle und Stichwortregeln';

  @override
  String get botUi_airtime => 'Sendezeit-Steuerung';

  @override
  String get botUi_cooldown => 'Pause pro Kontakt';

  @override
  String botUi_minutes(int count) {
    return '$count Minuten';
  }

  @override
  String get botUi_maxReplies =>
      'Maximale Antworten pro Minute (alle Kontakte)';

  @override
  String get botUi_allowed => 'Erlaubte Kontakte';

  @override
  String get botUi_allowedHint =>
      'Keine Auswahl bedeutet alle bekannten Chat-Kontakte.';

  @override
  String get botUi_recent => 'Letzte Aktivität (diese Sitzung)';

  @override
  String get botUi_noReplies => 'Noch keine Bot-Antworten.';

  @override
  String get a11y_jumpToBottom => 'Zur neuesten Nachricht';

  @override
  String a11y_cluster(int count) {
    return 'Knoten hier: $count. Vergrößern';
  }

  @override
  String get a11y_wardrivePing => 'Details zum Mess-Ping';

  @override
  String get a11y_receivedImage => 'Empfangenes Bild';

  @override
  String get a11y_imagePreview => 'Bildvorschau';

  @override
  String get rcli_title => 'Fernzugriff auf die Befehlszeile erlauben?';

  @override
  String rcli_warning(String name) {
    return '$name kann dann über das Mesh jeden Befehl auf deinem Funkgerät ausführen: Name, Funkeinstellungen und Passwörter ändern oder es neu starten. Erlaube das nur Personen, denen du vertraust.';
  }

  @override
  String get rcli_allow => 'Erlauben';

  @override
  String get rcli_toggle => 'Fernzugriff auf die Befehlszeile erlauben';

  @override
  String get rcli_toggleHint =>
      'Erlaubt diesem Kontakt, jeden Befehl auf deinem Funkgerät auszuführen, auch Einstellungen zu ändern. MeshCore v1.18+.';

  @override
  String rcli_toggleBlocked(String command) {
    return 'Erlaubt diesem Kontakt, jeden Befehl auf deinem Funkgerät auszuführen. Zuletzt blockiert: \"$command\".';
  }

  @override
  String get rcli_menu => 'Befehlszeile auf deren Funkgerät';

  @override
  String rcli_runsOn(String name) {
    return 'Läuft auf dem Funkgerät von $name nur, wenn dir Fernzugriff auf die Befehlszeile erlaubt wurde (MeshCore v1.18+). Keine Antwort heißt: blockiert oder nicht angekommen.';
  }

  @override
  String get bk_title => 'Verschlüsselte Sicherung';

  @override
  String get bk_intro =>
      'Speichert eine verschlüsselte Kopie von App-Einstellungen, Kontakten, Kanalschlüsseln, Wegpunkten und Entwürfen und auf Wunsch auch den Nachrichtenverlauf. Offline-Karten, Fotos und Funk-Firmware sind nicht enthalten.';

  @override
  String get bk_keep =>
      'Bewahre die Passphrase getrennt auf. Eine verlorene Passphrase lässt sich nicht wiederherstellen.';

  @override
  String get bk_pass => 'Passphrase (12+ Zeichen)';

  @override
  String get bk_confirm => 'Passphrase bestätigen';

  @override
  String get bk_working => 'Wird bearbeitet…';

  @override
  String get bk_save => 'Verschlüsselte Sicherung speichern';

  @override
  String get bk_mismatch =>
      'Mindestens 12 Zeichen und übereinstimmende Passphrasen verwenden.';

  @override
  String get bk_done =>
      'Sicherung erstellt. Bewahre die Datei und die Passphrase sicher auf.';

  @override
  String get bk_share => 'Backup teilen';

  @override
  String get bk_saved =>
      'Backup gespeichert. Bewahre Datei und Passphrase sicher auf.';

  @override
  String get bk_cancelled => 'Das Backup wurde nicht gespeichert.';

  @override
  String get bk_failed =>
      'Sicherung konnte nicht exportiert werden. Deine Daten wurden nicht verändert.';

  @override
  String get bk_restoreTitle => 'Sicherung wiederherstellen';

  @override
  String get bk_restorePass => 'Passphrase der Sicherung';

  @override
  String get bk_choose => 'Sicherungsdatei wählen';

  @override
  String get bk_cantOpen => 'Die Datei konnte nicht geöffnet werden.';

  @override
  String get bk_wrongPass =>
      'Falsche Passphrase oder keine gültige Sicherung. Es wurde nichts geändert.';

  @override
  String get bk_confirmTitle => 'Diese Sicherung wiederherstellen?';

  @override
  String bk_confirmBody(int count) {
    return 'Damit werden $count gespeicherte Einstellungen auf diesem Gerät, darunter Kontakte, Kanalschlüssel und Wegpunkte, durch die aus der Sicherung ersetzt. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String get bk_restore => 'Wiederherstellen';

  @override
  String bk_restored(int count) {
    return '$count Einstellungen wiederhergestellt. Schließe die App vollständig und öffne sie erneut.';
  }

  @override
  String get bk_partial =>
      'Wiederherstellung abgebrochen; einige Einstellungen wurden eventuell schon geändert. Versuche es erneut.';

  @override
  String get bk_history => 'Nachrichtenverlauf einschließen';

  @override
  String get bk_historyHint =>
      'Direkt- und Kanalnachrichten aller Funkgeräte. Die Datei wird größer.';

  @override
  String get bk_tooLarge =>
      'Die Sicherung ist zu groß. Schalte den Nachrichtenverlauf aus und versuche es erneut.';

  @override
  String bk_confirmHistory(int count) {
    return 'Außerdem werden bis zu $count Nachrichten zum Verlauf hinzugefügt. Nachrichten, die schon auf dem Gerät sind, bleiben erhalten.';
  }

  @override
  String bk_restoredHistory(int count) {
    return '$count Nachrichten zum Verlauf hinzugefügt.';
  }

  @override
  String get sosSetup_noPeople =>
      'Noch keine Personen in deinen Kontakten. Sobald jemand seinen Kontakt teilt oder du sein Advert hörst, erscheint er hier.';

  @override
  String get sosSetup_channel => 'SOS geht auch an Kanal';

  @override
  String get sosSetup_channelHint => 'Alle in diesem Kanal sehen dein SOS.';

  @override
  String get sosSetup_none => 'Keiner';

  @override
  String get trail_safety =>
      'Wegdaten © OpenStreetMap-Mitwirkende. Sie können unvollständig oder veraltet sein. Routen werden nicht auf Sicherheit oder Begehbarkeit geprüft; nutze dies nicht als einzige Navigation.';

  @override
  String get ant_title => 'Antennenabdeckung';

  @override
  String get ant_placeHint =>
      'Tippe lange auf die Karte, um die Antenne zu platzieren.';

  @override
  String get ant_fromRadio =>
      'Antenne an der Position deines Funkgeräts. Tippe lange auf die Karte, um sie zu verschieben.';

  @override
  String get ant_placed =>
      'Antenne auf der Karte platziert. Lange tippen zum Verschieben.';

  @override
  String get ant_height => 'Antennenhöhe';

  @override
  String get ant_radius => 'Radius';

  @override
  String get ant_checking => 'Gelände wird geprüft…';

  @override
  String get ant_estimate => 'Abdeckung schätzen';

  @override
  String get ant_noTerrain =>
      'Geländehöhen konnten nicht geladen werden. Beim ersten Mal ist eine Internetverbindung nötig.';

  @override
  String get ant_legendSignal =>
      'Große grüne Punkte: starkes Signal. Kleine orange Punkte: grenzwertig. Grobe Schätzung aus Gelände und Funkeinstellungen bei 2-dBi-Antennen. Bäume und Gebäude sind nicht berücksichtigt, die echte Reichweite ist oft kürzer.';

  @override
  String get ant_legendLos =>
      'Verbinde ein Funkgerät für Signalschätzungen. Grüne Punkte haben Sichtverbindung zu einem Handfunkgerät (1,5 m). Eine grobe Schätzung, keine Garantie.';

  @override
  String ant_losSummary(int percent, String km) {
    return 'Sichtverbindung zu $percent % der Messpunkte • am weitesten $km km';
  }

  @override
  String ant_signalSummary(int strong, int marginal, String km) {
    return 'Geschätztes Signal: stark in $strong % des Gebiets, grenzwertig in $marginal %, nutzbar bis $km km.';
  }

  @override
  String rp_title(String name) {
    return 'Mesh-Einstellungen für $name';
  }

  @override
  String rp_mostNodes(String summary) {
    return 'Die meisten Knoten hier nutzen $summary. Dein Funkgerät ist anders eingestellt, du hörst sie eventuell nicht.';
  }

  @override
  String rp_mostNodesCount(int count, String summary) {
    return 'Die meisten Knoten hier ($count auf der MeshCore-Karte) nutzen $summary. Dein Funkgerät ist anders eingestellt, du hörst sie eventuell nicht.';
  }

  @override
  String rp_localMesh(String summary) {
    return 'Das lokale Mesh nutzt $summary. Dein Funkgerät ist anders eingestellt, du hörst es eventuell nicht.';
  }

  @override
  String get rp_notNow => 'Nicht jetzt';

  @override
  String get rp_review => 'Prüfen';

  @override
  String rp_useTitle(String name) {
    return 'Einstellungen für $name verwenden?';
  }

  @override
  String get rp_already => 'Dein Funkgerät nutzt diese Einstellungen bereits.';

  @override
  String get rp_fromMap =>
      'Von Knotenbetreibern auf der MeshCore-Karte gemeldet, nicht per Funk geprüft.';

  @override
  String rp_updated(String date) {
    return 'Aktualisiert $date. Nach dem Wechsel hörst du nur noch Funkgeräte mit denselben Einstellungen.';
  }

  @override
  String get rp_powerOnly => 'Die Sendeleistung wird nicht geändert.';

  @override
  String get rp_powerHash =>
      'Sendeleistung und Pfad-Hash-Größe werden nicht geändert.';

  @override
  String get rp_apply => 'Auf das Funkgerät anwenden';

  @override
  String rp_setTo(String name) {
    return 'Funkgerät auf $name eingestellt.';
  }

  @override
  String rp_failed(String error) {
    return 'Funkgerät konnte nicht geändert werden: $error';
  }

  @override
  String get rp_noArea => 'Kein gelistetes Gebiet in deiner Nähe.';

  @override
  String get rp_noLonger => 'Das gewählte Gebiet ist nicht mehr gelistet.';

  @override
  String get rp_autoPrefix => 'Auto: ';

  @override
  String get rp_tileTitle => 'Lokale Mesh-Einstellungen';

  @override
  String get rp_automatic => 'Automatisch';

  @override
  String get rp_autoSub => 'Aus der Position von Funkgerät oder Telefon';

  @override
  String get rp_mapSuffix => 'MeshCore-Karte';

  @override
  String get rp_savedList =>
      'Gespeicherte Liste in Verwendung. Sie wird online von GitLab aktualisiert.';

  @override
  String rp_checked(String time) {
    return 'Liste geprüft um $time. Gebiete werden per Pull-Request ergänzt.';
  }

  @override
  String get sh_title => 'Kontakt teilen';

  @override
  String get sh_hint =>
      'Sendet Name und öffentlichen Schlüssel als Link, über den ihn jeder hinzufügen kann.';

  @override
  String get sh_you => 'Das bist du.';

  @override
  String get sh_already => 'Bereits in deinen Kontakten.';

  @override
  String get sh_adding => 'Wird hinzugefügt…';

  @override
  String get sh_add => 'Kontakt hinzufügen';

  @override
  String sh_added(String name) {
    return '$name hinzugefügt.';
  }

  @override
  String sh_addFailed(String name, String error) {
    return '$name konnte nicht hinzugefügt werden: $error';
  }

  @override
  String get tr_needArea =>
      'Lade zuerst ein Gebiet herunter, das beide Punkte enthält.';

  @override
  String get tr_startFar =>
      'Der Start ist mehr als 500 m von einem bekannten Weg entfernt.';

  @override
  String get tr_endFar =>
      'Das Ziel ist mehr als 500 m von einem bekannten Weg entfernt.';

  @override
  String get tr_notJoined => 'Keine bekannten Wege verbinden diese Punkte.';

  @override
  String get tr_damaged =>
      'Die Daten dieses Gebiets sind beschädigt. Lösche es und lade es erneut herunter.';

  @override
  String tr_zoomIn(int max, int current) {
    return 'Vergrößere: Ein Gebiet darf bis zu $max km² groß sein, diese Ansicht hat $current km².';
  }

  @override
  String get tr_downloading => 'Wege werden geladen…';

  @override
  String tr_saved(String size) {
    return '$size Wegdaten gespeichert.';
  }

  @override
  String get tr_tooLarge => 'Vergrößere auf ein kleineres Gebiet.';

  @override
  String get tr_full =>
      'Der Wegspeicher ist voll (500 MB). Lösche zuerst ein Gebiet.';

  @override
  String get tr_noTrails => 'In dieser Ansicht wurden keine Wege gefunden.';

  @override
  String get tr_failed =>
      'Download fehlgeschlagen. Der Kartenserver ist vielleicht ausgelastet; versuche es später erneut.';

  @override
  String tr_routeName(String distance) {
    return 'Wegroute $distance';
  }

  @override
  String get tr_savedRoute => 'In deinen Routen gespeichert.';

  @override
  String get tr_areas => 'Heruntergeladene Gebiete';

  @override
  String tr_used(String size) {
    return '$size von 500 MB belegt';
  }

  @override
  String tr_deleteArea(String name) {
    return '$name löschen';
  }

  @override
  String get tr_title => 'Wegrouting';

  @override
  String get tr_search => 'Orte suchen';

  @override
  String get tr_start => 'Routenstart';

  @override
  String get tr_end => 'Routenziel';

  @override
  String tr_route(String distance) {
    return 'Route: $distance auf bekannten Wegen.';
  }

  @override
  String get tr_tapStart =>
      'Tippe für den Start auf die Karte, dann für das Ziel.';

  @override
  String get tr_tapEnd => 'Tippe für das Ziel auf die Karte.';

  @override
  String get tr_download => 'Diese Ansicht laden';

  @override
  String get tr_save => 'Route speichern';

  @override
  String get tr_searchLabel => 'Heruntergeladene Orte suchen';

  @override
  String get tr_searchHelp =>
      'Gipfel, Wanderparkplätze, Wasser, Hütten, Orte und deine Wegpunkte. Eine Auswahl wird der nächste Routenpunkt.';

  @override
  String get tr_nothing =>
      'Nichts gefunden. Gesucht wird nur in heruntergeladenen Gebieten; Gebiete von vor der Ortssuche müssen neu geladen werden.';

  @override
  String get tr_toolSub => 'Offline-Routen auf heruntergeladenen Wegen';

  @override
  String get place_peak => 'Gipfel';

  @override
  String get place_pass => 'Pass';

  @override
  String get place_spring => 'Quelle';

  @override
  String get place_hut => 'Hütte';

  @override
  String get place_campsite => 'Zeltplatz';

  @override
  String get place_viewpoint => 'Aussichtspunkt';

  @override
  String get place_shelter => 'Unterstand';

  @override
  String get place_trailhead => 'Wanderparkplatz';

  @override
  String get place_town => 'Ort';

  @override
  String get place_locality => 'Örtlichkeit';

  @override
  String get place_waypoint => 'Gespeicherter Wegpunkt';

  @override
  String get sentinel_title => 'Community-Moderation';

  @override
  String get sentinel_toolSubtitle =>
      'Spam an die NOTORYX-Moderation melden und markierte Knoten sehen';

  @override
  String get sentinel_intro =>
      'Meldungen gehen an die NOTORYX-Moderation, die jede einzeln prüft. Bestätigte Sperren kommen als Hinweisliste zurück: Markierte Knoten erhalten ein Label, im Mesh wird nichts blockiert.';

  @override
  String get sentinel_enable => 'Community-Moderation verwenden';

  @override
  String get sentinel_enableSub =>
      'Standardmäßig aus. Solange sie aus ist, kontaktiert NOTORYX den Moderationsdienst nie.';

  @override
  String get sentinel_hide => 'Nachrichten markierter Absender ausblenden';

  @override
  String get sentinel_hideSub =>
      'Nur Kanalnachrichten. Du kannst das jederzeit ausschalten.';

  @override
  String sentinel_synced(String time) {
    return 'Sperrliste aktualisiert $time';
  }

  @override
  String get sentinel_neverSynced => 'Sperrliste noch nicht geladen';

  @override
  String sentinel_flaggedCount(int count) {
    return 'Markierte Knoten: $count';
  }

  @override
  String sentinel_queued(int count) {
    return 'Wartende Meldungen: $count';
  }

  @override
  String get sentinel_refresh => 'Jetzt aktualisieren';

  @override
  String get sentinel_yourNode => 'Dein Knoten';

  @override
  String get sentinel_yourNodeClear => 'Dein Knoten ist nicht markiert.';

  @override
  String sentinel_yourNodeFlagged(String caseRef) {
    return 'Dein Knoten ist markiert (Fall $caseRef). Wenn das ein Irrtum ist, kannst du Einspruch einlegen.';
  }

  @override
  String get sentinel_yourNodeUnknown =>
      'Verbinde ein Funkgerät, um deinen Knoten zu prüfen.';

  @override
  String get sentinel_appealPending => 'Dein Einspruch wird geprüft.';

  @override
  String get sentinel_appeal => 'Einspruch';

  @override
  String get sentinel_appealOther => 'Einspruch zu einer Fallnummer';

  @override
  String get sentinel_yourReports => 'Deine letzten Meldungen';

  @override
  String get sentinel_stateReview => 'Wird von Moderatoren geprüft';

  @override
  String get sentinel_stateClosed => 'Von Moderatoren abgeschlossen';

  @override
  String get sentinel_report => 'An Moderation melden';

  @override
  String sentinel_reportTitle(String name) {
    return '$name melden';
  }

  @override
  String get sentinel_reasonSpam => 'Spam oder Werbung';

  @override
  String get sentinel_reasonFlooding => 'Mesh überfluten';

  @override
  String get sentinel_reasonAbuse => 'Belästigung oder Beleidigung';

  @override
  String get sentinel_reasonImpersonation => 'Identitätsvortäuschung';

  @override
  String get sentinel_reasonOther => 'Sonstiges';

  @override
  String get sentinel_note => 'Details (optional)';

  @override
  String get sentinel_includeMessage => 'Diese Nachricht mitsenden';

  @override
  String get sentinel_sends =>
      'Sendet ID und Namen des Knotens, deinen Grund und, falls angehakt, diese Nachricht. Nicht deinen Namen, Schlüssel oder Standort.';

  @override
  String get sentinel_send => 'Meldung senden';

  @override
  String sentinel_sent(String caseRef) {
    return 'Meldung gesendet ($caseRef)';
  }

  @override
  String get sentinel_queuedOne =>
      'Keine Verbindung. Die Meldung wird später gesendet.';

  @override
  String sentinel_rejected(String message) {
    return 'Meldung nicht angenommen: $message';
  }

  @override
  String get sentinel_offPrompt => 'Community-Moderation einschalten?';

  @override
  String get sentinel_turnOn => 'Einschalten';

  @override
  String get sentinel_flagged => 'Markiert';

  @override
  String sentinel_flaggedHint(String caseRef) {
    return 'Von der NOTORYX-Moderation markiert (Fall $caseRef). Nur ein Hinweis.';
  }

  @override
  String get sentinel_caseRef => 'Fallnummer (SNT-1234)';

  @override
  String get sentinel_statement => 'Warum sollte die Sperre aufgehoben werden?';

  @override
  String get sentinel_contact =>
      'Kontakt (optional, nur für die Moderation sichtbar)';

  @override
  String get sentinel_appealSend => 'Einspruch senden';

  @override
  String get sentinel_appealReceived =>
      'Einspruch gesendet. Die Moderation prüft ihn.';

  @override
  String get sentinel_appealUnknown => 'Kein MeshCore-Fall hat diese Nummer.';

  @override
  String get sentinel_appealNotOpen =>
      'Für diesen Fall gibt es keine aktive Sperre oder schon einen offenen Einspruch.';

  @override
  String get sentinel_appealTooMany =>
      'Zu viele Einsprüche. Versuche es in einer Minute erneut.';

  @override
  String get sentinel_failed =>
      'Moderationsdienst nicht erreichbar. Versuche es später erneut.';

  @override
  String get privacy_netSentinel =>
      'Moderation: nur wenn du die Community-Moderation einschaltest. Die Sperrliste sowie deine Meldungen und Einsprüche laufen über sentinel-relay.meshmayhem.org zur NOTORYX-Moderation.';

  @override
  String get mapTrust_favoritesOnly => 'Nur Favoriten';

  @override
  String get mapTrust_favoritesOnlyHint => 'Alle Knoten ohne Stern ausblenden';

  @override
  String get topology_flows => 'Flüsse';

  @override
  String get topology_network => 'Netz';

  @override
  String get topology_hint =>
      'Die Ringe zeigen, wie viele Sprünge du in der Mitte entfernt bist. Dickere Linien trugen mehr Nachrichten, größere Punkte haben mehr weitergeleitet. Tippe auf einen Punkt, um den Repeater zu sehen.';

  @override
  String topology_semantics(int repeaters, int rings) {
    return 'Netzdiagramm. $repeaters Repeater auf $rings Ringen um dich.';
  }

  @override
  String get zones_title => 'Zonen- & Wegalarme';

  @override
  String get zones_toolSubtitle =>
      'Alarm, wenn jemand eine Zone betritt oder verlässt oder vom Weg abkommt';

  @override
  String get zones_enabled => 'Alarme an';

  @override
  String get zones_enabledHint =>
      'Nutzt Positionen aus Adverts, die dein Funkgerät hört. Ein Alarm ist also nur so aktuell wie das letzte Advert.';

  @override
  String get zones_watch => 'Beobachten';

  @override
  String get zones_scopeFavorites => 'Favoriten';

  @override
  String get zones_scopeEveryone => 'Alle';

  @override
  String get zones_includeSelf => 'Auch mein Funkgerät';

  @override
  String get zones_zones => 'Zonen';

  @override
  String get zones_none =>
      'Noch keine Zonen. Leg eine um das Lager, einen Wanderparkplatz oder einen Treffpunkt an.';

  @override
  String get zones_add => 'Zone hinzufügen';

  @override
  String get zones_edit => 'Zone bearbeiten';

  @override
  String get zones_name => 'Name';

  @override
  String get zones_defaultName => 'Zone';

  @override
  String get zones_center => 'Mittelpunkt';

  @override
  String get zones_centerMyRadio => 'Position meines Funkgeräts';

  @override
  String zones_centerWaypoint(String name) {
    return 'Wegpunkt: $name';
  }

  @override
  String get zones_noCenter =>
      'Dein Funkgerät hat keine Position und es gibt keine Wegpunkte. Setze zuerst eine Position oder speichere einen Wegpunkt.';

  @override
  String zones_radius(String distance) {
    return 'Radius: $distance';
  }

  @override
  String get zones_alertOn => 'Alarm beim';

  @override
  String get zones_onEnter => 'Betreten';

  @override
  String get zones_onLeave => 'Verlassen';

  @override
  String get zones_onBoth => 'Beides';

  @override
  String get zones_delete => 'Zone löschen';

  @override
  String zones_full(int count) {
    return 'Du kannst bis zu $count Zonen behalten.';
  }

  @override
  String get zones_trail => 'Weg';

  @override
  String get zones_trailNone => 'Kein Weg beobachtet';

  @override
  String get zones_trailHint =>
      'Wähle eine Wegpunkt-Route oder einen aufgezeichneten Track. Wer beobachtet wird und sich weiter als das Limit entfernt, löst einen Alarm aus.';

  @override
  String zones_offTrailLimit(String distance) {
    return 'Abseits des Wegs ab $distance';
  }

  @override
  String get zones_you => 'Du';

  @override
  String zones_trackName(String date, String km) {
    return 'Track $date · $km km';
  }

  @override
  String zones_alertEnteredTitle(String zone) {
    return '$zone betreten';
  }

  @override
  String zones_alertEnteredBody(String name, String zone) {
    return '$name ist in $zone.';
  }

  @override
  String zones_alertLeftTitle(String zone) {
    return '$zone verlassen';
  }

  @override
  String zones_alertLeftBody(String name, String zone) {
    return '$name hat $zone verlassen.';
  }

  @override
  String get zones_alertOffTrailTitle => 'Vom Weg abgekommen';

  @override
  String zones_alertOffTrailBody(String name, String distance, String trail) {
    return '$name ist $distance von $trail entfernt.';
  }

  @override
  String get fw_title => 'Firmware aktualisieren';

  @override
  String get fw_unknownVersion => 'Firmware-Version noch nicht gemeldet';

  @override
  String fw_updateAvailable(String version) {
    return 'Neuere Companion-Firmware verfügbar: $version';
  }

  @override
  String get fw_upToDate =>
      'Dieses Funkgerät hat die neueste Companion-Firmware.';

  @override
  String get fw_checkFailed =>
      'Prüfung fehlgeschlagen. Vielleicht bist du offline.';

  @override
  String get fw_checkLatest => 'Neueste Version prüfen';

  @override
  String get fw_checkPrivacy =>
      'Die Prüfung fragt GitHub nach der MeshCore-Versionsliste. Über dein Funkgerät wird nichts gesendet.';

  @override
  String get fw_stepsTitle => 'So aktualisierst du';

  @override
  String get fw_step1 =>
      'Sichere zuerst. Ein Update kann Einstellungen und Kontakte zurücksetzen.';

  @override
  String get fw_backup => 'Verschlüsselte Sicherung';

  @override
  String get fw_step2 =>
      'Öffne auf einem Computer mit Chrome oder Edge den offiziellen MeshCore-Web-Flasher und verbinde das Funkgerät per USB.';

  @override
  String get fw_openFlasher => 'Web-Flasher öffnen';

  @override
  String get fw_copyLink => 'Link kopieren';

  @override
  String get fw_linkCopied => 'Link kopiert';

  @override
  String get fw_step3 =>
      'Wähle genau dein Board und dann die Companion-Firmware für deine Verbindungsart (Bluetooth, USB oder WLAN). Repeater- und Room-Server-Firmware funktionieren mit dieser App nicht.';

  @override
  String get fw_step4 =>
      'Danach hier wieder verbinden. Falls Einstellungen zurückgesetzt wurden, stelle die Sicherung wieder her.';

  @override
  String get fw_cautionTitle => 'Bevor du beginnst';

  @override
  String get fw_caution =>
      'Lade das Funkgerät vorher auf und lass das Kabel bis zum Ende stecken. Schlägt ein Update fehl, lässt sich das Gerät meist per USB neu flashen. Diese App flasht nie selbst Firmware.';

  @override
  String get fw_open => 'Firmware aktualisieren – Anleitung';

  @override
  String get idKey_title => 'Schlüssel-Backup';

  @override
  String get idKey_tileSubtitle =>
      'Privaten Schlüssel des Funkgeräts sichern oder wiederherstellen';

  @override
  String get idKey_explainer =>
      'Die Identität deines Funkgeräts ist sein privater Schlüssel. Bewahre eine Kopie auf, um die Identität auf ein anderes Gerät zu übertragen oder nach einem Zurücksetzen wiederherzustellen. Deine Kontakte erkennen dich weiterhin.';

  @override
  String get idKey_backupLabel => 'Sichern';

  @override
  String get idKey_showKey => 'Privaten Schlüssel anzeigen';

  @override
  String get idKey_showConfirmTitle => 'Privaten Schlüssel anzeigen?';

  @override
  String get idKey_showConfirmBody =>
      'Wer diesen Schlüssel sieht, kann deine Direktnachrichten lesen und in deinem Namen senden. Zeige ihn nur ungestört an.';

  @override
  String get idKey_show => 'Anzeigen';

  @override
  String get idKey_copy => 'Schlüssel kopieren';

  @override
  String get idKey_copied =>
      'Schlüssel kopiert. Bewahre ihn sicher auf und leere danach die Zwischenablage.';

  @override
  String get idKey_importLabel => 'Wiederherstellen';

  @override
  String get idKey_importHint => '128-stelligen Hex-Schlüssel einfügen';

  @override
  String get idKey_importInvalid =>
      'Ein Schlüssel hat genau 128 Hex-Zeichen (0–9, a–f).';

  @override
  String get idKey_importButton => 'Identität ersetzen';

  @override
  String get idKey_importConfirmTitle =>
      'Identität dieses Funkgeräts ersetzen?';

  @override
  String get idKey_importConfirmBody =>
      'Das Funkgerät übernimmt die Identität aus diesem Schlüssel. Der bisherige Schlüssel ist endgültig weg, wenn du ihn nicht gesichert hast.';

  @override
  String get idKey_importDone => 'Identität ersetzt.';

  @override
  String get idKey_warning =>
      'Gib diesen Schlüssel niemals weiter. Wer ihn hat, kann deine Direktnachrichten lesen und sich als du ausgeben.';

  @override
  String get idKey_errNotConnected => 'Verbinde zuerst ein Funkgerät.';

  @override
  String get idKey_errTimeout =>
      'Das Funkgerät hat nicht geantwortet. Versuche es erneut.';

  @override
  String get idKey_errDisabled =>
      'Die Firmware dieses Funkgeräts hat die Schlüsselsicherung deaktiviert.';

  @override
  String get idKey_errRejected =>
      'Das Funkgerät hat abgelehnt. Prüfe den Schlüssel und versuche es erneut.';

  @override
  String get hopTie_title => 'Gedächtnis für gleiche IDs';

  @override
  String get hopTie_tileSubtitle =>
      'Repeater mit gleicher Kurz-ID jedes Mal gleich benennen';

  @override
  String get hopTie_explainer =>
      'Ein Pfad enthält pro Hop nur eine Kurz-ID, und mehrere Repeater können sich eine teilen. Wenn die Position einen davon auswählt, merkt sich die App diese Wahl für dieselbe Stelle im Pfad und nutzt sie erneut, wenn keine Position vorliegt oder zwei Repeater etwa gleich nah sind.';

  @override
  String get hopTie_ttl => 'Merken für';

  @override
  String hopTie_days(int days) {
    return '$days T';
  }

  @override
  String get hopTie_ttlHelp =>
      'Eine Wahl, die so viele Tage nicht erneut genutzt wird, wird vergessen. 1 bis 180 Tage; Standard 30.';

  @override
  String get hopTie_margin => 'Gleichstand-Spanne';

  @override
  String get hopTie_marginHelp =>
      'Wie nah die Entfernungen zweier Repeater beieinander liegen müssen (in %), damit die gemerkte Wahl entscheidet. 0 heißt nur exakter Gleichstand; bis 20; Standard 5.';

  @override
  String hopTie_forget(int count) {
    return 'Gemerkte Wahl vergessen ($count)';
  }

  @override
  String get hopTie_less => 'Weniger';

  @override
  String get hopTie_more => 'Mehr';

  @override
  String get bk_rolledBack =>
      'Wiederherstellen ist fehlgeschlagen, daher wurden alle Einstellungen zurückgesetzt. Nichts wurde geändert.';

  @override
  String get outbox_maybeSent =>
      'Das Senden wurde unterbrochen, die Nachricht ist also vielleicht schon raus. Sie steht wieder im Eingabefeld: Prüfe das, bevor du sie erneut sendest.';

  @override
  String get outbox_tooLong =>
      'Zu lang für das Funkgerät, daher wieder im Eingabefeld zum Kürzen.';

  @override
  String get rf_title => 'Funkgerät-Funktionen';

  @override
  String get rf_radioStats => 'Live-Funkstatistik';

  @override
  String get rf_textCli => 'Textbefehlszeile';

  @override
  String get rf_channelData => 'Kanaldaten';

  @override
  String get rf_signedPosts => 'Signierte Kanalbeiträge';

  @override
  String get rf_rawPackets => 'Rohpakete';

  @override
  String get rf_floodCorridor => 'Flood-Korridor (eigene Firmware)';

  @override
  String get rf_supported => 'Unterstützt';

  @override
  String get rf_unsupported => 'Nicht unterstützt';

  @override
  String get rf_unknown => 'Unbekannt';

  @override
  String get rf_evNotConnected => 'Verbinde ein Funkgerät, um das zu prüfen.';

  @override
  String get rf_evNotChecked => 'Noch nicht geprüft.';

  @override
  String get rf_evProbeAnswered =>
      'Das Funkgerät hat auf die Prüfung geantwortet.';

  @override
  String get rf_evProbeRejected =>
      'Das Funkgerät meldet, dass es das nicht unterstützt.';

  @override
  String get rf_evDerived =>
      'Braucht Kanaldaten und den Schlüssel des Funkgeräts.';

  @override
  String rf_evVersion(int have, int need) {
    return 'Funkgerät meldet Protokoll v$have; nötig ist v$need.';
  }

  @override
  String fieldOps_regionDamaged(int count) {
    return '$count beschädigte Kacheldateien wurden entfernt (abgebrochen oder keine Bilder). Lade das Gebiet erneut herunter, um sie zu ersetzen.';
  }

  @override
  String fieldOps_regionMissingByZoom(String list) {
    return 'Fehlend je Zoomstufe: $list';
  }

  @override
  String batteryWatch_basis(int count, String days, String confidence) {
    return 'Basierend auf $count Messungen über $days Tage: $confidence.';
  }

  @override
  String get batteryWatch_confGood => 'ein klarer Trend';

  @override
  String get batteryWatch_confLow =>
      'zu wenige oder zu verstreut, um sicher zu sein';

  @override
  String get batteryWatch_maybeFalling =>
      'Könnte fallen, aber es gibt noch zu wenige Messungen.';

  @override
  String batteryWatch_gap(String days) {
    return 'Längste Lücke ohne Messung: $days Tage.';
  }

  @override
  String get ml_title => 'Karte als Liste';

  @override
  String get ml_intro =>
      'Alles auf der Karte in Worten, das Nächste zuerst. Entfernungen gelten in Luftlinie ab deinem Funkgerät. Eine Route ist der Funkweg der Nachrichten, kein Weg im Gelände.';

  @override
  String get ml_nodes => 'Knoten';

  @override
  String get ml_waypoints => 'Wegpunkte';

  @override
  String get ml_none => 'Keine';

  @override
  String get ml_noOwnPosition =>
      'Entfernung unbekannt: dein Funkgerät hat keine Position';

  @override
  String ml_heard(String ago) {
    return 'gehört $ago';
  }

  @override
  String get ml_showMap => 'Karte zeigen';

  @override
  String ml_route(String hops) {
    return 'Funkroute: $hops';
  }

  @override
  String ml_routeVia(String hops, String ids) {
    return 'Funkroute: $hops über $ids';
  }

  @override
  String get ml_routeNone => 'noch keine Funkroute bekannt';

  @override
  String ml_hop(int index, int total, String name) {
    return 'Funk-Hop $index von $total: $name';
  }

  @override
  String ml_distanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'Norden',
      'ne': 'Nordosten',
      'e': 'Osten',
      'se': 'Südosten',
      's': 'Süden',
      'sw': 'Südwesten',
      'w': 'Westen',
      'nw': 'Nordwesten',
      'other': '',
    });
    return '$distance Richtung $_temp0';
  }

  @override
  String get mapHub_introAll =>
      'Alle Abdeckungs- und Kartenwerkzeuge an einem Ort: sieh, wie weit dein Funkgerät reicht, und halte Karten und Regionen für unterwegs ohne Netz bereit.';

  @override
  String get mapHub_coverageSection => 'Abdeckung';

  @override
  String get coverageModes_capture => 'Erfassen';

  @override
  String get coverageModes_wardrive => 'Wardrive';

  @override
  String get coverageModes_hexagons => 'Sechsecke';

  @override
  String get coverageModes_gaps => 'Lücken';

  @override
  String get coverageModes_antenna => 'Antenne';

  @override
  String get coverageModes_hunt => 'Suche';

  @override
  String get coverageModes_entryHint =>
      'Erfassen, Wardrive, Sechsecke, Lückenfinder und Antennen-Werkzeuge an einem Ort';

  @override
  String get mapHub_mapsSection => 'Karten';

  @override
  String get bastionTools_mapHintAll =>
      'Abdeckung aufzeichnen, Wardrive, Abdeckungs-Sechsecke, Antennenabdeckung und -suche, Offline-Karten und Regionen';

  @override
  String get toolsMoved_title => 'Einige Werkzeuge sind umgezogen';

  @override
  String toolsMoved_body(String mapHub, String repeaterTools) {
    return 'Wardrive, Abdeckungs-Sechsecke, Antennenabdeckung und Antennensuche sind jetzt zusammen unter $mapHub. Repeater-Werkzeuge, die doppelt aufgeführt waren, findest du jetzt nur noch unter $repeaterTools. Die Suche hier findet sie alle weiterhin.';
  }

  @override
  String get toolsMoved_ok => 'Verstanden';

  @override
  String get deliv_failedMarker => 'Nicht zugestellt';

  @override
  String deliv_failedMarkerHint(String name) {
    return 'Deine letzte Nachricht an $name wurde nicht zugestellt. Zeigt den Grund und wie du es behebst.';
  }

  @override
  String get deliv_retryFlood => 'Per Flutung erneut senden';

  @override
  String get deliv_pickRoute => 'Route wählen, dann erneut senden';

  @override
  String get map_toolLocate => 'Orten';

  @override
  String get map_toolAdvert => 'Advert';

  @override
  String get map_toolFilter => 'Filter';

  @override
  String get map_toolTraffic => 'Verkehr';

  @override
  String get map_toolSearch => 'Suchen';

  @override
  String get map_toolFitAll => 'Alle zeigen';

  @override
  String get map_toolOptions => 'Optionen';

  @override
  String get traffic_kindAdvert => 'Advert';

  @override
  String get traffic_kindDirect => 'Direktnachricht';

  @override
  String get traffic_kindChannel => 'Kanalnachricht';

  @override
  String get traffic_kindAck => 'Bestätigung';

  @override
  String get traffic_kindTrace => 'Trace';

  @override
  String get traffic_kindPath => 'Pfad';

  @override
  String get traffic_listening => 'Warte auf Pakete…';

  @override
  String get traffic_unknownSender => 'Unbekannter Absender';

  @override
  String traffic_heardFrom(String name, String snr) {
    return 'Gehört von $name · $snr dB';
  }

  @override
  String traffic_heardDirect(String snr) {
    return 'Direkt gehört · $snr dB';
  }

  @override
  String traffic_lastHop(String name, String snr) {
    return 'Letzter Hop $name · $snr dB';
  }

  @override
  String traffic_flood(int hops) {
    return 'Flood $hops';
  }

  @override
  String get traffic_direct => 'Direkt';

  @override
  String traffic_notOnMapCount(int count) {
    return '$count nicht auf der Karte';
  }

  @override
  String traffic_ageSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String traffic_notOnMapList(String names) {
    return 'Nicht auf der Karte: $names';
  }

  @override
  String get traffic_filterTitle => 'Angezeigte Pakettypen';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Routing-Algorithmus auf Standard zurücksetzen';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Routing-Algorithmus-Einstellungen auf Werkseinstellungen zurücksetzen';

  @override
  String get appSettings_routingResetToDefault =>
      'Routing-Algorithmus-Einstellungen auf Standard zurückgesetzt';

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten als Spam markiert',
      one: '1 Nachricht als Spam markiert',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten als Kein Spam markiert',
      one: '1 Nachricht als Kein Spam markiert',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_title => 'Nachrichtenfilter';

  @override
  String get messageFilter_settingsSubtitle =>
      'Spam und wiederholte Nachrichten ausblenden';

  @override
  String get messageFilter_enabled => 'Nachrichten filtern';

  @override
  String get messageFilter_enabledSubtitle => 'Gilt für Kanalnachrichten';

  @override
  String get messageFilter_displayTitle => 'Gefilterte Nachrichten';

  @override
  String get messageFilter_displayPlaceholder => 'Kleinen Platzhalter anzeigen';

  @override
  String get messageFilter_displayHide => 'Komplett ausblenden';

  @override
  String get messageFilter_displayHideHelp =>
      'Ausgeblendete Nachrichten bleiben in der Liste „Gefilterte Nachrichten“.';

  @override
  String get messageFilter_rulesSection => 'Ihre Regeln';

  @override
  String get messageFilter_rulesEmpty =>
      'Noch keine Regeln. Fügen Sie ein Wort, eine Wortgruppe oder einen Absendernamen hinzu, um passende Nachrichten auszublenden.';

  @override
  String get messageFilter_addRule => 'Regel hinzufügen';

  @override
  String get messageFilter_editRule => 'Regel bearbeiten';

  @override
  String get messageFilter_rulePattern => 'Wort, Wortgruppe oder Name';

  @override
  String get messageFilter_rulePatternHint => 'z. B. meshos';

  @override
  String get messageFilter_ruleWhere => 'Suchen in';

  @override
  String get messageFilter_ruleFieldText => 'Nachrichtentext';

  @override
  String get messageFilter_ruleFieldSender => 'Absendername';

  @override
  String get messageFilter_ruleFieldBoth => 'Beides';

  @override
  String get messageFilter_ruleMatch => 'Übereinstimmung';

  @override
  String get messageFilter_ruleMatchContains => 'Enthält';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Ganzes Wort';

  @override
  String get messageFilter_ruleMatchExact => 'Genau';

  @override
  String get messageFilter_ruleDeleted => 'Regel gelöscht';

  @override
  String get messageFilter_ruleSaved => 'Regel gespeichert';

  @override
  String get messageFilter_automaticSection => 'Automatisch';

  @override
  String get messageFilter_duplicates => 'Wiederholte Nachrichten';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Dieselbe Nachricht erneut gesendet oder von mehreren Absendern';

  @override
  String get messageFilter_repeatSends => 'Sendungen bis zur Wiederholung';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Nachricht ausblenden, wenn derselbe Absender sie innerhalb von 10 Minuten $count-mal sendet';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Wiederholte Zeichen';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Lange Folgen desselben Zeichens, z. B. „aaaaaaaaaaaaaaaaaaaa“';

  @override
  String get messageFilter_learning => 'Aus Spam-Markierungen lernen';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam Spam- und $notSpam Kein-Spam-Beispiele';
  }

  @override
  String get messageFilter_resetLearning => 'Gelerntes zurücksetzen';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Alles vergessen, was aus Ihren Markierungen „Spam“ und „Kein Spam“ gelernt wurde? Ihre Regeln bleiben erhalten.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Gefilterte Nachrichten ($count)';
  }

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'Es wurde nichts gefiltert.';

  @override
  String get messageFilter_ghostSingle =>
      'Ausgeblendete Nachricht · Zum Anzeigen tippen';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgeblendete Nachrichten · Zum Anzeigen tippen',
      one: '$count ausgeblendete Nachricht · Zum Anzeigen tippen',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Ausgeblendete Nachricht wird angezeigt · Zum Ausblenden tippen';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ausgeblendete Nachrichten werden angezeigt · Zum Ausblenden tippen',
      one: '1 ausgeblendete Nachricht wird angezeigt · Zum Ausblenden tippen',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Gefiltert: passt zu „$pattern“';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Gefiltert: Absender „$pattern“';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Gefiltert: wiederholte Zeichen';

  @override
  String get messageFilter_reasonDuplicate =>
      'Gefiltert: wiederholte Nachricht';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Gefiltert: dieselbe Nachricht von mehreren Absendern';

  @override
  String get messageFilter_reasonLearned =>
      'Gefiltert: ähnelt Nachrichten, die Sie als Spam markiert haben';

  @override
  String get messageFilter_reasonManual =>
      'Gefiltert: Sie haben dies als Spam markiert';

  @override
  String get messageFilter_notSpam => 'Kein Spam';

  @override
  String get messageFilter_hideAgain => 'Verbergen';

  @override
  String get messageFilter_markSpam => 'Als Spam markieren';

  @override
  String get messageFilter_markedSpam => 'Als Spam markiert';

  @override
  String get messageFilter_markedNotSpam => 'Als Kein Spam markiert';

  @override
  String get messageFilter_filterSender => 'Diesen Absender filtern';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Alle Nachrichten von „$name“ ausblenden?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Ähnliche Nachrichten filtern…';

  @override
  String get messageFilter_channelToggle =>
      'Nachrichten in diesem Kanal filtern';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Von Ihrem Nachrichtenfilter ausgeblendet';

  @override
  String get autoRemove_setting => 'Remove old nodes automatically';

  @override
  String get autoRemove_settingHint =>
      'Removes contacts and repeaters from the radio when they have not been heard for this long. Favorites, chats with unread messages and chats you used in that time are kept.';

  @override
  String get autoRemove_confirmTitle => 'Remove old nodes automatically?';

  @override
  String autoRemove_confirmBody(String period) {
    return 'Each time the app loads the radio\'s contacts, it will remove nodes not heard for $period. Their chat history on this phone is deleted too. Favorites are never removed. Removed nodes stay in Discovery and can be added again.';
  }

  @override
  String autoRemove_confirmNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts will be removed right now.',
      one: '1 contact will be removed right now.',
      zero: 'No contacts will be removed right now.',
    );
    return '$_temp0';
  }

  @override
  String get autoRemove_confirmLater =>
      'No radio is connected. Removal starts the next time one connects.';

  @override
  String get autoRemove_confirmYes => 'Turn on';

  @override
  String get stale_setting => 'Knoten als veraltet markieren nach';

  @override
  String get stale_settingHint =>
      'Kontakte und Repeater, die so lange nicht gehört wurden, werden in der Liste als veraltet markiert und auf der Karte blasser gezeigt.';

  @override
  String get stale_off => 'Aus';

  @override
  String stale_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
    );
    return '$_temp0';
  }

  @override
  String stale_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String stale_badge(String age) {
    return 'veraltet · $age';
  }

  @override
  String get rangeRings_toggle => 'Entfernungsringe';

  @override
  String get rangeRings_hint =>
      'Entfernungsringe um Ihre Position, passend zur Ansicht';

  @override
  String get rangeRings_noPosition =>
      'Ihre Position ist noch unbekannt, daher können keine Entfernungsringe gezeichnet werden.';

  @override
  String get sarneg_title => 'SARNEG-Codewort';

  @override
  String get sarneg_toolSubtitle =>
      'Koordinaten und Frequenzen als Codebuchstaben senden';

  @override
  String get sarneg_intro =>
      'Vereinbart ein Wort aus 10 Buchstaben ohne doppelten Buchstaben. Der erste Buchstabe steht für 0, der nächste für 1 und so weiter, sodass die Zahlen einer Nachricht als Buchstaben gesendet werden.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG verbirgt Zahlen (Koordinaten, Frequenzen, Uhrzeiten) vor zufälligen Mithörern. Es ist keine Verschlüsselung: Wer einige Nachrichten hört, kann das Wort herausfinden. Für Wichtiges weiter private Kanäle nutzen.';

  @override
  String get sarneg_noWord => 'Auf diesem Telefon ist noch kein Codewort.';

  @override
  String get sarneg_typeWord => 'Wort eingeben';

  @override
  String get sarneg_scanOrPaste => 'Scannen oder einfügen';

  @override
  String get sarneg_change => 'Ändern';

  @override
  String get sarneg_share => 'Teilen';

  @override
  String get sarneg_forget => 'Vergessen';

  @override
  String get sarneg_forgetTitle => 'Codewörter vergessen?';

  @override
  String get sarneg_forgetBody =>
      'Bereits empfangene Nachrichten bleiben erhalten, aber dieses Telefon kann sie nicht mehr entschlüsseln.';

  @override
  String get sarneg_cancel => 'Abbrechen';

  @override
  String get sarneg_save => 'Speichern';

  @override
  String get sarneg_done => 'Fertig';

  @override
  String get sarneg_todayWord => 'Wort für heute';

  @override
  String get sarneg_todayWordDated => 'Wort für heute (datiert)';

  @override
  String get sarneg_show => 'Wort anzeigen';

  @override
  String get sarneg_hide => 'Wort verbergen';

  @override
  String get sarneg_datedTitle => 'Wörter für bestimmte Tage';

  @override
  String get sarneg_datedHint =>
      'An diesen Tagen ersetzt das datierte Wort das Hauptwort. Vergangene Tage werden entfernt.';

  @override
  String get sarneg_addDay => 'Tag hinzufügen';

  @override
  String sarneg_removeDay(String day) {
    return '$day entfernen';
  }

  @override
  String get sarneg_dayPickerHelp => 'Tag für dieses Wort';

  @override
  String sarneg_wordForDay(String day) {
    return 'Wort für $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'Höchstens $count datierte Wörter';
  }

  @override
  String get sarneg_setTitle => 'Codewort festlegen';

  @override
  String get sarneg_changeTitle => 'Codewort ändern';

  @override
  String get sarneg_problemLength => 'Genau 10 Buchstaben verwenden';

  @override
  String get sarneg_problemLetters => 'Nur die Buchstaben A bis Z verwenden';

  @override
  String get sarneg_problemRepeats => 'Kein Buchstabe darf doppelt vorkommen';

  @override
  String get sarneg_tryTitle => 'Von Hand kodieren oder dekodieren';

  @override
  String get sarneg_numbersToEncode => 'Zu kodierende Zahlen';

  @override
  String get sarneg_lettersToDecode => 'Zu dekodierende Buchstaben';

  @override
  String get sarneg_copy => 'Kopieren';

  @override
  String get sarneg_copied => 'Kopiert';

  @override
  String get sarneg_shareTitle => 'Codewort teilen';

  @override
  String get sarneg_shareBody =>
      'Zeigt es eurem Team persönlich. Wer es scannt, kann eure SARNEG-Nachrichten lesen.';

  @override
  String get sarneg_copyText => 'Als Text kopieren';

  @override
  String get sarneg_copiedPrivate =>
      'Kopiert. Nur an einem privaten Ort einfügen.';

  @override
  String get sarneg_importTitle => 'Codewort übernehmen';

  @override
  String get sarneg_scanQr => 'QR-Code scannen';

  @override
  String get sarneg_pasteLabel => 'Oder den Text einfügen';

  @override
  String get sarneg_useWord => 'Dieses Wort verwenden';

  @override
  String get sarneg_saved => 'Codewort gespeichert';

  @override
  String get sarneg_badShare => 'Kein gültiges SARNEG-Codewort';

  @override
  String get sarneg_cameraOff => 'Kamera nicht verfügbar. Text unten einfügen.';

  @override
  String get sarneg_composeTitle => 'Zahlen in SARNEG senden';

  @override
  String get sarneg_composeHint =>
      'Ziffern werden als Codebuchstaben gesendet. Andere Wörter bleiben unverändert.';

  @override
  String get sarneg_numbersToSend => 'Zu sendende Zahlen';

  @override
  String get sarneg_addPosition => 'Meine Position hinzufügen';

  @override
  String get sarneg_goesOutAs => 'Wird gesendet als';

  @override
  String get sarneg_putInMessage => 'In Nachricht einfügen';

  @override
  String get sarneg_needWord =>
      'Legt zuerst das Codewort eures Teams fest. Alle, die die Zahlen lesen sollen, brauchen dasselbe Wort.';

  @override
  String get sarneg_locationOff => 'Standort ist für diese App aus';

  @override
  String get sarneg_noFix => 'Noch keine Position. Im Freien erneut versuchen.';

  @override
  String get sarneg_composeTooltip => 'Zahlen in SARNEG senden';

  @override
  String get sarneg_tapToDecode => 'SARNEG · zum Dekodieren tippen';

  @override
  String get sarneg_noWordSet => 'SARNEG · kein Codewort festgelegt';

  @override
  String sarneg_decoded(String text) {
    return 'Dekodiert: $text';
  }

  @override
  String get sarneg_decodeA11y => 'SARNEG-Zahlen dekodieren';

  @override
  String get sarneg_wordHidden => 'Codewort verborgen';

  @override
  String get discoveredContacts_importNodes => 'Knoten importieren';

  @override
  String get discoveredContacts_importHint =>
      'Liest Kontaktlinks, öffentliche Schlüssel oder eine JSON- oder CSV-Liste von Knoten. Sie werden dieser Liste hinzugefügt, nicht deinem Funkgerät.';

  @override
  String get discoveredContacts_importFromFile => 'Aus einer Datei';

  @override
  String get discoveredContacts_importFromClipboard => 'Aus der Zwischenablage';

  @override
  String get discoveredContacts_importFailed => 'Konnte nicht gelesen werden';

  @override
  String get discoveredContacts_importNone => 'Keine Knoten gefunden';

  @override
  String get discoveredContacts_importNotConnected =>
      'Verbinde zuerst dein Funkgerät';

  @override
  String discoveredContacts_importResult(int added, int updated, int skipped) {
    return '$added neu, $updated aktualisiert, $skipped übersprungen';
  }

  @override
  String home_knownNodes(int chats, int repeaters, int rooms) {
    return 'Chats $chats · Repeater $repeaters · Räume $rooms';
  }

  @override
  String home_radioHolds(int count, int max) {
    return 'Funkgerät speichert $count von $max Kontakten';
  }

  @override
  String get wardrive_modeDiscovery => 'Discovery';

  @override
  String get wardrive_modeTrace => 'Trace';

  @override
  String get wardrive_modeChannel => 'Kanal';

  @override
  String get wardrive_modeHybrid => 'Hybrid';

  @override
  String get wardrive_repeaters => 'Repeater';

  @override
  String get wardrive_skipped => 'übersprungen';

  @override
  String get wardrive_pingNow => 'Jetzt pingen';

  @override
  String get wardrive_settings => 'Wardrive-Einstellungen';

  @override
  String wardrive_gpsAccuracy(int metres) {
    return 'GPS ±$metres m';
  }

  @override
  String get wardrive_noGps => 'Kein Telefon-GPS';

  @override
  String wardrive_noise(int dbm) {
    return 'Rauschen $dbm dBm';
  }

  @override
  String get wardrive_passiveOn => 'Gehörter Verkehr wird protokolliert';

  @override
  String get wardrive_waitChannel =>
      'Füge den Kanal #wardriving hinzu, um Kanal-Pings zu nutzen.';

  @override
  String get wardrive_waitTraceTarget =>
      'Wähle in den Wardrive-Einstellungen einen Repeater für Trace.';

  @override
  String get wardrive_waitMove => 'Warte, bis du dich 25 m bewegt hast.';

  @override
  String get wardrive_waitCovered =>
      'Hier schon abgedeckt, Ping wird übersprungen.';

  @override
  String get wardrive_interval => 'Ping alle';

  @override
  String get wardrive_waitForMove => 'Erst nach 25 m Bewegung';

  @override
  String get wardrive_skipCovered => 'Bereits abgedeckte Felder überspringen';

  @override
  String wardrive_skipDays(int days) {
    return 'Abgedeckt heißt: Ein Repeater hat dich dort in den letzten $days Tagen gehört';
  }

  @override
  String get wardrive_passive => 'Gehörten Verkehr protokollieren';

  @override
  String get wardrive_passiveHint =>
      'Kostenlose Abdeckung aus Paketen, die dein Funkgerät ohnehin hört. Keine Sendezeit.';

  @override
  String get wardrive_traceTarget => 'Repeater für Trace';

  @override
  String get wardrive_none => 'Keiner';

  @override
  String get wardrive_carRepeater => 'Mein Auto-Repeater';

  @override
  String get wardrive_carRepeaterHint =>
      'Wird immer ignoriert: Er ist direkt neben dir';

  @override
  String get wardrive_ignoreStrong => 'Signale ab −30 dBm ignorieren';

  @override
  String get wardrive_background =>
      'Bei ausgeschaltetem Bildschirm weiterlaufen';

  @override
  String get wardrive_backgroundHint =>
      'Android zeigt während einer Fahrt eine Benachrichtigung.';

  @override
  String get wardrive_recordNoise => 'Rauschpegel aufzeichnen';

  @override
  String get wardrive_pickRepeater => 'Repeater wählen';

  @override
  String get wardrive_noRepeaters =>
      'Noch keine Repeater mit bekanntem Schlüssel. Füge zuerst einen als Kontakt hinzu.';

  @override
  String get wardrive_kindPassive => 'Selbst gehörter Verkehr';

  @override
  String get wardrive_kindSkipped => 'Übersprungen: bereits abgedeckt';

  @override
  String get wardrive_notifTitle => 'Wardrive läuft';

  @override
  String get wardrive_notifText =>
      'Deine Position wird für die Abdeckungskarte verfolgt';

  @override
  String wardrive_replyHere(String here) {
    return 'Du hast ihn mit $here dB gehört';
  }

  @override
  String wardrive_replyThere(String there) {
    return 'Hat dich mit $there dB gehört';
  }

  @override
  String get wardrive_replyRelayed => 'Hat deinen Ping weitergegeben';

  @override
  String get wardrive_explainTrace =>
      'Jeder Ping ist ein Zero-Hop-Trace zum gewählten Repeater: Er misst, wie gut ihr euch gegenseitig hört, in beide Richtungen.';

  @override
  String get wardrive_explainChannel =>
      'Jeder Ping ist eine Nachricht an #wardriving. Repeater, die sie weitergeben, zeigen, dass du das weitere Mesh erreichst, aber jeder Ping wird durchs ganze Mesh geflutet. Nutze ein langes Intervall.';

  @override
  String get wardrive_explainHybrid =>
      'Discovery- und Kanal-Pings wechseln sich ab: nahe Repeater beim einen Ping, das weitere Mesh beim nächsten.';

  @override
  String get wardrive_legendBothWays => 'Beide Richtungen';

  @override
  String get wardrive_legendRepeaterOnly => 'Nur Repeater';

  @override
  String get wardrive_legendPassive => 'Passiv';

  @override
  String get wardrive_legendNoAnswer => 'Keine Antwort';

  @override
  String get wardrive_legendSkipped => 'Übersprungen';

  @override
  String wardrive_squareSize(int metres) {
    return '$metres-m-Felder';
  }

  @override
  String get wardrive_thisDrive => 'Diese Fahrt';

  @override
  String get wardrive_allDrives => 'Alle Fahrten';

  @override
  String get wardrive_squareTitle => 'Felddetails';

  @override
  String wardrive_squareSummary(int pings, int heard, int passive) {
    return '$pings Pings · $heard gehört · $passive passiv';
  }

  @override
  String wardrive_squareLast(String time) {
    return 'zuletzt $time';
  }

  @override
  String get wardrive_showOnly => 'Nur diesen';

  @override
  String wardrive_showingOnly(String name) {
    return 'Nur $name';
  }

  @override
  String get wardrive_clearFilter => 'Alle zeigen';

  @override
  String get wardrive_repeaterStats => 'Repeater-Statistik';

  @override
  String wardrive_statsLine(int squares, String best, String avg) {
    return '$squares Felder · beste $best dB · Ø $avg dB';
  }

  @override
  String wardrive_farthest(String km) {
    return 'am weitesten $km km';
  }

  @override
  String get wardrive_noRepeatersHeard => 'Noch keine Repeater gehört.';

  @override
  String get wardrive_squareNoRepeaters =>
      'Hier hat kein Repeater geantwortet.';

  @override
  String get wardrive_noiseTitle => 'Rauschpegel';

  @override
  String get wardrive_noiseEmpty =>
      'Keine Rauschwerte in dieser Fahrt. Schalte in den Wardrive-Einstellungen „Rauschpegel aufzeichnen“ ein.';

  @override
  String wardrive_noiseSummary(int low, int high, int avg) {
    return '$low bis $high dBm, Mittel $avg dBm';
  }

  @override
  String get wardrive_noiseHint =>
      'Ruhig ist etwa −120 bis −100 dBm. Über −90 dBm ist das Band belegt oder etwas in der Nähe stört, und deine Reichweite sinkt. Grüne Markierungen wurden gehört, rote nicht; tippe eine an für ihre Repeater.';

  @override
  String get wardrive_export => 'Diese Fahrt exportieren';

  @override
  String get wardrive_exportHint => 'Teilt die Fahrt als Datei.';

  @override
  String get wardrive_formatGpx =>
      'Wegpunkte und Strecke, für die meisten Karten-Apps';

  @override
  String get wardrive_formatKml => 'Farbige Pins, für Google Earth';

  @override
  String get wardrive_formatCsv => 'Eine Zeile pro Repeater, für Tabellen';

  @override
  String get wardrive_formatGeojson =>
      'Alles, und lässt sich wieder in diese App importieren';

  @override
  String get wardrive_exportFailed =>
      'Die Fahrt konnte nicht exportiert werden.';

  @override
  String get wardrive_import => 'Fahrt importieren';

  @override
  String get wardrive_importFailed =>
      'Diese Datei ist keine aus dieser App als GeoJSON exportierte Fahrt.';

  @override
  String wardrive_imported(int pings) {
    return 'Fahrt zum Verlauf hinzugefügt ($pings Pings).';
  }

  @override
  String get wardrive_importDuplicate =>
      'Diese Fahrt ist schon in deinem Verlauf.';

  @override
  String get wardriveGuide_title => 'Wardriving-Anleitung';

  @override
  String get wardriveGuide_startTitle => 'Erste Schritte';

  @override
  String get wardriveGuide_startBody =>
      'Verbinde dein Funkgerät, wähle einen Modus und tippe auf Start. Der erste Ping geht sofort raus, danach einer pro Intervall, während du dich bewegst.\n\nMit Jetzt pingen pingst du sofort. Stopp speichert die Fahrt im Verlauf, wo du sie ansehen, exportieren oder löschen kannst.';

  @override
  String get wardriveGuide_modesTitle => 'Die Modi';

  @override
  String get wardriveGuide_modesBody =>
      'Discovery bittet Repeater in direkter Reichweite um Antwort. Es ist Zero-Hop, nutzt also nur dort Sendezeit, wo du bist, und misst beide Richtungen.\n\nTrace pingt einen gewählten Repeater und misst die Verbindung in beide Richtungen. Damit kartierst du, wie weit ein Repeater reicht.\n\nKanal sendet eine kurze Nachricht an #wardriving. Repeater, die sie weitergeben, zeigen, dass du das weitere Mesh erreichst, aber jeder Ping flutet das ganze Mesh. Nutze ein langes Intervall.\n\nHybrid wechselt zwischen Discovery und Kanal. Mit „Gehörten Verkehr protokollieren“ werden Pakete, die dein Funkgerät ohnehin hört, ohne Sendezeit mitkartiert.';

  @override
  String get wardriveGuide_coloursTitle => 'Was die Farben bedeuten';

  @override
  String get wardriveGuide_coloursBody =>
      'Die Karte ist in Felder von 100 oder 300 m eingeteilt.\n\nGrün: Ein Repeater hat dich gehört und du ihn. Türkis: Ein Repeater hat deinen Ping weitergegeben, aber nur eine Richtung ist bekannt. Blau: nur selbst gehörter Verkehr. Rot: Du hast gepingt und niemand hat geantwortet. Gelber Rand: Pings wurden übersprungen, weil das Feld schon abgedeckt war.\n\nTippe auf ein Feld für seine Repeater. Mit „Nur diesen“ oder über die Repeater-Statistik siehst du nur die Abdeckung eines Repeaters, nach Signal eingefärbt.';

  @override
  String get wardriveGuide_airtimeTitle => 'Rücksicht auf Sendezeit';

  @override
  String get wardriveGuide_airtimeBody =>
      'Jeder Ping nutzt Sendezeit, die sich alle teilen. Discovery und Trace sind Zero-Hop, nur Repeater in deiner Nähe hören sie. Kanal-Pings gehen durchs ganze Mesh.\n\nLass die 25-m-Regel und das Überspringen abgedeckter Felder an: Zusammen verhindern sie, dass du denselben Ort immer wieder pingst. In einem belebten Mesh pinge alle 60 s oder seltener. Passives Protokollieren ist kostenlos: Es hört nur zu.';

  @override
  String get wardriveGuide_antennaTitle => 'Antennen und Auto-Repeater';

  @override
  String get wardriveGuide_antennaBody =>
      'Die Ergebnisse hängen von deiner Antenne ab. Eine Antenne außen auf dem Dach hört viel mehr als eine im Auto. Nutze jedes Mal denselben Aufbau, damit Fahrten vergleichbar sind.\n\nEin Repeater im Auto würde jeden Ping beantworten und echte Abdeckung verdecken. Wähle ihn als „Mein Auto-Repeater“, dann wird er immer ignoriert. Alles ab −30 dBm ist direkt neben dir, keine Abdeckung, und wird ebenfalls ignoriert.';

  @override
  String get wardriveGuide_screenOffTitle => 'Bildschirm aus und Akku';

  @override
  String get wardriveGuide_screenOffBody =>
      'Schalte „Bei ausgeschaltetem Bildschirm weiterlaufen“ ein, um das Telefon während der Fahrt zu sperren. Android zeigt eine Benachrichtigung, während GPS weiterläuft.\n\nDas braucht mehr Akku. Lade dein Telefon bei langen Fahrten.';

  @override
  String get wardriveGuide_shareTitle => 'Fahrten teilen';

  @override
  String get wardriveGuide_shareBody =>
      'Exportiere eine Fahrt über das Menü als GPX oder KML für Karten-Apps, CSV für Tabellen oder GeoJSON. Nur GeoJSON enthält alles und lässt sich wieder importieren, auf diesem oder einem anderen Telefon.\n\nExportierte Dateien enthalten deine Positionen und Zeiten. Teile sie nur mit Menschen, denen du vertraust.';

  @override
  String get sarneg_randomWord => 'Zufallswort';

  @override
  String get sarneg_wellKnownWord =>
      'Dieses Wort steht in öffentlichen Anleitungen, also kann es jeder ausprobieren. Ein Zufallswort ist sicherer.';

  @override
  String get sarneg_clipboardClears =>
      'Die Zwischenablage wird nach 1 Minute geleert.';

  @override
  String get sarneg_autoClear => 'Wird nach 1 Minute ohne Eingabe geleert.';

  @override
  String get sarneg_optionsTitle => 'Optionen';

  @override
  String get sarneg_exactClear => 'Kopierten Text pünktlich löschen';

  @override
  String get sarneg_exactClearOn =>
      'An. Kopierter SARNEG-Text wird nach einer Minute gelöscht.';

  @override
  String get sarneg_exactClearOff =>
      'Aus. Android löscht ihn eventuell bis zu einer Minute später. Tippe, um Wecker für diese App zu erlauben.';

  @override
  String get sarneg_keepZone => 'Gitterzone im Klartext lassen';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 geht als 17s KSAC raus. Die Zone ist selten geheim, und andere SARNEG-Werkzeuge lesen sie so.';

  @override
  String get sarneg_noMarker => 'Ohne [SARNEG]-Kennung senden';

  @override
  String get sarneg_noMarkerHint =>
      'Mithörende erkennen nicht, dass Zahlen versteckt sind. Dein Team muss „Unmarkierte Nachrichten entschlüsseln“ einschalten.';

  @override
  String get sarneg_readUnmarked => 'Unmarkierte Nachrichten entschlüsseln';

  @override
  String get sarneg_readUnmarkedHint =>
      'Eine Nachricht ohne Kennung bekommt eine Entschlüsselungszeile, wenn alle ihre Großbuchstaben zum Wort des Tages gehören.';

  @override
  String get sarneg_wipeAfter => 'Alle Wörter nach einem Tag löschen';

  @override
  String get sarneg_wipeAfterOff =>
      'Aus. Datierte Wörter werden gelöscht, sobald ihr Tag vorbei ist.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Alle Wörter werden nach dem $day gelöscht.';
  }

  @override
  String get sarneg_remove => 'Entfernen';

  @override
  String get sarneg_sardotTitle => 'SARDOT-Bezugspunkt';

  @override
  String get sarneg_sardotHint =>
      'Sende Richtung und Entfernung von einem geheimen Punkt statt einer Position. Vereinbart den Punkt persönlich: Er wird nie gesendet.';

  @override
  String get sarneg_sardotSet => 'Bezugspunkt gesetzt';

  @override
  String get sarneg_sardotNone => 'Kein Bezugspunkt';

  @override
  String get sarneg_useMyPosition => 'Meine Position';

  @override
  String get sarneg_typePoint => 'Punkt eingeben';

  @override
  String get sarneg_pointLabel => 'Breite, Länge';

  @override
  String get sarneg_pointInvalid =>
      'Gib Breite, Länge ein, zum Beispiel 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'SARDOT von meiner Position hinzufügen';

  @override
  String get sarneg_showOnMap => 'Auf Karte zeigen';

  @override
  String get sarneg_mapTitle => 'Entschlüsselte Position';

  @override
  String get sarneg_authTitle => 'Zahl und Buchstabe des Tages';

  @override
  String get sarneg_authHint =>
      'Anruf und Antwort: Sie nennen eine Zahl, du antwortest mit der Zahl, die zusammen die Zahl des Tages ergibt. Nur auf diesem Telefon gespeichert.';

  @override
  String get sarneg_numberOfDay => 'Zahl des Tages (0 bis 99)';

  @override
  String get sarneg_letterOfDay => 'Buchstabe des Tages';

  @override
  String get sarneg_notSet => 'Nicht gesetzt';

  @override
  String get sarneg_numberInvalid => 'Verwende eine Zahl von 0 bis 99';

  @override
  String get sarneg_letterInvalid => 'Verwende einen Buchstaben von A bis Z';

  @override
  String get sarneg_challenge => 'Genannte Zahl';

  @override
  String sarneg_reply(int number) {
    return 'Antwort: $number';
  }

  @override
  String get sarneg_noReply =>
      'Keine gültige Antwort: Die Zahl ist größer als die Zahl des Tages.';

  @override
  String get sarneg_maybeUnmarked =>
      'Vielleicht SARNEG · zum Entschlüsseln tippen';

  @override
  String get sarneg_guideTitle => 'SARNEG oder echte Verschlüsselung?';

  @override
  String get sarneg_guideBody =>
      'SARNEG ersetzt Ziffern durch Buchstaben mit einem gemeinsamen Wort. Wer ein paar Nachrichten mithört, kann das Wort herausfinden, also schützt es Zahlen nur vor zufälligen Mithörenden. Es ist keine Verschlüsselung.\n\nFür echte Geheimhaltung nutze einen privaten Kanal mit eigenem Schlüssel. Das Funkgerät verschlüsselt alles darauf, und nur wer den Schlüssel hat, kann es lesen.\n\nSARNEG hilft trotzdem zusätzlich: auf gemeinsamen oder öffentlichen Kanälen, über Repeater und Brücken, in Logs und Screenshots und gegen jemanden, der den Kanalschlüssel hat, aber nicht das Codewort.';

  @override
  String channelConflict_banner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kanäle im Funkgerät weichen von der App ab',
      one: '1 Kanal im Funkgerät weicht von der App ab',
    );
    return '$_temp0';
  }

  @override
  String get channelConflict_review => 'Prüfen';

  @override
  String get channelConflict_title => 'Kanalunterschiede';

  @override
  String get channelConflict_hint =>
      'Das Funkgerät hat in diesen Plätzen einen anderen Namen oder Schlüssel als die App gespeichert hat. Vielleicht wurden sie mit einer anderen App geändert, oder die Kopie der App ist veraltet. Wähle für jeden Platz, welche Version bleibt.';

  @override
  String get channelConflict_allResolved =>
      'Alle Plätze stimmen jetzt überein.';

  @override
  String channelConflict_slot(int index) {
    return 'Platz $index';
  }

  @override
  String get channelConflict_onRadio => 'Im Funkgerät';

  @override
  String get channelConflict_inApp => 'In der App gespeichert';

  @override
  String get channelConflict_empty => 'Leer';

  @override
  String channelConflict_key(String fingerprint) {
    return 'Schlüssel $fingerprint';
  }

  @override
  String get channelConflict_nameDiffers => 'Name weicht ab';

  @override
  String get channelConflict_keyDiffers => 'Schlüssel weicht ab';

  @override
  String get channelConflict_keepRadio => 'Funkgerät behalten';

  @override
  String get channelConflict_useApp => 'App-Version schreiben';

  @override
  String channelConflict_keptRadio(int index) {
    return 'Version des Funkgeräts für Platz $index behalten';
  }

  @override
  String channelConflict_usedApp(int index) {
    return 'App-Version in Platz $index geschrieben';
  }

  @override
  String get history_window24h => '24 h';

  @override
  String get history_window7d => '7 Tage';

  @override
  String get history_window30d => '30 Tage';

  @override
  String get statusHistory_title => 'Statusverlauf';

  @override
  String get reportCard_title => 'Zeugnis';

  @override
  String get reportCard_hint =>
      'Nur aus deinen eigenen Statusabfragen auf diesem Telefon erstellt. Es wird nichts zusätzlich gesendet.';

  @override
  String get reportCard_empty =>
      'Noch keine Statusabfragen gespeichert. Jede Statusabfrage ergänzt diesen Bericht.';

  @override
  String get reportCard_checks => 'Abfragen';

  @override
  String get reportCard_restarts => 'Erkannte Neustarts';

  @override
  String get reportCard_longestUptime => 'Längste Laufzeit';

  @override
  String get reportCard_battery => 'Akku';

  @override
  String get reportCard_noise => 'Grundrauschen';

  @override
  String get reportCard_errors => 'Neue Fehler';

  @override
  String get reportCard_neighbours => 'Nachbarn';

  @override
  String get reportCard_exportCsv => 'CSV exportieren';

  @override
  String reportCard_checksValue(int count, int days) {
    return '$count in $days Tagen';
  }

  @override
  String reportCard_batteryValue(String now, String low) {
    return '$now jetzt · niedrigster $low';
  }

  @override
  String reportCard_batteryTrend(String change) {
    return '$change pro Woche';
  }

  @override
  String reportCard_noiseValue(String avg, String worst) {
    return 'Mittel $avg dBm · schlechtester $worst dBm';
  }

  @override
  String reportCard_neighboursValue(int total, int fresh, int gone) {
    return '$total gehört · $fresh neu diese Woche · $gone diese Woche nicht gehört';
  }

  @override
  String get statusHistory_battery => 'Akku';

  @override
  String get statusHistory_rssi => 'RSSI';

  @override
  String get statusHistory_snr => 'SNR';

  @override
  String get statusHistory_noiseFloor => 'Grundrauschen';

  @override
  String get statusHistory_errors => 'Fehler';

  @override
  String get statusHistory_uptime => 'Laufzeit';

  @override
  String get statusHistory_empty =>
      'Jede Statusabfrage wird hier gespeichert, damit du siehst, wie sich dieser Repeater mit der Zeit verändert.';

  @override
  String statusHistory_noneInWindow(String metric) {
    return 'Keine Werte für $metric in diesem Zeitraum.';
  }

  @override
  String statusHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Diagramm $metric, $count Werte, von $low bis $high';
  }

  @override
  String statusHistory_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gespeicherte Abfragen',
      one: '1 gespeicherte Abfrage',
      zero: 'Keine gespeicherten Abfragen',
    );
    return '$_temp0';
  }

  @override
  String get statusHistory_clear => 'Verlauf löschen';

  @override
  String get statusHistory_clearTitle => 'Verlauf dieses Repeaters löschen?';

  @override
  String get statusHistory_clearBody =>
      'Gespeicherte Statusabfragen und Nachbar-SNR-Werte dieses Repeaters werden von diesem Telefon gelöscht.';

  @override
  String snrHistory_trendLabel(String name, int count) {
    return 'SNR-Verlauf für $name, $count Werte. Tippen für Diagramm.';
  }

  @override
  String snrHistory_title(String name) {
    return 'SNR von $name';
  }

  @override
  String get snrHistory_hint =>
      'Wie gut dieser Repeater den Nachbarn bei jeder Abfrage gehört hat, auf diesem Telefon gespeichert.';

  @override
  String snrHistory_summary(int count, String low, String avg, String high) {
    return '$count Werte · Min. $low · Mittel $avg · Max. $high';
  }

  @override
  String get follow_menu => '15 Min. folgen';

  @override
  String get follow_menuHint =>
      'Fragt alle paar Minuten die Position ab und zeichnet die Spur';

  @override
  String follow_title(String name) {
    return '$name folgen';
  }

  @override
  String get follow_askNow => 'Position jetzt abfragen';

  @override
  String follow_fromYou(String distance, String direction, int degrees) {
    return '$distance $direction ($degrees°) von dir';
  }

  @override
  String get follow_waiting => 'Warte auf eine Position…';

  @override
  String get follow_noOwnPosition =>
      'Deine eigene Position ist unbekannt, daher keine Entfernung und Richtung.';

  @override
  String follow_timeLeftLabel(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Noch etwa $minutes Minuten',
      one: 'Noch etwa 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String follow_lastFix(String ago) {
    return 'letzte Position $ago';
  }

  @override
  String follow_secondsAgo(int n) {
    return 'vor $n s';
  }

  @override
  String follow_minutesAgo(int n) {
    return 'vor $n Min.';
  }

  @override
  String follow_answers(int answered, int asked) {
    return '$answered/$asked Anfragen beantwortet';
  }

  @override
  String follow_points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte',
      one: '1 Punkt',
    );
    return '$_temp0';
  }

  @override
  String get follow_hint =>
      'Endet nach 15 Minuten von selbst. Der Kontakt muss den Standort in seinen Telemetrie-Einstellungen freigeben, sonst bewegt er sich nur bei Adverts.';

  @override
  String get follow_stop => 'Stopp';

  @override
  String get follow_stopped =>
      'Folgen beendet. Starte erneut, um weitere 15 Minuten die Position abzufragen.';

  @override
  String get follow_start => '15 Min. folgen';

  @override
  String get follow_you => 'Du';

  @override
  String get sensorHistory_title => 'Sensorverlauf';

  @override
  String get sensorHistory_menuHint =>
      'Diagramme der letzten Stunde bis 24 h und Alarme';

  @override
  String get sensorHistory_readNow => 'Jetzt lesen';

  @override
  String get sensorHistory_window1h => '1 h';

  @override
  String get sensorHistory_window6h => '6 h';

  @override
  String get sensorHistory_window24h => '24 h';

  @override
  String get sensorHistory_empty =>
      'Noch keine Werte. Tippe auf Jetzt lesen oder schalte Live-Updates bzw. automatisches Aktualisieren in der Telemetrie ein; jeder Wert bleibt hier einen Tag.';

  @override
  String sensorHistory_updated(String time) {
    return 'Aktualisiert $time';
  }

  @override
  String get sensorHistory_noneInWindow => 'Keine Werte in diesem Zeitraum.';

  @override
  String sensorHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Diagramm $metric, $count Werte, von $low bis $high';
  }

  @override
  String get sensorHistory_noAlert => 'Kein Alarm';

  @override
  String sensorHistory_alertWhenAbove(String value) {
    return 'Alarm über $value';
  }

  @override
  String sensorHistory_alertWhenBelow(String value) {
    return 'Alarm unter $value';
  }

  @override
  String get sensorHistory_setAlert => 'Alarm…';

  @override
  String get sensorHistory_alertDialogTitle => 'Alarm für diesen Wert';

  @override
  String get sensorHistory_alertDialogHint =>
      'Du bekommst eine Benachrichtigung, wenn ein neuer Wert eine Grenze überschreitet. Leere Felder werden nicht genutzt.';

  @override
  String get sensorHistory_above => 'Über';

  @override
  String get sensorHistory_below => 'Unter';

  @override
  String get sensorHistory_belowMustBeLower =>
      'Muss unter der oberen Grenze liegen';

  @override
  String get sensorHistory_removeAlert => 'Entfernen';

  @override
  String get sensorHistory_alertTitle => 'Sensoralarm';

  @override
  String sensorHistory_alertAbove(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name: $what ist $value, über $limit';
  }

  @override
  String sensorHistory_alertBelow(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name: $what ist $value, unter $limit';
  }

  @override
  String get sensorHistory_unknownNode => 'Ein Sensor';

  @override
  String get coverageHex_notoryxTitle => 'NOTORYX-Abdeckungskarte';

  @override
  String get coverageHex_notoryxShare =>
      'Mit der NOTORYX-Abdeckungskarte teilen';

  @override
  String get coverageHex_notoryxShareHint =>
      'Eine öffentliche Karte der echten MeshCore-Abdeckung. Nichts wird gesendet, bevor du zustimmst.';

  @override
  String get coverageHex_notoryxConsent =>
      'Dein Telefon sendet, was das Funkgerät in jedem Sechseck (ca. 0,9 km breit) gehört hat: Signalstärke, Paketanzahl, direkt gehörte Repeater und ein 15-Minuten-Zeitfenster. Es sendet nie deinen GPS-Track oder deine genaue Position. Es sendet auch die öffentlichen Adverts der Repeater (Name und Position), damit die Karte sie benennen kann. Uploads werden mit einem Abdeckungsschlüssel signiert, der von deinem Funkgerät getrennt ist, damit du sie später löschen kannst.';

  @override
  String get coverageHex_notoryxAnonymousNote =>
      'Anonyme Uploads können später nicht gelöscht werden.';

  @override
  String get coverageHex_mapperName => 'Mapper-Name (optional)';

  @override
  String get coverageHex_mapperNameHint =>
      'Nur für NOTORYX-Mitglieder sichtbar. Leer lassen, um namenlos zu bleiben.';

  @override
  String get coverageHex_shareAction => 'Teilen';

  @override
  String get coverageHex_notNow => 'Nicht jetzt';

  @override
  String get coverageHex_stopSharing => 'Teilen beenden';

  @override
  String get coverageHex_eraseUploads => 'Meine Uploads löschen';

  @override
  String get coverageHex_eraseConfirm =>
      'Alles löschen, was dieses Telefon auf die NOTORYX-Abdeckungskarte hochgeladen hat? Das kann nicht rückgängig gemacht werden.';

  @override
  String coverageHex_erased(String count) {
    return '$count Messungen von der Karte gelöscht.';
  }

  @override
  String get coverageHex_eraseFailed =>
      'Löschen fehlgeschlagen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get coverageHex_openMap => 'Abdeckungskarte öffnen';

  @override
  String get coverageHex_trimDrives => 'Anfang und Ende jeder Fahrt verbergen';

  @override
  String get coverageHex_trimDrivesHint =>
      'Die ersten und letzten 2 Sechsecke jeder Kartierung bleiben auf diesem Telefon, damit Karten nicht zeigen, wo du wohnst oder parkst.';

  @override
  String get fleet_title => 'Flotte';

  @override
  String get fleet_toolSubtitle =>
      'Zustand, Verläufe und Sammeleinstellungen für deine eigenen Repeater';

  @override
  String get fleet_addRepeater => 'Repeater hinzufügen';

  @override
  String get fleet_agoNow => 'gerade eben';

  @override
  String fleet_agoMinutes(int count) {
    return 'vor $count Min.';
  }

  @override
  String fleet_agoHours(int count) {
    return 'vor $count Std.';
  }

  @override
  String fleet_agoDays(int count) {
    return 'vor $count T.';
  }

  @override
  String get fleet_alreadyListed =>
      'Dieser Repeater ist schon in deiner Flotte.';

  @override
  String fleet_asking(String name) {
    return 'Frage $name ab…';
  }

  @override
  String get fleet_badAddress =>
      'Gib eine Adresse wie 192.168.1.20 oder 192.168.1.20:8484 ein.';

  @override
  String get fleet_badKey =>
      'Füge den vollständigen öffentlichen Schlüssel mit 64 Zeichen ein.';

  @override
  String get fleet_battery => 'Akku';

  @override
  String get fleet_batteryTrend => 'Akku (V)';

  @override
  String fleet_bulkApply(int count) {
    return 'An $count Repeater senden';
  }

  @override
  String get fleet_bulkBadValue =>
      'Dieser Wert ist für diese Einstellung nicht erlaubt.';

  @override
  String fleet_bulkChange(String current, String target) {
    return '$current → $target';
  }

  @override
  String fleet_bulkConfirmBody(String setting, String value, int count) {
    return '$setting auf $value bei $count Repeatern setzen? Jeder wird per Funk geändert, mindestens 20 Sekunden nacheinander.';
  }

  @override
  String get fleet_bulkConfirmTitle => 'Repeater ändern?';

  @override
  String get fleet_bulkIntro =>
      'Wähle eine Einstellung und einen Wert. Zuerst werden die aktuellen Werte gelesen; nichts ändert sich, bevor du bestätigst.';

  @override
  String get fleet_bulkPreview => 'Was sich ändern würde';

  @override
  String get fleet_bulkRead => 'Aktuelle Werte lesen';

  @override
  String get fleet_bulkRepeaters => 'Repeater';

  @override
  String fleet_bulkSame(String target) {
    return 'Bereits $target';
  }

  @override
  String get fleet_bulkSend => 'Senden';

  @override
  String get fleet_bulkSetting => 'Einstellung';

  @override
  String get fleet_bulkTitle => 'Sammeleinstellungen';

  @override
  String get fleet_bulkValue => 'Neuer Wert';

  @override
  String fleet_days(int count) {
    return '$count T.';
  }

  @override
  String fleet_db(String value) {
    return '$value dB';
  }

  @override
  String fleet_dbm(int value) {
    return '$value dBm';
  }

  @override
  String get fleet_empty =>
      'Noch keine Repeater. Tippe auf +, um einen eigenen hinzuzufügen.';

  @override
  String get fleet_errorLogin => 'Anmeldung abgelehnt';

  @override
  String get fleet_errorNoContact => 'Nicht in den Kontakten des Funkgeräts';

  @override
  String get fleet_errorOther => 'Fehlgeschlagen';

  @override
  String get fleet_errorTimeout => 'Keine Antwort';

  @override
  String get fleet_firmware => 'Firmware';

  @override
  String get fleet_heardRepeaters => 'Gehörte Repeater';

  @override
  String get fleet_lastHeard => 'Zuletzt gehört';

  @override
  String fleet_lastPollFailed(String reason, String when) {
    return 'Letzte Abfrage: $reason, $when';
  }

  @override
  String get fleet_lastSnr => 'Letzter SNR';

  @override
  String get fleet_name => 'Name';

  @override
  String get fleet_needsRadio => 'Verbinde ein Funkgerät, um abzufragen.';

  @override
  String get fleet_neighbours => 'Nachbarn';

  @override
  String get fleet_noHeard =>
      'Keine gehörten Repeater, die nicht schon in deiner Flotte sind.';

  @override
  String get fleet_noHistory => 'Keine Messwerte in diesem Zeitraum.';

  @override
  String get fleet_noiseFloor => 'Grundrauschen';

  @override
  String get fleet_noiseTrend => 'Grundrauschen (dBm)';

  @override
  String get fleet_password => 'Admin-Passwort';

  @override
  String get fleet_passwordHint =>
      'Wird im sicheren Speicher dieses Telefons abgelegt. Es geht nur per Funk an den Repeater selbst.';

  @override
  String get fleet_passwordOptional => 'Admin-Passwort (optional)';

  @override
  String get fleet_passwordSaved => 'Passwort aktualisiert';

  @override
  String get fleet_pasteKey => 'Oder einen Schlüssel einfügen';

  @override
  String get fleet_pollAll => 'Alle abfragen';

  @override
  String fleet_pollHint(int seconds) {
    return 'Ein Repeater nach dem anderen, $seconds s Abstand, um Sendezeit zu sparen.';
  }

  @override
  String get fleet_pollNow => 'Jetzt abfragen';

  @override
  String fleet_progress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get fleet_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get fleet_remove => 'Aus der Flotte entfernen';

  @override
  String fleet_removeBody(String name) {
    return '$name mit Verlauf und Passwort von diesem Telefon entfernen?';
  }

  @override
  String get fleet_removeTitle => 'Repeater entfernen?';

  @override
  String get fleet_stationAddress => 'Stationsadresse';

  @override
  String get fleet_statusFirmwareBehind => 'Firmware veraltet';

  @override
  String get fleet_statusHealthy => 'In Ordnung';

  @override
  String get fleet_statusLowBattery => 'Akku schwach';

  @override
  String get fleet_statusQuiet => 'Still';

  @override
  String get fleet_statusUnknown => 'Nicht abgefragt';

  @override
  String get fleet_stop => 'Stopp';

  @override
  String get fleet_sync => 'Synchronisieren';

  @override
  String fleet_syncDone(int count) {
    return 'Synchronisiert: $count neue Messwerte.';
  }

  @override
  String get fleet_syncFailed => 'Station nicht erreichbar.';

  @override
  String get fleet_syncHint =>
      'Kopiert den Verlauf von einer NOTORYX Ops-Station in deinem Netzwerk. Es wird nur gelesen; Passwörter verlassen nie dieses Telefon.';

  @override
  String get fleet_syncSignIn =>
      'Die Station verlangt eine Anmeldung. Die Synchronisierung funktioniert mit Stationen ohne Konten.';

  @override
  String get fleet_syncStation => 'Von Station synchronisieren';

  @override
  String get fleet_uptime => 'Laufzeit';

  @override
  String fleet_uptimeDays(int days, int hours) {
    return '$days T. $hours Std.';
  }

  @override
  String fleet_uptimeHours(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get fleet_waiting => 'Warte…';

  @override
  String get contacts_fullWarning =>
      'Die Kontaktliste dieses Funkgeräts ist voll, daher kann es keine neuen Knoten hinzufügen. Entferne einige Kontakte, um Platz zu schaffen.';

  @override
  String get analyzer_missedChat => 'Verpasster Chat von CoreScope';

  @override
  String get analyzer_missedChatHint =>
      'Zeigt Kanalnachrichten aus deiner Gegend, die dein Funkgerät nicht gehört hat, gelesen von diesem Analyzer. Nur Kanäle, denen du beigetreten bist. Von deinem Funkgerät wird nichts gesendet.';

  @override
  String get analyzer_area => 'Gebiet';

  @override
  String get analyzer_areaAll => 'Ganzer Server';

  @override
  String get analyzer_areaHint =>
      'Regionscodes durch Kommas getrennt, zum Beispiel ORD oder ORD,MDW. Leer lassen für alles, was dieser Server hört.';

  @override
  String get analyzer_areaInvalid =>
      'Verwende Codes mit 3 oder 4 Buchstaben, durch Kommas getrennt';

  @override
  String get analyzer_missedChatOffline =>
      'Der Analyzer ist gerade nicht erreichbar';

  @override
  String get channels_viaCoreScope => 'über CoreScope';

  @override
  String get channels_viaCoreScopeSemantics =>
      'Über CoreScope empfangen, nicht von deinem Funkgerät gehört';

  @override
  String get channelPath_sourceCoreScope => 'CoreScope';

  @override
  String get channelPath_viaCoreScopeNoRfPath =>
      'Diese Nachricht kam von einem CoreScope Analyzer. Dein Funkgerät hat sie nicht empfangen, daher gibt es keinen Funkpfad von deinem Funkgerät.';

  @override
  String get bookmarks_title => 'Lesezeichen';

  @override
  String get bookmarks_add => 'Lesezeichen setzen';

  @override
  String get bookmarks_remove => 'Lesezeichen entfernen';

  @override
  String get bookmarks_added => 'Lesezeichen gesetzt';

  @override
  String get bookmarks_removed => 'Lesezeichen entfernt';

  @override
  String get bookmarks_share => 'Lesezeichen teilen';

  @override
  String get bookmarks_filterAll => 'Alle';

  @override
  String get bookmarks_filterDirect => 'Direkt';

  @override
  String get bookmarks_filterChannels => 'Kanäle';

  @override
  String get bookmarks_empty => 'Noch keine Lesezeichen';

  @override
  String get bookmarks_emptyHint =>
      'Halte eine Nachricht gedrückt und wähle „Lesezeichen setzen“, um sie hier zu behalten, auch wenn der Chat geleert wird.';

  @override
  String get manualTrace_menuItem => 'Pfadverfolgung per Hash';

  @override
  String get manualTrace_inputLabel => 'Repeater-Hashes';

  @override
  String manualTrace_helper(String example) {
    return 'Beispiel: $example. Mit Kommas oder Leerzeichen trennen.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Hops ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Unbekannter Knoten';

  @override
  String get manualTrace_run => 'Pfadverfolgung starten';

  @override
  String get manualTrace_notConnected =>
      'Verbinden Sie sich mit einem Funkgerät, um eine Verfolgung zu starten';

  @override
  String get manualTrace_errorInvalidHex =>
      'Nur Hex-Zeichen (0-9, A-F) sind erlaubt';

  @override
  String get manualTrace_errorOddLength =>
      'Jeder Hash benötigt eine gerade Anzahl von Hex-Zeichen, passend zur Hop-Größe';

  @override
  String get manualTrace_errorMixedWidths =>
      'Alle Hashes müssen die gleiche Länge haben';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hashes müssen 1, 2 oder 3 Bytes lang sein (2, 4 oder 6 Hex-Zeichen)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Pfad ist zu lang (maximal $max Bytes)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Zu viele Hops für eine einzelne Verfolgung. Entfernen Sie einige Hops oder wählen Sie „Wie eingegeben“.';

  @override
  String get manualTrace_roundTrip => 'Hin und zurück';

  @override
  String get manualTrace_asEntered => 'Wie eingegeben';

  @override
  String get manualTrace_roundTripHint =>
      'Die Verfolgung geht über diese Hops hinaus und kommt auf demselben Weg zurück.';

  @override
  String get manualTrace_asEnteredHint =>
      'Die Verfolgung folgt genau diesen Hops. Fügen Sie die Hops zurück zu Ihnen selbst hinzu.';

  @override
  String get manualTrace_menuHint =>
      'Repeater-Hashes eingeben und diesen Pfad verfolgen, ohne GPS';

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Was die Empfänger sehen';

  @override
  String get imageSend_preparingPreview => 'Vorschau wird vorbereitet…';

  @override
  String get imageSend_tryAnother => 'Andere Version versuchen';

  @override
  String get imageSend_versionsHint =>
      'Jede Version wird etwas anders rekonstruiert. Wählen Sie die, die Ihrem Foto am ähnlichsten sieht.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pakete',
      one: '1 Paket',
    );
    return '$_temp0';
  }

  @override
  String imageSend_echoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repeater haben jeden Teil weitergegeben',
      one: '1 Repeater hat jeden Teil weitergegeben',
    );
    return '$_temp0';
  }

  @override
  String get tcpFound_title => 'IN DIESEM NETZWERK';

  @override
  String get tcpFound_searching => 'Suche nach Funkgeräten in diesem WLAN…';

  @override
  String get tcpFound_failed => 'Dieses Netzwerk kann nicht durchsucht werden';

  @override
  String get tcpFound_hint =>
      'Funkgeräte mit WLAN-Companion-Firmware, die sich ankündigen, erscheinen hier. Sonst unten die Adresse eingeben.';

  @override
  String get tak_title => 'Mit TAK teilen';

  @override
  String get tak_toolHint =>
      'Mesh-Knoten auf der Karte von ATAK, iTAK oder WinTAK zeigen';

  @override
  String get tak_intro =>
      'Sendet alle 30 Sekunden die Positionen dieses Funkgeräts und der am letzten Tag gehörten Knoten an eine TAK-App, damit sie auf deren Karte erscheinen. Kann auch auf der Karte dieser App anzeigen, was deine TAK-App meldet.';

  @override
  String get tak_enable => 'An TAK senden';

  @override
  String get tak_off => 'Aus';

  @override
  String tak_lastSent(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte um $time gesendet',
      one: '1 Punkt um $time gesendet',
    );
    return '$_temp0';
  }

  @override
  String tak_error(String error) {
    return 'Senden fehlgeschlagen: $error';
  }

  @override
  String get tak_unsupported => 'In der Webversion nicht verfügbar';

  @override
  String get tak_target => 'SENDEN AN';

  @override
  String get tak_host => 'Adresse';

  @override
  String get tak_port => 'UDP-Port';

  @override
  String get tak_targetHint =>
      '127.0.0.1 Port 4242 ist ATAK auf diesem Telefon. Für ein anderes Gerät dessen Adresse und UDP-Eingangsport angeben. Zum Ändern das Senden ausschalten.';

  @override
  String get tak_badTarget => 'Adresse und einen Port von 1 bis 65535 eingeben';

  @override
  String get tak_consentTitle => 'Knotenpositionen senden?';

  @override
  String tak_consentBody(String target) {
    return 'Namen und Positionen dieses Funkgeräts und der gehörten Knoten werden unverschlüsselt alle 30 Sekunden an $target gesendet, bis du das ausschaltest. Nur an eine TAK-App senden, der du vertraust.';
  }

  @override
  String get tak_consentAgree => 'Senden';

  @override
  String get chat_deliveredRouted => 'geroutet';

  @override
  String get chat_deliveredFlood => 'geflutet';

  @override
  String get coords_showOnMap => 'Auf Karte zeigen';

  @override
  String get coords_openInMapsApp => 'In Karten-App öffnen';

  @override
  String get contactsSettings_autoAddMaxHopsTitle =>
      'Nur nahe Knoten automatisch hinzufügen';

  @override
  String get contactsSettings_autoAddMaxHopsNoLimit => 'Kein Hop-Limit';

  @override
  String get contactsSettings_autoAddMaxHopsDirect => 'Nur direkt (0 Hops)';

  @override
  String contactsSettings_autoAddMaxHopsValue(int count) {
    return 'Bis zu $count Hops entfernt';
  }

  @override
  String get chat_retryByFlood => 'versuche Flood';

  @override
  String get botCmd_signal =>
      'Antwortet mit dem Signal (SNR), mit dem die Nachricht ankam, und der Hop-Anzahl.';

  @override
  String get botUi_allowLocation => 'where- und dist-Antworten erlauben';

  @override
  String get botUi_locationHint =>
      'where sendet die gemeldeten Koordinaten des Funkgeräts; dist sagt dem Absender, wie weit entfernt und in welcher Richtung er ist. Nur in Direktnachrichten, nie in Kanälen. Die Position kann veraltet sein. Standardmäßig aus.';

  @override
  String get appSettings_notificationPreview => 'Nachrichtenvorschau';

  @override
  String get appSettings_notificationPreviewFull =>
      'Absender und Nachricht anzeigen';

  @override
  String get appSettings_notificationPreviewLockScreen =>
      'Nicht auf dem Sperrbildschirm';

  @override
  String get appSettings_notificationPreviewHidden =>
      'Absender und Nachricht ausblenden';

  @override
  String get appSettings_notificationPreviewNote =>
      'SOS-, Check-in- und Notfallmeldungen werden immer vollständig angezeigt. Auf iPhone und Mac gilt für den Sperrbildschirm die Mitteilungseinstellung des Systems.';

  @override
  String get notification_hiddenTitle => 'Neue Nachricht';

  @override
  String get notification_hiddenBody => 'Öffne die App, um sie zu lesen.';

  @override
  String get update_check => 'Nach Updates suchen';

  @override
  String get update_checking => 'Wird geprüft…';

  @override
  String get update_upToDate => 'Du hast die neueste Version.';

  @override
  String update_available(String version) {
    return 'Version $version ist verfügbar.';
  }

  @override
  String get update_open => 'Downloadseite öffnen';

  @override
  String get update_failed =>
      'Prüfung nicht möglich. Versuche es online erneut.';

  @override
  String get privacy_netUpdates =>
      'Updates: wenn du auf Nach Updates suchen tippst, die Versionsliste aus dem GitLab-Release-Repository dieser App.';

  @override
  String get homeQuick_announce => 'Melden';

  @override
  String gettingStarted_title(int done) {
    return 'Erste Schritte: $done von 3';
  }

  @override
  String get gettingStarted_connect => 'Funkgerät verbinden';

  @override
  String get gettingStarted_channels => 'Lokalen Kanälen beitreten';

  @override
  String get gettingStarted_test => 'Testnachricht senden';

  @override
  String tools_showAll(int count) {
    return 'Alle Werkzeuge zeigen ($count weitere)';
  }

  @override
  String get tools_showFewer => 'Weniger Werkzeuge zeigen';

  @override
  String get gettingStarted_teamCode =>
      'Team-Setup-Code erhalten? Jetzt scannen';

  @override
  String get ant_keep => 'Diesen Standort zum Vergleichen merken';

  @override
  String get ant_compareTitle => 'Standorte im Vergleich, bester zuerst';

  @override
  String get ant_compareClear => 'Leeren';

  @override
  String get ant_best => 'Bester';

  @override
  String ant_spotLine(String label, int percent, String km) {
    return 'Standort $label: nutzbar für $percent% der Fläche, bis $km km';
  }

  @override
  String get messages_noneUnread => 'Alles gelesen.';

  @override
  String pathTrace_nameHopTitle(String id) {
    return 'Repeater $id benennen';
  }

  @override
  String get pathTrace_nameHopHint =>
      'Diese App hat die Ankündigung dieses Repeaters nicht gehört und kennt nur seine kurze ID. Gib ihm einen Namen, den du wiedererkennst. Der Name bleibt auf diesem Gerät und wird nur verwendet, wenn die ID keinem bekannten Knoten zugeordnet werden kann.';

  @override
  String get pathTrace_nameHopLabel => 'Name';

  @override
  String get pathTrace_nameHopClear => 'Name entfernen';

  @override
  String get pathTrace_tapToName => 'Zum Benennen tippen';

  @override
  String get messages_pin => 'Anheften';

  @override
  String get messages_unpin => 'Lösen';

  @override
  String get messages_pinned => 'Angeheftet';

  @override
  String get messages_markRead => 'Als gelesen markieren';

  @override
  String messages_draft(String text) {
    return 'Entwurf: $text';
  }

  @override
  String get messages_inMessages => 'In Nachrichten';

  @override
  String get gdfu_title => 'Funk-Firmware-Update';

  @override
  String get gdfu_toolSubtitle =>
      'Repeater über LoRa mit einem GDFU-Proxy aktualisieren';

  @override
  String get gdfu_intro =>
      'Überträgt neue Firmware drahtlos auf einen nRF52840-Repeater. Du brauchst einen GDFU-Proxy (ein Heltec V3 mit GDFU-Proxy-Firmware) in der Nähe des Repeaters, und der Repeater braucht den GDFU-Bootloader für dasselbe Band.';

  @override
  String get gdfu_proxyTitle => 'Proxy';

  @override
  String get gdfu_findProxy => 'Proxy suchen';

  @override
  String get gdfu_searching => 'Suche läuft…';

  @override
  String get gdfu_proxyHint =>
      'Schalte den Proxy ein und halte ihn in Bluetooth-Reichweite dieses Telefons.';

  @override
  String gdfu_proxyFirmware(String version) {
    return 'Proxy-Firmware $version';
  }

  @override
  String get gdfu_band => 'Band';

  @override
  String gdfu_txPower(int dbm) {
    return 'Sendeleistung: $dbm dBm';
  }

  @override
  String get gdfu_txPowerHint =>
      'Der Repeater nutzt während des Updates dieselbe Leistung. Halte die Grenzwerte für dein Band und deine Lizenz ein.';

  @override
  String gdfu_settingFailed(String reason) {
    return 'Der Proxy hat die Änderung nicht übernommen: $reason';
  }

  @override
  String get gdfu_firmwareTitle => 'Firmware';

  @override
  String get gdfu_chooseFile => 'Firmware-Datei wählen (.zip)';

  @override
  String gdfu_packageApp(String size) {
    return 'Anwendung, $size KB';
  }

  @override
  String gdfu_packageBootloader(String size) {
    return 'Bootloader, $size KB';
  }

  @override
  String gdfu_badFile(String reason) {
    return 'Diese Datei kann nicht gesendet werden: $reason';
  }

  @override
  String get gdfu_removesRadioDfu =>
      'Dieser Bootloader würde drahtlose Updates vom Repeater entfernen, daher sendet die App ihn nicht.';

  @override
  String get gdfu_repeatersTitle => 'Repeater bereit zum Update';

  @override
  String get gdfu_bootloaderHint =>
      'Versetze den Repeater in den Update-Modus: Melde dich an ihm an und sende start ota über seine Befehlszeile. Er erscheint hier innerhalb von etwa 10 Sekunden.';

  @override
  String get gdfu_noRepeaters => 'Noch kein Repeater im Update-Modus.';

  @override
  String get gdfu_unknownBoard => 'Unbekanntes Board';

  @override
  String get gdfu_otherBand => 'auf einem anderen Band';

  @override
  String get gdfu_start => 'Update starten';

  @override
  String get gdfu_confirmTitle => 'Diesen Repeater aktualisieren?';

  @override
  String get gdfu_confirmBody =>
      'Lass diesen Bildschirm geöffnet und das Telefon in der Nähe des Proxys, bis der Vorgang abgeschlossen ist. Das kann einige Minuten dauern.';

  @override
  String get gdfu_phaseChecking => 'Proxy wird geprüft';

  @override
  String get gdfu_phaseSelecting => 'Repeater wird kontaktiert';

  @override
  String get gdfu_phaseStarting =>
      'Warten, bis der Repeater seine alte Firmware gelöscht hat';

  @override
  String get gdfu_phaseSending => 'Firmware wird gesendet';

  @override
  String get gdfu_phaseFinishing => 'Wird abgeschlossen';

  @override
  String get gdfu_phaseVerifying => 'Prüfen, ob der Repeater neu gestartet ist';

  @override
  String gdfu_progressBytes(String done, String total) {
    return '$done von $total KB';
  }

  @override
  String get gdfu_keepOpen =>
      'Lass diesen Bildschirm geöffnet, bis das Update abgeschlossen ist.';

  @override
  String get gdfu_success =>
      'Update abgeschlossen. Der Repeater wurde mit der neuen Firmware neu gestartet.';

  @override
  String gdfu_failed(String reason) {
    return 'Update fehlgeschlagen: $reason';
  }

  @override
  String get gdfu_cancelled => 'Update abgebrochen.';

  @override
  String get quietRadio_setting => 'Warnung bei stillem Funkgerät';

  @override
  String get quietRadio_settingHint =>
      'Benachrichtigen, wenn das verbundene Funkgerät eine Weile nichts hört';

  @override
  String quietRadio_minutes(int count) {
    return 'Nach $count Min.';
  }

  @override
  String get quietRadio_title => 'Dein Funkgerät ist verstummt';

  @override
  String quietRadio_body(int minutes) {
    return 'Seit $minutes Min. nichts gehört. Vielleicht empfängt es nicht mehr, oder im Netz ist es ruhig. Öffne die App zum Prüfen.';
  }

  @override
  String get regionsCard_read => 'Regionen lesen';

  @override
  String get regionsCard_hint =>
      'Der Repeater verwirft Flood-Nachrichten für jede ausgeschaltete Region.';

  @override
  String get regionsCard_unscoped => '* (ohne Region)';

  @override
  String get regionsCard_home => 'Heimatregion';

  @override
  String get regionsCard_apply => 'Anwenden';

  @override
  String get regionsCard_revert => 'Zurücksetzen';

  @override
  String get regionsCard_outOfPlace =>
      'Die Liste war zu lang für eine Antwort, daher stehen einige Regionen nicht an ihrem Platz.';

  @override
  String get regionsCard_incomplete =>
      'Die Liste des Repeaters wurde abgeschnitten. Hier fehlen möglicherweise Regionen.';

  @override
  String get regionsCard_noReply => 'Keine Antwort vom Repeater.';

  @override
  String get regionsCard_unsupported =>
      'Dieser Repeater hat keine Regionsliste geliefert. Seine Firmware ist vielleicht zu alt, oder du bist nicht als Admin angemeldet.';

  @override
  String regionsCard_notChanged(String region) {
    return 'Die Änderung an $region konnte nicht bestätigt werden. Aktualisiere, um den aktuellen Stand zu sehen.';
  }

  @override
  String get regionsCard_notSaved =>
      'Geändert, aber nicht gespeichert. Bei einem Neustart des Repeaters geht die Änderung verloren. Tippe auf Anwenden, um es erneut zu versuchen.';

  @override
  String get linkSilent_status => 'Verbunden, aber still';

  @override
  String linkSilent_body(String name, String time) {
    return '$name ist noch verbunden, hat aber seit $time nichts gesendet und antwortet nicht. Das ist nicht dasselbe wie getrennt: Die Verbindung steht, aber es kommt nichts durch.';
  }

  @override
  String linkSilent_bodyNoTime(String name) {
    return '$name ist noch verbunden, antwortet aber nicht. Das ist nicht dasselbe wie getrennt: Die Verbindung steht, aber es kommt nichts durch.';
  }

  @override
  String get linkSilent_reconnect => 'Neu verbinden';

  @override
  String get linkSilent_setting => 'Prüfung auf stille Verbindung';

  @override
  String get linkSilent_settingHint =>
      'Wenn ein verbundenes Funkgerät der App so lange nichts sendet, stellt die App ihm eine Anfrage. Antwortet es nicht, wird es als verbunden, aber still angezeigt.';

  @override
  String get checkIn_labelNeedHelp => 'Brauche Hilfe';

  @override
  String get checkIn_labelPickMeUp => 'Hol mich ab';

  @override
  String get fieldOps_kindSweep => 'Rundruf';

  @override
  String get sweep_title => 'Rundruf: Geht es euch gut?';

  @override
  String get sweep_hint =>
      'Fragt alle Tourkontakte auf einmal und zeigt dann, wer geantwortet hat und wer nicht.';

  @override
  String get sweep_ask => 'Alle fragen';

  @override
  String get sweep_askAgain => 'Die fragen, die nicht geantwortet haben';

  @override
  String get sweep_clear => 'Löschen';

  @override
  String get sweep_confirmTitle => 'Alle fragen, ob es ihnen gut geht?';

  @override
  String sweep_startedAt(String time) {
    return 'Gefragt um $time';
  }

  @override
  String sweep_summary(int answered, int total) {
    return '$answered von $total haben geantwortet';
  }

  @override
  String get sweep_noAnswer => 'Noch keine Antwort';

  @override
  String sweep_answeredAt(String status, String time) {
    return '$status um $time';
  }

  @override
  String get sweep_replied => 'Geantwortet';

  @override
  String sweep_requestTitle(String name) {
    return '$name fragt: Geht es dir gut?';
  }

  @override
  String sweep_requestHint(String name) {
    return 'Deine Antwort geht nur an $name.';
  }

  @override
  String get sweep_dismiss => 'Nicht jetzt';

  @override
  String notification_sweepNeedsHelp(String name, String status) {
    return '$name hat geantwortet: $status';
  }

  @override
  String get appLock_pinTitle => 'PIN zum Entsperren';

  @override
  String get appLock_pinOn =>
      'An. Der Sperrbildschirm nimmt auch diese PIN an.';

  @override
  String get appLock_pinOff =>
      'Aus. Füge eine PIN hinzu, um durch Eintippen zu entsperren.';

  @override
  String get appLock_pinNeedsLock => 'Schalte zuerst die App-Sperre ein.';

  @override
  String get appLock_pinSet => 'PIN festlegen';

  @override
  String get appLock_pinChange => 'PIN ändern';

  @override
  String get appLock_pinField => 'PIN';

  @override
  String get appLock_pinRepeat => 'PIN wiederholen';

  @override
  String get appLock_pinRule => 'Verwende 4 bis 8 Ziffern.';

  @override
  String get appLock_pinMismatch => 'Die beiden PINs stimmen nicht überein.';

  @override
  String get appLock_pinSameAsOther =>
      'Wähle eine PIN, die sich von deiner anderen PIN unterscheidet.';

  @override
  String get appLock_pinWrong => 'Falsche PIN.';

  @override
  String appLock_pinBlocked(int seconds) {
    return 'Zu viele Versuche. Warte $seconds Sekunden.';
  }

  @override
  String get appLock_pinUnlock => 'Mit PIN entsperren';

  @override
  String get duress_title => 'Notfall-PIN';

  @override
  String get duress_off =>
      'Aus. Eine zweite PIN, die die App öffnet und unauffällig dein Team alarmiert.';

  @override
  String get duress_on => 'An';

  @override
  String get duress_intro =>
      'Wenn dich jemand zwingt, die App zu öffnen, gib diese PIN statt deiner eigenen ein. Die App öffnet sich wie gewohnt und alarmiert im Hintergrund dein Team. Auf dem Bildschirm ist davon nichts zu sehen.';

  @override
  String get duress_set => 'Notfall-PIN festlegen';

  @override
  String get duress_change => 'Notfall-PIN ändern';

  @override
  String get duress_needsPin => 'Lege zuerst eine PIN zum Entsperren fest.';

  @override
  String get duress_actionTitle => 'Was gesendet wird';

  @override
  String get duress_actionSos => 'SOS';

  @override
  String get duress_actionSosHint =>
      'Sendet dein SOS mit deiner Position an deine SOS-Empfänger und wiederholt es. Das SOS-Banner bleibt verborgen.';

  @override
  String get duress_actionMessage => 'Meine eigene Nachricht';

  @override
  String get duress_actionMessageHint =>
      'Sendet den Text unten einmal an deine SOS-Empfänger.';

  @override
  String get duress_messageLabel => 'Nachricht';

  @override
  String get duress_messageDefault =>
      'Ich brauche Hilfe. Antworte nicht auf diese Nachricht.';

  @override
  String duress_recipients(String names) {
    return 'Geht an: $names';
  }

  @override
  String get duress_noRecipients =>
      'Du hast noch keine SOS-Empfänger. Wähle zuerst Tourkontakte oder einen SOS-Kanal, sonst alarmiert die Notfall-PIN niemanden.';

  @override
  String get duress_limits =>
      'Kenne die Grenzen. Es braucht ein verbundenes Funkgerät. Antworten deines Teams kommen weiterhin als normale Nachrichten und Benachrichtigungen an. Um ein verborgenes SOS zu beenden, sperre die App und entsperre sie mit deiner eigenen PIN. Dann erscheint das SOS-Banner und du kannst es wie gewohnt stoppen.';

  @override
  String get tak_receiveSection => 'VON TAK EMPFANGEN';

  @override
  String get tak_receiveEnable => 'TAK-Kontakte auf der Karte anzeigen';

  @override
  String tak_receiveListening(int port) {
    return 'Lauscht auf UDP-Port $port. Noch nichts gehört.';
  }

  @override
  String tak_receiveStatus(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auf der Karte, zuletzt gehört um $time',
      one: '1 auf der Karte, zuletzt gehört um $time',
    );
    return '$_temp0';
  }

  @override
  String tak_receiveError(String error) {
    return 'Lauschen nicht möglich: $error';
  }

  @override
  String get tak_receivePort => 'Auf UDP-Port lauschen';

  @override
  String get tak_receiveHint =>
      'Füge in deiner TAK-App einen Ausgang hinzu, der an dieses Gerät auf diesem Port sendet. Auf demselben Telefon verwende 127.0.0.1. Jeder im selben Netzwerk kann Markierungen hierher senden, und sie werden nicht geprüft. Schalte dies also nur in einem Netzwerk ein, dem du vertraust. Nichts Empfangenes wird ins Mesh gesendet. Schalte den Empfang aus, um den Port zu ändern.';

  @override
  String get tak_badReceivePort => 'Gib einen Port von 1024 bis 65535 ein';

  @override
  String get tak_markerKindContact => 'TAK-Kontakt';

  @override
  String get tak_markerKindMarker => 'TAK-Markierung';

  @override
  String tak_markerHeard(String time) {
    return 'Gemeldet um $time';
  }

  @override
  String get tak_markerSource => 'Aus einer TAK-App. Nicht überprüft.';

  @override
  String lookalike_title(String trusted) {
    return 'Name sieht aus wie $trusted';
  }

  @override
  String lookalike_body(String name, String trusted) {
    return '$name ist ein anderes Funkgerät als $trusted, aber der Name sieht fast gleich aus. Jeder kann jeden Namen wählen; im Zweifel beim Besitzer nachfragen, bevor man vertraut.';
  }

  @override
  String sos_repeatsEnded(int sends) {
    return '$sends Mal gesendet. Wiederholungen beendet; noch keine Antwort.';
  }

  @override
  String sos_nextRepeatAt(int sends, String time) {
    return '$sends Mal gesendet. Nächste um $time. Wiederholt sich, bis jemand antwortet oder du es stoppst.';
  }

  @override
  String get safety_beaconSos => 'SOS';

  @override
  String get safety_beaconDrill =>
      'SOS-Übung. Nur ein Test, kein echter Notfall.';

  @override
  String get safety_beaconAllClear => 'SOS-Entwarnung';

  @override
  String safety_beaconPosition(String position) {
    return 'Position $position';
  }

  @override
  String get duress_limitsSignature =>
      'In einem Kanal geht ein verborgenes SOS ohne die Signatur hinaus, die ein normales SOS trägt. Wer Signaturen prüft, könnte die beiden unterscheiden.';
}
