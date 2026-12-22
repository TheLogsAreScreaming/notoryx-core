// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'NOTORYX Core';

  @override
  String get nav_contacts => 'Контакти';

  @override
  String get nav_channels => 'Канали';

  @override
  String get nav_map => 'Карта';

  @override
  String get nav_messages => 'Съобщения';

  @override
  String get nav_nodes => 'Възли';

  @override
  String get nav_radio => 'Радио';

  @override
  String get messages_title => 'Съобщения';

  @override
  String get messages_filterAll => 'Всички';

  @override
  String get messages_filterDirect => 'Лични';

  @override
  String get messages_filterChannels => 'Канали';

  @override
  String messages_filterWithUnread(String label, int count) {
    return '$label · $count';
  }

  @override
  String get messages_search => 'Търсене в съобщенията';

  @override
  String get messages_searchHint => 'Търсене в разговорите';

  @override
  String get messages_closeSearch => 'Затвори търсенето';

  @override
  String get messages_manageChannels => 'Управление на канали';

  @override
  String get messages_new => 'Ново';

  @override
  String get messages_newDirect => 'Съобщение до възел';

  @override
  String get messages_newChannel => 'Добавяне или присъединяване към канал';

  @override
  String get messages_empty => 'Все още няма разговори';

  @override
  String get messages_emptyHint =>
      'Тук се показват съобщения от възли и канали.';

  @override
  String get messages_noMatches => 'Няма разговори, отговарящи на търсенето';

  @override
  String messages_you(String text) {
    return 'Вие: $text';
  }

  @override
  String get messages_yesterday => 'Вчера';

  @override
  String messages_unreadCount(int count) {
    return '$count непрочетени';
  }

  @override
  String get reachability_twoWay => 'В двете посоки';

  @override
  String get reachability_theyHeardYou => 'Чул ви е';

  @override
  String get reachability_noAnswerYet => 'Още няма отговор';

  @override
  String get chats_jumpToUnread => 'Към непрочетените';

  @override
  String radioStatus_connectedVia(String transport) {
    return 'Свързано чрез $transport';
  }

  @override
  String get radioStatus_bluetooth => 'Bluetooth';

  @override
  String get radioStatus_usb => 'USB';

  @override
  String get radioStatus_tcp => 'Wi‑Fi (TCP)';

  @override
  String radioStatus_battery(int percent) {
    return 'Батерия $percent%';
  }

  @override
  String get radioStatus_openRadio => 'Отвори данните за радиото';

  @override
  String get radioOverview_battery => 'Батерия';

  @override
  String radioOverview_firmware(String version) {
    return 'Фърмуер $version';
  }

  @override
  String get radioOverview_sendAdvert => 'Изпрати обявяване';

  @override
  String get radioOverview_stats => 'Статистика на радиото';

  @override
  String get accessControl_title => 'Контрол на достъпа';

  @override
  String get accessControl_hubSubtitle => 'Кой може да влиза без парола';

  @override
  String get accessControl_explainRepeater =>
      'Хората в този списък влизат без парола. Администраторите могат да променят настройките; „Само четене“ и „Четене и запис“ получават и пълната телеметрия.';

  @override
  String get accessControl_explainRoom =>
      'Администраторите в този списък влизат без парола и могат да управляват стаята. Членовете на стаята влизат с паролата на стаята.';

  @override
  String get accessControl_roleReadOnly => 'Само четене';

  @override
  String get accessControl_roleReadWrite => 'Четене и запис';

  @override
  String get accessControl_roleAdmin => 'Администратор';

  @override
  String get accessControl_you => 'Вие';

  @override
  String get accessControl_unknownNode => 'Непознат възел';

  @override
  String get accessControl_add => 'Добави';

  @override
  String get accessControl_addTitle => 'Добавяне в списъка за достъп';

  @override
  String get accessControl_pickContact => 'Изберете контакт';

  @override
  String get accessControl_noContacts =>
      'Няма контакти за добавяне. Възлите се появяват тук, след като получите тяхното обявяване.';

  @override
  String get accessControl_changeRole => 'Промяна на ролята';

  @override
  String get accessControl_remove => 'Премахни достъпа';

  @override
  String accessControl_removeConfirm(String name) {
    return 'Да се премахне ли $name от списъка за достъп? За влизане ще е нужна паролата.';
  }

  @override
  String get accessControl_removeSelfWarning =>
      'Това сте вие. Ако се премахнете, ще ви трябва администраторската парола, за да управлявате този възел отново.';

  @override
  String get accessControl_unknownKeyNote =>
      'Не е в контактите ви. Промяната на ролята изисква по-нов фърмуер на възела; премахването винаги работи.';

  @override
  String get accessControl_prefixUnsupported =>
      'Фърмуерът на този възел не може да промени ролята на човек, който не е в контактите ви. Все пак можете да го премахнете.';

  @override
  String get accessControl_empty => 'Списъкът за достъп е празен';

  @override
  String get accessControl_emptyHint =>
      'Добавете хора, за да влизат без парола.';

  @override
  String get accessControl_loading =>
      'Изисква се списъкът за достъп от възела…';

  @override
  String get accessControl_timeout =>
      'Възелът не отговори. Проверете маршрута и опитайте отново.';

  @override
  String get accessControl_maybeIncomplete =>
      'Възелът изпрати една пълна страница, а фърмуерът му не може да изпрати повече, затова може да липсват записи.';

  @override
  String get accessControl_saved => 'Списъкът за достъп е обновен';

  @override
  String accessControl_failed(String reply) {
    return 'Възелът отказа промяната: $reply';
  }

  @override
  String get companionCli_title => 'Команден ред';

  @override
  String get companionCli_tileSubtitle => 'Изпълнявайте команди на радиото си';

  @override
  String get companionCli_warning =>
      'Командите се изпълняват на свързаното радио и могат да променят настройките му или да го рестартират.';

  @override
  String get companionCli_hint => 'Въведете команда, напр. ver';

  @override
  String get companionCli_send => 'Изпълни командата';

  @override
  String get companionCli_noReply =>
      'Няма отговор. Радиото може да се рестартира.';

  @override
  String get companionCli_empty =>
      'Опитайте някоя от командите по-горе или въведете своя.';

  @override
  String get wifi_title => 'Wi‑Fi';

  @override
  String get wifi_tileSubtitle => 'Свържете радиото си с Wi‑Fi мрежа';

  @override
  String get wifi_unsupported => 'Фърмуерът на това радио не поддържа Wi‑Fi.';

  @override
  String get wifi_enabled => 'Използвай Wi‑Fi';

  @override
  String get wifi_status => 'Състояние';

  @override
  String get wifi_connected => 'Свързано';

  @override
  String wifi_connectedIp(String ip) {
    return 'Свързано · $ip';
  }

  @override
  String get wifi_disconnected => 'Няма връзка';

  @override
  String get wifi_network => 'Име на мрежата (SSID)';

  @override
  String get wifi_password => 'Парола';

  @override
  String get wifi_passwordKeep =>
      'Оставете празно, за да запазите текущата парола';

  @override
  String get wifi_save => 'Запази';

  @override
  String get wifi_forget => 'Забрави мрежата';

  @override
  String get wifi_forgetConfirm =>
      'Да се премахнат ли запазената мрежа и парола от радиото?';

  @override
  String get wifi_rebootNeeded =>
      'Запазено. Рестартирайте радиото, за да приложите промените по Wi‑Fi.';

  @override
  String get wifi_rebootNow => 'Рестартирай радиото';

  @override
  String get wifi_rebootConfirm =>
      'Да се рестартира ли радиото сега? Приложението ще прекъсне връзката и ще трябва да се свържете отново.';

  @override
  String get wifi_loadFailed =>
      'Неуспешно четене на Wi‑Fi настройките от радиото.';

  @override
  String get wifi_retry => 'Опитай отново';

  @override
  String wifi_saveFailed(String reply) {
    return 'Радиото не прие промяната: $reply';
  }

  @override
  String get accessControl_refresh => 'Опресни';

  @override
  String get common_cancel => 'Отказ';

  @override
  String get common_ok => 'Добре';

  @override
  String get common_connect => 'Свържи се';

  @override
  String get common_unknownDevice => 'Неизвестно устройство';

  @override
  String get common_save => 'Запази';

  @override
  String get common_delete => 'Изтрий';

  @override
  String get common_deleteAll => 'Изтрий всичко';

  @override
  String get common_close => 'Затвори';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Редактирай';

  @override
  String get common_add => 'Добави';

  @override
  String get common_settings => 'Настройки';

  @override
  String get common_disconnect => 'Прекъсни';

  @override
  String get common_connected => 'Свързано';

  @override
  String get common_disconnected => 'Прекъснато';

  @override
  String get common_create => 'Създай';

  @override
  String get common_continue => 'Продължи';

  @override
  String get common_share => 'Сподели';

  @override
  String get common_copy => 'Копирай';

  @override
  String get common_retry => 'Опитай отново';

  @override
  String get common_hide => 'Скрий';

  @override
  String get common_remove => 'Изтрий';

  @override
  String get common_enable => 'Активирай';

  @override
  String get common_disable => 'Деактивирай';

  @override
  String get common_undo => 'Отмени';

  @override
  String get messageStatus_sent => 'Изпратено';

  @override
  String get messageStatus_delivered => 'Доставено';

  @override
  String get messageStatus_pending => 'Изпраща се';

  @override
  String get messageStatus_failed => 'Неуспешно изпращане';

  @override
  String get messageStatus_repeated => 'Повторно чуто';

  @override
  String get urlImage_enable => 'Включи изображения от URL';

  @override
  String get urlImage_possible =>
      'Възможно изображение от URL; включете го в Настройки.';

  @override
  String get common_reboot => 'Рестартирай';

  @override
  String get common_loading => 'Зареждане...';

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
  String get common_autoRefresh => 'Автоматично обновяване';

  @override
  String get common_interval => 'Интервал';

  @override
  String get scanner_title => 'MeshCore – Отворена версия';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Свържете се чрез TCP';

  @override
  String get tcpHostLabel => 'IP адрес';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Пристанище';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Въведете крайната точка и свържете се.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Свързване към $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Необходим е IP адрес.';

  @override
  String get tcpErrorPortInvalid => 'Портът трябва да бъде между 1 и 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Транспортът чрез TCP не се поддържа на тази платформа.';

  @override
  String get tcpErrorTimedOut => 'Връзката TCP изтекла.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Неуспешно е установено TCP връзката: $error';
  }

  @override
  String get usbScreenTitle => 'Свържете се чрез USB';

  @override
  String get usbScreenSubtitle =>
      'Изберете открития сериен уред и свържете директно към вашия MeshCore възел.';

  @override
  String get usbScreenStatus => 'Изберете USB устройство';

  @override
  String get usbScreenNote =>
      'USB серийната връзка е активна на поддържаните Android устройства и настолни платформи.';

  @override
  String get usbScreenEmptyState =>
      'Няма открити USB устройства. Включете едно и опитайте отново.';

  @override
  String get usbErrorPermissionDenied => 'Не беше разрешено достъпът през USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Избраното USB устройство вече не е налично.';

  @override
  String get usbErrorInvalidPort => 'Изберете валитно USB устройство.';

  @override
  String get usbErrorBusy =>
      'Друг мол за свързване през USB вече е в процес на изпълнение.';

  @override
  String get usbErrorNotConnected => 'Няма свързано USB устройство.';

  @override
  String get usbErrorOpenFailed =>
      'Не успях да отворя избраното USB устройство.';

  @override
  String get usbErrorConnectFailed =>
      'Не успях да се свържа с избраното USB устройство.';

  @override
  String get usbErrorUnsupported =>
      'USB серийната комуникация не се поддържа на тази платформа.';

  @override
  String get usbErrorAlreadyActive => 'USB връзката вече е активирана.';

  @override
  String get usbErrorNoDeviceSelected => 'Няма избран USB устройство.';

  @override
  String get usbErrorPortClosed => 'USB връзката не е активна.';

  @override
  String get usbErrorConnectTimedOut =>
      'Връзката прекъсна. Уверете се, че устройството има софтуер за USB връзка.';

  @override
  String get usbFallbackDeviceName =>
      'Устройство за четене на уеб серийни данни';

  @override
  String get usbStatus_notConnected => 'Изберете USB устройство';

  @override
  String get usbStatus_connecting => 'Свързване към USB устройство...';

  @override
  String get usbStatus_searching => 'Търсене на USB устройства...';

  @override
  String usbConnectionFailed(String error) {
    return 'Неуспешно свързване през USB: $error';
  }

  @override
  String get scanner_scanning => 'Сканиране за устройства...';

  @override
  String get scanner_connecting => 'Свързвам се...';

  @override
  String get scanner_disconnecting => 'Изключване...';

  @override
  String get scanner_notConnected => 'Не е свързан';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Свързано с $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Търсене на устройства MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Докоснете „Сканирай“, за да намерите устройства MeshCore.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Връзката не успя: $error';
  }

  @override
  String get scanner_stop => 'Спрете';

  @override
  String get scanner_scan => 'Сканирай';

  @override
  String get scanner_bluetoothOff => 'Bluetooth е изключен.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Моля, активирайте Bluetooth, за да сканирате за устройства.';

  @override
  String get scanner_chromeRequired => 'Изисква се браузър Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Това уеб приложение изисква Google Chrome или браузър, базиран на Chromium, за поддръжка на Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Активирайте Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Функцията Bluetooth не е налична в браузъра. Моля, свържете се чрез USB вместо това.';

  @override
  String get device_quickSwitch => 'Бързо превключване';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Настройки';

  @override
  String get settingsHub_radio => 'Радио и възел';

  @override
  String get settingsHub_messaging => 'Чатове и съобщения';

  @override
  String get settingsHub_locationSharing => 'Местоположение и споделяне';

  @override
  String get settingsHub_notificationsBattery => 'Известия и батерия';

  @override
  String get settingsHub_appearance => 'Облик и език';

  @override
  String get settingsHub_backupExport => 'Резервно копие и експорт';

  @override
  String get settingsHub_diagnostics => 'Диагностика';

  @override
  String get settingsHub_all => 'Всички настройки';

  @override
  String get settings_deviceInfo => 'Информация за устройството';

  @override
  String get settings_appSettings => 'Настройки на приложението';

  @override
  String get settings_appSettingsSubtitle =>
      'Уведомления, съобщения и предпочитания за карта';

  @override
  String get settings_nodeSettings => 'Настройки на възела';

  @override
  String get settings_nodeName => 'Име на възела';

  @override
  String get settings_nodeNameNotSet => 'Не е зададено';

  @override
  String get settings_nodeNameHint => 'Въведете име на възел';

  @override
  String get settings_nodeNameUpdated => 'Името е актуализирано';

  @override
  String get settings_radioSettings => 'Настройки на радиопредавателя';

  @override
  String get settings_radioSettingsSubtitle =>
      'Честота, мощност, разпространяващ фактор';

  @override
  String get settings_radioSettingsUpdated =>
      'Радио настройките са актуализирани';

  @override
  String get settings_regionSettings => 'Региони';

  @override
  String get settings_regionSettingsSubtitle =>
      'Управляне на хранилищни региони';

  @override
  String get settings_corridorRegion => 'Регион на коридора';

  @override
  String get settings_corridorRegionDefault => '#corridor (по подразбиране)';

  @override
  String get settings_corridorRegionHelp =>
      'Пакетите за flood коридор се маркират с този регион. Повторителите без фърмуер за коридори ги препращат само ако разрешават този регион. Оставете празно за етикета по подразбиране #corridor.';

  @override
  String get settings_corridorRegionHint => 'Име на региона';

  @override
  String get settings_corridorRegionUseDefault => 'По подразбиране';

  @override
  String get settings_corridorRegionUpdated => 'Регионът на коридора е обновен';

  @override
  String get settings_corridorRegionFailed =>
      'Неуспешно обновяване на региона на коридора';

  @override
  String get settings_regionManagement_screenTitle => 'Регионално управление';

  @override
  String get regionsDirectory_title => 'Региони и каталог';

  @override
  String get regionsDirectory_subtitle =>
      'Вашите региони, регионите на ретранслаторите и каталогът с канали';

  @override
  String get regionsDirectory_none => 'Няма';

  @override
  String regionsDirectory_saved(int count) {
    return 'Запазени: $count';
  }

  @override
  String get regionsDirectory_setupHint =>
      'Задайте на ретранслатор регионите, които да препраща';

  @override
  String get settings_regionNameHint => 'Възразна название на региона';

  @override
  String get settings_regionAddRegion => 'Добавете регион';

  @override
  String get settings_regionFetchRegions => 'Извън рептерите от региони';

  @override
  String get settings_regionFetchRegionsFail =>
      'Не бъде открити никако региони';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Тата регион е уже добавена';

  @override
  String get settings_regionName => 'Регионноименоване';

  @override
  String get settings_regionDeleted => 'Регион отстранен';

  @override
  String get settings_deleteRegion => 'Удаляне на регион';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Състрясна: отпиште \"$region\" от списка региони?';
  }

  @override
  String get settings_location => 'Местоположение';

  @override
  String get settings_locationSubtitle => 'GPS координати';

  @override
  String get settings_locationUpdated => 'Местоположението е актуализирано';

  @override
  String get settings_locationBothRequired =>
      'Въведете както географска ширина, така и географска дължина.';

  @override
  String get settings_locationInvalid => 'Невалидна ширина или дължина.';

  @override
  String get settings_locationGPSEnable => 'Активиране на GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Активирайте автоматичното актуализиране на местоположението чрез GPS.';

  @override
  String get settings_locationIntervalSec => 'Интервал за GPS (Секунди)';

  @override
  String get settings_locationIntervalInvalid =>
      'Интервалът трябва да бъде поне 60 секунди и по-малко от 86400 секунди.';

  @override
  String get settings_latitude => 'Широчина';

  @override
  String get settings_longitude => 'Дължина';

  @override
  String get settings_contactSettings => 'Настройки за контакти';

  @override
  String get settings_contactSettingsSubtitle =>
      'Настройки за добавяне на контакти.';

  @override
  String get settings_privacyMode => 'Режим на поверителност';

  @override
  String get settings_privacyModeSubtitle =>
      'Скриване на име/местоположение в рекламите';

  @override
  String get settings_privacyModeToggle =>
      'Активирайте режим на поверителност, за да скриете името и местоположението си в рекламите.';

  @override
  String get settings_privacyModeEnabled =>
      'Режим на поверителност е активиран';

  @override
  String get settings_privacyModeDisabled =>
      'Режим на поверителност е деактивиран';

  @override
  String get settings_privacy => 'Настройки на поверителността';

  @override
  String get settings_privacySubtitle =>
      'Контролирайте каква информация се споделя.';

  @override
  String get settings_privacySettingsDescription =>
      'Изберете каква информация устройството ви споделя с другите.';

  @override
  String get settings_denyAll => 'Откажи всичко';

  @override
  String get settings_allowByContact => 'Позволи по флагове за контакт';

  @override
  String get settings_allowAll => 'Позволи всичко';

  @override
  String get settings_telemetryBaseMode => 'Базов режим на телеметрия';

  @override
  String get settings_telemetryLocationMode =>
      'Режим на местоположение на телеметрията';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Режим на средата на телеметрията';

  @override
  String get settings_advertLocation => 'Място на обявата';

  @override
  String get settings_advertLocationSubtitle =>
      'Включи местоположение в обявата';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Автоматична zero-hop обява при GPS обновяване';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Когато GPS местоположението се промени, изпрати zero-hop обява (изисква местоположение в обявата).';

  @override
  String get settings_multiAck => 'Множество ACK';

  @override
  String get settings_telemetryModeUpdated => 'Режим на телеметрията е обновен';

  @override
  String get settings_actions => 'Действия';

  @override
  String get settings_deleteAllPaths => 'Изтрий всички пътища';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Изчисти всички данни за пътищата от контактите.';

  @override
  String get settings_sendAdvertisement => 'Изпрати реклама';

  @override
  String get settings_sendAdvertisementSubtitle => 'Излъчи присъствието сега';

  @override
  String get settings_advertisementSent => 'Рекламата е изпратена';

  @override
  String get settings_syncTime => 'Време за синхронизация';

  @override
  String get settings_syncTimeSubtitle =>
      'Задайте часовника на устройството да отговаря на времето на телефона.';

  @override
  String get settings_timeSynchronized => 'Синхронизирано във времето';

  @override
  String get settings_refreshContacts => 'Презареди контакти';

  @override
  String get settings_refreshContactsSubtitle =>
      'Презареди списъка с контакти от устройството';

  @override
  String get settings_rebootDevice => 'Рестартирай устройството';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Рестартирай устройството MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Сигурни ли сте, че искате да рестартирате устройството? Ще бъдете прекъснати.';

  @override
  String get settings_debug => 'Отстрани';

  @override
  String get settings_companionDebugLog =>
      'Дневник за отстраняване на грешки на придружаващото приложение';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команди, отговори и сурови данни за протоколите BLE/TCP/USB';

  @override
  String get settings_appDebugLog =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get settings_appDebugLogSubtitle =>
      'Съобщения за отстраняване на грешки на приложението';

  @override
  String get settings_about => 'За нас';

  @override
  String settings_aboutVersion(String version) {
    return 'NOTORYX Core, версия $version';
  }

  @override
  String get settings_aboutLegalese =>
      'NOTORYX Core • Създадено с компоненти с отворен код от MeshCore Open';

  @override
  String get settings_aboutDescription =>
      'Отворен Flutter клиент за MeshCore LoRa мрежови устройства.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Данни за надморска височина на LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Име';

  @override
  String get settings_infoId => 'ИД';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батерия';

  @override
  String get settings_infoPublicKey => 'Публичен ключ';

  @override
  String get settings_infoContactsCount => 'Брой контакти';

  @override
  String get settings_infoChannelCount => 'Брой канали';

  @override
  String get settings_infoHardware => 'Оборудование';

  @override
  String get settings_infoFirmware =>
      'Програмно-оборонни системни программи (фirmware)';

  @override
  String get settings_presets => 'Предварителни настройки';

  @override
  String get settings_frequency => 'Честота (MHz)';

  @override
  String get settings_frequencyHelper => '300,0 – 2500,0';

  @override
  String get settings_frequencyInvalid => 'Невалидна честота (300-2500 MHz)';

  @override
  String get settings_bandwidth => 'Ширина на честотната лента';

  @override
  String get settings_spreadingFactor => 'Фактор на разпространение';

  @override
  String get settings_codingRate => 'Скорост на кодиране';

  @override
  String get settings_txPower => 'TX мощност (dBm)';

  @override
  String get settings_txPowerHelper => '0 - 22';

  @override
  String get settings_txPowerInvalid => 'Невалидна мощност на TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Клиентско повторение';

  @override
  String get settings_clientRepeatSubtitle =>
      'Позволете на това устройство да предава пакети към мрежата за други устройства.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'За повторение извън мрежата са необходими честоти от 433, 869 или 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Грешка: $message';
  }

  @override
  String get appSettings_title => 'Настройки на приложението';

  @override
  String get appSettings_appearance => 'Външен вид';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Система по подразбиране';

  @override
  String get appSettings_themeLight => 'Светла';

  @override
  String get appSettings_themeDark => 'Тъмна';

  @override
  String get appSettings_language => 'Език';

  @override
  String get appSettings_languageSystem => 'Система по подразбиране';

  @override
  String get appSettings_languageEn => 'Английски';

  @override
  String get appSettings_languageFr => 'Френски';

  @override
  String get appSettings_languageEs => 'Испански';

  @override
  String get appSettings_languageDe => 'Немски';

  @override
  String get appSettings_languagePl => 'Полски';

  @override
  String get appSettings_languageSl => 'Словенски';

  @override
  String get appSettings_languagePt => 'Португалски';

  @override
  String get appSettings_languageIt => 'Италиански';

  @override
  String get appSettings_languageZh => 'Китайски';

  @override
  String get appSettings_languageSv => 'Шведски';

  @override
  String get appSettings_languageNl => 'Нидерландски';

  @override
  String get appSettings_languageSk => 'Словашки';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Руски';

  @override
  String get appSettings_languageUk => 'Украински';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 байт';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 байта';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 байта';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 байта';

  @override
  String get appSettings_enableMessageTracing =>
      'Разрешаване на проследяване на съобщения';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Показване на подробни метаданни за маршрутизация и синхронизация за съобщения';

  @override
  String get appSettings_notifications => 'Уведомления';

  @override
  String get appSettings_enableNotifications => 'Включи известията';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Получавайте известия за съобщения и реклами';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Отказвано е разрешение за известия';

  @override
  String get appSettings_notificationsEnabled => 'Известията са включени';

  @override
  String get appSettings_notificationsDisabled => 'Известията са изключени';

  @override
  String get appSettings_messageNotifications => 'Известия за съобщения';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показвай известие при получаване на нови съобщения';

  @override
  String get appSettings_channelMessageNotifications =>
      'Известия за канални съобщения';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показвай известие при получаване на съобщения от канали';

  @override
  String digest_body(int count) {
    return 'Още съобщения в този натоварен канал: $count';
  }

  @override
  String get appSettings_channelDigest => 'Обобщение за натоварени канали';

  @override
  String get appSettings_channelDigestSubtitle =>
      'След 5 известия за 10 минути каналът изпраща едно обобщение на всеки 15 минути. Споменавания, SOS, отметки и лични съобщения известяват винаги.';

  @override
  String get appSettings_advertisementNotifications => 'Уведомления за реклами';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Покажи известие, когато бъдат открити нови възли.';

  @override
  String get appSettings_messaging => 'Съобщения';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Изчисти пътя при максимален брой опити';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Възстанови пътя към контакта след 5 неуспешни опита за изпращане';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Пътищата ще бъдат почистени след 5 неуспешни опита.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Пътищата няма да бъдат автоматично изчистени.';

  @override
  String get appSettings_autoRouteRotation =>
      'Автоматична ротация на маршрутите';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Превключвайте между най-добрите пътища и режим на наводняване';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Автоматичната ротация на маршрутите е включена';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Автоматичната ротация на маршрутите е изключена';

  @override
  String get appSettings_maxRouteWeight =>
      'Максимално допустимо тегло на маршрута';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Максималното тегло, което един маршрут може да събере от успешни доставки.';

  @override
  String get appSettings_initialRouteWeight =>
      'Първоначална тежест на маршрута';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Начално тегло за новооткрити маршрути';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Увеличение на теглото за успех';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Тегло, добавено към път след успешно доставяне.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Намаляване на теглото, свързано с неуспех';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Тегло, което е било премахнато от пътя след неуспешен опит за доставка.';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимален брой опити за изпращане на съобщение';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Брой опити за повторно изпращане, преди съобщението да бъде маркирано като неуспешно.';

  @override
  String get appSettings_battery => 'Батерия';

  @override
  String get appSettings_batteryChemistry => 'Химия на батерията';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Зададено за устройство ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Свържете се с устройство, за да изберете.';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'Литиево желязо фосфат (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'Литиев полимер (3.0-4.2V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo ВЗГ (3,0-4,35 В)';

  @override
  String get appSettings_mapDisplay => 'Карта за показване';

  @override
  String get appSettings_showRepeaters => 'Показване на повторители';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Показване на възпроизвеждащи се възли на картата';

  @override
  String get appSettings_showChatNodes => 'Покажи Възли на Чат';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Показване на чат възли на картата';

  @override
  String get appSettings_showOtherNodes => 'Покажи други възли';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Покажи други типове възли на картата';

  @override
  String get appSettings_timeFilter => 'Филтриране по време';

  @override
  String get appSettings_timeFilterShowAll => 'Покажи всички възли';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Покажи възли от последните $hours часа';
  }

  @override
  String get appSettings_mapTimeFilter => 'Филтри за време на картата';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Покажи възлите, открити в:';

  @override
  String get appSettings_allTime => 'Всичко време';

  @override
  String get appSettings_lastHour => 'Последната минута';

  @override
  String get appSettings_last6Hours => 'Последни 6 часа';

  @override
  String get appSettings_last24Hours => 'Последно 24 часа';

  @override
  String get appSettings_lastWeek => 'Миналата седмица';

  @override
  String get appSettings_rasterTileSource => 'Източник на растерни плочки';

  @override
  String get appSettings_stadiaEndpoint => 'Крайна точка на Stadia';

  @override
  String get appSettings_stadiaApiKey => 'API ключ за Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Задължително за използване на Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Конфигурирано: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Въведете своя API ключ за Stadia Maps. Приложението го използва за заявки за растерни плочки.';

  @override
  String get appSettings_offlineMapCache => 'Кеш на офлайн карти';

  @override
  String get appSettings_unitsTitle => 'единици';

  @override
  String get appSettings_unitsMetric => 'Метрика (m / km / °C)';

  @override
  String get appSettings_unitsImperial => 'Имперска (ft / mi / °F)';

  @override
  String get appSettings_noAreaSelected => 'Няма избрана област';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Избрана е област (мащаб $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Отстрани';

  @override
  String get appSettings_appDebugLogging =>
      'Дневник за отстраняване на грешки на приложението';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записвай съобщенията за отстраняване на грешки на приложението.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Дневникът за отстраняване на грешки на приложението е включен.';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Дневникът за отстраняване на грешки на приложението е изключен.';

  @override
  String get contacts_title => 'Контакти';

  @override
  String get contacts_noContacts => 'Няма контакти към момента.';

  @override
  String get contacts_contactsWillAppear =>
      'Контактите ще се появят, когато устройствата рекламират.';

  @override
  String get contacts_unread => 'Непрочетено';

  @override
  String get contacts_searchContactsNoNumber => 'Търси контакти...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Търсене на контакти...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Търсене на $number$str любими...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Търсене на $number$str потребители...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Търсене на $number$str повтарящи се...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Търсене на $number$str сървъри в стаята...';
  }

  @override
  String get contacts_noUnreadContacts => 'Няма непрочетени контакти';

  @override
  String get contacts_noContactsFound => 'Няма намерени контакти или групи.';

  @override
  String get contacts_deleteContact => 'Изтрий Контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Изтрий $contactName от контактите?';
  }

  @override
  String get contacts_manageRepeater => 'Управление на повторителя';

  @override
  String get contacts_manageRoom => 'Управление на сървър за стая';

  @override
  String get contacts_roomLogin => 'Вход в стаята';

  @override
  String get contacts_openChat => 'Отвори чат';

  @override
  String get contacts_editGroup => 'Редактирай Група';

  @override
  String get contacts_deleteGroup => 'Изтрий група';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Премахнете \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Нова група';

  @override
  String get contacts_moreOptions => 'Повече възможности';

  @override
  String get contacts_searchOpen => 'Търсене на контакти';

  @override
  String get contacts_searchClose => 'Затвори търсене';

  @override
  String get contacts_groupName => 'Име на групата';

  @override
  String get contacts_groupNameRequired => 'Името на групата е задължително.';

  @override
  String get contacts_groupNameReserved => 'Това име на група е запазено';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Групата \"$name\" вече съществува.';
  }

  @override
  String get contacts_filterContacts => 'Филтрирай контактите...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Няма съвпадения с вашия филтър.';

  @override
  String get contacts_noMembers => 'Няма членове';

  @override
  String get contacts_lastSeenNow => 'Видян току-що';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return 'Преди $minutes минути';
  }

  @override
  String get contacts_lastSeenHourAgo => 'Преди час';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return 'Преди $hours часа';
  }

  @override
  String get contacts_lastSeenDayAgo => 'Преди 1 ден';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return 'Преди $days дни';
  }

  @override
  String get contact_info => 'Контактна информация';

  @override
  String get contact_settings => 'Настройки за контакти';

  @override
  String get contact_telemetry => 'Телеметрия';

  @override
  String get contact_lastSeen => 'Последно видян';

  @override
  String get contact_clearChat => 'Изчисти чата';

  @override
  String get contact_teleBase => 'Базата данни за телеметрия';

  @override
  String get contact_teleBaseSubtitle =>
      'Позволи споделяне на ниво на батерията и основна телеметрия';

  @override
  String get contact_teleLoc => 'Местоположение на телеметрията';

  @override
  String get contact_teleLocSubtitle =>
      'Позволи споделяне на данни за местоположение';

  @override
  String get contact_teleEnv => 'Среда на телеметрия';

  @override
  String get contact_teleEnvSubtitle =>
      'Позволи споделяне на данни от средносферните датчици';

  @override
  String get channels_title => 'Канали';

  @override
  String get channels_noChannelsConfigured => 'Няма конфигурирани канали';

  @override
  String get channels_addPublicChannel => 'Добави публичен канал';

  @override
  String get channels_searchChannels => 'Търсене на канали...';

  @override
  String get channels_noChannelsFound => 'Няма намерени канали';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публично';

  @override
  String channels_via(String path) {
    return 'чрез $path';
  }

  @override
  String get channels_viaMqtt => 'чрез MQTT';

  @override
  String get channels_viaMqttSemantics =>
      'Получено чрез MQTT, не е чуто от вашето радио';

  @override
  String get channels_private => 'Частен';

  @override
  String get channels_editChannel => 'Редактирай канал';

  @override
  String get channels_muteChannel => 'Заглуши канала';

  @override
  String get channels_unmuteChannel => 'Включи известията на канала';

  @override
  String get channels_notifyMode => 'Известия';

  @override
  String get channels_notifyAll => 'Всички съобщения';

  @override
  String get channels_notifyMentions => 'Само когато ме споменат';

  @override
  String get channels_notifyMuted => 'Заглушен';

  @override
  String get channels_deleteChannel => 'Изтрий канала';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Изтрий \"$name\"? Това не може да бъде отменено.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Неуспешно изтриване на канала \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Каналът \"$name\" е изтрит';
  }

  @override
  String get channels_addChannel => 'Добави Канал';

  @override
  String get channels_channelIndexLabel => 'Индекс на канал';

  @override
  String get channels_channelName => 'Име на канала';

  @override
  String get channels_usePublicChannel => 'Използвай публичен канал';

  @override
  String get channels_standardPublicPsk => 'Стандартен публичен PSK';

  @override
  String get channels_pskHex => 'PSK (шестнадесетичен код)';

  @override
  String get channels_generateRandomPsk => 'Генерирай случайна PSK';

  @override
  String get channels_enterChannelName => 'Моля, въведете име на канал.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK трябва да бъде 32 шестнадесетични знака.';

  @override
  String channels_channelAdded(String name) {
    return 'Каналът \"$name\" е добавен';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Редактирай Канал $index';
  }

  @override
  String get channels_smazCompression => 'Компресия SMAZ';

  @override
  String get channels_cyr2latCompression => 'Компресия Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Заменя някои кирилични символи с латиница при изпращане.';

  @override
  String get channels_cyr2latSettingsHeading => 'Настройки на Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Списък със замествания';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редактиране на JSON конфигурацията за заместване на символи';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON карта за замествания';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Неправилен JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Каналът \"$name\" е актуализиран';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Добавяне на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Име на профила';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Името на профила не може да бъде празно';

  @override
  String get settings_cyr2latProfileAdded => 'Профилът е добавен успешно';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Профилът е актуализиран успешно';

  @override
  String get settings_cyr2latProfileEdit => 'Редактиране на Cyr2Lat профил';

  @override
  String get settings_cyr2latProfileDelete => 'Изтриване на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профилът беше изтрит успешно';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Сигурен ли сте, че искате да изтриете профила \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Публичен канал добавен';

  @override
  String get channels_sortBy => 'Сортирай по';

  @override
  String get channels_sortManual => 'Ръчно';

  @override
  String get channels_sortAZ => 'От А до Я';

  @override
  String get channels_sortLatestMessages => 'Последни съобщения';

  @override
  String get channels_sortUnread => 'Непрочетено';

  @override
  String get channels_createPrivateChannel => 'Създай Частен Канал';

  @override
  String get channels_createPrivateChannelDesc => 'Защитено с таен ключ.';

  @override
  String get channels_joinPrivateChannel => 'Присъедини се към Частен Канал';

  @override
  String get channels_joinPrivateChannelDesc => 'Ръчно въведете таен ключ.';

  @override
  String get channels_joinPublicChannel =>
      'Присъединете се към Публичния канал';

  @override
  String get channels_joinPublicChannelDesc =>
      'Всеки може да се присъедини към този канал.';

  @override
  String get channels_joinHashtagChannel => 'Присъедини се към Хаштаг Канал';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Всеки може да се присъедини към хаштаговите канали.';

  @override
  String get channels_scanQrCode => 'Сканирайте QR код';

  @override
  String get channels_scanQrCodeComingSoon => 'Ще излезе скоро';

  @override
  String get channels_enterHashtag => 'Въведете хаштаг';

  @override
  String get channels_hashtagHint => 'напр. #отбор';

  @override
  String channels_regionSetTo(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_scopeWholeMesh => 'Цялата мрежа';

  @override
  String get channels_scopeExplainer =>
      'Само ретранслатори, настроени на региона на канала, препредават съобщенията му. С „Цялата мрежа“ го прави всеки ретранслатор, който ги чуе.';

  @override
  String get channels_noRegionsYet =>
      'Все още няма региони. Добавете регион в настройките за региони и го изберете тук.';

  @override
  String get channels_regionSaveFailed =>
      'Регионът на канала не можа да се запази. Опитайте отново.';

  @override
  String get channels_regionNotSet => 'Регион: ние';

  @override
  String get channels_regionSelect_Title => 'Выберете регион';

  @override
  String get channels_clearRegion => 'Чиста зона';

  @override
  String get chat_noMessages => 'Няма съобщения.';

  @override
  String get chat_sendMessage => 'Изпратете съобщение';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Изпрати съобщение на $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Изпрати съобщение, за да започнеш.';

  @override
  String get chat_originalMessageNotFound => 'Съобщението не е намерено';

  @override
  String chat_replyingTo(String name) {
    return 'Отговарям на $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Отговори на $name';
  }

  @override
  String get chat_location => 'Местоположение';

  @override
  String get chat_typeMessage => 'Въведете съобщение...';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Съобщението е твърде дълго (макс $maxBytes байта).';
  }

  @override
  String chat_airtimeEstimate(String seconds) {
    return '≈$seconds с ефирно време';
  }

  @override
  String get chat_messageCopied => 'Съобщението е копирано';

  @override
  String get chat_messageDeleted => 'Съобщението е изтрито';

  @override
  String get chat_retryingMessage => 'Опитваме се отново.';

  @override
  String chat_retryCount(int current, int max) {
    return 'Опитай отново $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Изберете действие за изпращане';

  @override
  String get chat_sendGif => 'Изпрати GIF';

  @override
  String get chat_limitToArea => 'Ограничаване до район';

  @override
  String get chat_limitToAreaTitle => 'Изпращане само в рамките на…';

  @override
  String get chat_limitToAreaHelp =>
      'Повторителите с фърмуер за flood коридори препредават съобщението само в този район. Другите повторители го отхвърлят, освен ако не разрешават вашия регион на коридора.';

  @override
  String chat_limitToAreaRadius(int km) {
    return '$km км около вас';
  }

  @override
  String chat_limitToAreaActive(int km) {
    return 'Само в радиус $km км от вас';
  }

  @override
  String get chat_limitToAreaOff => 'Без ограничение';

  @override
  String get chat_limitToAreaNeedsPosition =>
      'Задайте позицията на радиото, за да ограничавате съобщенията до район.';

  @override
  String get chat_sendImageLora => 'Изпращане на изображение чрез MeshCore';

  @override
  String get chat_imagePickFailed => 'Не мог да откривам та изображин';

  @override
  String get chat_receivedGif => 'Получил GIF';

  @override
  String get chat_reply => 'Отговори';

  @override
  String get chat_addReaction => 'Добави Реакция';

  @override
  String get chat_me => 'Аз';

  @override
  String get reaction_report => 'Реакции с емоджи';

  @override
  String get emojiCategorySmileys => 'Емотикони';

  @override
  String get emojiCategoryGestures => 'Жестове';

  @override
  String get emojiCategoryHearts => 'Сърца';

  @override
  String get emojiCategoryObjects => 'Обекти';

  @override
  String get gifPicker_title => 'Изберете GIF';

  @override
  String get gifPicker_searchHint => 'Търсене на GIF-ове...';

  @override
  String get gifPicker_poweredBy => 'Задвижвано от GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Няма намерени GIF файлове.';

  @override
  String get gifPicker_failedLoad => 'Не можа да се заредят GIF файловете';

  @override
  String get gifPicker_failedSearch => 'Неуспешно търсене на GIF-ове';

  @override
  String get gifPicker_noInternet => 'Няма интернет връзка';

  @override
  String get debugLog_appTitle =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get debugLog_bleTitle => 'Лог за отстраняване на грешки на BLE';

  @override
  String get debugLog_copyLog => 'Копирай лог';

  @override
  String get debugLog_clearLog => 'Изчисти логовете';

  @override
  String get debugLog_copied => 'Копирано лого за отстраняване на грешки';

  @override
  String get debugLog_bleCopied => 'Копиран лог от BLE';

  @override
  String get debugLog_noEntries => 'Все още няма дебъг логове.';

  @override
  String get debugLog_enableInSettings =>
      'Активирайте отстраняване на грешки в настройките на приложението';

  @override
  String get debugLog_frames => 'Рамки';

  @override
  String get debugLog_rawLogRx => 'Необработен лог-RX';

  @override
  String get debugLog_noBleActivity => 'Няма BLE активност към момента.';

  @override
  String debugFrame_length(int count) {
    return 'Дължина на кадъра: $count байта';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Съобщение:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Дестинация Публичен Ключ: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Време: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Флагове: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип текст: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Команден ред (CLI)';

  @override
  String get debugFrame_textTypePlain => 'Просто';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Хексадесетичен Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Премахни пътя';

  @override
  String get chat_noPathHistoryYet =>
      'Няма история на пътищата още.\nИзпратете съобщение, за да откриете пътища.';

  @override
  String get chat_pathCleared =>
      'Пътят е почистен. Следващото съобщение ще открие маршрута отново.';

  @override
  String get chat_fullPath => 'Пълен път';

  @override
  String get routing_title => 'Маршрутизиране';

  @override
  String get routing_modeAuto => 'Автоматично';

  @override
  String get routing_modeFlood => 'Наводняване';

  @override
  String get routing_modeManual => 'Ръчно';

  @override
  String get routing_modeAutoHint =>
      'Автоматично избира най-добрия известен път, а при липса на информация използва стратегия за наводняване.';

  @override
  String get routing_modeFloodHint =>
      'Излъчва през всички повторители. Най-надеждният начин, но изисква повече време в ефира.';

  @override
  String get routing_modeManualHint =>
      'Винаги следва точно пътя, който сте определили.';

  @override
  String get routing_currentRoute => 'Текущ маршрут';

  @override
  String get routing_directNoHops => 'Директно - без скокове';

  @override
  String get routing_noPathYet =>
      'Все още няма път. Съобщението продължава да се изпраща, докато не бъде открит маршрут.';

  @override
  String get routePick_open => 'Изглед и избор на маршрут';

  @override
  String get routePick_openHint =>
      'Качество на връзката при всеки скок и избор на по-надежден маршрут';

  @override
  String routePick_title(String name) {
    return 'Маршрут до $name';
  }

  @override
  String get routePick_current => 'Текущ маршрут';

  @override
  String get routePick_flooding =>
      'Няма фиксиран маршрут: съобщенията заливат мрежата, докато се научи маршрут.';

  @override
  String get routePick_direct => 'Директно';

  @override
  String routePick_hopUnknown(String id) {
    return 'Ретранслатор $id';
  }

  @override
  String get routePick_notMeasured => 'Още не е измерено';

  @override
  String get routePick_measure => 'Измери маршрута';

  @override
  String get routePick_measuring => 'Трасиране…';

  @override
  String get routePick_measured => 'Току-що измерено.';

  @override
  String get routePick_noAnswer =>
      'Няма отговор на трасирането. Ретранслатор по маршрута може да е извън обхват.';

  @override
  String get routePick_floodDone =>
      'Маршрутът е изчистен. Следващото съобщение ще залее мрежата, за да намери нов.';

  @override
  String get routePick_suggested => 'Препоръчан';

  @override
  String routePick_suggestBody(String route, int score) {
    return 'По-надежден маршрут: $route (оценка $score).';
  }

  @override
  String get routePick_use => 'Използвай';

  @override
  String routePick_useLabel(String route) {
    return 'Използвай маршрут $route';
  }

  @override
  String get routePick_options => 'Маршрути за избор';

  @override
  String get routePick_optionsHint =>
      'Всеки чут маршрут за този контакт, с оценка 0–100 по сигнал на връзките, доставка, дължина и актуалност.';

  @override
  String get routePick_none =>
      'Още няма маршрути. Изпратете съобщение, за да откриете.';

  @override
  String get routePick_other => 'Други възможности';

  @override
  String get routePick_build => 'Състави маршрут';

  @override
  String get routePick_flood => 'Нека мрежата намери маршрут';

  @override
  String get routePick_explainer =>
      'Измерването изпраща трасиране по маршрута и обратно, така всяка връзка между ретранслатори се измерва в двете посоки. Последната връзка до контакта не може да се трасира. Данните се пазят 30 дни и важат за всеки маршрут със същата връзка.';

  @override
  String routePick_score(int score) {
    return 'Оценка $score от 100';
  }

  @override
  String routePick_hopLabel(
    int number,
    String name,
    String quality,
    String out,
    String back,
  ) {
    return 'Скок $number: $name. Връзка $quality, натам $out децибела, обратно $back децибела.';
  }

  @override
  String get routePick_lastLink =>
      'Последна връзка до контакта: не се измерва с трасиране';

  @override
  String routePick_linkLine(String out, String back) {
    return 'Натам $out dB · обратно $back dB';
  }

  @override
  String routePick_optionLine(int score, int hops) {
    return 'Оценка $score · скокове: $hops';
  }

  @override
  String routePick_record(int ok, int tries) {
    return 'доставени $ok от $tries';
  }

  @override
  String routePick_weakest(String snr) {
    return 'най-слаба връзка $snr dB';
  }

  @override
  String get routePick_inUse => 'Използва се';

  @override
  String get routing_floodBroadcast => 'Предаване през всички повторители';

  @override
  String get routing_editPath => 'Редактирай пътя';

  @override
  String get routing_forgetPath => 'Забрави пътя';

  @override
  String get routing_knownPaths => 'Известни пътища';

  @override
  String get routing_knownPathsHint =>
      'Докоснете бутона, за да превключите към него.';

  @override
  String get routing_inUse => 'В употреба';

  @override
  String get routing_qualityStrong => 'Силен първи скок';

  @override
  String get routing_qualityGood => 'Добър първи опит';

  @override
  String get routing_qualityFair => 'Приемлив първи скок';

  @override
  String get routing_qualityWorked => 'Работил';

  @override
  String get routing_qualityFlood => 'Получено чрез наводняване';

  @override
  String get routing_qualityUntested => 'Нетестирано';

  @override
  String routing_lastWorked(String when) {
    return 'последно работил $when';
  }

  @override
  String get routing_neverWorked => 'Никога не е потвърдено';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes доставени, $failures неуспешни';
  }

  @override
  String get routing_floodDelivery => 'Доставка при наводняване';

  @override
  String get pathEditor_title => 'Създаване на път';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count от 64 скока';
  }

  @override
  String get pathEditor_noHops =>
      'Все още няма добавени скокове. Можете да използвате бутоните по-долу, за да ги добавите по ред, или да запазите пътя без скокове, за да го изпратите директно.';

  @override
  String get pathEditor_addHops => 'Добавете скоковете в посочения ред.';

  @override
  String get pathEditor_searchRepeaters => 'Търсене на повторители';

  @override
  String get pathEditor_advancedHex => 'Разширено: суров шестнадесетичен път';

  @override
  String get pathEditor_hexLabel => 'Шестнадесетични префикси';

  @override
  String get pathEditor_hexHelper =>
      'Два шестнадесетични идентификатора на скок, разделени със запетаи';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Невалидни: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 скока';

  @override
  String get pathEditor_usePath => 'Използвай този маршрут.';

  @override
  String get pathEditor_removeHop => 'Премахни скока';

  @override
  String get pathEditor_unknownHop => 'Неизвестен повторител';

  @override
  String get chat_pathSavedLocally =>
      'Запазено локално. Свържете се за синхронизиране.';

  @override
  String get chat_pathDeviceConfirmed => 'Устройство потвърдено.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Устройството все още не е потвърдено.';

  @override
  String get chat_type => 'Въведете';

  @override
  String get chat_path => 'Път';

  @override
  String get chat_publicKey => 'Публичен ключ';

  @override
  String get chat_compressOutgoingMessages =>
      'Компресиране на изходящи съобщения';

  @override
  String get chat_floodForced => 'Наводняване (принудително)';

  @override
  String get chat_directForced => 'Директно (принудително)';

  @override
  String chat_hopsForced(int count) {
    return '$count скока (принудително)';
  }

  @override
  String get chat_floodAuto => 'Наводняване (автоматично)';

  @override
  String get chat_direct => 'Директно';

  @override
  String get chat_poiShared => 'Споделена точка на интерес';

  @override
  String chat_unread(int count) {
    return 'Непрочетени: $count';
  }

  @override
  String get chat_markAsUnread => 'Отбелязване като непрочетено';

  @override
  String get chat_newMessages => 'Нови съобщения';

  @override
  String get chat_openLink => 'Отворете връзката?';

  @override
  String get chat_openLinkConfirmation =>
      'Искате ли да отворите тази връзка в браузъра си?';

  @override
  String get chat_open => 'Отвори';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не можа да се отвори връзката: $url';
  }

  @override
  String get chat_invalidLink => 'Невалиден формат на връзката';

  @override
  String get map_title => 'Карта на възлите';

  @override
  String get map_searchHint => 'Търсене по име или идентификатор на възел';

  @override
  String get map_activity => 'Дейност';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Скорошни';

  @override
  String get map_stale => 'Остарял';

  @override
  String get map_visible => 'Видими';

  @override
  String get map_hidden => 'Скрит';

  @override
  String get map_centerOnNode => 'Центрирай върху възела';

  @override
  String get map_details => 'Подробности';

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Няма съвпадащи възли';

  @override
  String get map_lineOfSight => 'Линия на видимост';

  @override
  String get map_losScreenTitle => 'Линия на видимост';

  @override
  String get map_noNodesWithLocation => 'Няма възли с данни за местоположение.';

  @override
  String get map_nodesNeedGps =>
      'Възлите трябва да споделят GPS координатите си,\nза да се появят на картата.';

  @override
  String map_nodesCount(int count) {
    return 'Възли: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Пинове: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Повторител';

  @override
  String get map_room => 'Стая';

  @override
  String get map_sensor => 'Сензор';

  @override
  String get map_pinDm => 'Пин (DM)';

  @override
  String get map_pinPrivate => 'Пин (личен)';

  @override
  String get map_pinPublic => 'Публичен пин';

  @override
  String get map_lastSeen => 'Последно видян';

  @override
  String get map_disconnectConfirm =>
      'Сигурни ли сте, че искате да прекъснете връзката с това устройство?';

  @override
  String get map_from => 'От';

  @override
  String get map_source => 'Източник';

  @override
  String get map_flags => 'Флагове';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Път';

  @override
  String get map_location => 'Местоположение';

  @override
  String get map_estLocation => 'Прибл. местоположение';

  @override
  String get map_publicKey => 'Публичен ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Споделете маркер тук';

  @override
  String get map_setAsMyLocation => 'Задайте като моя местоположение';

  @override
  String get floodCorridor_title => 'Flood коридор';

  @override
  String get floodCorridor_previewToHere => 'Преглед на flood коридор дотук';

  @override
  String get floodCorridor_requesting => 'Изисква се коридор от радиото…';

  @override
  String get floodCorridor_unsupported =>
      'Фърмуерът на радиото ви не поддържа flood коридори.';

  @override
  String get floodCorridor_noProposal =>
      'Радиото не успя да предложи коридор. Уверете се, че има зададена позиция.';

  @override
  String floodCorridor_circleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кръга',
      one: '1 кръг',
    );
    return '$_temp0';
  }

  @override
  String floodCorridor_repeatersInside(int inside, int total) {
    return '$inside от $total познати повторители вътре';
  }

  @override
  String get floodCorridor_straightLine =>
      'Права линия: няма познати повторители по пътя';

  @override
  String get floodCorridor_followsRepeaters =>
      'Следва познатите ви повторители';

  @override
  String get floodCorridor_horizonLimited =>
      'Познатите повторители не достигат целта; останалото е права линия';

  @override
  String get floodCorridor_thinStretch =>
      'Част от коридора има малко познати повторители';

  @override
  String get floodCorridor_moreCoverage =>
      'Изисквай повече покритие с повторители';

  @override
  String get floodCorridor_previewNote =>
      'Само преглед. Повторителите без фърмуер за коридори не прилагат коридори.';

  @override
  String get map_pinLabel => 'Етикет на пина';

  @override
  String get map_label => 'Етикет';

  @override
  String get map_pointOfInterest => 'Точка на интерес';

  @override
  String get map_sendToContact => 'Изпрати на контакт';

  @override
  String get map_sendToChannel => 'Изпрати в канала';

  @override
  String get map_noChannelsAvailable => 'Няма налични канали';

  @override
  String get map_publicLocationShare => 'Споделяне на публично местоположение';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Ще споделите местоположение в $channelLabel. Този канал е публичен и всеки с PSK може да го види.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Свържете се с устройство, за да споделяте маркери.';

  @override
  String get map_filterNodes => 'Филтрирай възлите';

  @override
  String get map_nodeTypes => 'Типове възли';

  @override
  String get map_chatNodes => 'Възли на чата';

  @override
  String get map_repeaters => 'Повторители';

  @override
  String get map_otherNodes => 'Други възли';

  @override
  String get map_showOverlaps => 'Покриване на ключа на повтаряча';

  @override
  String get map_keyPrefix => 'Префикс на ключа';

  @override
  String get map_filterByKeyPrefix => 'Филтрирайте по префикс на ключ';

  @override
  String get map_publicKeyPrefix => 'Префикс на публичния ключ';

  @override
  String get map_markers => 'Маркери';

  @override
  String get map_showSharedMarkers => 'Показвай споделените маркери';

  @override
  String get map_showGuessedLocations =>
      'Покажете местоположенията на предположените възли.';

  @override
  String get map_showDiscoveryContacts => 'Покажи контакти за откриване';

  @override
  String get map_guessedLocation => 'Предполагано местоположение';

  @override
  String get map_lastSeenTime => 'Последно видян';

  @override
  String get map_sharedPin => 'Споделен пин';

  @override
  String get map_sharedAt => 'Споделено';

  @override
  String get map_joinRoom => 'Присъедини се към стаята';

  @override
  String get map_manageRepeater => 'Управление на повторителя';

  @override
  String get map_tapToAdd => 'Докоснете възлите, за да ги добавите към пътя.';

  @override
  String get map_runTrace => 'Стартирай проследяването на пътя';

  @override
  String get map_runTraceWithReturnPath => 'Върни се по същия път.';

  @override
  String get map_removeLast => 'Премахни последното';

  @override
  String get map_pathTraceCancelled => 'Отменен е следването на пътя.';

  @override
  String get mapCache_title => 'Кеш на офлайн карти';

  @override
  String get mapCache_selectAreaFirst => 'Изберете област за кеширане първа';

  @override
  String get mapCache_noTilesToDownload =>
      'Няма плочки за изтегляне за тази област.';

  @override
  String get mapCache_downloadTilesTitle => 'Изтегли плочки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Изтегли $count плочки за офлайн употреба?';
  }

  @override
  String get mapCache_downloadAction => 'Изтегли';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Кеширани $count плочки';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Запазени $downloaded плочки ($failed неуспешни)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Изчисти офлайн кеша';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Премахнете всички кеширани плочки на картата?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Кешът на устройството е изчистен.';

  @override
  String get mapCache_noAreaSelected => 'Няма избрана област';

  @override
  String get mapCache_cacheArea => 'Област с кеш';

  @override
  String get mapCache_useCurrentView => 'Използвайте текущия изглед';

  @override
  String get mapCache_zoomRange => 'Обхват на увеличението';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Очаквани плочки: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Изтеглено $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Изтегли плочките';

  @override
  String get mapCache_clearCacheButton => 'Изчисти кеша';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Неуспешни изтегляния: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Обобщение на кешираните плочки';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Масовите офлайн изтегляния са изключени за $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Масовите офлайн изтегляния са изключени за $source в тази конфигурация на приложението.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Кеширани плочки за източника: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Кеширани в избраната област/мащаб: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Приблизителен размер на кеша: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'Север $north, Юг $south, Изток $east, Запад $west';
  }

  @override
  String get time_justNow => 'Току-що';

  @override
  String time_minutesAgo(int minutes) {
    return 'Преди $minutes минути';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'Преди $hours часа';
  }

  @override
  String time_daysAgo(int days) {
    return 'Преди $days дни';
  }

  @override
  String get time_hour => 'час';

  @override
  String get time_hours => 'часове';

  @override
  String get time_day => 'ден';

  @override
  String get time_days => 'дни';

  @override
  String get time_week => 'седмица';

  @override
  String get time_weeks => 'седмици';

  @override
  String get time_month => 'месец';

  @override
  String get time_months => 'месеци';

  @override
  String get time_minutes => 'минути';

  @override
  String get time_allTime => 'За цялото време';

  @override
  String get dialog_disconnect => 'Прекъсни';

  @override
  String get dialog_disconnectConfirm =>
      'Сигурни ли сте, че искате да прекъснете връзката с това устройство?';

  @override
  String get login_repeaterLogin => 'Вход за повторител';

  @override
  String get login_roomLogin => 'Вход в стаята';

  @override
  String get login_password => 'Парола';

  @override
  String get login_enterPassword => 'Въведете парола';

  @override
  String get login_savePassword => 'Запази паролата';

  @override
  String get login_savePasswordSubtitle =>
      'Паролата ще бъде съхранена сигурно на това устройство.';

  @override
  String get login_repeaterDescription =>
      'Въведете паролата на повторителя, за да получите достъп до настройките и статуса.';

  @override
  String get login_roomDescription =>
      'Въведете паролата на стаята, за да получите достъп до настройките и статуса.';

  @override
  String get login_routing => 'Маршрутизиране';

  @override
  String get login_routingMode => 'Режим на маршрутизиране';

  @override
  String get login_autoUseSavedPath => 'Автоматично (използвай запазения път)';

  @override
  String get login_forceFloodMode => 'Принуди режим на наводняване';

  @override
  String get login_managePaths => 'Управление на пътищата';

  @override
  String get login_login => 'Вход';

  @override
  String login_attempt(int current, int max) {
    return 'Опитвате $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Входът не беше успешен: $error';
  }

  @override
  String get login_failedMessage =>
      'Входът не беше успешен. Или паролата е грешна, или повторителят е недостъпен.';

  @override
  String relogin_done(String name) {
    return 'Радиото е свързано отново: влязохте отново в $name.';
  }

  @override
  String relogin_failed(String name) {
    return 'Радиото е свързано отново, но $name не отговори на новия вход. Влезте отново, преди да променяте настройки.';
  }

  @override
  String get login_failRadioOffline =>
      'Радиото не е свързано, затова входът не беше изпратен. Свържете го и опитайте отново.';

  @override
  String get login_failSend =>
      'Радиото не прие заявката за вход. Свържете го отново и опитайте пак.';

  @override
  String login_failNoAnswerPath(int hops, String option, String section) {
    return 'Няма отговор по запазения път ($hops скока). Може да е остарял: включете $section → $option и опитайте отново. На грешна парола също няма отговор.';
  }

  @override
  String get login_failRejected =>
      'Ретранслаторът отговори и отхвърли паролата.';

  @override
  String get login_failNoAnswerFlood =>
      'Няма отговор чрез flood. Ретранслаторът може да е извън обхват, изключен или зает, или паролата е грешна (на нея не отговарят). Опитайте по-отблизо.';

  @override
  String get common_reload => 'Презареди';

  @override
  String get common_clear => 'Изчисти';

  @override
  String get path_currentPathLabel => 'Текущ път';

  @override
  String get path_noRepeatersFound =>
      'Няма намерени репетитори или сървъри на стаи.';

  @override
  String get repeater_management => 'Управление на повторители';

  @override
  String get room_management => 'Управление на сървъра за стая';

  @override
  String get repeater_guest => 'Информация за ретранслаторите';

  @override
  String get room_guest => 'Информация за сървъра на стаята';

  @override
  String get repeater_managementTools => 'Инструменти за управление';

  @override
  String get repeater_guestTools => 'Инструменти за гости';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Прегледайте статуса, статистиката и съседните устройства.';

  @override
  String get repeater_telemetry => 'Телеметрия';

  @override
  String get repeater_telemetrySubtitle =>
      'Прегледайте телеметрията на сензорите и системните статистики';

  @override
  String get repeater_cli => 'Команден ред (CLI)';

  @override
  String get repeater_cliSubtitle => 'Изпрати команди към ретранслатора';

  @override
  String get repeater_neighbors => 'Съседи';

  @override
  String get repeater_neighborsSubtitle =>
      'Преглед на съседни възли с нулев скок.';

  @override
  String get repeater_settings => 'Настройки';

  @override
  String get repeater_settingsSubtitle =>
      'Конфигурирайте параметрите на повторителя';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Синхронизиране на часовника след влизане';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Автоматично изпращайте съобщение \"синхронизиране на часовника\" след успешно влизане.';

  @override
  String repeater_cliLateReply(String command, String reply) {
    return 'Закъснял отговор на „$command“: $reply';
  }

  @override
  String repeater_clockWrongNotice(String name) {
    return 'Часовникът на $name е грешен. Обявите му ще изглеждат стари.';
  }

  @override
  String get repeater_clockSyncAction => 'Синхронизиране';

  @override
  String repeater_clockSyncDone(String name) {
    return 'Часовникът на $name вече съвпада с телефона ви.';
  }

  @override
  String repeater_clockAhead(String name) {
    return 'Часовникът на $name избързва спрямо телефона ви и не може да се върне назад.';
  }

  @override
  String repeater_clockSyncFailed(String name) {
    return 'Часовникът на $name не можа да се настрои. Опитайте Настройки → Синхронизирай часовника сега.';
  }

  @override
  String get repeater_statusTitle => 'Статус на повтарянето';

  @override
  String get repeater_routingMode => 'Режим на маршрутизиране';

  @override
  String get repeater_refresh => 'Презареди';

  @override
  String get repeater_autoCheck =>
      'Проверка на всеки 15 минути, докато е отворено';

  @override
  String get repeater_autoCheckStarted =>
      'Състоянието се проверява на всеки 15 минути, докато този екран е отворен. Всяка проверка е една заявка по радиото.';

  @override
  String get repeater_autoCheckStopped => 'Автоматичната проверка е спряна.';

  @override
  String get repeater_statusRequestTimeout =>
      'Заявката за статус премина прекалено дълго.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Грешка при зареждане на статуса: $error';
  }

  @override
  String get repeater_systemInformation => 'Информация за системата';

  @override
  String get repeater_battery => 'Батерия';

  @override
  String get repeater_clockAtLogin => 'Часовник (при влизане)';

  @override
  String get repeater_uptime => 'Наличност';

  @override
  String get repeater_queueLength => 'Дължина на опашката';

  @override
  String get repeater_debugFlags => 'Контролни точки за отстраняване на грешки';

  @override
  String get repeater_radioStatistics => 'Статистика на радиостанциите';

  @override
  String get repeater_lastRssi => 'Последна RSSI';

  @override
  String get repeater_lastSnr => 'Последна SNR';

  @override
  String get repeater_noiseFloor => 'Ниво на шум';

  @override
  String get repeater_txAirtime => 'TX време в ефир';

  @override
  String get repeater_rxAirtime => 'RX време в ефир';

  @override
  String get repeater_chanUtil => 'Използване на канала';

  @override
  String get repeater_packetStatistics => 'Статистика на пакетите';

  @override
  String get repeater_sent => 'Изпратено';

  @override
  String get repeater_received => 'Получено';

  @override
  String get repeater_duplicates => 'Дубликати';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дни $hoursч $minutesм $secondsс';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Наводнение: $flood, Директно: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Наводнение: $flood, Директно: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Поливане: $flood, Директен: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Общо: $total';
  }

  @override
  String get repeater_settingsTitle => 'Настройки на повтарящия се елемент';

  @override
  String get repeater_basicSettings => 'Основни настройки';

  @override
  String get repeater_repeaterName => 'Име на повтарящ се елемент';

  @override
  String get repeater_repeaterNameHelper =>
      'Показване на името на този повторител';

  @override
  String get repeater_adminPassword => 'Парола на администратора';

  @override
  String get repeater_adminPasswordHelper => 'Пълен достъпен парола';

  @override
  String get repeater_guestPassword => 'Парола на гост';

  @override
  String get repeater_guestPasswordHelper => 'Достъп с ограничен достъп';

  @override
  String get repeater_radioSettings => 'Настройки на радиостанцията';

  @override
  String get repeater_frequencyMhz => 'Честота (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX мощност';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Ширина на честотния спектър';

  @override
  String get repeater_spreadingFactor => 'Фактор на разпространение';

  @override
  String get repeater_codingRate => 'Скорост на кодиране';

  @override
  String get repeater_locationSettings => 'Настройки на местоположението';

  @override
  String get repeater_latitude => 'Широчина';

  @override
  String get repeater_latitudeHelper => 'Десетични градуси (напр. 37.7749)';

  @override
  String get repeater_longitude => 'Дължина';

  @override
  String get repeater_longitudeHelper =>
      'Градуси с десетични знаци (напр. -122.4194)';

  @override
  String get repeater_features => 'Характеристики';

  @override
  String get repeater_packetForwarding => 'Пренасочване на пакети';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Активирайте повторителя, за да препраща пакети.';

  @override
  String get repeater_guestAccess => 'Достъп за гости';

  @override
  String get repeater_guestAccessSubtitle => 'Разрешете само четене за гости';

  @override
  String get repeater_privacyMode => 'Режим на поверителност';

  @override
  String get repeater_privacyModeSubtitle =>
      'Скриване на име/местоположение в рекламите';

  @override
  String get repeater_advertisementSettings => 'Настройки на рекламите';

  @override
  String get repeater_localAdvertInterval => 'Интервал на местната реклама';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String get repeater_floodAdvertInterval =>
      'Интервал на рекламата за наводняване';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours часа';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Криптиран интервал на рекламата';

  @override
  String get repeater_dangerZone => 'Опасна зона';

  @override
  String get repeater_rebootRepeater => 'Рестартирай повторителя';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Рестартира повторителя.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Сигурни ли сте, че искате да рестартирате този повторител?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Генерирай нов идентификационен ключ';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Генерирай нова двойка публичен/частен ключ';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Това ще генерира нова идентичност за повторителя. Продължете?';

  @override
  String get repeater_eraseFileSystem => 'Изтрий файловата система';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Форматирай файловата система на повторителя';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ВНИМАНИЕ: Това ще изтрие всички данни от повторителя. Това не може да бъде отменено!';

  @override
  String get repeater_eraseSerialOnly =>
      'Изтриването е достъпно само през серийния терминал.';

  @override
  String repeater_commandSent(String command) {
    return 'Командата е изпратена: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Грешка при изпращане на командата: $error';
  }

  @override
  String get repeater_confirm => 'Потвърди';

  @override
  String get repeater_settingsSaved => 'Настройките са запазени успешно.';

  @override
  String get repeater_settingsConfirmed =>
      'Настройките са запазени и потвърдени от ретранслатора';

  @override
  String repeater_settingsUnconfirmed(int count) {
    return 'Настройките са запазени, но $count не можаха да се прочетат обратно за потвърждение';
  }

  @override
  String repeater_readBackMismatch(String key, String value) {
    return '$key се прочита като $value';
  }

  @override
  String get repeater_rxGain => 'RX усилване';

  @override
  String get repeater_rxGainHelper =>
      'По-висока чувствителност, по-голям ток (само за SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Обнови RX усилването';

  @override
  String get repeater_multiAcks => 'Множество потвърждения';

  @override
  String get repeater_multiAcksSubtitle =>
      'Потвърждавай съобщенията по множество канали за по-добро доставяне.';

  @override
  String get repeater_refreshMultiAcks => 'Обнови множествените ACK';

  @override
  String get repeater_networkHealth => 'Състояние на мрежата';

  @override
  String get repeater_loopDetect => 'Откриване на цикли';

  @override
  String get repeater_loopDetectHelper =>
      'Изпратете пакети, които изглеждат като цикли в маршрутизацията.';

  @override
  String get repeater_loopDetectOff => 'Изключено';

  @override
  String get repeater_loopDetectMinimal => 'Минимален';

  @override
  String get repeater_loopDetectModerate => 'Умерен';

  @override
  String get repeater_loopDetectStrict => 'Строг';

  @override
  String get repeater_dutyCycle => 'Работен цикъл';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимален процент на използване на времето в ефир';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Информация за оператора';

  @override
  String get repeater_ownerInfoHelper =>
      'Публични метаданни за този повторител';

  @override
  String get repeater_refreshOwnerInfo => 'Обновете информацията за оператора';

  @override
  String get repeater_floodMax => 'Максимален брой хопове при наводняване';

  @override
  String get repeater_floodMaxHelper =>
      'Максималният брой хопове, които един пакет може да премине (0-64)';

  @override
  String get repeater_advancedSettings => 'Разширени настройки';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Експериментални настройки за опитни оператори';

  @override
  String get repeater_pathHashMode => 'Режим за хеширане на пътища';

  @override
  String get repeater_pathHashModeHelper =>
      'Байтовете, използвани за кодиране на идентификатора на този повторител в таговете за откриване на потоци/цикли, са: 0=1 байт (256 идентификатора, до 64 скока), 1=2 байта (65 000 идентификатора, до 32 скока), 2=3 байта (16 милиона идентификатора, до 21 скока). Версиите 1.13 и по-старите фърмуери използват многобайтови пътища - само след като мрежата е актуализирана до версия 1.14 или по-нова.';

  @override
  String get repeater_keySettings => 'Изменяне на идентичности ключа';

  @override
  String get repeater_keySettingsSubtitle =>
      'Замени ключовият пар от публични/частни';

  @override
  String get repeater_prvKey => 'Частни ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Нова приватна ключ на повторчето, 128-символовна шестнадатерична строка.';

  @override
  String get repeater_generatePrvKey => 'Генериране на случайна ключи';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Прервана поискна на ключова парта';

  @override
  String get repeater_pubKey => 'Публична ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Та е публичната ключ, която се свързува с генериранта приватна ключ. Трябва да не настройте тоа напрямо.';

  @override
  String get repeater_pubKeyPrefix => 'Желата префикс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Наискате публична ключ, който почева с този шестнадатницил. Ожидавани проби: $tries.';
  }

  @override
  String get repeater_txDelay => 'Забавяне на Flood TX';

  @override
  String get repeater_txDelayHelper =>
      'Разстоянието между пакетите при наводняване като множител на времето за пренос на пакета (0-2, по подразбиране 0.5). По-висока стойност означава по-малко сблъсъци, но по-бавно предаване.';

  @override
  String get repeater_directTxDelay => 'Забавяне на директното предаване';

  @override
  String get repeater_directTxDelayHelper =>
      'Интервал за директен (не-масов) трафик, като множител на времето за пренос на пакета (0-2, по подразбиране 0.3).';

  @override
  String get repeater_intThresh => 'Праг на смущенията';

  @override
  String get repeater_intThreshHelper =>
      'Прагът е зададен на нивото на шума на радиото, така че да отхвърля смущения, които са над този праг. 0 – изключва; активирайте само, ако забележите грешки в шумна честотна лента.';

  @override
  String get repeater_agcResetInterval => 'Интервал за нулиране на AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Колко често да се рестартира автоматичната настройка на усилването, за да се възстанови от състояние, в което усилването е блокирано. Времето за рестартиране е няколко секунди, като се определя като кратна на 4. 0 деактивира периодичното рестартиране.';

  @override
  String get repeater_actionsTitle => 'Действия';

  @override
  String get repeater_sendAdvert => 'Изпрати реклама за наводняване';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Публикувай реклама за наводняване в мрежата.';

  @override
  String get repeater_sendAdvertZeroHop => 'Изпрати реклама без хопове';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Публикувай реклама, която достига до целевата аудитория само чрез директно разпространение.';

  @override
  String get repeater_clockSync => 'Синхронизирай часовника сега';

  @override
  String get repeater_clockSyncSubtitle =>
      'Настройте времето на телефона си да съвпада с времето на повторителя.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action успешно';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action не успя: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Настройките са запазени - рестартирайте повторителя, за да ги приложите.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Някои настройки не успяха: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Грешка при запазване на настройките: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Обнови основните настройки';

  @override
  String get repeater_refreshRadioSettings => 'Обнови настройките на радиото';

  @override
  String get repeater_refreshTxPower => 'Обнови TX мощността';

  @override
  String get repeater_refreshPacketForwarding =>
      'Обнови препращането на пакети';

  @override
  String get repeater_refreshGuestAccess => 'Обнови достъпа за гости';

  @override
  String get repeater_refreshPrivacyMode => 'Обнови режима на поверителност';

  @override
  String repeater_refreshed(String label) {
    return '$label е обновено';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Грешка при обновяване на $label';
  }

  @override
  String get repeater_cliTitle => 'CLI на повторителя';

  @override
  String get repeater_debugNextCommand => 'Отстрани следващата команда';

  @override
  String get repeater_commandHelp => 'Помощ';

  @override
  String get repeater_clearHistory => 'Изчисти историята';

  @override
  String get repeater_noCommandsSent => 'Няма изпратени команди засега.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Въведете команда по-долу или използвайте бързи команди';

  @override
  String get repeater_enterCommandHint => 'Въведете команда...';

  @override
  String get repeater_previousCommand => 'Предишна команда';

  @override
  String get repeater_nextCommand => 'Следваща команда';

  @override
  String get repeater_enterCommandFirst => 'Въведете първо команда.';

  @override
  String get repeater_cliCommandFrameTitle => 'Рамка на CLI команда';

  @override
  String repeater_cliCommandError(String error) {
    return 'Грешка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Вземи име';

  @override
  String get repeater_cliQuickGetRadio => 'Вземи радио';

  @override
  String get repeater_cliQuickGetTx => 'Вземи TX';

  @override
  String get repeater_cliQuickNeighbors => 'Съседи';

  @override
  String get repeater_cliQuickVersion => 'Версия';

  @override
  String get repeater_cliQuickAdvertise => 'Рекламирай';

  @override
  String get repeater_cliQuickClock => 'Часовник';

  @override
  String get repeater_cliQuickClockSync => 'Синхронизация на часовника';

  @override
  String get repeater_cliQuickDiscovery => 'Открий Съседи';

  @override
  String get repeater_cliHelpAdvert => 'Изпраща рекламен пакет';

  @override
  String get repeater_cliHelpReboot =>
      'Рестартира устройството. (Забележка, може да получите \'Timeout\', което е нормално)';

  @override
  String get repeater_cliHelpClock =>
      'Показва текущото време според часовника на всяко устройство.';

  @override
  String get repeater_cliHelpPassword =>
      'Задава се нова администраторска парола за устройството.';

  @override
  String get repeater_cliHelpVersion =>
      'Показва версията на устройството и датата на компилация на фърмуера.';

  @override
  String get repeater_cliHelpClearStats =>
      'Рестартира различни статистики броячи до нула.';

  @override
  String get repeater_cliHelpSetAf => 'Задава времето на фактора.';

  @override
  String get repeater_cliHelpSetTx =>
      'Задава се мощността на предаване на LoRa в dBm (отчитане спрямо референтно ниво).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Активира или деактивира ролята на репитера за този възел.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сървър на стаята) Ако е \"включено\", тогава влизането с празен парола ще бъде разрешено, но не може да публикува в стаята (само четене).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Задава максималния брой хопове на входящ пакет за заливване (ако >= max, пакетът не се предава).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Задава праг на интерференцията (в dB). По подразбиране е 14. Задайте на 0, за да деактивирате откриването на интерференция на каналите.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Задава интервала за рестартиране на Автоматичния контролер за усилване. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Активира или деактивира функцията \'двойни ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Задава интервала на таймера в минути за изпращане на локален (безпроблемен) рекламен пакет. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Задава интервала на таймера в часове за изпращане на пакет с реклама за наводнение. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Задава/обновява паролата на гост. (за повторители, гостите могат да изпращат заявката \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Задава име на обявата.';

  @override
  String get repeater_cliHelpSetLat =>
      'Задава географска ширина на картата с реклами (в десетими градуси).';

  @override
  String get repeater_cliHelpSetLon =>
      'Задава обхвата на дължина на картата на рекламата. (десетими градуса)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Задава напълно нови радио параметри и ги запазва в предпочитанията. Изисква команда \"рестарт\", за да бъдат приложени.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Зададени (експериментални) основи (трябва да е > 1 за ефект) за прилагане на леко забавяне на получените пакети, базирано на силата на сигнала/резултата. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Задава фактор, умножен по времето на въздух за пакет в режим на наводнение и с рандомизирана система за слотове, за да забави предаването му (за да намали вероятността от сблъсъци).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Същото като txdelay, но за прилагане на случайна забавяне при препращането на пакети в директен режим.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Активиране/Деактивиране на мост.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Задайте забавяне преди преизпращане на пакети.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Изберете дали мостът ще предава препратени пакети или получени пакети.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Задайте скоростта на предаване за RS232 мостовете.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Задайте тайна за мостовете на EspNow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Задава персонализиран коефициент за коригиране на отчетеното напрежение на батерията (поддържа се само на избрани дъски).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Задава временни радио параметри за посочения брой минути, връщайки се към оригиналните радио параметри след това. (не се запазва в предпочитанията).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Променя ACL. Премахва съответстващия запис (по префикс на pubkey), ако \"permissions\" е нула. Добавя нов запис, ако pubkey-hex е с пълна дължина и не е в ACL. Актуализира запис, съответстващ на префикса на pubkey. Битовете за разрешения варират според ролята на firmware, но долните 2 бита са: 0 (Гост), 1 (Само четене), 2 (Четене и писане), 3 (Администратор).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Получава типа на моста: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Започва записване на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogStop =>
      'Спира записването на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogErase =>
      'Изтрива логовете от пакета от файловата система.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показва списък с други възли на репитер, чути чрез нулев хоп реклами. Всяка линия е id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Премахва първия съвпадащ запис (по префикси на pubkey (hex)) от списъка с съседи.';

  @override
  String get repeater_cliHelpRegion =>
      '(сериен режим) Изброява всички дефинирани региони и текущите разрешения за наводнения.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'Забележка: това е специално многокомандно извикване. Всяка следваща команда е име на регион (отстъпен с интервали, за да се покаже йерархията, с минимум един интервал). Завършва се чрез изпращане на празен ред/команда.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Търси регион с даден префикс на име (или \"\" за глобалния обхват). Отговаря с \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Добавя или актуализира дефиниция на регион с дадено име.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Премахва дефиниция на регион с дадено име. (трябва да съвпада точно и да няма подрегиони)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Задава разрешение \'Flood\' за посочената област. (\'\' за глобалния/стария обхват)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Премахва разрешението \"F\" за посочената област. (ЗАБЕЛЕЖКА: в момента не се препоръчва да се използва на глобално/старо ниво!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Отговаря с текущия \'home\' регион. (Забележка: не е приложена никъде, запазена за бъдещи нужди).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Задава \'домашно\' региона.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Запазва списъка/картата с региони в съхранение.';

  @override
  String get repeater_cliHelpGps =>
      'Показва статуса на GPS. Когато GPS е изключен, отговаря само с \"off\", ако е включен отговаря с \"on\", статус, fix, брой на сателити.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Включва/Изключва GPS захранването.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронизира времето на възела с GPS часовника.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Задава координатите на нодата по GPS и запазва предпочитанията.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Предоставя конфигурацията на рекламата за местоположението на възела:\n- none: не включвайте местоположението в рекламите\n- share: споделяйте gps местоположението (от SensorManager)\n- prefs: рекламирайте местоположението, съхранено в предпочитанията';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Задава конфигурация на обявите за местоположение.';

  @override
  String get repeater_commandsListTitle => 'Списък с команди';

  @override
  String get repeater_commandsListNote =>
      'ЗАБЕЛЕЖКА: за различните команди \"set ...\", също така съществува команда \"get ...\".';

  @override
  String get repeater_general => 'Общо';

  @override
  String get repeater_settingsCategory => 'Настройки';

  @override
  String get repeater_bridge => 'Мост';

  @override
  String get repeater_logging => 'Логване';

  @override
  String get repeater_neighborsRepeaterOnly => 'Съседи (Само за повтаряне)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Управление на региони (Само за повтарящ се канал)';

  @override
  String get repeater_regionNote =>
      'Регионните команди са въведени, за да управляват дефинициите и разрешенията на регионите.';

  @override
  String get repeater_gpsManagement => 'Управление на GPS';

  @override
  String get repeater_gpsNote =>
      'GPS командата е въведена, за да управлява теми, свързани с местоположението.';

  @override
  String get repeater_getCategory => 'Получете стойности';

  @override
  String get repeater_powerMgmt => 'Управление на енергията';

  @override
  String get repeater_sensors => 'Датчици';

  @override
  String get repeater_cliHelpPowerOff =>
      'Изключва устройството. (не се очаква отговор)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Възстановява часовника до известна историческа дата и рестартира устройството.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Изпраща реклама, която достига само до съседни устройства (само до съседни мрежи).';

  @override
  String get repeater_cliHelpStartOta =>
      'Стартира актуализация на фърмуера чрез въздушното, на всички поддържани платки.';

  @override
  String get repeater_cliHelpTime =>
      'Задава времето на устройството към зададените секунди от началото на Unix ерата. Времето не може да се върне назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Показва производителя на платката / идентификатора на хардуера.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Изпраща заявка за откриване на съседни възли. (Само за устройства тип репитер)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показва дали режимът за пестене на енергия е активиран или деактивиран.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Активира или деактивира режима за пестене на енергия (ако е поддържан).';

  @override
  String get repeater_cliHelpErase =>
      '(Само за серийни устройства) Форматира файловата система на устройството. Изтрива всички настройки и контакти.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Задава максимално допустимия процент на използване на времето за предаване (от 1 до 100 процента). Вътрешно коригира фактора за времето на предаване.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Само за серийни номера) Заменя личната част от ключа за идентификация на устройството. Необходимо е да се рестартира устройството, за да се приложи. Генерира нов публичен ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Само за SX126x) Превключва усиления на приемния сигнал (RX gain) за подобрена чувствителност при по-високо потребление на ток.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Задава низовете с информация за контакт на собственика, които са включени в рекламите. Използвайте \'|\' за нови редове.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Задава режима за хеширане на пътищата. 0 = за стари системи, 1 = за стандартни системи, 2 = за строги системи. Влияе върху начина, по който се съпоставят маршрутите.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Задава чувствителността за откриване на цикли в маршрутизацията: изключена, минимална, умерена или строга.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Само за серийно управление) Бързо задава само честотата. Необходимо е рестартиране. Препоръчително е да се използват настройките за \"радио\", за да се зададат всички параметри.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Само за моста ESPNow) Определя WiFi канала (от 1 до 14), използван от моста.';

  @override
  String get repeater_cliHelpGetName => 'Показва зададеното име на възела.';

  @override
  String get repeater_cliHelpGetRole =>
      'Показва ролята на фърмуера (например повторител, сървър на стая и т.н.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Показва публичния ключ на устройството.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Само за серийния номер) Показва личната ключа на устройството. Трябва да се третира като тайна.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показва дали функцията за пренасочване на пакети (ролята на повторителя) е активирана или деактивирана.';

  @override
  String get repeater_cliHelpGetTx => 'Показва текущата мощност на TX в dBm.';

  @override
  String get repeater_cliHelpGetFreq => 'Показва зададената честота в MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Показва пълните радио параметри: честота, ширина на честотния обхват, фактор на разпространение, скорост на кодиране.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Само за SX126x) Показва състоянието на усиления сигнал на RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Показва текущия коефициент на въздействие върху въздуха.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Показва текущия допустим цикъл на работа като процент.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Показва прага на интерференцията на канала в децибели (dB).';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Показва интервала за рестартиране на AGC в секунди.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показва дали режимът \"двоен ACK\" е активиран (1) или деактивиран (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Показва дали е разрешено само четене за гостите.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показва времето на рекламата в минути.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показва интервала на рекламата за навод в часове.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Показва зададения парол за гост.';

  @override
  String get repeater_cliHelpGetLat => 'Показва зададената географска ширина.';

  @override
  String get repeater_cliHelpGetLon => 'Показва зададената дължина.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Показва основната стойност на забавянето на сигнала.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показва коефициента за забавяне при режим на наводняване.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показва коефициента за забавяне при директен режим.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показва максималния брой на повторни наводнения.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Показва информацията за контакт на собственика.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Показва режима на хеширане на пътя (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Показва чувствителността към откриване на цикли.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Само за серийни устройства) Изброява настройките за контрол на достъпа в повторителя.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показва дали мостът е активиран.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Показва забавянето на моста в милисекунди.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Показва дали мостът изпраща или получава пакети RX или TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Само за мост RS232) Показва скоростта на предаване на данните на моста.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Само за моста ESPNow) Показва канала на WiFi на моста.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Само за моста ESPNow) Показва споделения секрет на моста.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Само за NRF52) Показва версията на зареждащия софтуер.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Показва множителя на аналоговия-цифров преобразувател (мащабиране на напрежението от батерията).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Описва дали борда на директорите има поддръжка за управление на захранването.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Показва текущия източник на захранване: външен или батерия.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Показва най-скорошните причини за рестартиране и изключване.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Показва напрежението на батерията при стартиране, измерено в миливолта (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Чете персонализирана настройка на сензор чрез клавиш.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Създава персонализирана настройка за сензор.';

  @override
  String get repeater_cliHelpSensorList =>
      'Показва всички настройки на потребителските сензори, разделени на страници, започвайки от опционален индекс.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показва текущия обхват на региона по подразбиране.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Задава обхвата на региона по подразбиране. Използвайте \"<null>\", за да го изчистите.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Списва регионите, които позволяват преминаване на превозни средства при наводнение.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Списва региони, които забраняват движението по пътищата при наводнения.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Само за серия) Показва статистически данни на ниво пакет.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Само за конкретен сериал) Показва радиостатистика.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Само за серийния номер) Показва основните статистически данни за фърмуера.';

  @override
  String get telemetry_receivedData => 'Получени телеметрични данни';

  @override
  String get telemetry_requestTimeout => 'Заявката за телеметрия е прекъсната.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Грешка при зареждане на телеметрията: $error';
  }

  @override
  String get telemetry_noData => 'Няма налични данни за телеметрията.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батерия';

  @override
  String get telemetry_voltageLabel => 'Напрежение';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура на MCU';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Текущо';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '${volts}V';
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
  String get telemetry_digitalInputLabel => 'Цифров вход';

  @override
  String get telemetry_digitalOutputLabel => 'Цифров изход';

  @override
  String get telemetry_analogInputLabel => 'Аналогов вход';

  @override
  String get telemetry_analogOutputLabel => 'Аналогов изход';

  @override
  String get telemetry_genericLabel => 'Общ сензор';

  @override
  String get telemetry_luminosityLabel => 'Осветеност';

  @override
  String get telemetry_presenceLabel => 'Присъствие';

  @override
  String get telemetry_humidityLabel => 'Влажност';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометър';

  @override
  String get telemetry_pressureLabel => 'Налягане';

  @override
  String get telemetry_altitudeLabel => 'Надморска височина';

  @override
  String get telemetry_frequencyLabel => 'Честота';

  @override
  String get telemetry_percentageLabel => 'Процент';

  @override
  String get telemetry_concentrationLabel => 'Концентрация';

  @override
  String get telemetry_powerLabel => 'Мощност';

  @override
  String get telemetry_distanceLabel => 'Разстояние';

  @override
  String get telemetry_energyLabel => 'Енергия';

  @override
  String get telemetry_directionLabel => 'Посока';

  @override
  String get telemetry_timeLabel => 'Време';

  @override
  String get telemetry_gyrometerLabel => 'Жироскоп';

  @override
  String get telemetry_colourLabel => 'Цвят';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Превключвател';

  @override
  String get telemetry_polylineLabel => 'Полилиния';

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
  String get telemetry_autoFetchQuantity => 'Брой заявки';

  @override
  String get telemetry_error => 'Неуспешно получаване на данни';

  @override
  String get neighbors_receivedData => 'Получени данни за съседи';

  @override
  String get neighbors_requestTimedOut => 'Съседите поискат изтичане на време.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Грешка при зареждане на съседи: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Повторители Съседи';

  @override
  String get neighbors_noData => 'Няма налични данни за съседи.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Неизвестна $pubkey';
  }

  @override
  String get neighbors_heardUnknown => 'Heard: before clock was set';

  @override
  String neighbors_heardAgo(String time) {
    return 'Слушано преди $time.';
  }

  @override
  String get channelPath_title => 'Пътеки пъзел';

  @override
  String get channelPath_viewMap => 'Преглед на картата';

  @override
  String get channelPath_otherObservedPaths => 'Други Наблюдавани Пътища';

  @override
  String get channelPath_repeaterHops => 'Повтарящи се скокове';

  @override
  String get channelPath_noHopDetails =>
      'Детайлите за пакета не са предоставени.';

  @override
  String get channelPath_sourceLabel => 'Източник';

  @override
  String get channelPath_sourceMqtt => 'MQTT';

  @override
  String get channelPath_viaMqttNoRfPath =>
      'Това съобщение пристигна чрез MQTT. Вашето радио не го е чуло, затова няма радиомаршрут от вашето радио.';

  @override
  String get channelPath_messageDetails => 'Подробности на съобщението';

  @override
  String get channelPath_senderLabel => 'Изпращач';

  @override
  String get channelPath_timeLabel => 'Време';

  @override
  String get channelPath_repeatsLabel => 'Повтаря';

  @override
  String channelPath_pathLabel(int index) {
    return 'Път $index';
  }

  @override
  String get channelPath_observedLabel => 'Наблюдавано';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Наблюдаван път $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Няма данни за местоположение.';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Неизвестно';

  @override
  String get channelPath_floodPath => 'Поливане';

  @override
  String get channelPath_directPath => 'Директно';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 от $total скокове';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed от $total скокове';
  }

  @override
  String get channelPath_mapTitle => 'Карта на пътя';

  @override
  String get channelPath_noRepeaterLocations =>
      'Няма налични местоположения на повторителите за този път.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Път $index (Основен)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Пътеки';

  @override
  String get channelPath_observedPathHeader => 'Наблюдаван път';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Няма налични детайли за този пакет.';

  @override
  String get channelPath_unknownRepeater => 'Неизвестен повторител';

  @override
  String get community_title => 'Общност';

  @override
  String get community_create => 'Създай общност';

  @override
  String get community_createDesc =>
      'Създайте нова общност и я споделете чрез QR код.';

  @override
  String get community_join => 'Присъедини се';

  @override
  String get community_joinTitle => 'Присъедини се към общността';

  @override
  String community_joinConfirmation(String name) {
    return 'Искате ли да се присъедините към общността \"$name\"?';
  }

  @override
  String get community_scanQr => 'Сканирайте QR кода на общността';

  @override
  String get community_scanInstructions =>
      'Насочете камерата към QR код на общността';

  @override
  String get community_showQr => 'Покажи QR код';

  @override
  String get community_publicChannel => 'Обществено общност';

  @override
  String get community_hashtagChannel => 'Хаштаг на общността';

  @override
  String get community_name => 'Име на общността';

  @override
  String get community_enterName => 'Въведете име на общността';

  @override
  String community_created(String name) {
    return 'Общността \"$name\" е създадена';
  }

  @override
  String community_joined(String name) {
    return 'Присъединено общност \"$name\"';
  }

  @override
  String get community_qrTitle => 'Споделяне в общността';

  @override
  String community_qrInstructions(String name) {
    return 'Сканирайте този QR код, за да се присъедините към $name.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хаштаг каналите на общността са достъпни само за членове на общността';

  @override
  String get community_invalidQrCode => 'Невалиден QR код на общността';

  @override
  String get community_alreadyMember => 'Вече съм член';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Вие вече сте член на \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Добави публичен общностен канал';

  @override
  String get community_addPublicChannelHint =>
      'Автоматично добавете публичния канал за тази общност.';

  @override
  String get community_noCommunities => 'Няма присъединени общности още.';

  @override
  String get community_scanOrCreate =>
      'Сканирайте QR код или създайте общност, за да започнете.';

  @override
  String get community_manageCommunities => 'Управление на общности';

  @override
  String get community_delete => 'Напусни общността';

  @override
  String community_deleteConfirm(String name) {
    return 'Напускате \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Това ще изтрие също $count канал(а) и техните съобщения.';
  }

  @override
  String community_deleted(String name) {
    return 'Остави общността \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Регенерейрай секрет';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Регенерация на секретния ключ за \"$name\"? Всички членове ще трябва да сканират новия QR код, за да продължат комуникацията.';
  }

  @override
  String get community_regenerate => 'Регенерация';

  @override
  String community_secretRegenerated(String name) {
    return 'Секретно презареждане за \"$name\"';
  }

  @override
  String get community_updateSecret => 'Актуализирай тайна';

  @override
  String community_secretUpdated(String name) {
    return 'Секретно обновено за \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Сканьорвайте новия QR код, за да актуализирате секрета за \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Добави общностен хаштаг';

  @override
  String get community_addHashtagChannelDesc =>
      'Добавете хаштаг канал за тази общност';

  @override
  String get community_selectCommunity => 'Изберете общност';

  @override
  String get community_regularHashtag => 'Обикновен хаштаг';

  @override
  String get community_regularHashtagDesc =>
      'Общ хаштаг (всеки може да се присъедини)';

  @override
  String get community_communityHashtag => 'Общностен хаштаг';

  @override
  String get community_communityHashtagDesc => 'Само за членове на общността';

  @override
  String community_forCommunity(String name) {
    return 'За $name';
  }

  @override
  String get listFilter_tooltip => 'Филтрирайте и сортирайте';

  @override
  String get listFilter_sortBy => 'Сортирай по';

  @override
  String get listFilter_latestMessages => 'Последни съобщения';

  @override
  String get listFilter_heardRecently => 'Слушано е наскоро';

  @override
  String get listFilter_az => 'А-Я';

  @override
  String get listFilter_fewestHops => 'Най-малко хопове';

  @override
  String get contacts_sectionLive => 'На живо (под 15 мин)';

  @override
  String get contacts_sectionToday => 'Днес';

  @override
  String get contacts_sectionThisWeek => 'Тази седмица';

  @override
  String get contacts_sectionOlder => 'По-стари';

  @override
  String get listFilter_filters => 'Филтри';

  @override
  String get listFilter_all => 'Всички';

  @override
  String get listFilter_favorites => 'Любими';

  @override
  String get listFilter_addToFavorites => 'Добави към любими';

  @override
  String get listFilter_removeFromFavorites => 'Премахване от списъка с любими';

  @override
  String get listFilter_users => 'Потребители';

  @override
  String get listFilter_repeaters => 'Повторители';

  @override
  String get listFilter_roomServers => 'Сървъри на стая';

  @override
  String get listFilter_unreadOnly => 'Само непрочетените';

  @override
  String get listFilter_newGroup => 'Нова група';

  @override
  String get traceCard_title => 'Карта на трасето';

  @override
  String get traceCard_open => 'Сподели картата на трасето';

  @override
  String traceCard_from(String name) {
    return 'От $name';
  }

  @override
  String traceCard_to(String name) {
    return 'До $name';
  }

  @override
  String traceCard_sentAt(String time) {
    return 'Изпратено $time';
  }

  @override
  String traceCard_roundTrip(String seconds) {
    return 'Отиване и връщане $seconds s';
  }

  @override
  String traceCard_hops(int count) {
    return 'Скокове: $count';
  }

  @override
  String get traceCard_backToYou => 'Обратно при теб';

  @override
  String traceCard_distance(String distance) {
    return 'Маршрут $distance';
  }

  @override
  String traceCard_weakest(String snr) {
    return 'Най-слаба връзка $snr';
  }

  @override
  String get traceCard_noMap =>
      'Няма известни позиции за този маршрут, затова няма карта.';

  @override
  String get traceCard_guessed => 'приблизителна позиция';

  @override
  String get traceCard_mapLabel => 'Карта на пътя дотам и обратно';

  @override
  String get traceCard_shareImage => 'Сподели изображение';

  @override
  String get traceCard_shareText => 'Сподели текст';

  @override
  String get traceCard_shareFailed =>
      'Картата на трасето не можа да бъде споделена.';

  @override
  String get traceCard_snrUnknown => 'няма SNR';

  @override
  String get pathTrace_you => 'Вие';

  @override
  String get pathTrace_failed => 'Пътят за проследяване не успя.';

  @override
  String get pathTrace_notAvailable => 'Пътека за проследяване не е достъпна.';

  @override
  String get pathTrace_refreshTooltip => 'Обнови проследяването на пътя.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Един или повече от хмелите липсва местоположение!';

  @override
  String get pathTrace_clearTooltip => 'Изчисти пътя';

  @override
  String get losSelectStartEnd => 'Изберете начални и крайни възли за LOS.';

  @override
  String losRunFailed(String error) {
    return 'Проверката на пряката видимост е неуспешна: $error';
  }

  @override
  String get losClearAllPoints => 'Изчистете всички точки';

  @override
  String get losRunToViewElevationProfile =>
      'Стартирайте LOS, за да видите профила на надморската височина';

  @override
  String get losMenuTitle => 'LOS меню';

  @override
  String get losMenuSubtitle =>
      'Докоснете възли или натиснете продължително карта за персонализирани точки';

  @override
  String get losShowDisplayNodes => 'Показване на възли на дисплея';

  @override
  String get losCustomPoints => 'Персонализирани точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Персонализирано $index';
  }

  @override
  String get losPointA => 'Точка А';

  @override
  String get losPointB => 'Точка Б';

  @override
  String losAntennaA(String value, String unit) {
    return 'Антена A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Антена B: $value $unit';
  }

  @override
  String get losRun => 'Стартирайте LOS';

  @override
  String get losNoElevationData => 'Няма данни за надморска височина';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, чист LOS, минимално разстояние $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, блокиран от $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: проверка...';

  @override
  String get losStatusNoData => 'LOS: няма данни';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total ясно, $blocked блокирано, $unknown неизвестно';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Няма налични данни за надморска височина за една или повече проби.';

  @override
  String get losErrorInvalidInput =>
      'Невалидни данни за точки/надморска височина за изчисляване на LOS.';

  @override
  String get losRenameCustomPoint => 'Преименувайте персонализирана точка';

  @override
  String get losPointName => 'Име на точката';

  @override
  String get losShowPanelTooltip => 'Показване на LOS панел';

  @override
  String get losHidePanelTooltip => 'Скриване на LOS панела';

  @override
  String get losElevationAttribution =>
      'Данни за надморска височина: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радиохоризонт';

  @override
  String get losLegendLosBeam => 'Линия на видимост';

  @override
  String get losLegendTerrain => 'Терен';

  @override
  String get losLegendFresnel => 'Зона на Френел';

  @override
  String losFresnelClear(int percent) {
    return 'Зоната на Френел е $percent% свободна в най-тясната точка. 60% или повече е добре.';
  }

  @override
  String losFresnelPartial(int percent) {
    return 'Зоната на Френел е само $percent% свободна в най-тясната точка. Целете 60% или повече: повдигнете антена или преместете точка.';
  }

  @override
  String get losFresnelBlocked =>
      'Теренът навлиза в зоната на Френел и в лъча. Повдигнете антена или преместете точка.';

  @override
  String get compass_openHint => 'Насочи ме към него';

  @override
  String get compass_onTarget => 'Право напред';

  @override
  String compass_turnRight(int degrees) {
    return 'Завийте надясно $degrees°';
  }

  @override
  String compass_turnLeft(int degrees) {
    return 'Завийте наляво $degrees°';
  }

  @override
  String compass_bearing(int degrees, String point) {
    return 'Азимут $degrees° $point';
  }

  @override
  String get compass_noSensor =>
      'Това устройство няма компас, затова стрелката е начертана със север нагоре.';

  @override
  String get compass_calibrate =>
      'Компасът не е точен. Движете телефона няколко пъти във формата на осмица, за да го калибрирате.';

  @override
  String get compass_magneticNote =>
      'Посоката е по магнитния север, докато позицията ви стане известна.';

  @override
  String get compass_noPosition =>
      'Вашата позиция още не е известна. Разрешете местоположението на телефона или задайте позицията на радиото.';

  @override
  String get compass_noNodePosition =>
      'Този възел не е споделил позиция, затова няма към какво да се сочи.';

  @override
  String get compass_usePhoneLocation =>
      'Използвай местоположението на телефона';

  @override
  String get compass_sourcePhone => 'Позицията ви идва от GPS на телефона.';

  @override
  String get compass_sourceRadio => 'Позицията ви идва от радиото.';

  @override
  String get nodeLook_menu => 'Снимка или цвят';

  @override
  String nodeLook_title(String name) {
    return 'Вид на $name';
  }

  @override
  String get nodeLook_hint =>
      'Само на този телефон. Никога не се изпраща по мрежата.';

  @override
  String get nodeLook_choosePhoto => 'Изберете снимка';

  @override
  String get nodeLook_removePhoto => 'Премахни снимката';

  @override
  String get nodeLook_clear => 'Използвай стандартния вид';

  @override
  String nodeLook_colorN(int index) {
    return 'Цвят $index';
  }

  @override
  String get nodeLook_photoFailed =>
      'Тази снимка не може да се използва. Опитайте друга.';

  @override
  String get bg_title => 'Фон';

  @override
  String get bg_kindTheme => 'Сияние на темата';

  @override
  String get bg_kindSolid => 'Цвят';

  @override
  String get bg_kindLinear => 'Преливане';

  @override
  String get bg_kindMesh => 'Мрежово смесване';

  @override
  String get bg_kindPhoto => 'Снимка';

  @override
  String get bg_color1 => 'Първи цвят';

  @override
  String get bg_color2 => 'Втори цвят';

  @override
  String bg_colorN(int index) {
    return 'Цвят $index';
  }

  @override
  String get bg_dim => 'Затъмняване';

  @override
  String get bg_blur => 'Размазване';

  @override
  String get bg_choosePhoto => 'Изберете снимка';

  @override
  String get bg_reset => 'Обратно към фона на темата';

  @override
  String get bg_hint =>
      'Картите стоят върху матово стъкло над него. Увеличете затъмняването, ако текстът се чете трудно.';

  @override
  String get bg_previewTitle => 'Преглед';

  @override
  String get bg_previewBody => 'Текстът върху стъклена карта изглежда така.';

  @override
  String get bg_photoNotBackedUp =>
      'Снимката остава на този телефон и не влиза в резервните копия.';

  @override
  String get bg_photoFailed =>
      'Тази снимка не може да се използва. Опитайте друга.';

  @override
  String get losBlockedSpotsTitle => 'Ограничени места';

  @override
  String get losBlockedSpotsHint =>
      'Кликнете върху блокираната точка, за да я отбележите на картата.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle => 'Избрано препятствие';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Блокирано от $obstruction $heightUnit, $distanceFromA от A и $distanceFromB от B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Честота';

  @override
  String get losFrequencyInfoTooltip => 'Преглед на детайли за изчислението';

  @override
  String get losFrequencyDialogTitle => 'Изчисляване на радиохоризонта';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Започвайки от k=$baselineK при $baselineFreq MHz, изчислението коригира k-фактора за текущата $frequencyMHz MHz лента, която определя границата на извития радиохоризонт.';
  }

  @override
  String get contacts_pathTrace => 'Пътен проследяване';

  @override
  String get contacts_ping => 'Пинг';

  @override
  String get contacts_repeaterPathTrace => 'Трасировка до повторител';

  @override
  String get contacts_repeaterPing => 'Пингване на повторителя';

  @override
  String get contacts_roomPathTrace => 'Трасиране на път до съ';

  @override
  String get contacts_roomPing => 'Ping на сървъра на стаята';

  @override
  String get contacts_chatTraceRoute => 'Трасиране на път';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Проследи маршрут към $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Клипборда е празна.';

  @override
  String get contacts_pasteNotContact =>
      'Това не е контакт на MeshCore. Копирайте връзка или обява meshcore:// и опитайте отново.';

  @override
  String get contacts_invalidAdvertFormat => 'Невалидни данни за контакт';

  @override
  String get contacts_contactImported => 'Контактът е импортиран.';

  @override
  String get contacts_contactImportFailed =>
      'Контактът не е успешно импортиран.';

  @override
  String get contacts_zeroHopAdvert => 'Реклама без скок';

  @override
  String get contacts_floodAdvert => 'Реклама за наводняване';

  @override
  String get contacts_copyAdvertToClipboard => 'Копирай обявата в клипборда';

  @override
  String get contacts_addContactFromClipboard => 'Добави контакт от клипборда';

  @override
  String get contacts_ShareContact => 'Копирай контакт в клипборда';

  @override
  String get contacts_ShareContactZeroHop => 'Сподели контакт чрез обява';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Изпратен контакт по обява.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Неуспешно изпращане на контакт.';

  @override
  String get contacts_contactAdvertCopied =>
      'Рекламата е копирана в клипборда.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Копирането на обявата в клипборда не успя.';

  @override
  String get notification_activityTitle => 'Активност на MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения',
      one: 'съобщение',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения в канали',
      one: 'съобщение в канал',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'нови възли',
      one: 'нов възел',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Открит нов $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Получено ново съобщение';

  @override
  String get settings_gpxExportRepeaters =>
      'Експортиране на повтарящи се устройства / сървър на стаята до GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Изпраща повторители / roomserver с местоположение в GPX файл.';

  @override
  String get settings_gpxExportContacts => 'Експортирай спътници към GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Експортира спътници с местоположение в GPX файл.';

  @override
  String get settings_gpxExportAll => 'Експортирай всички контакти в GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Експортира всички контакти с местоположение в файл GPX.';

  @override
  String get settings_gpxExportSuccess => 'Успешно изlexport на файл GPX.';

  @override
  String get settings_gpxExportNoContacts => 'Няма контакти за изlexport.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Не е поддържан на вашето устройство/ОС';

  @override
  String get settings_gpxExportError => 'Възникна грешка при изнасяне.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Местоположения на повторител и сървър на стаята';

  @override
  String get settings_gpxExportChat => 'Местоположения на спътници';

  @override
  String get settings_gpxExportAllContacts =>
      'Местоположения на всички контакти';

  @override
  String get settings_gpxExportShareText =>
      'Картинни данни изнесени от NOTORYX Core';

  @override
  String get settings_gpxExportShareSubject =>
      'NOTORYX Core износ на данни за карта в формат GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Близки повторители';

  @override
  String get snrIndicator_lastSeen => 'Последно видян';

  @override
  String get contactsSettings_title => 'Настройки на контактите';

  @override
  String get contactsSettings_autoAddTitle => 'Автоматично откриване';

  @override
  String get contactsSettings_otherTitle =>
      'Други настройки свързани с контакти';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Автоматично добавяне на потребители';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите потребители.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Автоматично добавяне на повтарящи се елементи';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите повтарящи се устройства.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Автоматично добавяне на сървъри на стаите';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите сървъри на стаите.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Автоматично добавяне на датчици';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Позволи на спътника да добавя автоматично откритите датчици.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Премахни най-старото';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Когато списъкът с контакти е пълен, най-старият неключов контакт ще бъде заменен.';

  @override
  String get discoveredContacts_Title => 'Открити контакти';

  @override
  String get discoveredContacts_noMatching => 'Няма съвпадащи контакти';

  @override
  String get discoveredContacts_searchHint => 'Търсене на открити контакти';

  @override
  String get discoveredContacts_contactAdded => 'Контакт добавен';

  @override
  String get discoveredContacts_addContact => 'Добави контакт';

  @override
  String get discoveredContacts_copyContact => 'Копирай контакт в клипборда';

  @override
  String get discoveredContacts_deleteContact => 'Изтрий контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Изтриване на Всички Открити Контакти';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Сигурни ли сте, че искате да изтриете всички открити контакти?';

  @override
  String get chat_sendCooldown =>
      'Моля, изчакайте малко, преди да изпратите отново.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Преминете към най-старата непочетена статия';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Когато отворите чат с непрочетени съобщения, плъзнете надолу, за да видите първото непрочетено съобщение, вместо най-новото.';

  @override
  String get appSettings_languageHu => 'Унгарски';

  @override
  String get appSettings_languageJa => 'Японски';

  @override
  String get appSettings_languageKo => 'Корейски';

  @override
  String get radioStats_tooltip => 'Статистика за радио и мрежа';

  @override
  String get radioStats_screenTitle =>
      'Статистически данни за радиопредаванията';

  @override
  String get radioStats_notConnected =>
      'Свържете се с устройство, за да видите статистически данни за радиопредаване.';

  @override
  String get radioStats_firmwareTooOld =>
      'Статистиката на радиостанцията изисква съвместимо софтуерно решение версия 8 или по-нова.';

  @override
  String get radioStats_waiting => 'Изчакване на данни…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Ниво на шума: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Последен RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Последна стойност на SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Време на въздух (общо): $seconds секунди';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Общо време на използване на RX (в секунди): $seconds с';
  }

  @override
  String get radioStats_chartCaption =>
      'Ниво на шума (dBm) за последните измервания.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ниво на шума: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Извличане на данни за радиото…';

  @override
  String get radioStats_settingsTile => 'Статистически данни за радиостанции';

  @override
  String get radioStats_settingsSubtitle =>
      'Ниво на шума, RSSI, SNR и време на пренос';

  @override
  String get translation_title => 'Превод';

  @override
  String get imageMessages_enableTitle => 'Абilitiraм изображените сообщения';

  @override
  String get imageMessages_enableSubtitle =>
      'Изправате изображения чрез сетката. Треба е одноразовна загрузка модел на изображение.';

  @override
  String get imageMessages_modelSectionTitle => 'Изображени модель';

  @override
  String get imageMessages_downloadModel => 'Скачане';

  @override
  String get imageMessages_cancelDownload => 'Отмена';

  @override
  String get imageMessages_removeModel => 'Удалете модель';

  @override
  String get imageMessages_modelReady => 'Готов';

  @override
  String get imageMessages_modelNotPublished =>
      'Еще не опубликовано — тази версия не може да скане.';

  @override
  String get imageMessages_downloadFailed =>
      'Модел за изображение не може да бъде скачан.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Автоматически обрабатвате изображения';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Катализиране на всята изображение сразу по пришествие. Използване на около 2 ГБ на втора пъти; откажете от реконструкцията чаке при натискане.';

  @override
  String get translation_enableTitle => 'Активирайте превода';

  @override
  String get translation_enableSubtitle =>
      'Превеждайте входящите съобщения и позволявайте предварително превеждане преди изпращане.';

  @override
  String get translation_composerTitle => 'Преведете преди да изпратите';

  @override
  String get translation_composerSubtitle =>
      'Контролира началния статус на иконата за превод, създадена от композитора.';

  @override
  String get translation_autoIncomingTitle => 'Автоматичен превод на съобщения';

  @override
  String get translation_autoIncomingSubtitle =>
      'Превежда автоматично съобщенията за известия, както и за чатове или канали.';

  @override
  String get translation_translateMessage => 'Преведи съобщението';

  @override
  String get translation_targetLanguage => 'Целеви език';

  @override
  String get translation_useAppLanguage => 'Използвайте езика на приложението';

  @override
  String get translation_downloadedModelLabel => 'Изтегнат модел';

  @override
  String get translation_presetModelLabel =>
      'Предварително конфигуриран модел от Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL на ръководството';

  @override
  String get translation_downloadModel => 'Изтеглете модела';

  @override
  String get translation_downloading => 'Изтегляне...';

  @override
  String get translation_working => 'Работа...';

  @override
  String get translation_stop => 'Спрете';

  @override
  String get translation_mergingChunks =>
      'Съединяване на изтеглените части в един файл...';

  @override
  String get translation_downloadedModels => 'Изтеглени модели';

  @override
  String get translation_deleteModel => 'Изтриване на модела';

  @override
  String get translation_modelDownloaded => 'Моделът за превод е изтеглен.';

  @override
  String get translation_downloadStopped => 'Изтеглянето беше прекъснато.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не успях да изтегля: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Въведете първо URL адрес на модела.';

  @override
  String get scanner_linuxPairingShowPin => 'Покажи PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Скриване на PIN кода';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN за съвпадение чрез Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Въведете PIN кода за $deviceName (оставете празно, ако няма такъв).';
  }

  @override
  String get translation_messageTranslation => 'Превод на съобщението';

  @override
  String get translation_translateBeforeSending =>
      'Преведете преди да изпратите';

  @override
  String get translation_composerEnabledHint =>
      'Съобщенията ще бъдат преведени, преди да бъдат изпратени.';

  @override
  String get translation_composerDisabledHint =>
      'Изпращайте съобщения на оригиналния въведен език.';

  @override
  String translation_translateTo(String language) {
    return 'Превеждане на $language';
  }

  @override
  String get translation_translationOptions => 'Опции за превод';

  @override
  String get translation_systemLanguage => 'Език на системата';

  @override
  String get background_serviceTitle => 'MeshCore работи';

  @override
  String get background_serviceText => 'Поддържа BLE връзката активна';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Изтрит $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Неуспешно изтриване: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Неуспешно обновяване на канала: $error';
  }

  @override
  String get contact_typeChat => 'Чат';

  @override
  String get contact_typeRepeater => 'Повторител';

  @override
  String get contact_typeRoom => 'Стая';

  @override
  String get contact_typeSensor => 'Сензор';

  @override
  String get contact_typeUnknown => 'Неизвестен';

  @override
  String get map_zoomIn => 'Увеличи';

  @override
  String get map_zoomOut => 'Намали мащаба';

  @override
  String get map_centerMap => 'Центрирай картата';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth изисква браузър, базиран на Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'Идентификационен номер: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS потвърдено';

  @override
  String get pathTrace_legendInferred => 'Извлечена позиция';

  @override
  String get pathMap_viewSingle => 'Самостоятелен';

  @override
  String get pathMap_viewCombined => 'Комбиниран';

  @override
  String get pathMap_play => 'Пусни';

  @override
  String get pathMap_pause => 'Пауза';

  @override
  String get pathMap_replay => 'Повторение';

  @override
  String get pathMap_stepBack => 'Предишна стъпка';

  @override
  String get pathMap_stepForward => 'Следваща стъпка';

  @override
  String get pathMap_animationOn => 'Показвай анимацията на пакета';

  @override
  String get pathMap_animationOff => 'Скрий анимацията на пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Стъпка $current от $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Наблюдавани пътища: $count';
  }

  @override
  String get pathMap_primary => 'Основен';

  @override
  String pathMap_alternate(int index) {
    return 'Алтернативен $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скока',
      one: '1 скок',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Споделена секция';

  @override
  String get pathMap_legendEstimated => 'Очаквана стойност на сегмента';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Използвани от $count пътища';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count скока нямат определено местоположение — показаният път е непълен',
      one: '1 скок няма определено местоположение — показаният път е непълен',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Покажи всички пътища';

  @override
  String get pathMap_hidePath => 'Скрий пътя';

  @override
  String get pathMap_showPath => 'Покажи пътя';

  @override
  String get pathMap_collapsePanel => 'Сгъни панела';

  @override
  String get pathMap_expandPanel => 'Разгъни панела';

  @override
  String get pathMap_noLocation => 'Без посочено местоположение';

  @override
  String get pathMap_followPacket => 'Проследи пакета';

  @override
  String get pathMap_unfollowPacket => 'Спри проследяването на пакета';

  @override
  String get imageSend_title => 'Изпрати изображение';

  @override
  String get imageSend_cropNote =>
      'Масштабиран до 512 × 512 · соотношение сторон не съхранясе';

  @override
  String get imageSend_originalSize => 'Късно на използване на език:';

  @override
  String get imageSend_onAirSize => 'В ефир';

  @override
  String get imageSend_quality => 'Качество';

  @override
  String get imageSend_qualityStandard => 'Стандарт';

  @override
  String get imageSend_qualityHigh => 'Высок';

  @override
  String get imageSend_packetsLabel => 'Пакети';

  @override
  String get imageSend_airtimeLabel => 'Времето на изкъсване';

  @override
  String get imageSend_sizeLabel => 'Баланса';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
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
  String get imageSend_radioUnknownTitle => 'Настройки на радио неизвестни';

  @override
  String get imageSend_radioUnknownBody =>
      'Усредете се с устройство, за да се отработа часът на изстъпане.';

  @override
  String get imageSend_longSendTitle => 'Долга пресилка';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Тази буде поддержива открит отряд на около $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Руйжинг на превъште: всички ретранслятори в диапазонта превратят всички пакети, тъйа каналят оставря дълше, от този час.';

  @override
  String get imageSend_parityTitle => 'Возобновителен пакет';

  @override
  String get imageSend_paritySubtitle =>
      'Едно дополително пакет. Групни извещания не принимаются, след това разбирателят едно пакетто, какщо е пропущен един пакет.';

  @override
  String get imageSend_send => 'Отправляй';

  @override
  String get imageSend_cancel => 'Отмена';

  @override
  String get imageSend_encodeFailed =>
      'Тази изображение не може да бъде кодирано.';

  @override
  String get imageSend_codecDownloading =>
      'Модел на изображение еще разгрузира.';

  @override
  String get imageSend_codecUnavailable =>
      'Изглед отправа не е доступен на този устройство.';

  @override
  String get imageSend_codecDisabled =>
      'Изображенията на извещенията е отключена в настройките.';

  @override
  String get imageSend_deviceUnsupported =>
      'Та радиота не може да пресылава изображени пакети. Подключите устройство, който работи с компанионски прошивка 13 или новия.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Изображенията се превозводя се как групова информация, следато да се отправят единствено на канал — не в лична вестка.';

  @override
  String get imageSend_tooLarge =>
      'Таата изображение е кодирано в по-числа пакети, отгоре както формат на сетта разрешава.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return 'Изображението е изпратено като $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Изображение не може да бъде отправено: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Отправка наизображение — пакет $sent от $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Узъдето $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received от $total пакета';
  }

  @override
  String get receivedImage_queued => 'Ожидането за декодиране';

  @override
  String get receivedImage_tapToDecode => 'Натискнете за декодиране';

  @override
  String get receivedImage_decoding => 'Повторно… за приблизително 1 секунда';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Изображение неполно — $received от $total пакети отправили';
  }

  @override
  String get receivedImage_corrupt => 'Изображение не може да бъде воссоздано';

  @override
  String get receivedImage_decoderMissing =>
      'Получена изображение — разгадка на изображение е вреjan';

  @override
  String get receivedImage_evicted => 'Изображение не е хранитено';

  @override
  String get receivedImage_retry => 'Повтори';

  @override
  String get receivedImage_decodeAgain => 'Правилейте заново';

  @override
  String get receivedImage_openSettings => 'Настройте';

  @override
  String get receivedImage_tapToProcess => 'Натискнете за обработка';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return '$bytes байта · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds секунди';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes мин $seconds сек';
  }

  @override
  String get bastion_tagline => 'Комуникация без инфраструктура.';

  @override
  String get bastion_nodes => 'Възли';

  @override
  String get bastion_repeaters => 'Ретранслатори';

  @override
  String get bastion_active1h => 'Активни 1 ч';

  @override
  String get bastion_mapCoverage => 'Карта + покритие';

  @override
  String get bastion_routeIntelligence => 'Анализ на маршрути';

  @override
  String get bastion_repeaterTools => 'Инструменти за ретранслатор';

  @override
  String get bastion_fieldStats => 'Теренна статистика';

  @override
  String get bastion_fieldOps => 'Поход + теренни операции';

  @override
  String get bastion_coverageCapture => 'Запис на покритие';

  @override
  String get bastion_mapAttribution =>
      'Картни данни © сътрудници на OpenStreetMap; плочки от избрания доставчик';

  @override
  String bastion_observationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наблюдения',
      one: '1 наблюдение',
    );
    return '$_temp0';
  }

  @override
  String bastion_uniqueNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уникални възела',
      one: '1 уникален възел',
    );
    return '$_temp0';
  }

  @override
  String bastion_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скока',
      one: '1 скок',
    );
    return '$_temp0';
  }

  @override
  String bastion_minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минути',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String get sos_holdHint =>
      'Задръжте 2 секунди. Изпраща местоположението ви до контактите от похода на всеки 5 минути, докато някой отговори.';

  @override
  String sos_holdHintChannel(String channel) {
    return 'Задръжте 2 секунди. Изпраща местоположението ви до контактите от похода и до $channel на всеки 5 минути, докато някой отговори.';
  }

  @override
  String sos_notSent(String error) {
    return 'SOS не е изпратен: $error';
  }

  @override
  String sos_acknowledged(String name) {
    return 'Потвърдено от $name. Повторенията са спрени.';
  }

  @override
  String get sos_waitingForRadio => 'Изчакване радиостанцията да изпрати…';

  @override
  String get sos_active => 'SOS АКТИВЕН';

  @override
  String get sos_stop => 'СПРИ';

  @override
  String get sos_imSafe => 'В БЕЗОПАСНОСТ СЪМ';

  @override
  String get sos_holdSemantics => 'SOS. Задръжте, за да изпратите.';

  @override
  String get sos_readerSemantics =>
      'SOS. Докоснете двукратно, след това потвърдете изпращането.';

  @override
  String get sos_confirmPrompt => 'Да се изпрати ли SOS сега?';

  @override
  String get sos_confirmSend => 'ИЗПРАТИ SOS';

  @override
  String get sos_keepHolding => 'ПРОДЪЛЖЕТЕ ДА ДЪРЖИТЕ…';

  @override
  String get sos_holdForSos => 'ЗАДРЪЖТЕ ЗА SOS';

  @override
  String get sos_blockStorage =>
      'Първо отстранете грешката при съхранение на теренния дневник.';

  @override
  String get sos_blockNotConnected =>
      'Свържете радиостанцията си MeshCore, за да изпратите SOS.';

  @override
  String get sos_blockNoTarget =>
      'Изберете контакти от похода или SOS канал в „Планиране на поход“.';

  @override
  String get checkIn_labelOk => 'Добре съм';

  @override
  String get checkIn_labelAtCamp => 'В лагера';

  @override
  String get checkIn_labelDelayed => 'Забавям се';

  @override
  String get checkIn_labelHeadingBack => 'Връщам се';

  @override
  String get checkIn_blockLoading => 'Зареждане на похода…';

  @override
  String get checkIn_blockStorage =>
      'Отстранете грешката при съхранение на теренния дневник, преди да изпратите.';

  @override
  String get checkIn_blockBusy => 'Изпраща се отметка. Моля, изчакайте.';

  @override
  String get checkIn_blockNoContacts =>
      'Изберете контакти от похода в „Планиране на поход“.';

  @override
  String get checkIn_blockRosterIncomplete =>
      'Някои контакти от похода не са налични. Прегледайте списъка.';

  @override
  String get checkIn_blockNotConnected =>
      'Свържете радиостанцията си MeshCore, за да се отметнете.';

  @override
  String get checkIn_blockNotActive =>
      'Започнете похода, за да включите отметките.';

  @override
  String get checkIn_notSent => 'Не е изпратено';

  @override
  String checkIn_deliveredToOne(String name) {
    return 'Доставено до $name';
  }

  @override
  String checkIn_deliveredToAll(int count) {
    return 'Доставено до всички $count контакта';
  }

  @override
  String checkIn_deliveredSome(String delivered, String total) {
    return 'Доставено до $delivered от $total';
  }

  @override
  String checkIn_notDeliveredTo(String names) {
    return 'Не е доставено: $names';
  }

  @override
  String get checkIn_waitingForRest => 'Изчакване на останалите';

  @override
  String get checkIn_aContact => 'контакт';

  @override
  String get checkIn_statusPending => 'Чакащо';

  @override
  String get checkIn_statusSent => 'Изпратено';

  @override
  String get checkIn_statusDelivered => 'Доставено';

  @override
  String get checkIn_statusFailed => 'Неуспешно';

  @override
  String get checkIn_explainPending =>
      'В локална опашка. Това не потвърждава радиопредаване или получаване.';

  @override
  String get checkIn_explainSent =>
      'Радиостанцията прие изпращането. Не е записано потвърждение за доставка.';

  @override
  String get checkIn_explainDelivered =>
      'Приложението записа потвърждение за доставка. Това не доказва, че човекът го е прочел.';

  @override
  String get checkIn_explainFailed =>
      'Няма потвърдена доставка. Проверете радиовръзката, достъпността на получателя и историята на повторните опити.';

  @override
  String get checkIn_explainUnknown =>
      'Състоянието на доставката не е налично. Не приемайте, че съобщението е пристигнало.';

  @override
  String get tripBrief_heading => 'NOTORYX • Обобщение на поход MeshCore';

  @override
  String tripBrief_trip(String name) {
    return 'Поход: $name';
  }

  @override
  String tripBrief_status(String status) {
    return 'Състояние: $status';
  }

  @override
  String get tripBrief_active => 'Активен';

  @override
  String get tripBrief_stopped => 'Спрян';

  @override
  String tripBrief_contacts(String names) {
    return 'Контакти: $names';
  }

  @override
  String get tripBrief_noneSelected => 'Няма избрани';

  @override
  String get tripBrief_unavailableContact =>
      'Недостъпен контакт (прегледайте списъка)';

  @override
  String tripBrief_overdueAfter(int minutes) {
    return 'Активността е просрочена след: $minutes минути (този телефон предупреждава, когато контакт замълчи)';
  }

  @override
  String tripBrief_reminder(String value) {
    return 'Напомняне за отметка: $value';
  }

  @override
  String tripBrief_reminderEvery(int minutes) {
    return 'на всеки $minutes минути без отметка';
  }

  @override
  String tripBrief_choices(String choices) {
    return 'Възможности за отметка: $choices';
  }

  @override
  String tripBrief_position(String value) {
    return 'Позиция на радиостанцията в отметките: $value';
  }

  @override
  String get tripBrief_includedMayBeStale => 'Включена; може да е остаряла';

  @override
  String tripBrief_battery(String value) {
    return 'Батерия на радиостанцията в отметките: $value';
  }

  @override
  String get tripBrief_included => 'Включена';

  @override
  String get tripBrief_off => 'Изкл.';

  @override
  String get tripBrief_review =>
      'Прегледайте получателите и съобщението, преди да изпратите отметка.';

  @override
  String get tripBrief_noProof =>
      'В опашка или изпратено не доказва доставка. Потвърждението не доказва, че е прочетено.';

  @override
  String get tripBrief_overdueMeaning =>
      'Просрочено означава липса на скорошна активност на контакта; това не е потвърдена спешна ситуация.';

  @override
  String get tripBrief_automations =>
      'Теренните автоматизации работят само докато приложението е активно. Договорете отделен план при пропуснат контакт.';

  @override
  String get tripBrief_sharesOnly =>
      'Това обобщение само споделя информация; то не изпраща радиосъобщение и не започва поход.';

  @override
  String get fieldOps_title => 'Теренни операции NOTORYX Core';

  @override
  String get fieldOps_tabTrip => 'Поход';

  @override
  String get fieldOps_tabReady => 'Готовност';

  @override
  String get fieldOps_tabLog => 'Дневник';

  @override
  String get fieldOps_tabAuto => 'Авто';

  @override
  String get fieldOps_tabCoverage => 'Покритие';

  @override
  String get fieldOps_tabConnection => 'Връзка';

  @override
  String get fieldOps_diagnostics => 'Диагностика';

  @override
  String get fieldOps_storageLoadError =>
      'Теренните данни не можаха да се заредят. Запазените данни са съхранени; автоматизациите остават изключени.';

  @override
  String get fieldOps_storageSaveError =>
      'Теренните данни не можаха да се запишат. Автоматизациите са спрени; вече съхранените данни се запазват.';

  @override
  String get fieldOps_regionHint =>
      'Изберете област и нива на мащаб в „Офлайн карти“.';

  @override
  String fieldOps_regionLabel(String source, String minZoom, String maxZoom) {
    return '$source • мащаб $minZoom–$maxZoom';
  }

  @override
  String fieldOps_mapVerifyFailed(String error) {
    return 'Областта на картата не можа да се провери: $error';
  }

  @override
  String fieldOps_tripActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Походът е активен • $count контакта',
      one: 'Походът е активен • 1 контакт',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_tripStopped =>
      'Походът е спрян. Започнете го, когато сте готови.';

  @override
  String fieldOps_reminderAt(String time) {
    return 'Напомняне за отметка в $time';
  }

  @override
  String fieldOps_quietTooLong(String names) {
    return 'Мълчат твърде дълго: $names';
  }

  @override
  String get fieldOps_planTrip => 'Планиране на поход';

  @override
  String get fieldOps_endTrip => 'Край на похода';

  @override
  String get fieldOps_startTrip => 'Начало на похода';

  @override
  String get fieldOps_tripBrief => 'Обобщение на похода';

  @override
  String get fieldOps_connectRadio => 'Свързване на радиостанция';

  @override
  String get fieldOps_previewedCheckIns => 'Отметки с преглед';

  @override
  String get fieldOps_previewedCheckInsHint =>
      'Изберете състояние, прегледайте действителните получатели и съобщението, после изпратете. В опашка не означава доставено.';

  @override
  String get fieldOps_tripRoster => 'Списък на похода';

  @override
  String get fieldOps_rosterEmpty =>
      'Изберете до шест известни контакта за чат в „Планиране на поход“.';

  @override
  String get fieldOps_rosterCaveat =>
      '„Последно чут“ е доказателство за минала активност. Това не потвърждава текущата достъпност. Знаците за просрочие означават липса на скорошна активност на контакта, а не потвърдена спешна ситуация.';

  @override
  String get fieldOps_offlineMaps => 'Офлайн карти';

  @override
  String get fieldOps_checkingTiles => 'Проверка на запазените плочки…';

  @override
  String fieldOps_cachedTiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кеширани плочки.',
      one: '1 кеширана плочка.',
    );
    return '$_temp0 Това не гарантира, че целият ви маршрут е покрит.';
  }

  @override
  String get fieldOps_downloadAreas => 'Изтегляне / преглед на офлайн области';

  @override
  String fieldOps_lastCheckIn(String time) {
    return 'Последна отметка, $time';
  }

  @override
  String fieldOps_deliveryChip(String name, String status) {
    return '$name: $status';
  }

  @override
  String get fieldOps_contactFallback => 'Контакт';

  @override
  String fieldOps_resendFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторно изпращане до $count недоставени',
      one: 'Повторно изпращане до 1 недоставен',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_memberUnavailable => 'Избраният контакт не е наличен';

  @override
  String get fieldOps_memberUnavailableHint =>
      'Прегледайте похода, преди да изпратите.';

  @override
  String fieldOps_lastActivity(int minutes) {
    return 'Последна активност преди $minutes мин';
  }

  @override
  String fieldOps_lastActivityOverdue(int minutes) {
    return 'Последна активност преди $minutes мин • просрочено';
  }

  @override
  String get fieldOps_noCheckInRecorded =>
      'В този дневник няма записана отметка.';

  @override
  String get fieldOps_tripMap => 'Карта на похода';

  @override
  String get fieldOps_tripMapEmpty =>
      'Все още никой от избраните контакти не е излъчил координати.';

  @override
  String get fieldOps_lastPositions => 'Последни излъчени позиции';

  @override
  String get fieldOps_positionsCaveat =>
      'Позициите може да са остарели. Тази карта не следи GPS на телефона и не доказва, че участниците са тук в момента.';

  @override
  String get fieldOps_briefPreviewTitle => 'Преглед на обобщението на похода';

  @override
  String get fieldOps_briefPreviewHint =>
      'Съдържа имената на похода и контактите. Прегледайте преди споделяне. Координатите, ключовете и историята на съобщенията са пропуснати.';

  @override
  String get fieldOps_shareBrief => 'Споделяне на обобщението';

  @override
  String get fieldOps_briefSubject => 'Обобщение на поход NOTORYX Core';

  @override
  String get fieldOps_tripName => 'Име на похода';

  @override
  String get fieldOps_defaultTripName => 'Моят поход';

  @override
  String get fieldOps_includePosition =>
      'Включване на излъчената позиция на радиостанцията';

  @override
  String get fieldOps_includePositionHint =>
      'Може да е остаряла; споделянето е изключено по подразбиране.';

  @override
  String get fieldOps_includeBattery =>
      'Включване на батерията на радиостанцията';

  @override
  String get fieldOps_overdueLabel => 'Предупреди ме, когато контакт мълчи';

  @override
  String get fieldOps_reminderLabel => 'Напомняй ми да се отмятам';

  @override
  String get fieldOps_reminderHelper =>
      'Известие на телефона, дори ако NOTORYX Core е затворен.';

  @override
  String get fieldOps_reminderOff => 'Изкл.';

  @override
  String fieldOps_reminderAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'След $count минути без отметка',
      one: 'След 1 минута без отметка',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_sosChannelLabel => 'SOS отива и до канал';

  @override
  String get fieldOps_sosChannelNone => 'Няма';

  @override
  String get fieldOps_selectContacts =>
      'Изберете до шест известни контакта за чат';

  @override
  String get fieldOps_sendCheckInTitle => 'Изпращане на отметка?';

  @override
  String fieldOps_recipients(String names) {
    return 'До: $names';
  }

  @override
  String get fieldOps_sendCheckInHint =>
      'Използват се обикновени директни съобщения. Доставката ще се следи в теренния дневник.';

  @override
  String get fieldOps_send => 'Изпрати';

  @override
  String get sosRelay_title => 'Препредаване на SOS';

  @override
  String get sosRelay_enable =>
      'Препредавай SOS, които не е предал ретранслатор';

  @override
  String get sosRelay_needsFirmware =>
      'Нужен е фърмуер на радиото v1.16 или по-нов';

  @override
  String get sosRelay_noneYet => 'Още няма препредадени SOS';

  @override
  String sosRelay_relayedCount(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Препредадени $count SOS пакета, последно в $time',
      one: 'Препредаден 1 SOS пакет, последно в $time',
    );
    return '$_temp0';
  }

  @override
  String get sosRelay_explainer =>
      'Когато радиото чуе SOS директно от подателя и никой ретранслатор не го предаде до около 15 секунди, NOTORYX го изпраща още веднъж, непроменен, за да стигне до ретранслатор, който вие чувате, а подателят не. Препредават се само SOS в каналите, които имате. Използва батерия и ефирно време, затова е изключено по подразбиране.';

  @override
  String get fieldOps_beforeYouLeave => 'Преди да тръгнете';

  @override
  String get fieldOps_radioConnected => 'Радиостанцията е свързана';

  @override
  String get fieldOps_connectHint => 'Свържете се чрез Bluetooth, USB или TCP.';

  @override
  String get fieldOps_radioBattery => 'Батерия на радиостанцията';

  @override
  String get fieldOps_batteryUnknown => 'Неизвестна; проверете радиостанцията.';

  @override
  String fieldOps_batteryDetail(String percent) {
    return '$percent% • заредете за планирания поход.';
  }

  @override
  String get fieldOps_tripContacts => 'Контакти от похода';

  @override
  String fieldOps_tripContactsDetail(String available, String selected) {
    return 'Налични $available/$selected. Проверете дали имат съвместими радиостанции и канали.';
  }

  @override
  String get fieldOps_offlineArea => 'Избрана офлайн област на картата';

  @override
  String get fieldOps_checkingFiles => 'Проверка на локалните файлове…';

  @override
  String fieldOps_regionStatus(
    String available,
    String expected,
    String missing,
  ) {
    return 'Налични файлове с плочки: $available/$expected; липсват $missing. Това е моментна снимка; отворете областта офлайн, преди да тръгнете.';
  }

  @override
  String get fieldOps_locationChoice => 'Споделяне на местоположение';

  @override
  String get fieldOps_locationOptedIn =>
      'Включено: излъчените от радиостанцията координати може да са остарели.';

  @override
  String get fieldOps_locationOff =>
      'Споделянето е изключено. Отметките ви не съдържат координати.';

  @override
  String get fieldOps_automationAvailability => 'Наличност на автоматизациите';

  @override
  String get fieldOps_automationAvailabilityDetail =>
      'Работи само докато приложението е активно. Заспиване, затваряне или загуба на радиостанцията може да попречат на планираните действия.';

  @override
  String get fieldOps_readinessCaveat =>
      'Проверките за готовност са препоръчителни; те не доказват обхват и не гарантират доставка на съобщения.';

  @override
  String get fieldOps_radio => 'Радио';

  @override
  String get fieldOps_refreshChecks => 'Опресняване на проверките';

  @override
  String get fieldOps_searchLog => 'Търсене в теренния дневник';

  @override
  String get fieldOps_kindAll => 'Всички';

  @override
  String get fieldOps_kindCheckIn => 'Отметка';

  @override
  String get fieldOps_kindReceived => 'Получено';

  @override
  String get fieldOps_kindNote => 'Бележка';

  @override
  String get fieldOps_kindDeadZone => 'Мъртва зона';

  @override
  String get fieldOps_kindRadio => 'Радио';

  @override
  String get fieldOps_kindAutomation => 'Автоматизация';

  @override
  String get fieldOps_kindMissed => 'Пропуснато';

  @override
  String get fieldOps_kindSos => 'SOS';

  @override
  String get fieldOps_kindTrip => 'Поход';

  @override
  String get fieldOps_kindOverdue => 'Просрочено';

  @override
  String get fieldOps_addNote => 'Добавяне на бележка';

  @override
  String get fieldOps_exportJson => 'Експорт на JSON';

  @override
  String get fieldOps_deleteLog => 'Изтриване на дневника';

  @override
  String get fieldOps_logSubject => 'Теренен дневник NOTORYX Core';

  @override
  String get fieldOps_logCaveat =>
      'Съхранява се локално, до 1000 записа. Експортите може да съдържат ключове на контакти, съобщения и местоположения; прегледайте преди споделяне.';

  @override
  String get fieldOps_noEntries => 'Няма съвпадащи записи.';

  @override
  String get fieldOps_tripUnspecified => 'Неуточнен поход';

  @override
  String fieldOps_entryStatus(String status, String explanation) {
    return '$status: $explanation';
  }

  @override
  String fieldOps_entryPosition(String latitude, String longitude) {
    return 'Записана излъчена позиция на радиостанцията $latitude, $longitude (може да е остаряла)';
  }

  @override
  String get fieldOps_noteTitle => 'Теренно наблюдение';

  @override
  String get fieldOps_noteLabel => 'Какво наблюдавахте?';

  @override
  String get fieldOps_deadZone => 'Докладвана мъртва зона';

  @override
  String get fieldOps_deadZoneHint =>
      'Вашето наблюдение, а не проверена прогноза за покритие.';

  @override
  String get fieldOps_savePosition =>
      'Запазване на излъчената позиция на радиостанцията';

  @override
  String fieldOps_positionDetail(String latitude, String longitude) {
    return '$latitude, $longitude • може да е остаряла; не е GPS на телефона';
  }

  @override
  String get fieldOps_noPosition => 'Няма използваеми излъчени координати';

  @override
  String get fieldOps_deleteLogTitle => 'Изтриване на теренния дневник?';

  @override
  String get fieldOps_deleteLogBody =>
      'Това премахва всички запазени записи на този телефон. Настройките на похода се запазват.';

  @override
  String get fieldOps_localAutomations => 'Локални автоматизации';

  @override
  String get fieldOps_enableForTrip => 'Включване за този поход';

  @override
  String get fieldOps_automationsCaveat =>
      'Изключени след всяко рестартиране на приложението. Правилата работят само докато приложението е активно. Пропуснатите планирани действия се показват в теренния дневник и никога не се наваксват наведнъж. Автоматичните отметки са ограничени до една партида на 10 минути.';

  @override
  String get fieldOps_openBotMode => 'Отваряне на режим бот на NOTORYX';

  @override
  String get fieldOps_ruleEnabled => 'Правилото е включено';

  @override
  String get fieldOps_dryRun => 'Пробно изпълнение';

  @override
  String get fieldOps_dryRunHint =>
      'Записване на действието без изпращане или известяване.';

  @override
  String get fieldOps_then => 'Тогава';

  @override
  String get fieldOps_actionLog => 'Запис в теренния дневник';

  @override
  String get fieldOps_actionNotify => 'Показване на локално известие';

  @override
  String get fieldOps_actionCheckIn =>
      'Изпращане на „I\'m OK“ до контактите от похода';

  @override
  String get fieldOps_batteryThreshold => 'Батерия на или под';

  @override
  String fieldOps_nextDue(String time) {
    return 'Следващо: $time';
  }

  @override
  String get fieldOps_nextDueNone => 'Следващо: не е планирано';

  @override
  String get fieldOps_previewInLog => 'Преглед в дневника';

  @override
  String get fieldOps_allowNotifications => 'Разрешаване на известия';

  @override
  String get fieldOps_triggerReconnect =>
      'КОГАТО радиостанцията се свърже отново';

  @override
  String get fieldOps_triggerDisconnect =>
      'КОГАТО радиостанцията прекъсне връзката';

  @override
  String get fieldOps_triggerLowBattery =>
      'КОГАТО батерията на радиостанцията премине прага';

  @override
  String get fieldOps_triggerNewNode => 'КОГАТО бъде добавен нов възел';

  @override
  String get fieldOps_triggerRepeater => 'КОГАТО бъде добавен нов ретранслатор';

  @override
  String get fieldOps_triggerScheduled =>
      'КОГАТО дойде време за планирана отметка';

  @override
  String get fieldOps_explainConnection => 'Обясни връзката ми';

  @override
  String fieldOps_connectionState(String state, String transport) {
    return 'Състояние: $state • $transport';
  }

  @override
  String get fieldOps_connectedCaveat =>
      'Телефонът има връзка с радиостанцията. Само по себе си това не осигурява маршрут до получателите ви.';

  @override
  String get fieldOps_disconnectedHint =>
      'Няма активна радиовръзка. Проверете разрешенията за Bluetooth, захранването и обхвата на радиостанцията; USB/TCP са налични от „Свързване на радиостанция“.';

  @override
  String fieldOps_awaitingConfirmation(int count) {
    return 'Отметки от похода, чакащи потвърждение: $count';
  }

  @override
  String get fieldOps_staleCaveat =>
      'Времената на последно виждане и излъчените позиции на възлите може да са остарели. Анализът на маршрути показва маршрути, научени от наблюдавани опити; той не измисля пътища.';

  @override
  String get fieldOps_routeIntelligence => 'Анализ на маршрути';

  @override
  String get fieldOps_coverageIntelligence => 'Анализ на покритието';

  @override
  String get fieldOps_coverageIntelligenceHint =>
      'Сравнете записаните наблюдения между две теренни сесии. Точките отбелязват излъчените позиции на записващата радиостанция, където са чути възли. Те не означават непрекъснато покритие. Моментните снимки RSSI/SNR не са измервания за отделни възли.';

  @override
  String get fieldOps_captureSession => 'Запис на сесия';

  @override
  String get fieldOps_refreshHistory => 'Опресняване на историята';

  @override
  String get fieldOps_noCoverageSessions =>
      'Все още няма запазени сесии за покритие.';

  @override
  String get fieldOps_sessionA => 'Сесия A • тюркоаз';

  @override
  String get fieldOps_sessionB => 'Сесия B • кехлибар';

  @override
  String fieldOps_uniqueCompare(String a, String b) {
    return 'A: уникални възли $a • B: уникални възли $b';
  }

  @override
  String fieldOps_overlap(String shared, String onlyA, String onlyB) {
    return 'Общи: $shared • Само A: $onlyA • Само B: $onlyB';
  }

  @override
  String get fieldOps_compareCaveat =>
      'Ако възел не се чува в една сесия, това не доказва мъртва зона. Условията и продължителността на наблюдението се различават.';

  @override
  String get fieldOps_heardTooltip =>
      'Наблюдение на чут възел; не е доказателство за успешна връзка';

  @override
  String get fieldOps_noteTooltip =>
      'Локална бележка при излъчените координати на радиостанцията; може да е остаряла.';

  @override
  String get bastionHome_aboutTooltip => 'За NOTORYX Core';

  @override
  String get bastionHome_getStarted => 'Първи стъпки';

  @override
  String get bastionHome_getStartedHint =>
      'Свържете радиостанцията си и проверете първото си съобщение';

  @override
  String get bastionHome_planYourTrip => 'Планирайте похода си';

  @override
  String get bastionHome_tripActive => 'Походът е активен';

  @override
  String get bastionHome_tripStopped => 'Походът е спрян';

  @override
  String bastionHome_tripSummary(String state, String contacts, String unread) {
    return '$state • контакти: $contacts • непрочетени: $unread';
  }

  @override
  String get bastionHome_checkInOk => 'Отметка: добре съм';

  @override
  String get bastionHome_checkInHint =>
      'Прегледайте контактите и съобщението, преди да изпратите. Следете потвържденията в теренния дневник.';

  @override
  String bastionHome_lastCheckIn(String summary) {
    return 'Последна отметка: $summary';
  }

  @override
  String get bastionHome_connectRadio => 'Свързване на радиостанция';

  @override
  String get bastionHome_connectRadioHint =>
      'Връзки MeshCore чрез Bluetooth, USB и TCP';

  @override
  String get bastionHome_liveDiagnostics => 'Диагностика на живо';

  @override
  String get bastionHome_liveDiagnosticsHint =>
      'Състояние на радиостанцията, сигнал, устройство и инструменти за кадри';

  @override
  String get bastionHome_meshDiscovery => 'Откриване на мрежата';

  @override
  String get bastionHome_meshDiscoveryHint =>
      'Намерете възли и разгледайте мрежата около вас';

  @override
  String get bastionHome_fieldOpsHint =>
      'Обобщение на похода, готовност, теренен дневник, автоматизации и сравнение на покритието';

  @override
  String get bastionHome_fieldTools => 'Теренни инструменти NOTORYX';

  @override
  String get bastionHome_statusActive => 'АКТИВНО';

  @override
  String get bastionHome_consoleOnline => 'Теренната конзола е онлайн';

  @override
  String get bastionHome_consoleReady => 'Теренната конзола е готова';

  @override
  String get bastionHome_consoleHint =>
      'Свържете радиостанция, за да активирате таблото на живо.';

  @override
  String bastionHome_battery(String value) {
    return 'Бат $value';
  }

  @override
  String get bastionTools_title => 'Теренни инструменти';

  @override
  String get bastionTools_backup => 'Шифровано резервно копие';

  @override
  String get bastionTools_backupHint =>
      'Запазете настройки, контакти и ключове, по избор с история на чата';

  @override
  String get bastionTools_fieldOpsHint =>
      'Отметки, готовност, теренен дневник, автоматизации и сравнения';

  @override
  String get bastionTools_pathAnalysis => 'Анализ на пътища';

  @override
  String get bastionTools_pathHint => 'Маршрути, откриване и анализ на пътища';

  @override
  String get bastionTools_repeaterHint =>
      'Състояние, вход, телеметрия, съседи и администрация';

  @override
  String get bastionTools_statsHint =>
      'Броячи на мрежата на живо и активност на контактите';

  @override
  String get bastionTools_diagnostics => 'Диагностика';

  @override
  String get bastionTools_diagnosticsHint =>
      'Състояние на радиостанцията, информация за устройството, сурови кадри и експорт';

  @override
  String get bastionTools_about => 'За приложението + благодарности';

  @override
  String get bastionTools_aboutHint =>
      'Версия на NOTORYX Core, декларация за независимост и лицензи с отворен код';

  @override
  String get bastionAbout_title => 'За приложението + Благодарности';

  @override
  String get bastionAbout_intro =>
      'Независимо общностно приложение-спътник за мрежи MeshCore. NOTORYX Core не е официално приложение на MeshCore и включването на ресурси от общността не означава партньорство или одобрение.';

  @override
  String get bastionAbout_version => 'Версия';

  @override
  String get bastionAbout_openSource => 'Основа с отворен код';

  @override
  String get bastionAbout_openSourceBody =>
      'NOTORYX Core е изграден върху и променя отворения код на MeshCore Open под лиценза MIT. Работата по процеса за покритие отдава признание и, където е приложимо, на лицензираното под MIT приложение MeshMapper Flutter App.';

  @override
  String get bastionAbout_community => 'Общността на първо място';

  @override
  String get bastionAbout_communityBody =>
      'Ресурсите на външни автори остават собственост на съответните им автори. Не се подразбира собственост или партньорство.';

  @override
  String get bastionAbout_legalese =>
      'NOTORYX Core • Независим спътник за MeshCore';

  @override
  String get bastionAbout_licenses => 'Лицензи с отворен код';

  @override
  String get whatsNew_title => 'Какво е новото';

  @override
  String get whatsNew_new => 'Ново';

  @override
  String get whatsNew_fixed => 'Поправено';

  @override
  String get whatsNew_installed => 'Инсталирана';

  @override
  String get whatsNew_englishOnly => 'Бележките към изданието са на английски.';

  @override
  String get whatsNew_unavailable =>
      'Бележките към изданието не можаха да се заредят.';

  @override
  String get bastionSetup_title => 'Първи стъпки с NOTORYX Core';

  @override
  String get bastionSetup_intro =>
      'Свържете се, изберете контакт и после проверете съобщение. Можете да се върнете към това ръководство от таблото по всяко време.';

  @override
  String get bastionSetup_step1 => '1. Свържете радиостанцията си MeshCore';

  @override
  String bastionSetup_connectedTo(String device, String transport) {
    return 'Свързано с $device чрез $transport.';
  }

  @override
  String get bastionSetup_noRadio => 'Все още няма свързана радиостанция.';

  @override
  String get bastionSetup_step1Power =>
      'Включете радиостанция-спътник MeshCore. Отворете „Свързване на радиостанция“ и изберете Bluetooth, USB или TCP. Разрешете поисканите за избраната връзка разрешения.';

  @override
  String get bastionSetup_step1Bluetooth =>
      'Ако търсенето чрез Bluetooth е празно, проверете дали Bluetooth е включен и дали NOTORYX Core има разрешение „Устройства наблизо“ в настройките на приложенията на Android. Следвайте всички допълнителни заявки за разрешения от скенера.';

  @override
  String get bastionSetup_connectionDiagnostics => 'Диагностика на връзката';

  @override
  String get bastionSetup_step2 => '2. Изберете контакт за чат';

  @override
  String get bastionSetup_step2Body =>
      'Помолете партньор наблизо със съвместими настройки на радиостанция MeshCore да обяви своя възел. Изберете известен контакт за чат по-долу; ретранслаторите се управляват отделно.';

  @override
  String get bastionSetup_noContacts =>
      'Няма налични контакти за чат. Свържете радиостанцията си и отворете „Откриване на мрежата“.';

  @override
  String get bastionSetup_testRecipient => 'Тестов получател';

  @override
  String get bastionSetup_meshDiscovery => 'Откриване на мрежата';

  @override
  String get bastionSetup_step3 => '3. Изпратете и проверете съобщение';

  @override
  String get bastionSetup_step3Body =>
      'Отворете чата, напишете кратко тестово съобщение, прегледайте получателя и докоснете „Изпрати“. Върнете се тук, за да видите последното изходящо съобщение, записано след отварянето на ръководството.';

  @override
  String get bastionSetup_openTestChat => 'Отваряне на тестов чат';

  @override
  String get bastionSetup_connectFirst =>
      'Свържете радиостанцията си, за да отворите тестовия чат.';

  @override
  String get bastionSetup_chooseRecipient => 'Първо изберете получател.';

  @override
  String get bastionSetup_noTestMessage =>
      'В тази сесия на ръководството не е записано изходящо тестово съобщение.';

  @override
  String bastionSetup_latestMessage(String status, String time) {
    return 'Последно съобщение: $status • $time';
  }

  @override
  String get bastionSetup_confirmReceipt =>
      'Помолете партньора си да потвърди получаването или да отговори. Записаното потвърждение не доказва, че е прочетено. Проверете отново връзката и получателя, ако съобщение не успее.';

  @override
  String get bastionSetup_step4 => '4. Подгответе се за терена';

  @override
  String get bastionSetup_step4Body =>
      'Планирайте контактите от похода и прегледайте изтеглените области на картата. Режимът бот и теренните автоматизации първоначално са изключени; теренните автоматизации работят само докато приложението е активно.';

  @override
  String get bastionSetup_tripTools => 'Инструменти за поход и готовност';

  @override
  String get bastionDiag_title => 'Диагностика';

  @override
  String get bastionDiag_export => 'Експорт на диагностика';

  @override
  String get diagTimeline_title => 'История на връзката';

  @override
  String get diagTimeline_empty =>
      'Няма промени във връзката от стартирането на приложението.';

  @override
  String get diagTimeline_causeUser => 'по ваша заявка';

  @override
  String get diagTimeline_causeLinkLost => 'връзката прекъсна';

  @override
  String get diagTimeline_causeReconnect => 'автоматичен повторен опит';

  @override
  String get diagTimeline_causeAutoConnect => 'свързано автоматично';

  @override
  String get diagTimeline_causeApp => 'затворено от приложението';

  @override
  String get bastionDiag_channels => 'Канали';

  @override
  String get bastionDiag_radio => 'Радио';

  @override
  String get bastionDiag_frequency => 'Честота';

  @override
  String get bastionDiag_bandwidth => 'Честотна лента';

  @override
  String get bastionDiag_spreadingFactor => 'Фактор на разширение';

  @override
  String get bastionDiag_codingRate => 'Скорост на кодиране';

  @override
  String get bastionDiag_txPower => 'Мощност на предаване';

  @override
  String get bastionDiag_noiseFloor => 'Ниво на шума';

  @override
  String get bastionDiag_device => 'Устройство';

  @override
  String get bastionDiag_name => 'Име';

  @override
  String get bastionDiag_manufacturer => 'Производител';

  @override
  String get bastionDiag_firmware => 'Фърмуер';

  @override
  String get bastionDiag_battery => 'Батерия';

  @override
  String get bastionDiag_transport => 'Връзка';

  @override
  String get bastionDiag_deepTools => 'Разширени инструменти';

  @override
  String get bastionDiag_liveStats => 'Радиостатистика на живо';

  @override
  String get bastionDiag_liveStatsHint => 'Шум, RSSI, SNR и ефирно време';

  @override
  String get bastionDiag_frameDebug => 'Отстраняване на грешки в кадри / BLE';

  @override
  String get bastionDiag_frameDebugHint =>
      'Разгледайте декодирани и сурови получени кадри';

  @override
  String get bastionDiag_appLog => 'Дневник за отстраняване на грешки';

  @override
  String get bastionDiag_appLogHint =>
      'Прегледайте диагностичните събития на приложението';

  @override
  String get rxSignalStats_title => 'Сигнал от стартирането';

  @override
  String get rxSignalStats_subtitle => 'RSSI и SNR на всички получени пакети';

  @override
  String rxSignalStats_packets(int count) {
    return 'Пакети: $count';
  }

  @override
  String get rxSignalStats_empty => 'Още няма получени пакети';

  @override
  String get rxSignalStats_emptyHint =>
      'Оставете приложението отворено и радиото включено, за да се събере статистика.';

  @override
  String get bastionDiag_online => 'Радиостанцията е онлайн';

  @override
  String get bastionDiag_offline => 'Радиостанцията е офлайн';

  @override
  String get bastionDiag_offlineHint =>
      'Свържете спътник MeshCore, за да попълните диагностиката на живо.';

  @override
  String get coverage_title => 'Запис на покритие';

  @override
  String get coverage_leaveBlocked =>
      'Спрете и запазете сесията, преди да излезете.';

  @override
  String get coverage_savedSessions => 'Запазени сесии';

  @override
  String get coverage_caveat =>
      'RSSI/SNR са моментни снимки на радиостанцията и може да принадлежат на друг пакет. Позициите са излъчени от радиостанцията координати, а не GPS на телефона или доказателство за покритие. Синьо: записващ; кехлибарено: излъчен възел. Не се извършва интерполация.';

  @override
  String get coverage_captureActive => 'Записът е активен';

  @override
  String get coverage_fieldSession => 'Теренна сесия за покритие';

  @override
  String get coverage_connectedBody =>
      'NOTORYX Core записва новочути възли по време на тази сесия, включително данни за маршрута, метаданни за възел/местоположение и най-близката налична моментна снимка RSSI/SNR на радиостанцията.';

  @override
  String get coverage_disconnectedBody =>
      'Свържете радиостанция, преди да започнете. Записът на покритие запазва наблюдения на мрежата на живо от свързаната радиостанция-спътник.';

  @override
  String get coverage_observations => 'Наблюдения';

  @override
  String get coverage_uniqueNodes => 'Уникални възли';

  @override
  String get coverage_elapsed => 'Изминало';

  @override
  String get coverage_radioConnected => 'Радиостанцията е свързана';

  @override
  String get coverage_noRadio => 'Няма радиостанция';

  @override
  String get coverage_gpsReady => 'GPS на радиостанцията е готов';

  @override
  String get coverage_noGps => 'Няма GPS на радиостанцията';

  @override
  String get coverage_stopSave => 'Спри + запази сесията';

  @override
  String get coverage_start => 'Започни сесия за покритие';

  @override
  String get coverage_exportJson => 'Експорт на JSON';

  @override
  String get coverage_exportCsv => 'Експорт на CSV';

  @override
  String get coverage_liveObservations => 'Наблюдения на живо';

  @override
  String get coverage_waiting => 'Изчакване на активност в мрежата';

  @override
  String get coverage_waitingBody =>
      'Започнете сесия и новочутите активни възли ще се появят тук. Стойностите RSSI/SNR са моментни снимки на радиостанцията и не винаги могат еднозначно да се отнесат към конкретен пакет.';

  @override
  String get coverage_signalNa => 'сигнал н/д';

  @override
  String get coverage_snrNa => 'SNR н/д';

  @override
  String get coverage_gpsUnavailable => 'GPS на радиостанцията не е наличен';

  @override
  String coverage_pathLine(String path, String location) {
    return 'Път: $path  •  $location';
  }

  @override
  String get coverage_pathFlood => 'flood';

  @override
  String get coverage_pathDirect => 'директен';

  @override
  String get coverage_shareSubject => 'Сесия за покритие NOTORYX Core';

  @override
  String get coverage_shareText => 'Експорт на запис на покритие NOTORYX Core';

  @override
  String get coverage_historyTitle => 'Запазени сесии за покритие';

  @override
  String coverage_loadFailed(String error) {
    return 'Сесиите не можаха да се заредят: $error';
  }

  @override
  String get coverage_deleteTitle => 'Изтриване на запазената сесия?';

  @override
  String coverage_deleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наблюдения ще бъдат премахнати от това устройство.',
      one: '1 наблюдение ще бъде премахнато от това устройство.',
    );
    return '$_temp0';
  }

  @override
  String coverage_deleteFailed(String error) {
    return 'Сесията не можа да се изтрие: $error';
  }

  @override
  String get coverage_retention =>
      'Пазят се най-новите 20 завършени сесии. Споделете сесиите, които искате да запазите. Прекъснатите записи могат да се отворят отново по-долу.';

  @override
  String get coverage_noSessions =>
      'Все още няма запазени сесии. Спрете запис, за да го запазите.';

  @override
  String get coverage_interrupted => 'Прекъснат запис';

  @override
  String get coverage_saved => 'Запазена';

  @override
  String get coverage_deleteTooltip => 'Изтриване на сесията';

  @override
  String coverage_exportFailed(String error) {
    return 'Експортът е неуспешен: $error';
  }

  @override
  String get coverage_sessionTitle => 'Сесия за покритие';

  @override
  String get coverage_shareJson => 'Споделяне на JSON';

  @override
  String get coverage_shareCsv => 'Споделяне на CSV';

  @override
  String coverage_snapshotDetail(String rssi, String snr, String age) {
    return '$rssi dBm • SNR $snr dB • възраст на снимката $age ms';
  }

  @override
  String get coverage_unknown => 'неизвестно';

  @override
  String coverage_pathValue(String path) {
    return 'път $path';
  }

  @override
  String get coverage_recorder => 'Записващ';

  @override
  String get coverage_noCoordinates =>
      'Няма използваеми координати в тази сесия. Наблюденията остават достъпни по-долу.';

  @override
  String get coverage_osmAttribution =>
      '© сътрудници на OpenStreetMap • онлайн основна карта';

  @override
  String get fieldStats_title => 'Теренен анализ';

  @override
  String get fieldStats_chatNodes => 'Възли за чат';

  @override
  String get fieldStats_rooms => 'Стаи';

  @override
  String get fieldStats_sensors => 'Сензори';

  @override
  String get fieldStats_direct => 'Директни';

  @override
  String get mapHub_captureHint =>
      'Започване и спиране на теренна сесия за покритие';

  @override
  String get mapHub_badgeNew => 'НОВО';

  @override
  String get mapHub_liveMap => 'Карта на мрежата на живо';

  @override
  String get mapHub_liveMapHint =>
      'Възли, ретранслатори, позиции, маршрути и инструменти за картата';

  @override
  String get mapHub_badgeLive => 'НА ЖИВО';

  @override
  String get mapHub_offlinePacks => 'Пакети офлайн карти';

  @override
  String get mapHub_offlinePacksHint =>
      'Кеширайте плочки за походи и места без покритие';

  @override
  String get mapHub_badgeOffline => 'ОФЛАЙН';

  @override
  String get mapHub_regions => 'Профили на региони';

  @override
  String get mapHub_regionsHint =>
      'Управление и изтегляне на регионални дефиниции на мрежата';

  @override
  String get replay_title => 'Преглед на ден';

  @override
  String get replay_entryHint => 'Къде е бил екипът в избран ден';

  @override
  String get replay_badge => 'История';

  @override
  String get replay_day => 'Ден';

  @override
  String get replay_team => 'Екип';

  @override
  String get replay_everyone => 'Всички';

  @override
  String get replay_emptyTeam =>
      'Няма позиции на екипа за този ден. Съотборниците се появяват, когато споделят проследявани позиции в канал. Опитайте Всички за обявите на възлите.';

  @override
  String get replay_emptyEveryone =>
      'Няма записани позиции за този ден. Отсега нататък телефонът записва позициите от обявите на възлите, докато приложението е отворено.';

  @override
  String replay_mapSummary(String time, int count) {
    return 'Карта в $time: показани $count';
  }

  @override
  String get replay_play => 'Пусни';

  @override
  String get replay_pause => 'Пауза';

  @override
  String get replay_speed => 'Скорост';

  @override
  String replay_speedValue(int minutes) {
    return '$minutes мин в секунда';
  }

  @override
  String replay_showNode(String name) {
    return 'Покажи или скрий $name';
  }

  @override
  String get replay_notYet => 'Още не е видян по това време';

  @override
  String replay_lastSeen(String time, String lat, String lon) {
    return 'Последно видян в $time на $lat, $lon';
  }

  @override
  String get replay_explainer =>
      'Позициите на екипа идват от проследяваните позиции, споделени в канали. Всички добавя позициите от обявите на възлите, които телефонът записва при отворено приложение и пази 30 дни. Нищо не се изпраща.';

  @override
  String get mapHub_badgeRegions => 'РЕГИОНИ';

  @override
  String get routes_title => 'Анализ на маршрути';

  @override
  String get routes_headline => 'Вижте как трафикът се движи през мрежата.';

  @override
  String get routes_body =>
      'NOTORYX Core подрежда запазените маршрути по историята на пътищата, вече научена от реални опити за съобщения и откриване.';

  @override
  String get routes_routes => 'Маршрути';

  @override
  String get routes_success => 'Успехи';

  @override
  String get routes_failed => 'Неуспехи';

  @override
  String get routes_routeMap => 'Карта на маршрутите';

  @override
  String get routes_routeMapHint => 'Разгледайте възли и пътища';

  @override
  String get routes_discover => 'Откриване';

  @override
  String get routes_discoverHint => 'Намерете нови маршрути';

  @override
  String get routes_learned => 'Научени маршрути';

  @override
  String get routes_none => 'Все още няма история на маршрутите';

  @override
  String get routes_noneBody =>
      'Използвайте мрежата нормално или стартирайте откриване. NOTORYX Core ще показва тук научените маршрути, щом има история на пътищата.';

  @override
  String get routes_direct => 'ДИРЕКТЕН';

  @override
  String routes_routeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count маршрута',
      one: '1 маршрут',
    );
    return '$_temp0';
  }

  @override
  String routes_best(String path) {
    return 'НАЙ-ДОБЪР  $path';
  }

  @override
  String routes_bestDetail(
    String hops,
    String weight,
    String success,
    String fail,
  ) {
    return '$hops  •  тегло $weight  •  успехи: $success / неуспехи: $fail';
  }

  @override
  String routes_fastest(String ms) {
    return 'Най-бърз известен: $ms ms';
  }

  @override
  String routes_flood(String success, String fail) {
    return 'Flood: успехи: $success / неуспехи: $fail';
  }

  @override
  String get repeaterTools_unnamed => 'Ретранслатор без име';

  @override
  String get repeaterTools_empty =>
      'Все още няма открити ретранслатори. Свържете радиостанция и първо разгледайте мрежата.';

  @override
  String get rptTest_title => 'Тест на близки ретранслатори';

  @override
  String get rptTest_subtitle =>
      'Едно докосване: кои ретранслатори ви чуват директно';

  @override
  String get rptTest_start => 'Тествай сега';

  @override
  String get rptTest_listening => 'Изчакване на отговори…';

  @override
  String rptTest_wait(int seconds) {
    return 'Следващ тест след $seconds s';
  }

  @override
  String rptTest_found(int count) {
    return 'Отговорили ретранслатори: $count';
  }

  @override
  String get rptTest_none =>
      'Нито един ретранслатор в пряк обхват не отговори. Опитайте от по-високо място или след минута. Ретранслатори със стар фърмуер не отговарят на този тест.';

  @override
  String get rptTest_strong => 'Силен';

  @override
  String get rptTest_usable => 'Използваем';

  @override
  String get rptTest_weak => 'Слаб';

  @override
  String rptTest_unknown(String prefix) {
    return 'Ретранслатор $prefix';
  }

  @override
  String rptTest_line(String there, String here, String rssi) {
    return 'Чува ви при $there dB · чувате го при $here dB, $rssi dBm';
  }

  @override
  String rptTest_rowLabel(
    String name,
    String quality,
    String there,
    String here,
    String rssi,
  ) {
    return '$name, $quality. Чува ви при $there децибела. Чувате го при $here децибела, $rssi dBm.';
  }

  @override
  String get rptTest_notConnected =>
      'Свържете радиото си, за да пуснете теста.';

  @override
  String get rptTest_explainer =>
      'Изпраща една заявка за откриване без скокове, така че отговарят само ретранслатори, които чуват радиото ви директно. Първото число показва колко добре ретранслаторът ви е чул, второто — колко добре сте го чули вие. Между тестовете има 30 секунди, защото ретранслаторите ограничават отговорите си.';

  @override
  String get notification_fieldAlertTitle => 'Теренно предупреждение NOTORYX';

  @override
  String get notification_checkInReminderTitle =>
      'Напомняне за отметка NOTORYX Core';

  @override
  String notification_checkInReminderBody(int minutes, String trip) {
    return 'Няма отметка от $minutes минути в похода „$trip“. Отворете NOTORYX Core, за да се отметнете.';
  }

  @override
  String notification_overdueBody(String name, int minutes) {
    return 'Няма вест от $name от $minutes минути. Това не е потвърдена спешна ситуация.';
  }

  @override
  String get notification_aTripContact => 'Контакт от похода';

  @override
  String notification_checkInNotDelivered(String name) {
    return 'Отметката не е доставена до $name. Можете да я изпратите отново от „Поход“.';
  }

  @override
  String notification_sosAcknowledged(String name) {
    return 'SOS потвърден от $name';
  }

  @override
  String get settings_batterySaver => 'Пестене на батерията';

  @override
  String get settings_batterySaverOn =>
      'Вкл.: батерия на радиостанцията на всеки 10 мин, GPS на всеки 5 мин, статистика най-много веднъж в минута, проверки на похода на всеки 1–2 мин. Съобщенията, предупрежденията и SOS не се променят.';

  @override
  String get settings_batterySaverOff =>
      'Проверявайте радиостанцията и похода по-рядко, за да пестите батерията на телефона и радиостанцията. Съобщенията, предупрежденията и SOS не се променят.';

  @override
  String get settings_readAloud => 'Четене на нови съобщения на глас';

  @override
  String get settings_readAloudHelper =>
      'Докато NOTORYX Core е отворен. Заглушените канали остават тихи. Всяко съобщение може да се прочете и от менюто му.';

  @override
  String get settings_readAloudOff => 'Изкл.';

  @override
  String get settings_readAloudDirect => 'Директни съобщения';

  @override
  String get settings_readAloudAll => 'Директни съобщения и съобщения в канали';

  @override
  String get chat_readAloud => 'Прочети на глас';

  @override
  String get messageSearch_title => 'Търсене в съобщенията';

  @override
  String get messageSearch_intro =>
      'Търсете във всички директни съобщения и съобщения в канали, запазени на този телефон.';

  @override
  String messageSearch_noResults(String query) {
    return 'Няма съобщения, съдържащи „$query“.';
  }

  @override
  String messageSearch_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съвпадения',
      one: '1 съвпадение',
    );
    return '$_temp0';
  }

  @override
  String messageSearch_capped(int count) {
    return 'Показани са най-новите $count съвпадения';
  }

  @override
  String get shortcuts_checkIn => 'Отметка';

  @override
  String qsTile_unread(String status, int count) {
    return '$status · непрочетени: $count';
  }

  @override
  String get shortcuts_trip => 'Поход';

  @override
  String get shortcuts_chats => 'Чатове';

  @override
  String get shortcuts_map => 'Карта';

  @override
  String get sensor_liveUpdates => 'Актуализации на живо';

  @override
  String get sensor_intro =>
      'Нека сензорът сам изпраща показания, когато се променят, вместо да питате всеки път. Изисква вход с право за четене.';

  @override
  String get sensor_watch => 'Следене за промени';

  @override
  String get sensor_loadFirst =>
      'Първо заредете телеметрията, за да изберете показания.';

  @override
  String sensor_watching(String readings, String time) {
    return 'Следят се $readings до $time.';
  }

  @override
  String sensor_watchingRegion(String readings, String time, String region) {
    return 'Следят се $readings до $time • регион $region.';
  }

  @override
  String get sensor_noChanges => 'Все още няма отчетени промени.';

  @override
  String sensor_lastUpdate(String time, int count) {
    return 'Последна актуализация $time • получени: $count';
  }

  @override
  String get sensor_stop => 'Спиране на актуализациите на живо';

  @override
  String sensor_stopUnconfirmed(String error) {
    return 'Спряно тук; сензорът не потвърди и ще спре, когато времето изтече. $error';
  }

  @override
  String get sensor_dialogBody =>
      'Сензорът проверява около веднъж в минута и изпраща актуализация, когато избрано показание се промени повече от прага си.';

  @override
  String sensor_readingTitle(String label, String channel) {
    return '$label (канал $channel)';
  }

  @override
  String sensor_readingValue(String label, String channel, String value) {
    return '$label (канал $channel): $value';
  }

  @override
  String sensor_watchItem(String label, String channel, String delta) {
    return '$label (канал $channel) ±$delta';
  }

  @override
  String sensor_updateOn(String delta) {
    return 'Актуализиране при промяна с $delta';
  }

  @override
  String get sensor_changeThreshold => 'Промяна на прага';

  @override
  String sensor_capacity(int max, String used) {
    return 'Сензорът може да следи до $max байта показания (използвани: $used).';
  }

  @override
  String get sensor_for => 'За';

  @override
  String sensor_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String get sensor_start => 'Старт';

  @override
  String sensor_thresholdTitle(String label) {
    return 'Праг за $label';
  }

  @override
  String get sensor_typeTemperature => 'Температура';

  @override
  String get sensor_typeHumidity => 'Влажност';

  @override
  String get sensor_typePressure => 'Налягане';

  @override
  String get sensor_typeVoltage => 'Напрежение';

  @override
  String get sensor_typeCurrent => 'Ток';

  @override
  String get sensor_typeLight => 'Осветеност';

  @override
  String get sensor_typeConcentration => 'Концентрация';

  @override
  String get sensor_typePercentage => 'Процент';

  @override
  String get sensor_typeAnalogInput => 'Аналогов вход';

  @override
  String get sensor_typeAltitude => 'Надморска височина';

  @override
  String get setupWizard_title => 'Свържете радиото';

  @override
  String get setupWizard_choose => '1. Изберете връзка';

  @override
  String get setupWizard_prepare => '2. Подгответе радиото';

  @override
  String get setupWizard_intro =>
      'Изберете как този телефон или компютър ще се свързва с радиото. Радиото пренася съобщенията през мрежата.';

  @override
  String get setupWizard_bluetooth =>
      'Безжична връзка със съвместимо радио наблизо.';

  @override
  String get setupWizard_noBluetooth =>
      'Bluetooth не е наличен в този браузър. Използвайте приложението или поддържана USB връзка.';

  @override
  String get setupWizard_usb => 'Кабелна връзка чрез USB кабел за данни.';

  @override
  String get setupWizard_noUsb =>
      'USB серийната връзка не е налична тук. Използвайте поддържано приложение за компютър или Android, или Chrome с Web Serial.';

  @override
  String get setupWizard_bluetoothSteps =>
      'Включете радиото и го дръжте наблизо. Включете Bluetooth и разрешете на приложението да го използва. Затворете другите приложения, свързани с радиото, отворете списъка с устройства и потърсете.';

  @override
  String get setupWizard_usbSteps =>
      'Свържете включено радио с USB кабел за данни; кабел само за зареждане няма да работи. Затворете другите серийни приложения. Отворете списъка с USB устройства, изберете радиото и разрешете достъп, ако бъдете попитани.';

  @override
  String get setupWizard_firmwareTitle =>
      'Проверете съвместимостта, преди да сменяте фърмуера';

  @override
  String get setupWizard_firmware =>
      'Радиото ви се нуждае от фърмуер MeshCore companion, който поддържа избраната връзка. Поддръжката зависи от платката и версията на фърмуера; наличието на USB порт само по себе си не гарантира поддръжка на USB сериен порт. Проверете инструкциите за вашата платка и инсталираната версия. Фърмуерът на повторител или сървър за стая не е companion. Неуспешната връзка сама по себе си не означава, че трябва да препрограмирате.';

  @override
  String get setupWizard_settings =>
      'Този помощник не препрограмира фърмуера и не променя настройките на радиото. След свързване използвайте Настройки за регион, честота и разширени опции. Съгласувайте настройките с местната мрежа, преди да ги променяте.';

  @override
  String get setupWizard_openBluetooth => 'Отвори Bluetooth устройствата';

  @override
  String get setupWizard_openUsb => 'Отвори USB устройствата';

  @override
  String get setupWizard_change => 'Промяна на типа връзка';

  @override
  String get setupWizard_later => 'Настройка по-късно';

  @override
  String get setupWizard_bluetoothError =>
      'Неуспешно свързване с радиото. Дръжте го включено и наблизо, проверете разрешенията за Bluetooth и затворете другите свързани приложения. След това потърсете отново.';

  @override
  String get setupWizard_scanError =>
      'Неуспешно търсене на радиа. Включете Bluetooth и разрешете достъп до Bluetooth или устройства наблизо в системните настройки, след което потърсете отново.';

  @override
  String get setupWizard_usbError =>
      'Неуспешно свързване чрез USB. Проверете кабела за данни и избраното устройство, разрешете USB достъп и затворете другите серийни приложения. Свържете кабела отново и опитайте пак.';

  @override
  String get connections_title => 'Връзки';

  @override
  String get connections_radioTitle => 'Връзка с радиото';

  @override
  String get connections_bluetoothOffNotice =>
      'Bluetooth е изключен. Включете го, за да се свържете отново; приложението ще опита пак, когато се върне.';

  @override
  String get connections_transport => 'Вид връзка';

  @override
  String connections_lastError(String error) {
    return 'Последна грешка: $error';
  }

  @override
  String get connections_disconnectRadio => 'Прекъсни радиото';

  @override
  String connections_reconnectTo(String name) {
    return 'Свържи отново с $name';
  }

  @override
  String get connections_forgetRadio => 'Забрави радиото';

  @override
  String get connections_connectAnother => 'Свържи друго радио';

  @override
  String get connections_usbSerial => 'USB сериен';

  @override
  String get connections_tcpIp => 'TCP/IP';

  @override
  String get connections_device => 'Устройство';

  @override
  String get connections_publicKey => 'Публичен ключ';

  @override
  String get connections_firmware => 'Фърмуер';

  @override
  String connections_firmwareProtocol(String code) {
    return 'протокол v$code';
  }

  @override
  String get connections_battery => 'Батерия';

  @override
  String get connections_lastRx => 'Последно приемане';

  @override
  String get connections_reconnectFailed =>
      'Неуспешно повторно свързване с радиото';

  @override
  String get connections_statusBluetoothOff => 'Bluetooth е изключен';

  @override
  String get connections_statusConnected => 'Свързано';

  @override
  String get connections_statusConnecting => 'Свързване…';

  @override
  String get connections_statusDisconnecting => 'Прекъсване…';

  @override
  String get connections_statusScanning => 'Търсене на радиа…';

  @override
  String get connections_statusReconnectingSoon =>
      'Повторно свързване след малко…';

  @override
  String get connections_statusNotConnected => 'Няма връзка';

  @override
  String get mqtt_cardTitle => 'MQTT връзка';

  @override
  String get mqtt_statusNotConfigured => 'Не е настроено';

  @override
  String get mqtt_statusDisconnected => 'Прекъснато';

  @override
  String get mqtt_statusConnecting => 'Свързване';

  @override
  String get mqtt_statusConnected => 'Свързано';

  @override
  String get mqtt_statusReconnecting => 'Повторно свързване';

  @override
  String get mqtt_statusError => 'Грешка при свързване';

  @override
  String mqtt_broker(String host, int port, String transport) {
    return 'Брокер: $host:$port ($transport)';
  }

  @override
  String get mqtt_tokenSignIn => 'Влиза с токен, подписан от радиото';

  @override
  String mqtt_tokenSignInAs(String username) {
    return 'Влиза с токен, подписан от радиото, като $username…';
  }

  @override
  String get mqtt_connectRadioToSignIn => 'Свържете радиото, за да влезете';

  @override
  String mqtt_tokenRenewsAt(String time) {
    return 'Токенът се подновява в $time';
  }

  @override
  String mqtt_signedInAs(String username) {
    return 'Влязъл като $username';
  }

  @override
  String mqtt_listeningOn(String topic) {
    return 'Слуша на $topic';
  }

  @override
  String mqtt_packetCounts(int accepted, int duplicate, int invalid) {
    return 'Пакети: $accepted нови, $duplicate дублирани, $invalid невалидни';
  }

  @override
  String mqtt_retryCount(int attempt, int max) {
    return 'Опит $attempt от $max';
  }

  @override
  String get mqtt_sharingWaitsForRadio => 'Споделянето чака връзка с радиото';

  @override
  String mqtt_sharingOn(String topic) {
    return 'Споделя на $topic';
  }

  @override
  String mqtt_willShareOn(String topic) {
    return 'Ще споделя на $topic';
  }

  @override
  String mqtt_onlineStatusOn(String topic) {
    return 'Онлайн статус на $topic';
  }

  @override
  String mqtt_sharedCounts(int shared, int held) {
    return 'Споделени $shared, задържани $held';
  }

  @override
  String get mqtt_addBrokerHint =>
      'Добавете брокер, за да свързвате трафика на MeshCore през интернет. Връзката с радиото работи независимо.';

  @override
  String get mqtt_disconnect => 'Прекъсни MQTT';

  @override
  String get mqtt_connect => 'Свържи MQTT';

  @override
  String get mqtt_packetFeed => 'Поток пакети';

  @override
  String get mqtt_setUpBroker => 'Настрой брокер';

  @override
  String get mqtt_brokerSettings => 'Настройки на брокера';

  @override
  String get mqtt_settingsTitle => 'Настройки на MQTT брокера';

  @override
  String get mqtt_presetLabel => 'Започни от шаблон';

  @override
  String get mqtt_presetCustom => 'Собствен брокер';

  @override
  String get mqtt_presetLocal => 'Локален брокер (въведете адрес)';

  @override
  String get mqtt_presetLetsMeshUs => 'Анализатор LetsMesh (САЩ, общност)';

  @override
  String get mqtt_presetLetsMeshEu => 'Анализатор LetsMesh (ЕС, общност)';

  @override
  String get mqtt_presetLetsMeshNote =>
      'LetsMesh е анализатор на пакети за MeshCore, поддържан от общността; не е част от NOTORYX и не е одобрен от NOTORYX. Споделянето изисква свързано радио и остава изключено, докато не го включите.';

  @override
  String get mqtt_hostname => 'Име на хоста на брокера';

  @override
  String get mqtt_port => 'Порт';

  @override
  String get mqtt_useTls => 'Използвай TLS';

  @override
  String get mqtt_allowCleartext =>
      'Разреши некриптирана връзка с локален брокер';

  @override
  String get mqtt_allowCleartextHint =>
      'Само localhost, .local и частни хостове 10.x / 192.168.x.';

  @override
  String get mqtt_useWebSocket => 'Използвай WebSocket';

  @override
  String get mqtt_webSocketPath => 'Път за WebSocket';

  @override
  String get mqtt_topicPrefix => 'Префикс на темата';

  @override
  String get mqtt_region => 'Регион (по избор)';

  @override
  String get mqtt_regionHelp =>
      'Код на региона на наблюдателя, напр. PHL. Оставете празно за всички.';

  @override
  String get mqtt_deliverChannel =>
      'Добавяй съобщения от канали, получени чрез MQTT';

  @override
  String get mqtt_deliverChannelHint =>
      'Съобщенията във вашите канали, чути от наблюдатели, се появяват в чатовете. Не се изпращат през радиото ви.';

  @override
  String get mqtt_sharingTitle => 'Споделяне като наблюдател';

  @override
  String get mqtt_share => 'Споделяй пакетите, които радиото ми чува';

  @override
  String get mqtt_shareHint =>
      'Публикува обявяванията и трафика на каналите, които радиото приема, с неговия публичен ключ, силата на сигнала и региона. Съобщенията в каналите остават криптирани. Нужен е регион.';

  @override
  String get mqtt_shareDirect => 'Включи трафика на лични съобщения';

  @override
  String get mqtt_shareDirectHint =>
      'Заявки, отговори и лични съобщения. Съдържанието остава криптирано, но се вижда кои възли общуват помежду си.';

  @override
  String get mqtt_shareOwn => 'Включи моите собствени съобщения и обявявания';

  @override
  String get mqtt_signInTitle => 'Вход';

  @override
  String get mqtt_authPassword => 'Потребителско име и парола';

  @override
  String get mqtt_authToken => 'Токен, подписан от радиото';

  @override
  String get mqtt_tokenExplain =>
      'Радиото подписва със собствения си ключ токен за вход, валиден един час, а приложението го подновява преди изтичане. Ключът никога не напуска радиото. Потребителското име е v1_ и публичният ключ на радиото.';

  @override
  String get mqtt_radioReady => 'Радиото е свързано: готово за вход.';

  @override
  String get mqtt_radioNeeded =>
      'Свържете радиото, за да влезете. MQTT го чака.';

  @override
  String get mqtt_username => 'Потребителско име (по избор)';

  @override
  String get mqtt_password => 'Парола';

  @override
  String get mqtt_keepPassword =>
      'Оставете празно, за да запазите текущата парола.';

  @override
  String get mqtt_credentialsWeb =>
      'В браузъра данните за вход се пазят само докато страницата е отворена.';

  @override
  String get mqtt_credentialsKeychain =>
      'Данните за вход се пазят в системния ключодържател, никога в настройките на приложението или в логовете.';

  @override
  String get mqtt_saveSettings => 'Запази настройките';

  @override
  String get mqtt_feedTitle => 'Поток пакети от MQTT';

  @override
  String get mqtt_feedConnect =>
      'Свържете се с брокер, за да виждате пакети от наблюдатели.';

  @override
  String mqtt_feedWaiting(String topic) {
    return 'Изчакване на пакети на $topic';
  }

  @override
  String get mqtt_feedUnknownObserver => 'Непознат наблюдател';

  @override
  String mqtt_feedHeardBy(String observer) {
    return 'Чуто от $observer';
  }

  @override
  String mqtt_feedHopsBytes(int hops, int bytes) {
    return 'Скокове: $hops · байта: $bytes';
  }

  @override
  String get mqtt_packetRequest => 'Заявка';

  @override
  String get mqtt_packetResponse => 'Отговор';

  @override
  String get mqtt_packetDirectMessage => 'Лично съобщение';

  @override
  String get mqtt_packetAck => 'Потвърждение';

  @override
  String get mqtt_packetAdvert => 'Обявяване';

  @override
  String get mqtt_packetChannelMessage => 'Съобщение в канал';

  @override
  String get mqtt_packetChannelData => 'Данни на канал';

  @override
  String get mqtt_packetAnonymousRequest => 'Анонимна заявка';

  @override
  String get mqtt_packetPath => 'Маршрут';

  @override
  String get mqtt_packetTrace => 'Проследяване';

  @override
  String get mqtt_packetMultipart => 'Многочастен';

  @override
  String get mqtt_packetControl => 'Управление';

  @override
  String mqtt_packetType(int type) {
    return 'Тип $type';
  }

  @override
  String get mqtt_routeTransportFlood => 'Flood с транспорт';

  @override
  String get mqtt_routeFlood => 'Flood';

  @override
  String get mqtt_routeDirect => 'Директен';

  @override
  String get mqtt_routeTransportDirect => 'Директен с транспорт';

  @override
  String get mqtt_noticeInvalidHost =>
      'Въведете име на хост или IPv4 адрес без схема и порт.';

  @override
  String get mqtt_noticeInvalidPort => 'Портът трябва да е между 1 и 65535.';

  @override
  String get mqtt_noticeInvalidWebSocketPath =>
      'Пътят за WebSocket трябва да започва с / и да не съдържа заявка или фрагмент.';

  @override
  String get mqtt_noticeInvalidTopicPrefix =>
      'Префиксът на темата трябва да е непразен MQTT път без заместващи символи.';

  @override
  String get mqtt_noticeInvalidRegion =>
      'Регионът трябва да е от 2 до 8 букви или цифри, напр. PHL.';

  @override
  String get mqtt_noticeTlsRequired =>
      'TLS е задължителен, освен ако несигурният достъп до локален брокер е изрично разрешен.';

  @override
  String get mqtt_noticeCleartextLocalOnly =>
      'Некриптиран MQTT е позволен само за изрично одобрени локални хостове.';

  @override
  String get mqtt_noticeRegionNeededToShare =>
      'Задайте регион, за да споделяте пакети като наблюдател.';

  @override
  String mqtt_noticePasswordNeeded(String username) {
    return 'Въведете паролата за $username.';
  }

  @override
  String get mqtt_noticeNoNetwork =>
      'Няма мрежа. MQTT ще се свърже отново, когато тя се върне.';

  @override
  String get mqtt_noticeSubscriptionRefused =>
      'Брокерът отказа абонамента за пакети.';

  @override
  String get mqtt_noticeBadCredentials =>
      'Брокерът отхвърли потребителското име или паролата.';

  @override
  String get mqtt_noticeNotAuthorized => 'Този акаунт няма права на брокера.';

  @override
  String get mqtt_noticeConnectionRefused => 'Брокерът отказа връзката.';

  @override
  String get mqtt_noticeUnreachable => 'Брокерът е недостъпен.';

  @override
  String get mqtt_noticeTlsFailed =>
      'Неуспешно установяване на защитена (TLS) връзка.';

  @override
  String get mqtt_noticeWebSocketOnly =>
      'Тази платформа поддържа MQTT само през WebSocket.';

  @override
  String get mqtt_noticeRadioNotConnected =>
      'Свържете радиото, за да влезете с неговия ключ.';

  @override
  String get mqtt_noticeSigningUnsupported =>
      'Фърмуерът на това радио не поддържа подписване с неговия ключ.';

  @override
  String get mqtt_noticeSigningTimeout =>
      'Радиото не отговори на заявката за подпис. Възможно е фърмуерът му да не поддържа подписване.';

  @override
  String get mqtt_noticeSigningTooLong =>
      'Данните са твърде дълги, за да ги подпише радиото.';

  @override
  String get mqtt_noticeSigningRejected => 'Радиото отказа да подпише данните.';

  @override
  String get scanner_signalStrong => 'Силен';

  @override
  String get scanner_signalGood => 'Добър';

  @override
  String get scanner_signalFair => 'Среден';

  @override
  String get scanner_signalWeak => 'Слаб';

  @override
  String get scanner_nearbyRadios => 'Радиа наблизо';

  @override
  String get scanner_lastRadio => 'Последно радио';

  @override
  String get scanner_reconnect => 'Свържи отново';

  @override
  String get scanner_tcpHint => 'Радио с Wi‑Fi фърмуер във вашата мрежа.';

  @override
  String get scanner_tryDemo => 'Пробвайте демо';

  @override
  String get scanner_tryDemoHint =>
      'Измислено радио и мрежа. Нищо не се изпраща.';

  @override
  String get scanner_otherWays => 'Други начини за свързване';

  @override
  String scanner_radiosFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count радиа наблизо',
      one: '1 радио наблизо',
    );
    return '$_temp0';
  }

  @override
  String get scanner_searchingTitle => 'Търсене на радиа…';

  @override
  String get scanner_findTitle => 'Намерете радиото си';

  @override
  String get scanner_heroHint =>
      'Включете радиото и го дръжте на няколко метра. Нужен е фърмуер MeshCore companion.';

  @override
  String get scanner_tipsTitle => 'Не виждате радиото си?';

  @override
  String get scanner_tipPower => 'Проверете дали е включено и активно.';

  @override
  String get scanner_tipFirmware =>
      'Нужен е фърмуер MeshCore companion. Ретранслаторите и стайните сървъри не се показват тук.';

  @override
  String get scanner_tipOtherDevice =>
      'Радиото се свързва само с едно устройство наведнъж. Изключете го от други телефони или компютри.';

  @override
  String get connections_internetBridge => 'Интернет мост';

  @override
  String get connections_noRadio => 'Няма радио';

  @override
  String get connections_radioSettings => 'Настройки на радиото';

  @override
  String get connections_viewDashboard => 'Преглед на връзките';

  @override
  String get radios_title => 'Радиа';

  @override
  String radios_number(int number) {
    return 'Радио $number';
  }

  @override
  String get radios_active => 'Използва се';

  @override
  String get radios_switch => 'Използвай това радио';

  @override
  String get radios_add => 'Добави радио';

  @override
  String get radios_switcher => 'Смени радиото';

  @override
  String get radios_hint =>
      'Можете да сте свързани с повече от едно радио, например ръчно и базова станция. Приложението показва и изпраща чрез радиото в употреба. Другите остават свързани и съобщенията им се запазват за когато превключите.';

  @override
  String get radios_switchNote =>
      'Смяната на радиото ви връща на началния екран. Ботовете, автоматизацията, известията, проследяването и SOS ретранслацията работят с радиото в употреба.';

  @override
  String radios_removeTitle(String name) {
    return 'Да се премахне ли $name?';
  }

  @override
  String get radios_removeBody =>
      'Така радиото се изключва и забравя. Съобщенията и контактите му остават запазени.';

  @override
  String radios_unread(int count) {
    return '$count непрочетени';
  }

  @override
  String radios_backgroundUnread(int count) {
    return '$count непрочетени на други радиа';
  }

  @override
  String get radios_continueOn => 'Продължи с друго радио';

  @override
  String radios_continueOnName(String name) {
    return 'Продължи с $name';
  }

  @override
  String get radios_routeDirect => 'Директно';

  @override
  String radios_routeHops(int count) {
    return 'Скокове: $count';
  }

  @override
  String get radios_routeFlood => 'Няма известен маршрут';

  @override
  String get channelDirectory_title => 'Каталог на канали';

  @override
  String get channelDirectory_subtitle =>
      'Намерете публични хаштаг канали наблизо';

  @override
  String get channelDirectory_search => 'Търсене на канали или места';

  @override
  String get channelDirectory_nearYou => 'Наблизо';

  @override
  String get channelDirectory_all => 'Всички канали';

  @override
  String get channelDirectory_catAll => 'Всички';

  @override
  String get channelDirectory_catEmergency => 'Спешни';

  @override
  String get channelDirectory_catLocal => 'Местни';

  @override
  String get channelDirectory_catGeneral => 'Общи';

  @override
  String get channelDirectory_catInterest => 'Интереси';

  @override
  String get channelDirectory_catTest => 'Тестови';

  @override
  String get channelDirectory_join => 'Присъедини се';

  @override
  String get channelDirectory_joined => 'Присъединен';

  @override
  String get channelDirectory_noMatches =>
      'Няма канали, отговарящи на търсенето.';

  @override
  String get channelDirectory_connectFirst =>
      'Свържете радиото си, за да се присъединявате към канали.';

  @override
  String get channelDirectory_slotsFull =>
      'Всички слотове за канали на радиото са заети. Първо премахнете канал.';

  @override
  String get channelDirectory_joinFailed =>
      'Каналът не можа да бъде добавен. Опитайте отново.';

  @override
  String get channelDirectory_addHint =>
      'Липсва канал? Всеки може да предложи такъв, като редактира общия списък в GitLab.';

  @override
  String get prefixTool_title => 'ID на ретранслатори';

  @override
  String get prefixTool_subtitle =>
      'Кой използва ID, кои ID съвпадат и свободни ID за нов ретранслатор';

  @override
  String get prefixTool_width => 'Размер на ID в маршрута';

  @override
  String prefixTool_widthBytes(int bytes) {
    return '$bytes байт';
  }

  @override
  String get prefixTool_includeCompanions =>
      'Включи companion устройства и сензори';

  @override
  String prefixTool_summary(int nodes, int used, int shared) {
    return 'Известни възли: $nodes · заети ID: $used · общи: $shared';
  }

  @override
  String prefixTool_freeOfSpace(int free, int space) {
    return 'Свободни ID: $free от $space';
  }

  @override
  String get prefixTool_lookupHint => 'Търсене на ID, напр. 3D';

  @override
  String prefixTool_lookupFree(String id) {
    return 'Нито един известен възел не използва $id.';
  }

  @override
  String prefixTool_lookupUsed(int count, String id) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count възела използват $id',
      one: '1 възел използва $id',
    );
    return '$_temp0';
  }

  @override
  String get prefixTool_shared => 'Общи ID';

  @override
  String get prefixTool_sharedHint =>
      'Маршрутите през тези ID изглеждат еднакво, освен ако мрежата не използва по-дълги ID.';

  @override
  String get prefixTool_noShared => 'Няма общи ID сред известните възли.';

  @override
  String get prefixTool_free => 'Свободни ID';

  @override
  String get prefixTool_shuffle => 'Още предложения';

  @override
  String get prefixTool_makeKey => 'Създай ключ';

  @override
  String get prefixTool_onlyKnown =>
      'Само по възлите, чути от радиото. Свободен тук ID може да е на ретранслатор, който не сте чули.';

  @override
  String prefixTool_inUseWarning(String id, String name) {
    return '$id вече се използва от $name.';
  }

  @override
  String get prefixTool_pickFree => 'Избери свободен ID';

  @override
  String keyGen_title(String id) {
    return 'Ключ за ID $id';
  }

  @override
  String keyGen_searching(int tries) {
    return 'Търсене… изпробвани ключове: $tries';
  }

  @override
  String get keyGen_publicKey => 'Публичен ключ';

  @override
  String get keyGen_privateKey => 'Частен ключ';

  @override
  String get keyGen_copy => 'Копирай';

  @override
  String get keyGen_copied => 'Копирано';

  @override
  String get keyGen_secretWarning =>
      'Пазете частния ключ в тайна. Който го има, може да се представя за този възел.';

  @override
  String get keyGen_howToUse =>
      'За ретранслатор: отворете настройките му, поставете го като частен ключ и запазете. Companion радиата изискват фърмуер, който позволява импорт на ключ.';

  @override
  String get keyGen_tryAgain => 'Създай друг';

  @override
  String get regionSetup_title => 'Настройка на региони';

  @override
  String get regionSetup_hubSubtitle =>
      'Поставете ретранслатора в дървото от региони на района';

  @override
  String get regionSetup_intro =>
      'Регионите задържат съобщение в даден район, вместо да заливат цялата мрежа. Ретранслаторът препраща съобщения на регион само ако носи този регион, затова му дайте собствения регион и всички над него.';

  @override
  String get regionSetup_where => 'Къде е ретранслаторът?';

  @override
  String get regionSetup_tree => 'Дърво от региони';

  @override
  String get regionSetup_custom => 'Собствено';

  @override
  String get regionSetup_region => 'Най-местен регион';

  @override
  String get regionSetup_customLabel => 'Региони, от най-широкия';

  @override
  String regionSetup_invalidName(String name) {
    return '„$name“ не е валидно име на регион. Използвайте малки латински букви, цифри и тирета, до 29 знака.';
  }

  @override
  String regionSetup_tooMany(int max) {
    return 'Ретранслаторът може да носи най-много $max региона.';
  }

  @override
  String get regionSetup_options => 'Опции';

  @override
  String get regionSetup_setDefault =>
      'Най-местният регион да е по подразбиране';

  @override
  String get regionSetup_setDefaultBody =>
      'Собствените обявления на ретранслатора остават в този регион.';

  @override
  String get regionSetup_legacy => 'Фърмуер 1.14';

  @override
  String get regionSetup_legacyBody =>
      'Добавя region allowf след всеки регион. Не е нужно от 1.15.';

  @override
  String get regionSetup_denyUnscoped =>
      'Без препращане на съобщения без регион';

  @override
  String get regionSetup_denyUnscopedBody =>
      'Включете само когато целият район използва региони, иначе съобщенията от по-стари приложения няма да минат.';

  @override
  String get regionSetup_commands => 'Команди';

  @override
  String get regionSetup_copyAll => 'Копирай всички';

  @override
  String get regionSetup_copied => 'Копирано';

  @override
  String get regionSetup_pickFirst =>
      'Изберете регион, за да видите командите.';

  @override
  String regionSetup_sendTo(String name) {
    return 'Изпрати до $name';
  }

  @override
  String get regionSetup_howToSend =>
      'За да ги изпратите, влезте в ретранслатора и отворете „Настройка на региони“ от менюто му, или ги поставете в командния му ред.';

  @override
  String get regionSetup_noReply => 'Няма отговор. Спряно тук.';

  @override
  String get regionSetup_addToMine => 'Добави тези региони към списъка ми';

  @override
  String regionSetup_addedToMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count региона са добавени към списъка',
      one: '1 регион е добавен към списъка',
    );
    return '$_temp0';
  }

  @override
  String get trackLog_title => 'Дневник на маршрута';

  @override
  String get trackLog_subtitle => 'Записвайте следа по GPS на радиото';

  @override
  String get trackLog_recording => 'Записва се';

  @override
  String get trackLog_notRecording => 'Не се записва';

  @override
  String get trackLog_noGps =>
      'Радиото не подава GPS позиция. Дневникът на маршрута изисква радио с включен GPS.';

  @override
  String get trackLog_start => 'Започни запис';

  @override
  String get trackLog_stop => 'Спри записа';

  @override
  String get trackLog_howItWorks =>
      'Използва позицията, която радиото подава приблизително веднъж в минута, докато NOTORYX Core е отворено. Точка се добавя след преместване с 25 м или на всеки 15 минути на място.';

  @override
  String get trackLog_snap => 'Закръгляй позициите до около 100 м';

  @override
  String get trackLog_snapBody => 'За поверителност, когато споделяте маршрут.';

  @override
  String get trackLog_saved => 'Запазени маршрути';

  @override
  String get trackLog_none => 'Още няма маршрути.';

  @override
  String get trackLog_export => 'Експорт като GPX';

  @override
  String get trackLog_exportFailed => 'Маршрутът не можа да бъде експортиран.';

  @override
  String get trackLog_deleteTitle => 'Да се изтрие ли маршрутът?';

  @override
  String get trackLog_deleteBody =>
      'Ще бъде премахнат от това устройство. Експортираните GPX файлове не се засягат.';

  @override
  String trackLog_stats(String km, String duration, int points) {
    return '$km км · $duration · $points точки';
  }

  @override
  String trackLog_gpxName(String when) {
    return 'Маршрут NOTORYX $when';
  }

  @override
  String get routes_nearbyTitle => 'Най-добри ретранслатори наблизо';

  @override
  String get routes_nearbyEmptyTitle => 'Още не са чути ретранслатори';

  @override
  String get routes_nearbyEmpty =>
      'Ретранслаторите, които радиото чува директно, се появяват тук, най-силните първи, докато приема трафик. Списъкът обхваща последния час.';

  @override
  String get routes_unknownRepeater => 'Неизвестен ретранслатор';

  @override
  String routes_nearbyDetail(int count, String ago) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'чут $count пъти',
      one: 'чут веднъж',
    );
    return '$_temp0 · $ago';
  }

  @override
  String routes_minutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'преди $minutes мин',
      one: 'преди 1 мин',
      zero: 'току-що',
    );
    return '$_temp0';
  }

  @override
  String routes_via(String names) {
    return 'през $names';
  }

  @override
  String get nav_home => 'Начало';

  @override
  String get nav_chats => 'Чатове';

  @override
  String get nav_tools => 'Инструменти';

  @override
  String get nav_settings => 'Настройки';

  @override
  String get nav_more => 'Още';

  @override
  String get tools_groupApp => 'Приложение и настройки';

  @override
  String get tools_groupField => 'На терен';

  @override
  String get tools_groupMaps => 'Карти и покритие';

  @override
  String get tools_groupRouting => 'Маршрути и ретранслатори';

  @override
  String get tools_pathGraph => 'Граф на пътищата';

  @override
  String get tools_pathGraphHint =>
      'Как стигат съобщенията до вас: всеки чут път и най-натоварените ретранслатори';

  @override
  String get tools_antenna => 'Покритие на антената';

  @override
  String get tools_antennaHint => 'Оценете докъде достига антена над терена';

  @override
  String routes_repeaterWithId(String id) {
    return 'Ретранслатор $id';
  }

  @override
  String get signedCov_section => 'Подписани отчети';

  @override
  String get signedCov_share => 'Сподели подписан отчет';

  @override
  String get signedCov_shareHint =>
      'Всеки шестоъгълник е подписан с ключа за покритие на телефона, така че променените или измислените се разпознават. Нищо не напуска телефона, освен ако не го споделиш.';

  @override
  String get signedCov_check => 'Провери отчет';

  @override
  String get signedCov_checkHint =>
      'Постави подписан отчет, за да видиш кои наблюдения са истински';

  @override
  String get signedCov_paste => 'Подписан отчет (JSON)';

  @override
  String get signedCov_verify => 'Провери';

  @override
  String signedCov_yourKey(String fingerprint) {
    return 'Твоят ключ за покритие: $fingerprint';
  }

  @override
  String signedCov_result(int accepted, int rejected) {
    return '$accepted потвърдени наблюдения, $rejected отхвърлени';
  }

  @override
  String signedCov_signer(String fingerprint) {
    return 'Подписано с ключ $fingerprint';
  }

  @override
  String get signedCov_unreadable => 'Това не е подписан отчет за покритие.';

  @override
  String signedCov_rBadSignature(int count) {
    return '$count с липсващ или грешен подпис';
  }

  @override
  String signedCov_rMalformed(int count) {
    return '$count повредени';
  }

  @override
  String signedCov_rImpossible(int count) {
    return '$count с невъзможни стойности на сигнала';
  }

  @override
  String signedCov_rFuture(int count) {
    return '$count с бъдеща дата';
  }

  @override
  String get signedCov_empty => 'Още няма проби за покритие за споделяне.';

  @override
  String get signedCov_shareFailed => 'Отчетът не можа да бъде споделен.';

  @override
  String get coverageHex_title => 'Шестоъгълници на покритието';

  @override
  String get gapFinder_title => 'Търсене на пропуски';

  @override
  String get gapFinder_hint =>
      'Всяко изпратено лично съобщение се отчита като доставено или неуспешно в шестоъгълника, където сте били (около 0,9 км). Събира се от обичайна употреба за 30 дни; пазят се само шестоъгълникът и денят и нищо не напуска телефона.';

  @override
  String get gapFinder_empty =>
      'Все още няма отчетени изпращания. Тук ще се появят лични съобщения, изпратени с известна позиция.';

  @override
  String get gapFinder_clear => 'Изчистване на историята';

  @override
  String get gapFinder_clearBody =>
      'Да се забравят ли всички отчетени изпращания на този телефон?';

  @override
  String get gapFinder_legendGap => 'Пропуск: половината или повече неуспешни';

  @override
  String get gapFinder_legendPatchy => 'Неравномерно';

  @override
  String get gapFinder_legendGood => 'Стига';

  @override
  String get gapFinder_legendFew => 'Твърде малко изпращания';

  @override
  String get gapFinder_worst => 'Най-лоши шестоъгълници';

  @override
  String get gapFinder_notEnough => 'Още няма шестоъгълник с две изпращания.';

  @override
  String gapFinder_cellLine(int failed, int total, int percent) {
    return 'неуспешни $failed от $total ($percent%)';
  }

  @override
  String gapFinder_summary(int gaps, int cells) {
    return 'пропуски: $gaps от $cells шестоъгълника';
  }

  @override
  String get coverageHex_toolSubtitle =>
      'Картографирайте къде радиото чува мрежата и го споделете';

  @override
  String get coverageHex_mapCoverage => 'Картографиране на покритието';

  @override
  String get coverageHex_statusOff =>
      'Изключено. Включете, докато карате или вървите, за да картографирате къде радиото чува мрежата.';

  @override
  String get coverageHex_waitingGps => 'Изчакване на GPS…';

  @override
  String coverageHex_gpsTooRough(String meters) {
    return 'Точност на GPS $meters м: твърде груба, не се записва.';
  }

  @override
  String coverageHex_recording(String meters) {
    return 'Записва се. Точност на GPS $meters м.';
  }

  @override
  String get coverageHex_hexagons => 'Шестоъгълници';

  @override
  String get coverageHex_samples => 'Проби';

  @override
  String get coverageHex_privacyNote =>
      'Използва GPS на телефона, докато този превключвател е включен. Споделят се само ID на шестоъгълници (около 0,9 км), никога точното ви местоположение.';

  @override
  String get coverageHex_uploadSection => 'Качване в карти на покритието';

  @override
  String get coverageHex_wifiOnly => 'Качване само през Wi-Fi';

  @override
  String get coverageHex_wifiOnlyHint =>
      'Пробите чакат на телефона (до 7 дни) до Wi-Fi.';

  @override
  String coverageHex_waiting(String count) {
    return '$count чакат';
  }

  @override
  String get coverageHex_addMap => 'Добавяне на карта на покритието';

  @override
  String get coverageHex_addMapHint =>
      'Всеки HTTPS адрес, който приема качване на покритие.';

  @override
  String get coverageHex_uploadNow => 'Качване сега';

  @override
  String get coverageHex_mapDialogTitle => 'Карта на покритието';

  @override
  String get coverageHex_nameMissing => 'Дайте ѝ име.';

  @override
  String get coverageHex_url => 'URL за качване';

  @override
  String get coverageHex_urlInvalid => 'Трябва да е https:// URL.';

  @override
  String get coverageHex_apiKey => 'API ключ (по избор)';

  @override
  String get coverageHex_apiKeyHint => 'Изпраща се като X-API-Key.';

  @override
  String get coverageHex_format => 'Формат';

  @override
  String get coverageHex_formatHex => 'ID на шестоъгълници (NOTORYX)';

  @override
  String get coverageHex_formatMeshMapper => 'Съвместим с MeshMapper';

  @override
  String get coverageHex_privacy => 'Поверителност';

  @override
  String get coverageHex_privacyLive => 'На живо';

  @override
  String get coverageHex_privacyDelayed => 'Със закъснение 3 ч';

  @override
  String get coverageHex_privacyAnonymous => 'Анонимно, 24 ч';

  @override
  String get coverageHex_privacyLiveHint => 'Изпраща се до около 15 минути.';

  @override
  String get coverageHex_privacyDelayedHint =>
      'Задържа се 3 часа, за да не показва картата къде сте сега.';

  @override
  String get coverageHex_privacyAnonymousHint =>
      'Задържа се 24 часа, само с дата и без подпис, за да не могат да се свържат качванията.';

  @override
  String get coverageHex_uploadsOn => 'Качването е включено';

  @override
  String coverageHex_sent(String count, String time) {
    return 'Изпратени $count клетки в $time.';
  }

  @override
  String coverageHex_httpError(String code) {
    return 'Картата отговори с $code; ще се опита отново.';
  }

  @override
  String get coverageHex_unreachable =>
      'Картата е недостъпна; ще се опита отново.';

  @override
  String get coverageHex_noPermission =>
      'Разрешението за местоположение не е дадено.';

  @override
  String get coverageHex_noGps => 'GPS не е наличен.';

  @override
  String get coverageHex_loadFailed =>
      'Запазеното покритие не може да се прочете; започва се отначало.';

  @override
  String get mqttExtra_wifiOnly => 'Свързване само през Wi-Fi';

  @override
  String mqttExtra_backlog(String count) {
    return '$count пакета чакат качване (пазят се до 72 часа).';
  }

  @override
  String get mqttExtra_add => 'Добавяне на друг брокер';

  @override
  String get mqttExtra_addBody =>
      'Споделя чутото от радиото с още един MQTT брокер освен основния. Само качва; никога не връща пакети в приложението.';

  @override
  String get mqttExtra_separateKey => 'Отделен ключ';

  @override
  String get mqttExtra_separateKeyHint =>
      'Влиза с ключ, създаден на този телефон вместо на радиото, така брокерът не може да свърже качванията с радиото ви.';

  @override
  String mqttExtra_removeTitle(String name) {
    return 'Премахване на $name?';
  }

  @override
  String get mqttExtra_removeBody =>
      'Прекъсва и забравя настройките, паролата, ключа и всички пакети, чакащи качване.';

  @override
  String mqttExtra_ownKey(String key) {
    return 'Влиза със собствен ключ: $key…';
  }

  @override
  String get botWx_title => 'Публикуване на метеопредупреждения в канал';

  @override
  String get botWx_body =>
      'Проверява Националната метеорологична служба на САЩ на всеки 10 минути за сериозни и екстремни предупреждения на GPS позицията на радиото (закръглена до около 1 км) и публикува всяко ново веднъж. Нужен е интернет на телефона.';

  @override
  String get botWx_channel => 'Публикуване в канал';

  @override
  String get botWx_moderate => 'Включване на умерени предупреждения';

  @override
  String get botWx_moderateHint =>
      'Съвети, както и предупреждения. По-натоварено.';

  @override
  String botWx_lastChecked(String time) {
    return 'Последна проверка $time.';
  }

  @override
  String get botWx_noPosition => 'Радиото още не е съобщило GPS позиция.';

  @override
  String get botWx_noChannel => 'Изберете канал за предупрежденията.';

  @override
  String get botWx_channelGone => 'Избраният канал вече не съществува.';

  @override
  String botWx_httpError(String code) {
    return 'Метеослужбата отговори с $code.';
  }

  @override
  String get botWx_unreachable => 'Метеослужбата е недостъпна.';

  @override
  String get botCmd_sun => 'Изгрев и залез на GPS позицията на радиото.';

  @override
  String get botCmd_moon => 'Фаза на Луната и колко е осветена.';

  @override
  String get botCmd_weather =>
      'Текущо време при радиото (Open-Meteo). Изпраща позицията, закръглена до около 1 км.';

  @override
  String get botCmd_dice => 'Хвърля зарове: dice, dice 20 или dice 2d6.';

  @override
  String get botCmd_trace =>
      'Изброява ретранслаторите, през които е минало съобщението.';

  @override
  String get ping_title => 'Пинг на ретранслатор';

  @override
  String get ping_toolSubtitle =>
      'Време за отиване и връщане и сигнал в двете посоки до близък ретранслатор';

  @override
  String get ping_noRepeaters => 'Още няма известни ретранслатори';

  @override
  String get ping_choose => 'Изберете ретранслатор';

  @override
  String get ping_avgMs => 'мс отиване и връщане';

  @override
  String get ping_snrThere => 'SNR там';

  @override
  String get ping_snrBack => 'SNR обратно';

  @override
  String get ping_loss => 'Загубени';

  @override
  String ping_running(int done, int total) {
    return 'Пинг $done от $total…';
  }

  @override
  String ping_start(int count) {
    return 'Пинг $count пъти';
  }

  @override
  String get ping_results => 'Проби';

  @override
  String get ping_noReply => 'Няма отговор';

  @override
  String get ping_noReplyNote =>
      'Липсата на отговор не доказва, че ретранслаторът не работи. Заявката или отговорът могат да се загубят заради шум или сблъсък; опитайте отново или от друго място.';

  @override
  String ping_resultLine(String ms, String snr) {
    return '$ms мс · SNR там $snr';
  }

  @override
  String get ping_explainer =>
      'Всяка проба е проследяване на път с един скок: ретранслаторът отбелязва колко добре ви е чул и го връща. Работи с ретранслатори, които радиото ви чува директно.';

  @override
  String get hunt_title => 'Търсене с антена';

  @override
  String get hunt_toolSubtitle =>
      'Голям жив измервател на сигнала, който щрака по-бързо при по-силен сигнал';

  @override
  String get whoRepeat_title => 'Радиосъседи';

  @override
  String get whoRepeat_subtitle =>
      'Всеки възел, който радиото ви чува директно, първо най-силните';

  @override
  String get whoRepeat_emptyTitle => 'Още няма радиосъседи';

  @override
  String get whoRepeat_empty =>
      'Възлите, които радиото ви чува директно, се появяват тук, докато приема трафик. Оставете приложението отворено, докато радиото е включено, и списъкът ще се попълни.';

  @override
  String get hunt_noSignal => 'Още няма сигнал';

  @override
  String get hunt_noReply => 'Няма отговор — преместете или завъртете антената';

  @override
  String get hunt_heardHere => 'dB чути тук';

  @override
  String get hunt_best => 'Най-добър';

  @override
  String get hunt_sound => 'Щракане при по-силен сигнал';

  @override
  String get hunt_soundHint =>
      'С вибрация при всяко щракане, за да насочвате, без да гледате.';

  @override
  String get hunt_stop => 'Стоп';

  @override
  String get hunt_start => 'Начало на търсенето';

  @override
  String get hunt_explainer =>
      'Проверява ретранслатора около веднъж в секунда. Насочете насочена антена или се разходете: числото показва колко добре радиото го чува.';

  @override
  String get settings_refreshRate => 'Честота на опресняване';

  @override
  String get settings_refreshFast => 'Бързо';

  @override
  String get settings_refreshNormal => 'Нормално';

  @override
  String get settings_refreshSlow => 'Бавно';

  @override
  String get settings_refreshFastHint =>
      'Батерия всяка минута, GPS на 30 с. По-свежи данни, повече разход.';

  @override
  String get settings_refreshNormalHint =>
      'Батерия на 2 минути, GPS всяка минута.';

  @override
  String get settings_refreshSlowHint =>
      'Батерия на 6 минути, GPS на 3 минути. Пести батерия.';

  @override
  String get settings_refreshSaverOn =>
      'Пестенето на батерия е включено и то определя темпото (батерия на 10 минути).';

  @override
  String get reach_check => 'Проверка на обхвата при наблюдатели';

  @override
  String get reach_title => 'Обхват при наблюдатели';

  @override
  String get reach_noHash =>
      'Това съобщение още не може да се провери: никой ретранслатор не го е върнал към радиото ви, затова ID на пакета не е известен.';

  @override
  String get reach_unreachable =>
      'Анализаторът е недостъпен. Проверете интернет връзката или адреса на анализатора в Настройки.';

  @override
  String get reach_none =>
      'Още никой наблюдател не го е чул. Наблюдателите качват малко след като чуят пакет, проверете пак след минута.';

  @override
  String get reach_observers => 'наблюдатели';

  @override
  String get reach_maxHops => 'макс. скокове';

  @override
  String get reach_bestSnr => 'най-добър SNR';

  @override
  String reach_hops(int count) {
    return 'на $count скока';
  }

  @override
  String get reach_explainer =>
      'От онлайн анализатора: наблюдатели, чули и качили този пакет.';

  @override
  String get reach_checkAgain => 'Нова проверка';

  @override
  String get analyzer_title => 'Онлайн анализатор';

  @override
  String get analyzer_url => 'Адрес на анализатора';

  @override
  String get analyzer_urlHint =>
      'Анализатор CoreScope (https://). Използвайте този за вашия регион.';

  @override
  String get analyzer_reset => 'По подразбиране';

  @override
  String get analyzer_hint =>
      'Използва се за проверка кои наблюдатели са чули съобщенията ви. Проверката изпраща само ID на пакета.';

  @override
  String get analyzer_hopLookup => 'Имена на непознати ретранслатори онлайн';

  @override
  String get analyzer_hopLookupHint =>
      'Когато ID на ретранслатор не е в контактите ви, анализаторът се пита за името му. Изпраща само кратките ID. Име с „?“ означава, че няколко ретранслатора споделят ID.';

  @override
  String discovered_tray(int count) {
    return 'Канали, чути наблизо: $count';
  }

  @override
  String get discovered_title => 'Чути наблизо, неприсъединени';

  @override
  String discovered_heard(int count, String time) {
    return 'Чут $count× · последно $time';
  }

  @override
  String get discovered_ignore => 'Пренебрегване';

  @override
  String get discovered_ignoreAll => 'Пренебрегване на всички';

  @override
  String get discovered_joinAll => 'Присъединяване към всички';

  @override
  String get discovered_explainer =>
      'Това са публични канали от указателя, по които радиото ви е чуло трафик. Всеки е потвърден чрез дешифриране на съобщение с ключа му. Пренебрегнатите остават скрити.';

  @override
  String get mqtt_presetMeshRank => 'MeshRank (общност)';

  @override
  String get mqtt_presetMeshRankNote =>
      'MeshRank е класация на мрежи MeshCore от общността, не е част от NOTORYX и не е одобрена от него. Без вход: пакетите се споделят с ключа и регионалния код на радиото, само след като включите споделянето.';

  @override
  String get pathFilter_title => 'Филтър по ширина на пътя';

  @override
  String get pathFilter_firmwareNote =>
      'Изисква фърмуер на ретранслатора с правила за препращане (mikecarper/MeshCore). Официалният фърмуер MeshCore отхвърля тези команди.';

  @override
  String get pathFilter_width => 'Ширина на пътя';

  @override
  String get pathFilter_anyWidth => 'Всяка ширина';

  @override
  String pathFilter_bytes(int n) {
    return 'Пътища от $n байта';
  }

  @override
  String get pathFilter_twoOrMore => '2 или 3 байта (2+)';

  @override
  String get pathFilter_path => 'Прилага се за';

  @override
  String get pathFilter_radio => 'Радио заливания';

  @override
  String get pathFilter_bridge => 'Мост';

  @override
  String get pathFilter_cross => 'Кросоувър';

  @override
  String get pathFilter_bridgeCross => 'Мост и кросоувър';

  @override
  String get pathFilter_limit => 'Ограничаване вместо отхвърляне';

  @override
  String get pathFilter_limitOn => 'Препраща до зададен брой на минута.';

  @override
  String get pathFilter_drop =>
      'Съвпадащите заливания се отхвърлят, не се препращат.';

  @override
  String get pathFilter_perMinute => 'На минута';

  @override
  String get pathFilter_rateInvalid => 'Въведете от 1 до 65534.';

  @override
  String get pathFilter_reviewNote =>
      'Това само попълва командния ред. Проверете го и натиснете Изпращане. Първо използвайте „get fr“, за да видите правилата.';

  @override
  String get pathFilter_useCommand => 'Използване на командата';

  @override
  String get settings_linkPreviews => 'Визуализация на връзки';

  @override
  String get settings_linkPreviewsHint =>
      'Показва заглавието на връзка в съобщение. Изключено по подразбиране: зареждането на страницата разкрива IP адреса ви пред сайта.';

  @override
  String get settings_shareNetworkStats => 'Споделяне на мрежова статистика';

  @override
  String get settings_shareNetworkStatsHint =>
      'На всеки няколко минути изпраща до meshmayhem.org броя пакети, чути от радиото ви, най-добрия сигнал, най-много скокове и кратък кодиран идентификатор за всеки чут възел, за живите мрежови данни на сайта. Никога съобщения, имена или местоположения. Изключено по подразбиране: при изпращане сайтът научава IP адреса ви.';

  @override
  String get guide_title => 'Полево ръководство';

  @override
  String get guide_subtitle =>
      'Основи, батерии в студ, слънчева енергия и антени';

  @override
  String get guide_secMesh => 'Влизане в мрежата';

  @override
  String get guide_mesh1 =>
      'Телефонът говори с радиото през Bluetooth, USB или Wi-Fi; радиото говори с мрежата през LoRa. Съобщенията работят и без мобилен сигнал.';

  @override
  String get guide_mesh2 =>
      'Ретранслаторите предават съобщенията; всяко препредаване е скок. По-малко скокове означава по-бърза и надеждна доставка.';

  @override
  String get guide_mesh3 =>
      'Пишете кратко и не заливайте натоварени канали: всяко съобщение използва общо ефирно време.';

  @override
  String get guide_secCold => 'Батерии в студа';

  @override
  String get guide_cold1 =>
      'Не зареждайте литиеви батерии под нулата (0 °C): това ги поврежда трайно.';

  @override
  String get guide_cold2 =>
      'Носете радиото под якето. Студът намалява капацитета, но той се връща, щом батерията се затопли.';

  @override
  String get guide_cold3 =>
      'За постоянни места в студен климат LiFePO4 се справя по-добре от литиево-йонните; отоплена или изолирана кутия помага и на двете.';

  @override
  String get guide_secSolar => 'Слънчева енергия за ретранслатори';

  @override
  String get guide_solar1 =>
      'Ретранслаторът ползва много малко енергия, но оразмерете панела и батерията за най-тъмната зимна седмица, а не за летен ден.';

  @override
  String get guide_solar2 =>
      'Насочете панела към екватора и го наклонете стръмно през зимата; пазете го от сняг и сянка.';

  @override
  String get guide_secAntenna => 'Антени и разположение';

  @override
  String get guide_ant1 =>
      'Височината е по-важна от мощността: радио на няколко метра височина стига много по-далеч от такова на бюро.';

  @override
  String get guide_ant2 =>
      'Дръжте антената вертикално и далеч от метал и използвайте антена за вашата честота (напр. 868 MHz в Европа).';

  @override
  String get guide_secMore => 'Научете повече';

  @override
  String get guide_moreMeshcore => 'Официалният проект MeshCore';

  @override
  String get guide_moreCascadia =>
      'Ръководства от общността: начало, картографиране, региони, слънце';

  @override
  String get post_signed => 'Подписано';

  @override
  String get post_unverified => 'Непотвърдено';

  @override
  String post_signedKnown(String name) {
    return 'Подписано от $name, един от контактите ви.';
  }

  @override
  String get post_signedUnknownKey =>
      'Подписано, но не от ваш контакт. Добавете подателя като контакт, за да видите кой е.';

  @override
  String get post_unverifiedHint =>
      'С публикацията дойде подпис, но той не съвпада. Тя може да е променена по пътя или да не е от посочения подател.';

  @override
  String get settings_signPosts =>
      'Подписване на всички мои публикации в канали';

  @override
  String get settings_signPostsHint =>
      'SOS в канал винаги се подписва. Това подписва всяка публикация, за да виждат другите потребители на NOTORYX, че наистина сте вие. Всеки подпис е един допълнителен пакет в ефира.';

  @override
  String get tools_search => 'Търсене на инструменти и настройки';

  @override
  String get tools_noMatches => 'Няма инструменти, отговарящи на търсенето.';

  @override
  String get tools_bot => 'Режим бот';

  @override
  String get tools_botHint =>
      'Автоматични отговори, команди и метео предупреждения в каналите';

  @override
  String get botChannels_title => 'Канали';

  @override
  String get botChannels_hint =>
      'Ботът отговаря и на команди във включените канали, в същия канал. Там никога не изпраща отговор „отсъствам“.';

  @override
  String get botChannels_none => 'Все още няма канали на това радио.';

  @override
  String get advert_zeroHopHint =>
      'Само радиата, които ви чуват директно. Ретранслаторите не го предават.';

  @override
  String get advert_floodHint =>
      'Ретранслаторите го разпространяват в цялата мрежа. Използва повече ефирно време.';

  @override
  String get radioPresets_custom => 'Ръчни';

  @override
  String get radioPresets_search => 'Търсене на настройки';

  @override
  String get radioPresets_suggested => 'Препоръчано за вашия регион';

  @override
  String get radioPresets_community => 'Настройки на общността';

  @override
  String get radioPresets_hint =>
      'Това са настройките, които общността на MeshCore препоръчва. Изберете тази на местната мрежа. Настройката задава честота, ширина на канала, SF и CR; мощността на предаване остава същата.';

  @override
  String get mySensors_title => 'Сензори';

  @override
  String get mySensors_refresh => 'Прочети сензорите';

  @override
  String get mySensors_reading => 'Четене на сензорите на радиото…';

  @override
  String get mySensors_failed =>
      'Радиото не отговори. Докоснете обновяване, за да опитате отново.';

  @override
  String get mySensors_none => 'Няма данни от сензорите на радиото.';

  @override
  String get activeChannels_title => 'Активни онлайн';

  @override
  String activeChannels_messages(int count) {
    return '$count съобщения';
  }

  @override
  String activeChannels_source(String host) {
    return 'Канали, които хората използват, според наблюдателите на $host. Сменете анализатора в Настройки за вашия район.';
  }

  @override
  String get fieldOps_checkInChannelLabel => 'Чекинът отива и в канал';

  @override
  String get fieldOps_checkInChannelHint =>
      'Подписва се с ключа на радиото, за да виждат другите в канала, че наистина сте вие. Контактите от пътуването го получават директно.';

  @override
  String get channels_regionUnknown => 'Регионално';

  @override
  String channels_regionSemantics(String region) {
    return 'Изпратено до регион $region';
  }

  @override
  String get channels_regionUnknownSemantics =>
      'Изпратено до регион, непознат за приложението';

  @override
  String get timeline_title => 'Хронология';

  @override
  String get timeline_toolSubtitle =>
      'Съобщения, нови възли, промени в сигнала и места в един поток';

  @override
  String get timeline_refresh => 'Презареди';

  @override
  String get timeline_search => 'Търси в хронологията';

  @override
  String get timeline_kindMessages => 'Съобщения';

  @override
  String get timeline_kindNodes => 'Нови възли';

  @override
  String get timeline_kindSignal => 'Сигнал';

  @override
  String get timeline_kindPlaces => 'Места';

  @override
  String timeline_messageFrom(String sender, String where) {
    return '$sender в $where';
  }

  @override
  String timeline_nodeJoined(String name) {
    return 'Чут за първи път: $name';
  }

  @override
  String timeline_signalUp(String name, String from, String to) {
    return '$name: сигналът се подобри от $from на $to dB';
  }

  @override
  String timeline_signalDown(String name, String from, String to) {
    return '$name: сигналът спадна от $from на $to dB';
  }

  @override
  String timeline_placeSaved(String name) {
    return 'Запазено място: $name';
  }

  @override
  String timeline_placeShared(String sender, String where) {
    return '$sender сподели място в $where';
  }

  @override
  String get timeline_empty =>
      'Още няма нищо. Тук се появяват съобщения, новочути възли, промени в сигнала и места.';

  @override
  String get wardrive_title => 'Картографиране на покритие';

  @override
  String get wardrive_hint =>
      'Пингване от мястото ви и карта кои ретранслатори ви чуват';

  @override
  String get wardrive_start => 'Старт';

  @override
  String get wardrive_stop => 'Стоп';

  @override
  String get wardrive_pings => 'пинга';

  @override
  String get wardrive_heard => 'чути';

  @override
  String get wardrive_pinging => 'Пингване…';

  @override
  String get wardrive_waitPosition =>
      'Изчаква се GPS позиция от телефона или радиото.';

  @override
  String get wardrive_waitRadio => 'Свържете радио, за да пингвате.';

  @override
  String get wardrive_history => 'История';

  @override
  String get wardrive_noSessions => 'Още няма записи.';

  @override
  String wardrive_sessionSummary(int pings, int heard) {
    return '$pings пинга · $heard чути';
  }

  @override
  String get wardrive_delete => 'Изтриване';

  @override
  String get wardrive_recentre => 'Към моята позиция';

  @override
  String get wardrive_youAreHere => 'Тук сте';

  @override
  String get wardrive_backToLive => 'Обратно към текущото';

  @override
  String get wardrive_noReplies => 'Никой ретранслатор не чу този пинг.';

  @override
  String wardrive_replyDetail(String there, String here) {
    return 'Чу ви с $there dB · вие го чухте с $here dB';
  }

  @override
  String get wardrive_explainer =>
      'Всеки пинг е заявка за откриване с нула скока: отговарят само ретранслатори в пряк обхват, нищо не се публикува в канал. Позициите идват от GPS на телефона, а ако няма — от радиото.';

  @override
  String get mapTelemetry_policy =>
      'Запазените показания избледняват след 1 час и изчезват след 24 часа. Опресняването изпраща една заявка; възелът трябва да разрешава телеметрия, а сензорите може да изискват вход. Картата не заявява обновявания автоматично.';

  @override
  String get autoConnect_title => 'Автоматично свързване с радиото ми';

  @override
  String get autoConnect_hint =>
      'При отваряне на приложението се свързва отново с последното радио без докосване. Опитва няколко пъти, ако радиото още не е в обхват.';

  @override
  String get networks_title => 'Мрежи';

  @override
  String get networks_hint => 'Търсене на мрежи наблизо и дневник';

  @override
  String get networks_yourNetwork => 'Вашата мрежа';

  @override
  String get networks_scanTitle => 'Търсене на мрежи';

  @override
  String get networks_scanExplainer =>
      'Радиото чува само мрежи с точно неговите настройки, затова търсенето го превключва последователно на всяка, слуша и го връща обратно. Докато трае, сте извън своята мрежа.';

  @override
  String get networks_listenFor => 'Слушане на всяка';

  @override
  String networks_choose(int count) {
    return 'Мрежи за търсене: $count';
  }

  @override
  String get networks_suggested => 'Предложени';

  @override
  String get networks_start => 'Започни търсене';

  @override
  String get networks_cancel => 'Спри търсенето';

  @override
  String networks_listening(String name, int step, int steps) {
    return 'Слушане на $name ($step от $steps)';
  }

  @override
  String get networks_blockNoRadio => 'Свържете радио, за да търсите.';

  @override
  String get networks_blockSettings => 'Изчакват се настройките на радиото.';

  @override
  String get networks_blockSos =>
      'Не и докато има активен SOS: търсенето ви изважда от мрежата.';

  @override
  String get networks_blockTrip =>
      'Не и по време на преход: търсенето ви изважда от мрежата.';

  @override
  String get networks_nearby => 'Мрежи наблизо';

  @override
  String get networks_nothingYet => 'Още няма чути мрежи. Пуснете търсене.';

  @override
  String networks_heardSummary(int nodes, int packets, String snr) {
    return 'Възли $nodes · пакети $packets · SNR $snr dB';
  }

  @override
  String networks_lastHeard(String time) {
    return 'Последно чута $time';
  }

  @override
  String networks_timesHeard(int count) {
    return 'Чута пъти: $count';
  }

  @override
  String get networks_saved => 'Запазени мрежи';

  @override
  String get networks_noSaved => 'Още няма запазени мрежи.';

  @override
  String get networks_add => 'Добавяне на мрежа';

  @override
  String get networks_join => 'Присъединяване';

  @override
  String networks_joinConfirm(String name) {
    return 'Да превключа ли радиото на $name? Ще напуснете текущата мрежа. Мощността на предаване остава същата.';
  }

  @override
  String networks_joined(String name) {
    return 'Радиото вече е на $name.';
  }

  @override
  String get networks_log => 'Дневник на мрежите';

  @override
  String get networks_logEmpty => 'Още няма записи.';

  @override
  String get networks_showMap => 'Карта';

  @override
  String get networks_exportCsv => 'Експорт CSV';

  @override
  String get networks_exportGpx => 'Експорт GPX';

  @override
  String get networks_clearLog => 'Изчистване на дневника';

  @override
  String get networks_clearLogConfirm => 'Да изтрия ли всички записани мрежи?';

  @override
  String get networks_name => 'Име';

  @override
  String get networks_invalid =>
      'Проверете настройките: извън обхвата на радиата MeshCore.';

  @override
  String get networks_nodesHeard => 'Чути възли';

  @override
  String get chat_resendNeedsRadio =>
      'Не е изпратено: свържете радиото и опитайте отново. Съобщението е запазено.';

  @override
  String get quick_title => 'Бързи съобщения';

  @override
  String get quick_ok => 'Добре';

  @override
  String get quick_onMyWay => 'Идвам';

  @override
  String get quick_atCamp => 'В лагера';

  @override
  String get quick_runningLate => 'Закъснявам';

  @override
  String get quick_needHelp => 'Нужна ми е помощ';

  @override
  String get quick_copyThat => 'Разбрано';

  @override
  String get quick_empty =>
      'Няма бързи съобщения. Докоснете Редактиране, за да добавите.';

  @override
  String get quick_add => 'Ново бързо съобщение';

  @override
  String get quick_reset => 'Връщане към стандартните';

  @override
  String get chat_stopRetrying => 'Спри повторните опити';

  @override
  String chat_addFirstBanner(String name) {
    return '$name може да чете и отговаря на личните ви съобщения само след като ви добави като контакт. Ако не е, изпратете обявата си или споделете контакта си.';
  }

  @override
  String get map_goToMyPosition => 'Към моята позиция';

  @override
  String get map_positionUnavailable =>
      'Позицията ви не е налична. Включете местоположението или задайте позицията на радиото.';

  @override
  String get contact_forgetAdvert => 'Забрави последната обява';

  @override
  String get contact_forgetAdvertHint =>
      'Ако обявите на този възел са спрели да се обновяват след нулиране на часовника му, Забрави последната обява пропуска следващата.';

  @override
  String get contact_forgetAdvertDone =>
      'Готово. Следващата обява от този възел ще бъде приета.';

  @override
  String get networks_modeQuick => 'Бързо';

  @override
  String get networks_modeThorough => 'Подробно';

  @override
  String get networks_modeQuickHint =>
      'Изпраща един кратък пинг с нула скока във всяка мрежа и слуша няколко секунди. Намира мрежи с ретранслатор в обхват.';

  @override
  String get networks_modeThoroughHint =>
      'Само слуша, по-дълго във всяка мрежа. Не изпраща нищо и намира и мрежи без ретранслатор в обхват, ако някой предава.';

  @override
  String networks_estimate(String time) {
    return 'около $time';
  }

  @override
  String discoveredContacts_selected(int count) {
    return 'Избрани: $count';
  }

  @override
  String get discoveredContacts_selectAll => 'Избери всички';

  @override
  String get discoveredContacts_addSelected => 'Добави избраните';

  @override
  String discoveredContacts_addAllShown(int count) {
    return 'Добави всички показани ($count)';
  }

  @override
  String discoveredContacts_addManyTitle(int count) {
    return 'Да добавя ли $count контакта?';
  }

  @override
  String discoveredContacts_roomLeft(int room) {
    return 'Радиото има място за още $room контакта.';
  }

  @override
  String discoveredContacts_roomLimit(int room, int count) {
    return 'Радиото има място за още $room контакта, затова ще бъдат добавени само първите $room от $count.';
  }

  @override
  String discoveredContacts_adding(int done, int total) {
    return 'Добавяне $done от $total…';
  }

  @override
  String discoveredContacts_addedMany(int count) {
    return 'Добавени контакти: $count';
  }

  @override
  String discoveredContacts_addedSome(int added, int failed) {
    return 'Добавени контакти: $added. Недобавени: $failed.';
  }

  @override
  String get discoveredContacts_radioFull =>
      'Списъкът с контакти на радиото е пълен. Първо премахнете някои.';

  @override
  String get fieldIntel_radioNow => 'Радиото в момента';

  @override
  String get fieldIntel_noRadio => 'Свържете радиото за данни на живо.';

  @override
  String get fieldIntel_noise => 'шум dBm';

  @override
  String get fieldIntel_lastSnr => 'последен SNR';

  @override
  String get fieldIntel_lastRssi => 'последен RSSI';

  @override
  String get fieldIntel_battery => 'батерия V';

  @override
  String fieldIntel_airtime(String sent, String received) {
    return 'Ефирно време от включването на радиото: изпратено $sent, получено $received';
  }

  @override
  String get fieldIntel_whoAround => 'Кой е наоколо';

  @override
  String get fieldIntel_m15 => '15 мин';

  @override
  String get fieldIntel_h1 => '1 час';

  @override
  String get fieldIntel_h24 => '24 часа';

  @override
  String get fieldIntel_older => 'По-стари';

  @override
  String get fieldIntel_lastHour => 'Последния час';

  @override
  String get fieldIntel_chartHint =>
      'Кога всеки възел е чут за последно, по часове, през последното денонощие. Докоснете стълбче, за да видите кои.';

  @override
  String get fieldIntel_mix => 'Видове възли';

  @override
  String get fieldIntel_reach => 'Обхват';

  @override
  String get fieldIntel_hops1 => '1 скок';

  @override
  String get fieldIntel_hops2 => '2 скока';

  @override
  String get fieldIntel_hops3 => '3+ скока';

  @override
  String get fieldIntel_noRoute => 'Още няма маршрут';

  @override
  String get fieldIntel_distance => 'Най-близки и най-далечни';

  @override
  String get fieldIntel_noneLocated => 'Никой от контактите ви няма позиция.';

  @override
  String get fieldIntel_noPosition =>
      'Радиото още няма позиция, затова разстоянията не могат да се изчислят.';

  @override
  String get fieldIntel_bestRepeaters =>
      'Най-добри ретранслатори, чути директно';

  @override
  String get fieldIntel_noneDirect =>
      'През последните 30 минути не е чут директно ретранслатор.';

  @override
  String get fieldIntel_attention => 'Нужно е внимание';

  @override
  String get fieldIntel_allGood => 'Нищо не изисква внимание.';

  @override
  String fieldIntel_lowBattery(String volts) {
    return 'Слаба батерия: $volts V';
  }

  @override
  String fieldIntel_quietFavorite(String ago) {
    return 'Любим, не е чут от $ago';
  }

  @override
  String get fieldIntel_moreTools => 'Още инструменти';

  @override
  String fieldIntel_nodeCount(int count) {
    return 'Възли: $count';
  }

  @override
  String get fieldIntel_none => 'Няма възли.';

  @override
  String fieldIntel_lastHeard(String ago) {
    return 'Последно чут $ago';
  }

  @override
  String get fieldIntel_showOnMap => 'Покажи на картата';

  @override
  String get fieldIntel_openChat => 'Отвори чата';

  @override
  String get repeaterTools_login => 'Вход';

  @override
  String get repeaterTools_heardDirect => 'Чут директно';

  @override
  String get repeaterTools_filterAll => 'Всички';

  @override
  String get repeaterTools_filterLowBattery => 'Слаба батерия';

  @override
  String get repeaterTools_hint =>
      'Докоснете ретранслатор за подробности, а оттам влезте за състояние, съседи, телеметрия и команден ред.';

  @override
  String get repeaterTools_noneMatch => 'Няма ретранслатори тук.';

  @override
  String get repeaterTools_toolsTitle => 'Инструменти';

  @override
  String get repeaterTools_regionSetupHint =>
      'Намерете регионалното дърво за района си и копирайте командите му';

  @override
  String get routes_failingOnly => 'Само неуспешни маршрути';

  @override
  String get routes_contactDetails => 'Данни за контакта';

  @override
  String get links_contactTitle => 'Добавяне на контакт?';

  @override
  String get links_importAdvert => 'Да добавя ли този контакт в радиото?';

  @override
  String get links_connectFirst =>
      'Първо свържете радиото, после отворете връзката отново.';

  @override
  String get links_added => 'Контактът е добавен';

  @override
  String get links_notContact => 'Тази връзка не е контакт на MeshCore.';

  @override
  String get radioBuzzer_title => 'Звуков сигнал на радиото';

  @override
  String get radioBuzzer_hint =>
      'Радиото пиука при нови съобщения. Показва се само за радиа със зумер.';

  @override
  String get radioBuzzer_failed =>
      'Радиото не прие промяната. Опитайте отново.';

  @override
  String get appSettings_floodAttempts => 'Опити с наводняване';

  @override
  String get appSettings_floodAttemptsSubtitle =>
      'Допълнителни опити, изпратени чрез наводняване, след като директните се провалят, в случай че маршрутът се е променил. Всеки използва повече ефирно време. 0 ги изключва.';

  @override
  String get pathGraph_you => 'Вие';

  @override
  String pathGraph_relayed(int count) {
    return 'Препредадени $count съобщения';
  }

  @override
  String get pathGraph_ambiguousNote =>
      'Този кратък ID съвпада с повече от един ретранслатор, затова не може да се определи точно.';

  @override
  String get pathGraph_comesFrom => 'Идва от';

  @override
  String get pathGraph_goesTo => 'Отива към';

  @override
  String get pathGraph_repeaterDetails => 'Данни за ретранслатора';

  @override
  String get pathGraph_days7 => '7 дни';

  @override
  String get pathGraph_empty =>
      'Още няма пътища на съобщения в канали за този период. Пътищата се събират от получени съобщения в канали, докато проследяването е включено.';

  @override
  String pathGraph_summary(int paths, int repeaters) {
    return 'Чути пътища: $paths · ретранслатори: $repeaters';
  }

  @override
  String get pathGraph_hashOnly =>
      'Всеки скок е показан с хеш префикса си или с името, ако познавате ретранслатора.';

  @override
  String pathGraph_matched(int count) {
    return '$count кратки (1-байтови) скока са свързани с конкретен ретранслатор чрез по-дълги пътища.';
  }

  @override
  String pathGraph_matchedAmbiguous(int matched, int ambiguous) {
    return '$matched кратки (1-байтови) скока са свързани с конкретен ретранслатор чрез по-дълги пътища · $ambiguous остават неясни (с ?).';
  }

  @override
  String get pathGraph_chartHint =>
      'Вляво: по-далечни ретранслатори. Вдясно: вие. Дебелината на лентата е броят съобщения през този скок. Докоснете кутийка, за да видите ретранслатора.';

  @override
  String get pathGraph_busiest => 'Най-натоварени ретранслатори';

  @override
  String pathGraph_chartSemantics(String name, int count) {
    return 'Граф на пътищата. Най-натоварен ретранслатор $name, препредал $count съобщения.';
  }

  @override
  String diag_copied(String label) {
    return 'Копирано: $label';
  }

  @override
  String get diag_noChannels => 'В радиото няма канали.';

  @override
  String get diag_tapToCopy =>
      'Докоснете стойност, за да я копирате. Дръпнете надолу за обновяване.';

  @override
  String get diag_storage => 'Памет';

  @override
  String diag_storageValue(int used, int total) {
    return '$used от $total KB';
  }

  @override
  String get rxLog_title => 'RX дневник';

  @override
  String get rxLog_hint => 'Всеки пакет, който радиото чува, на живо';

  @override
  String get rxLog_empty =>
      'Все още няма пакети. Пакетите, които радиото чува, се появяват тук при пристигането им.';

  @override
  String get rxLog_note =>
      'Пази се само в паметта, последните 2000 пакета. Нищо не се записва и не се изпраща.';

  @override
  String get rxLog_pause => 'Пауза';

  @override
  String get rxLog_resume => 'Продължи';

  @override
  String get rxLog_export => 'Експорт в CSV';

  @override
  String get rxLog_clearConfirm => 'Да се изчисти ли RX дневникът?';

  @override
  String rxLog_count(int shown, int total) {
    return '$shown показани · $total чути';
  }

  @override
  String get rxLog_paused => 'На пауза: новите пакети не се записват';

  @override
  String get rxLog_kindAll => 'Всички';

  @override
  String get rxLog_kindAdvert => 'Обявления';

  @override
  String get rxLog_kindChannel => 'Канал';

  @override
  String get rxLog_kindDirect => 'Директни';

  @override
  String get rxLog_kindAck => 'Потвърждения';

  @override
  String get rxLog_kindPath => 'Пътища';

  @override
  String get rxLog_kindTrace => 'Трасета';

  @override
  String get rxLog_kindControl => 'Управление';

  @override
  String get rxLog_kindOther => 'Други';

  @override
  String get rxLog_routeFlood => 'Наводняване';

  @override
  String get rxLog_routeDirect => 'Директен маршрут';

  @override
  String get rxLog_heardDirectly => 'Чут директно';

  @override
  String rxLog_hops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скока',
      one: '1 скок',
    );
    return '$_temp0';
  }

  @override
  String rxLog_bytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта',
      one: '1 байт',
    );
    return '$_temp0';
  }

  @override
  String get rxLog_own => 'Вашето радио';

  @override
  String rxLog_signal(String snr, int rssi) {
    return 'SNR $snr · $rssi dBm';
  }

  @override
  String get rxLog_signalTitle => 'Сигнал';

  @override
  String get rxLog_route => 'Маршрут';

  @override
  String get rxLog_path => 'Път';

  @override
  String get rxLog_payloadType => 'Тип съдържание';

  @override
  String get rxLog_hash => 'Хеш на пакета';

  @override
  String get rxLog_raw => 'Суров пакет';

  @override
  String get rxLog_copyHex => 'Копирай hex';

  @override
  String get deliv_title => 'Подробности за доставката';

  @override
  String get deliv_note => 'Изведено от данните, запазени с това съобщение.';

  @override
  String get deliv_queued => 'В опашка';

  @override
  String get deliv_sent => 'Изпратено от радиото';

  @override
  String get deliv_notSent => 'Радиото не го прие';

  @override
  String get deliv_attempts => 'Опити';

  @override
  String deliv_attemptsValue(int made, int total) {
    return '$made от $total';
  }

  @override
  String deliv_plan(int direct, int flood) {
    return 'План: $direct директни, после $flood с наводняване';
  }

  @override
  String get deliv_lastRoute => 'Последен маршрут';

  @override
  String get deliv_routeFlood => 'Наводняване през всички ретранслатори';

  @override
  String get deliv_routeNeighbor => 'Директно, без ретранслатори';

  @override
  String deliv_routeVia(String path) {
    return 'Директно през $path';
  }

  @override
  String get deliv_confirmed => 'Потвърдено получаване';

  @override
  String deliv_tripTime(String seconds) {
    return 'Двупосочно време $seconds s';
  }

  @override
  String get deliv_waiting => 'Изчаква потвърждение';

  @override
  String get deliv_noConfirm => 'Няма потвърждение';

  @override
  String deliv_lastHeard(String name) {
    return '$name последно чут';
  }

  @override
  String deliv_hoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'преди $hours часа',
      one: 'преди 1 час',
    );
    return '$_temp0';
  }

  @override
  String deliv_vDelivered(String name) {
    return 'Доставено. $name потвърди.';
  }

  @override
  String deliv_vDeliveredFlood(String name) {
    return 'Доставено с наводняване, след като директните опити не успяха. Запазеният маршрут до $name може да е остарял.';
  }

  @override
  String deliv_vPending(int attempt, int total) {
    return 'Още се опитва: опит $attempt от $total.';
  }

  @override
  String get deliv_vNotSent =>
      'Радиото не прие това съобщение. Проверете дали е свързано и опитайте отново.';

  @override
  String deliv_vQuiet(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    return 'Няма потвърждение. $name не е чут от $_temp0, може да е извън обхват или изключен.';
  }

  @override
  String get deliv_vNoFlood =>
      'Няма потвърждение по запазения маршрут, а опитите с наводняване са изключени. Включете ги в Настройки → Настройки на приложението → Съобщения или опитайте отново.';

  @override
  String get deliv_vNoAck =>
      'Няма потвърждение по никой маршрут. Може да е извън обхват или потвърждението не е стигнало до вас.';

  @override
  String get favReturn_setting => 'Любими отново в обхват';

  @override
  String get favReturn_settingHint =>
      'Известие, когато любим контакт се чуе отново след период на тишина';

  @override
  String get favReturn_off => 'Изкл.';

  @override
  String favReturn_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'След $count часа',
      one: 'След 1 час',
    );
    return '$_temp0';
  }

  @override
  String get favReturn_title => 'Отново в обхват';

  @override
  String favReturn_body(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    return '$name се чу отново след $_temp0 тишина';
  }

  @override
  String get batteryOpt_title => 'Оптимизация на батерията';

  @override
  String get batteryOpt_off =>
      'Изключена за NOTORYX Core, така известията работят и във фонов режим.';

  @override
  String get batteryOpt_on =>
      'Включена. Android може да спре приложението във фонов режим и известията за SOS, отметки и съобщения да закъснеят или да се изгубят.';

  @override
  String get batteryOpt_fix => 'Изключи';

  @override
  String block_sender(String name) {
    return 'Блокирай $name';
  }

  @override
  String get block_confirmBody =>
      'Съобщенията му в каналите се скриват на това устройство и никога не ви известяват. Той още вижда вашите съобщения. Можете да го отблокирате в Настройки.';

  @override
  String get block_action => 'Блокирай';

  @override
  String block_done(String name) {
    return '$name е блокиран';
  }

  @override
  String get mention_suggestions => 'Предложения за имена';

  @override
  String get block_listTitle => 'Блокирани податели';

  @override
  String get block_listHint =>
      'Съобщенията от тези имена се скриват в каналите и никога не ви известяват.';

  @override
  String get block_listEmpty => 'Няма блокирани.';

  @override
  String get block_unblock => 'Отблокирай';

  @override
  String block_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count блокирани',
      one: '1 блокиран',
      zero: 'Няма блокирани',
    );
    return '$_temp0';
  }

  @override
  String contactTable_nearlyFull(int percent) {
    return 'Списъкът с контакти на радиото е запълнен на $percent%';
  }

  @override
  String get contactTable_full => 'Списъкът с контакти на радиото е пълен';

  @override
  String contactTable_count(int used, int max) {
    return '$used от $max контакта';
  }

  @override
  String get contactTable_overwriteHint =>
      'Когато е пълен, радиото заменя най-отдавна чутия контакт. Любимите се запазват.';

  @override
  String get contactTable_stopHint =>
      'Когато е пълен, радиото спира да добавя нови чути контакти.';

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
  String get contactTable_freeUp => 'Освободи място';

  @override
  String get contactTable_sheetBody =>
      'Първо най-отдавна чутите. Любимите не са в списъка.';

  @override
  String contactTable_lastHeard(String when) {
    return 'Последно чут $when';
  }

  @override
  String contactTable_remove(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахни $count контакта',
      one: 'Премахни 1 контакт',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_confirmBody =>
      'Премахват се от радиото, а съобщенията им на това устройство се изтриват. Това не може да се отмени.';

  @override
  String contactTable_removed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахнати са $count контакта',
      one: 'Премахнат е 1 контакт',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_noneToSuggest =>
      'Всички контакти са любими, затова няма какво да се предложи.';

  @override
  String get adminWait_waiting => 'Изчакване на отговор';

  @override
  String adminWait_retrying(int attempt, int total) {
    return 'Още няма отговор. Нов опит ($attempt от $total)';
  }

  @override
  String adminWait_direct(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Директно, $hops скока',
      one: 'Директно, 1 скок',
      zero: 'Директно',
    );
    return '$_temp0';
  }

  @override
  String adminWait_upTo(int seconds) {
    return 'до $seconds с';
  }

  @override
  String get theme_descBlackout =>
      'Матово черно, стомана и скреж. Стилът на NOTORYX';

  @override
  String get theme_descTactical => 'Маслинено, оръжейно сиво и земни тонове';

  @override
  String get theme_descOkabeIto => 'Безопасна за далтонисти, висока яснота';

  @override
  String get theme_descNightOps =>
      'Приглушено червено върху почти черно за слаба светлина';

  @override
  String get theme_descSeasonal => 'Сменя се със сезоните и празниците';

  @override
  String get theme_descHoliday =>
      'Дядо Коледа, елфът, снежният човек и приятели в снега';

  @override
  String get theme_selected => 'Избрана';

  @override
  String get theme_customBackdropNote =>
      'Включен е ваш собствен фон, затова фонът на тази тема е скрит.';

  @override
  String get theme_useThemeBackdrop => 'Фон на темата';

  @override
  String get seasonal_season => 'Сезон';

  @override
  String seasonal_auto(String season) {
    return 'Автоматично (сега: $season)';
  }

  @override
  String get seasonal_autoHint =>
      'Следва датата на устройството, със сезони за северното полукълбо';

  @override
  String get season_spring => 'Пролет';

  @override
  String get season_summer => 'Лято';

  @override
  String get season_autumn => 'Есен';

  @override
  String get season_winter => 'Зима';

  @override
  String get season_halloween => 'Хелоуин';

  @override
  String get season_christmas => 'Коледа';

  @override
  String get season_valentine => 'Свети Валентин';

  @override
  String get seasonal_holidays => 'Празнични цветове';

  @override
  String get seasonal_holidaysHint =>
      'Хелоуин, Коледа и Свети Валентин на техните дати';

  @override
  String get coords_setting => 'Формат на координатите';

  @override
  String get coords_decimal => 'Десетични градуси';

  @override
  String get coords_dms => 'Градуси, минути, секунди';

  @override
  String get coords_utm => 'UTM';

  @override
  String get coords_mgrs => 'MGRS';

  @override
  String get coords_copyTitle => 'Копирай позицията';

  @override
  String coords_copied(String format) {
    return 'Копирано като $format';
  }

  @override
  String pathHash_badge(int width) {
    return 'Маршрутът използва $width-байтови хешове на пътя';
  }

  @override
  String pathHash_mismatch(int width) {
    return 'Вашето радио използва $width-байтови';
  }

  @override
  String get lite_qrPasteHint =>
      'Тази версия няма скенер с камера. Вместо това поставете текста от QR кода.';

  @override
  String get lite_qrPasteLabel => 'Текст от QR кода';

  @override
  String get theme_darkMode => 'Друга тема в тъмен режим';

  @override
  String get theme_darkModeHint =>
      'Използвай друга тема, докато устройството е в тъмен режим';

  @override
  String get theme_darkModeTheme => 'Тема за тъмен режим';

  @override
  String get batteryWatch_title => 'Наблюдение на батерии';

  @override
  String get batteryWatch_toolSubtitle =>
      'Батерии на ретранслаторите за последните 30 дни';

  @override
  String get batteryWatch_empty =>
      'Все още няма показания за батерии. Отворете Състояние или Телеметрия на ретранслатор и показанията му се пазят тук 30 дни.';

  @override
  String get batteryWatch_note =>
      'Показанията идват от отговорите на Състояние и Телеметрия, които поискате. Нищо допълнително не се изпраща по ефира.';

  @override
  String get batteryWatch_statusLow => 'Слаба батерия';

  @override
  String get batteryWatch_statusFalling => 'Бързо пада';

  @override
  String get batteryWatch_statusQuiet => 'Няма скорошно показание';

  @override
  String get batteryWatch_statusOk => 'Изглежда наред';

  @override
  String get batteryWatch_statusUnknown => 'Още няма достатъчно показания';

  @override
  String batteryWatch_emptyIn(String days) {
    return 'Изтощена след около $days дни при това темпо';
  }

  @override
  String batteryWatch_trend(String volts) {
    return '$volts V на ден за последната седмица';
  }

  @override
  String batteryWatch_lastReading(String age) {
    return 'Последно показание: $age';
  }

  @override
  String batteryWatch_readings(int count) {
    return 'Показания за 30 дни: $count';
  }

  @override
  String get batteryWatch_history => 'История на батерията';

  @override
  String batteryWatch_chartLabel(int count, String low, String high) {
    return 'Графика на батерията: $count показания, между $low V и $high V';
  }

  @override
  String get batteryWatch_clear => 'Изчисти историята';

  @override
  String get batteryWatch_unknownRepeater => 'Неизвестен ретранслатор';

  @override
  String get batteryWatch_cleared => 'Историята е изчистена';

  @override
  String get a11y_clear => 'Изчисти';

  @override
  String get a11y_showOnMap => 'Покажи на картата';

  @override
  String get a11y_showHide => 'Покажи или скрий';

  @override
  String get a11y_flash => 'Светкавица';

  @override
  String get a11y_switchCamera => 'Смени камерата';

  @override
  String get a11y_photoLibrary => 'Фотобиблиотека';

  @override
  String get a11y_pauseGif => 'Пусни или спри GIF';

  @override
  String get a11y_chooseGif => 'Избери този GIF';

  @override
  String get privacy_title => 'Поверителност';

  @override
  String get privacy_toolSubtitle =>
      'Какво виждат мрежата, телефонът и интернет';

  @override
  String get privacy_meshHeading => 'В мрежата';

  @override
  String get privacy_dmTitle => 'Лични съобщения';

  @override
  String get privacy_dmBody =>
      'Шифровани между вашето радио и тяхното. Ретранслаторите ги предават, но не могат да ги прочетат. Кратките идентификатори на подател и получател и маршрутът са видими.';

  @override
  String get privacy_channelTitle => 'Канали';

  @override
  String get privacy_channelBody =>
      'Шифровани с ключа на канала: всеки с ключа чете всички съобщения. Ключовете на публичните и хаштаг каналите са известни на всички, затова ги смятайте за публични.';

  @override
  String get privacy_advertTitle => 'Сигнали и позиции';

  @override
  String get privacy_advertBody =>
      'Името и публичният ключ на радиото и позицията му, ако я споделяте, се излъчват нешифровано до всички в обхват.';

  @override
  String get privacy_phoneHeading => 'На този телефон';

  @override
  String get privacy_phoneBody =>
      'Съобщения, контакти, маршрути, записи на следи, точки, история на батерии и настройки остават в личното хранилище на приложението, защитени само от сигурността на телефона. Всичко изнесено може да се чете от всеки, който има файла.';

  @override
  String get privacy_netHeading => 'През интернет';

  @override
  String get privacy_netIntro =>
      'Само когато ползвате функцията, която го изисква. Всяка заявка показва на услугата вашия IP адрес и какво е поискано.';

  @override
  String get privacy_netMaps =>
      'Карти: плочки от OpenStreetMap или Stadia Maps, ако я изберете, за района, който гледате.';

  @override
  String get privacy_netTerrain =>
      'Терен: надморска височина от Open-Meteo за покритие и пряка видимост.';

  @override
  String get privacy_netModels =>
      'Изтегляния: модели за превод и снимки от Hugging Face.';

  @override
  String get privacy_netImages =>
      'Снимки: търсене на GIF в Giphy и изображения от pyx.li връзки в съобщения.';

  @override
  String get privacy_netLists =>
      'Списъци: регионални настройки и каталог на канали от GitLab хранилището за версии на приложението.';

  @override
  String get privacy_netMqtt =>
      'MQTT: само брокерите, които добавите. Ако включите качването, пакетите, чути от радиото, се публикуват там. Паролите се пазят в защитеното хранилище на телефона.';

  @override
  String get privacy_netAnalyzer =>
      'Анализатор: справки в CoreScope (кой е чул пакет, имена на ретранслатори), когато ги ползвате.';

  @override
  String get privacy_notHeading => 'Какво NOTORYX не прави';

  @override
  String get privacy_notBody =>
      'Няма акаунт, анализи, реклами и доклади за сривове. Разработчиците не получават нищо, освен ако сами не го изпратите.';

  @override
  String get team_title => 'Проследяване на екипа';

  @override
  String get team_hint =>
      'Споделя позицията ви в частен канал, докато пътуването е активно, така че съотборниците ви виждат на картата. Изключва се при край на пътуването или след 12 часа.';

  @override
  String get team_channel => 'Канал';

  @override
  String get team_noChannel =>
      'Първо добавете частен канал. Проследяването никога не публикува в публични или хаштаг канали.';

  @override
  String get team_every => 'На всеки';

  @override
  String team_minutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get team_needTrip =>
      'Започнете пътуването, за да споделяте позицията си.';

  @override
  String team_lastShared(String age) {
    return 'Последно споделено $age';
  }

  @override
  String get team_waitingGps => 'Изчакване на позиция от радиото';

  @override
  String get checklist_title => 'Контролни списъци';

  @override
  String get checklist_toolSubtitle =>
      'Многократни списъци преди поход и за разполагане, работят офлайн';

  @override
  String get checklist_empty => 'Няма списъци. Добави с бутона долу.';

  @override
  String get checklist_add => 'Нов списък';

  @override
  String get checklist_edit => 'Редактирай списъка';

  @override
  String get checklist_name => 'Име';

  @override
  String get checklist_items => 'Точки, по една на ред';

  @override
  String checklist_itemCount(int count) {
    return 'Точки: $count';
  }

  @override
  String get checklist_history => 'Завършени проверки';

  @override
  String get checklist_noRuns => 'Още няма завършени проверки.';

  @override
  String get checklist_inProgress => 'В процес';

  @override
  String checklist_progress(int done, int total) {
    return '$done от $total готови';
  }

  @override
  String checklist_startedAt(String time) {
    return 'Започнато $time';
  }

  @override
  String checklist_finishedAt(String time) {
    return 'Завършено $time';
  }

  @override
  String get checklist_note => 'Бележка';

  @override
  String get checklist_finish => 'Завърши и запази';

  @override
  String get checklist_unfinished =>
      'Някои точки не са отметнати. Да се запази ли записът?';

  @override
  String get checklist_saveAnyway => 'Запази въпреки това';

  @override
  String get checklist_export => 'Експорт или изтриване';

  @override
  String get checklist_exportText => 'Сподели като текст';

  @override
  String get checklist_exportJson => 'Сподели като JSON';

  @override
  String get checklist_exportFailed => 'Записът не можа да бъде споделен.';

  @override
  String get checklist_deleteRun => 'Изтрий записа';

  @override
  String get checklist_deleteRunConfirm =>
      'Да се изтрие ли този запис? Не може да се отмени.';

  @override
  String checklist_deleteConfirm(String name) {
    return 'Да се изтрие ли $name? Завършените записи се запазват.';
  }

  @override
  String get checklist_preTrip => 'Преди поход';

  @override
  String get checklist_preTrip1 => 'Радиото е заредено, има резервна батерия';

  @override
  String get checklist_preTrip2 =>
      'Радиото е сдвоено с телефона и е пратено тестово съобщение';

  @override
  String get checklist_preTrip3 => 'Офлайн картите за района са запазени';

  @override
  String get checklist_preTrip4 =>
      'Маршрутът и часът на връщане са оставени на някого';

  @override
  String get checklist_preTrip5 =>
      'Груповият канал и контактите на екипа са проверени';

  @override
  String get checklist_preTrip6 => 'SOS и отметката са пробвани веднъж';

  @override
  String get checklist_deploy => 'Поставяне на възел';

  @override
  String get checklist_deploy1 => 'Мястото и разрешението са потвърдени';

  @override
  String get checklist_deploy2 =>
      'Антената е монтирана, конекторите са уплътнени';

  @override
  String get checklist_deploy3 => 'Захранването и соларният панел са проверени';

  @override
  String get checklist_deploy4 =>
      'Настройките и регионът на радиото са потвърдени';

  @override
  String get checklist_deploy5 => 'Тестовото съобщение е чуто през възела';

  @override
  String get checklist_deploy6 =>
      'Местоположението, снимките и бележките са записани';

  @override
  String get waypoints_title => 'Точки';

  @override
  String get waypoints_toolSubtitle =>
      'Запазени места и маршрути; внос и износ на GPX';

  @override
  String get waypoints_importFile =>
      'Импорт на картов файл (GPX, KML, GeoJSON)';

  @override
  String get waypoints_importPaste => 'Поставяне на GPX, KML или GeoJSON';

  @override
  String get waypoints_export => 'Износ на GPX';

  @override
  String get waypoints_empty =>
      'Още няма точки. Внесете GPX файл или запазете място, споделено в чат.';

  @override
  String waypoints_waypoints(int count) {
    return 'Точки ($count)';
  }

  @override
  String waypoints_routes(int count) {
    return 'Маршрути ($count)';
  }

  @override
  String waypoints_routeSummary(int points, String km) {
    return '$points точки · $km км';
  }

  @override
  String get waypoints_delete => 'Изтрий';

  @override
  String get waypoints_copy => 'Копирай координатите';

  @override
  String get waypoints_sendToChannel => 'Изпрати в канал';

  @override
  String get waypoints_pickChannel => 'В кой канал да се изпрати?';

  @override
  String waypoints_sent(String channel) {
    return 'Изпратено в $channel';
  }

  @override
  String get waypoints_importFailed =>
      'Това не е GPX, KML или GeoJSON файл, който приложението може да прочете.';

  @override
  String get waypoints_pasteHint => 'Поставете GPX текста тук';

  @override
  String get waypoints_import => 'Внеси';

  @override
  String waypoints_imported(int waypoints, int routes) {
    return 'Добавени $waypoints точки и $routes маршрута';
  }

  @override
  String get waypoints_save => 'Запази като точка';

  @override
  String get waypoints_unnamed => 'Споделено място';

  @override
  String get waypoints_saved => 'Запазено в Точки';

  @override
  String get waypoints_alreadySaved => 'Вече е в Точки';

  @override
  String get netChange_title => 'Промени в мрежата';

  @override
  String get netChange_toolSubtitle =>
      'Ретранслатори, които се появиха наблизо или замлъкнаха';

  @override
  String netChange_newDirect(String name) {
    return 'Нов ретранслатор, чут директно: $name';
  }

  @override
  String netChange_newHops(String name, int hops) {
    return 'Нов ретранслатор на $hops скок: $name';
  }

  @override
  String netChange_wentQuiet(String name, int hours) {
    return '$name замлъкна: не е чуван от $hours ч';
  }

  @override
  String get netChange_empty =>
      'Още няма промени. Тук се показват любими ретранслатори, които замлъкват, и нови ретранслатори наблизо.';

  @override
  String get netChange_quietSetting => 'Любим ретранслатор замлъква';

  @override
  String get netChange_quietHint =>
      'Известие, когато любим ретранслатор не е чуван толкова време';

  @override
  String get netChange_newSetting => 'Нов ретранслатор наблизо';

  @override
  String get netChange_newHint =>
      'Известие, когато непознат ретранслатор се чуе до един скок';

  @override
  String get netChange_clear => 'Изчисти';

  @override
  String get netChange_notifTitle => 'Промяна в мрежата';

  @override
  String get journal_title => 'Дневник на възлите';

  @override
  String get journal_toolSubtitle =>
      'Всеки чут възел с етикети за поведение, тагове и бележки';

  @override
  String get journal_empty =>
      'Още няма възли. Всеки възел, който радиото ти чуе, се добавя тук автоматично.';

  @override
  String get journal_search => 'Търси имена, ID, тагове и бележки';

  @override
  String get journal_filterAll => 'Всички';

  @override
  String get journal_bSteadyRelay => 'Постоянен ретранслатор';

  @override
  String get journal_bRegular => 'Редовен';

  @override
  String get journal_bRoamer => 'Скитник';

  @override
  String get journal_bRarelyHeard => 'Рядко чуван';

  @override
  String get journal_bNewcomer => 'Новодошъл';

  @override
  String get journal_bGoneQuiet => 'Замлъкнал';

  @override
  String journal_confidence(int percent) {
    return '$percent% сигурност';
  }

  @override
  String journal_eDaysHeard(int heard, int days) {
    return 'Чут в $heard от $days дни';
  }

  @override
  String journal_eFirstHeard(int hours) {
    return 'За първи път чут преди $hours ч';
  }

  @override
  String journal_eSilent(int days) {
    return 'Не е чут от $days дни';
  }

  @override
  String journal_ePlaces(int places, int km) {
    return 'Видян на $places места на до $km km едно от друго';
  }

  @override
  String journal_eSightings(int count) {
    return 'Общо $count нови обявявания';
  }

  @override
  String get journal_noLabel => 'Все още няма достатъчно данни за етикет.';

  @override
  String journal_firstSeen(String time) {
    return 'За първи път чут: $time';
  }

  @override
  String journal_lastSeen(String time) {
    return 'Последно чут: $time';
  }

  @override
  String journal_hops(int min, int max) {
    return 'Видени скокове: от $min до $max';
  }

  @override
  String get journal_tags => 'Тагове';

  @override
  String get journal_addTag => 'Добави таг';

  @override
  String get journal_tagHint => 'напр. начало на пътека, клуб, мой';

  @override
  String journal_removeTag(String tag) {
    return 'Премахни таг $tag';
  }

  @override
  String get journal_note => 'Бележка';

  @override
  String get journal_saveNote => 'Запази бележката';

  @override
  String get journal_forget => 'Забрави този възел';

  @override
  String journal_forgetConfirm(String name) {
    return 'Да се премахне ли $name от дневника с таговете и бележката? Ако бъде чут отново, започва наново.';
  }

  @override
  String get journal_forgotten => 'Възелът е премахнат от дневника.';

  @override
  String journal_markLabel(String name) {
    return 'Генериран знак за $name';
  }

  @override
  String get trouble_title => 'Отстраняване на проблеми';

  @override
  String get trouble_toolSubtitle =>
      'Помощ стъпка по стъпка, когато нещо не работи';

  @override
  String get trouble_pick => 'Какъв е проблемът?';

  @override
  String get trouble_noDelivery => 'Съобщенията не се доставят';

  @override
  String get trouble_noConnect => 'Не мога да се свържа с радиото';

  @override
  String get trouble_hearNobody => 'Не чувам никого';

  @override
  String get trouble_startHere => 'Започнете оттук';

  @override
  String get trouble_resultOk => 'OK';

  @override
  String get trouble_resultProblem => 'Проблем';

  @override
  String get trouble_resultUnchecked => 'Не може да се провери';

  @override
  String get trouble_connectedNow =>
      'Вече сте свързани. Ако връзката продължава да прекъсва, стъпките по-долу пак помагат.';

  @override
  String get trouble_allOk =>
      'Всички проверки минаха. Ако пак не работи, вижте стъпките по-долу.';

  @override
  String get trouble_connected => 'Радиото ви е свързано';

  @override
  String get trouble_connectedAdvice =>
      'Първо свържете радиото: Настройки → Свързване на радио.';

  @override
  String get trouble_routes =>
      'Известни са маршрути до хората, на които пишете';

  @override
  String get trouble_routesAdvice =>
      'Съобщенията до някого без известен маршрут наводняват цялата мрежа и често не стигат. Изчакайте да изпрати сигнал или го помолете, после пишете отново.';

  @override
  String get trouble_heardRecently =>
      'Хората, на които пишете, са чути през последния ден';

  @override
  String get trouble_heardRecentlyAdvice =>
      'Някой, който не е чуван отдавна, може да е извън обхват или изключен. Съобщенията не могат да се потвърдят, докато не се върне.';

  @override
  String get trouble_neighbours => 'Радиото ви чува други възли';

  @override
  String get trouble_neighboursAdvice =>
      'Ако нищо не се чува директно, радиото не достига мрежата оттук. Повдигнете антената, качете се по-високо или се приближете до ретранслатор.';

  @override
  String get trouble_bluetooth =>
      'Bluetooth е включен и приложението може да го ползва';

  @override
  String get trouble_bluetoothAdvice =>
      'Проверете, че Bluetooth е включен и NOTORYX Core има разрешение за Bluetooth (и на Android за Устройства наблизо) в настройките.';

  @override
  String get trouble_otherApp =>
      'Друг телефон или приложение не е свързано с радиото';

  @override
  String get trouble_otherAppAdvice =>
      'Радиото говори с едно приложение наведнъж. Затворете други MeshCore приложения или изключете Bluetooth на други сдвоени телефони.';

  @override
  String get trouble_inRange => 'Радиото е включено и наблизо';

  @override
  String get trouble_inRangeAdvice =>
      'Проверете, че радиото е заредено, включено и на няколко метра. Рестартът на радиото често оправя заседнала връзка.';

  @override
  String get trouble_otherTransport => 'Опитайте друг начин за свързване';

  @override
  String get trouble_otherTransportAdvice =>
      'Ако Bluetooth продължава да се проваля, свържете се с USB кабел или през Wi-Fi (TCP), ако радиото го поддържа.';

  @override
  String get trouble_noise => 'Радиото не е заглушено от шум';

  @override
  String get trouble_noiseAdvice =>
      'Високият шумов праг скрива слабите сигнали. Отдалечете антената от електроника, зарядни и соларни контролери.';

  @override
  String get trouble_region => 'Радиото е с настройките за района ви';

  @override
  String get trouble_regionAdvice =>
      'Различна честота, честотна лента или spreading factor от местната мрежа не чува никого. Сравнете Настройки → Радио с това, което ползва районът ви.';

  @override
  String get trouble_antenna => 'Антената е поставена';

  @override
  String get trouble_antennaAdvice =>
      'Уверете се, че антената е завита здраво. Никога не предавайте без нея; това може да повреди радиото.';

  @override
  String get mesh_title => 'Състояние на мрежата';

  @override
  String get mesh_overallGood => 'Мрежата изглежда наред';

  @override
  String get mesh_overallFair => 'Мрежата работи, но с проблеми';

  @override
  String get mesh_overallPoor => 'Мрежата се затруднява';

  @override
  String get mesh_overallUnknown => 'Още няма достатъчно данни';

  @override
  String get mesh_gradeGood => 'Добро';

  @override
  String get mesh_gradeFair => 'Средно';

  @override
  String get mesh_gradePoor => 'Слабо';

  @override
  String get mesh_gradeUnknown => 'Няма данни';

  @override
  String get mesh_noise => 'Шум';

  @override
  String mesh_noiseValue(String dbm) {
    return 'Шумов праг $dbm dBm';
  }

  @override
  String get mesh_signal => 'Последен сигнал';

  @override
  String mesh_signalValue(String db) {
    return 'SNR $db dB';
  }

  @override
  String get mesh_busy => 'Заетост на канала';

  @override
  String mesh_busyValue(int percent) {
    return 'в ефир $percent% от последните 15 минути';
  }

  @override
  String get mesh_neighbours => 'Чути директно';

  @override
  String mesh_neighboursValue(int count) {
    return '$count възела за последния час';
  }

  @override
  String get mesh_delivery => 'Лични съобщения';

  @override
  String mesh_deliveryValue(int delivered, int total) {
    return '$delivered от $total доставени за последния ден';
  }

  @override
  String get mesh_tipNoise =>
      'Нещо наблизо шуми на тази честота. Отдалечете антената от електроника и зарядни.';

  @override
  String get mesh_tipSignal =>
      'Последният пакет беше слаб. Повдигнете антената или се преместете по-високо.';

  @override
  String get mesh_tipBusy =>
      'Каналът е зает. Пишете кратко и избягвайте наводнителни изпращания.';

  @override
  String get mesh_tipNeighbours =>
      'Малко възли се чуват директно. Повдигнете антената или се приближете до ретранслатор.';

  @override
  String get mesh_tipDelivery =>
      'Много съобщения не са потвърдени. Отворете неуспешно съобщение, за да видите къде е спряло.';

  @override
  String routeHealth_staleTitle(String name) {
    return 'Маршрутът до $name може да е остарял';
  }

  @override
  String routeHealth_weakTitle(String name) {
    return 'Маршрутът до $name е ненадежден';
  }

  @override
  String routeHealth_lastWorkedHours(int hours) {
    return 'последно работи преди $hours ч';
  }

  @override
  String routeHealth_lastWorkedDays(int days) {
    return 'последно работи преди $days дни';
  }

  @override
  String routeHealth_notHeard(int days) {
    return 'не е чуван от $days дни';
  }

  @override
  String routeHealth_failures(int failures, int attempts) {
    return '$failures от $attempts опита неуспешни';
  }

  @override
  String routeHealth_longPath(int hops) {
    return '$hops скока';
  }

  @override
  String get routeHealth_useFlood => 'Намери нов маршрут';

  @override
  String get routeHealth_keep => 'Запази маршрута';

  @override
  String get readiness_sos => 'Получатели на SOS';

  @override
  String get readiness_sosOk => 'SOS има към кого да изпрати.';

  @override
  String get readiness_sosBlocked =>
      'SOS няма към кого да изпрати. Добавете участници от контактите си или задайте SOS канал.';

  @override
  String get readiness_routes => 'Маршрути до участниците';

  @override
  String get readiness_routesOk => 'Известен е маршрут до всеки участник.';

  @override
  String readiness_routesMissing(String names) {
    return 'Няма известен маршрут до $names. Съобщенията ще се разпространяват наводнително, докато се научи маршрут. Изпратете им съобщение, преди да тръгнете.';
  }

  @override
  String get readiness_notifications => 'Известия';

  @override
  String get readiness_notificationsOk => 'Разрешени.';

  @override
  String get readiness_notificationsOff =>
      'Известията са изключени, така че няма да чуете отговори, отметки или сигнали.';

  @override
  String get readiness_batteryOpt => 'Оптимизация на батерията';

  @override
  String get readiness_batteryOptOk =>
      'NOTORYX Core е изключено от оптимизацията.';

  @override
  String get readiness_batteryOptOn =>
      'Android може да спре приложението във фонов режим. Изключете я в Настройки → Настройки на приложението → Известия.';

  @override
  String get readiness_blockedTitle => 'Пътуването още не може да започне';

  @override
  String readiness_warnTitle(int count) {
    return '$count неща за проверка';
  }

  @override
  String get readiness_startAnyway => 'Започни въпреки това';

  @override
  String get readiness_review => 'Прегледай';

  @override
  String get readiness_summaryReady => 'Готови за тръгване';

  @override
  String readiness_summaryWarn(int count) {
    return '$count за проверка';
  }

  @override
  String get readiness_summaryBlocked => 'SOS не може да достигне никого';

  @override
  String get coords_maidenhead => 'Локатор Maidenhead';

  @override
  String get reactions_radioTitle => 'Изпращай реакциите по радиото';

  @override
  String get reactions_radioHint =>
      'Всяка реакция е пакет в ефира. Автоматично ги пази на това устройство в европейската лента 868 MHz, където ефирното време е ограничено.';

  @override
  String get reactions_radioAuto => 'Автоматично';

  @override
  String get reactions_radioOn => 'Вкл.';

  @override
  String get reactions_radioOff => 'Изкл. (това устройство)';

  @override
  String get batteryWatch_auto => 'Проверявай автоматично';

  @override
  String get batteryWatch_autoHint =>
      'Докато има свързано радио, приложението периодично пита ретранслатора за батерията му. Той отговаря само ако сте влезли в него.';

  @override
  String get batteryWatch_interval => 'Проверка на всеки';

  @override
  String batteryWatch_hours(int hours) {
    return '$hours ч';
  }

  @override
  String get batteryWatch_budget =>
      'Най-много 6 проверки на час за всички ретранслатори, през поне 2 минути.';

  @override
  String get batteryWatch_add => 'Добави ретранслатор';

  @override
  String get batteryWatch_pick => 'Изберете ретранслатор за наблюдение';

  @override
  String get batteryWatch_noRepeaters =>
      'Все още няма ретранслатори в контактите.';

  @override
  String batteryWatch_noReply(int count) {
    return 'Няма отговор на последните $count проверки. Отворете ретранслатора и влезте отново.';
  }

  @override
  String get batteryWatch_checking => 'Проверява се…';

  @override
  String get batteryWatch_alertTitle => 'Батерия на ретранслатор';

  @override
  String batteryWatch_alertLow(String name, int percent, String volts) {
    return '$name е на $percent% ($volts V).';
  }

  @override
  String batteryWatch_alertFalling(String name, String days) {
    return 'Батерията на $name пада бързо: изтощена след около $days дни при това темпо.';
  }

  @override
  String batteryWatch_alertSilent(String name, int count) {
    return '$name не е отговорил на $count проверки на батерията.';
  }

  @override
  String get security_title => 'Сигурност';

  @override
  String get security_toolSubtitle =>
      'Заключване и шифрована история на съобщенията';

  @override
  String get appLock_title => 'Заключване на приложението';

  @override
  String get appLock_subtitle =>
      'Изисква пръстов отпечатък, лице или заключване на екрана при отваряне. Известията продължават, а SOS остава на заключения екран.';

  @override
  String get appLock_reason => 'Отключете NOTORYX Core';

  @override
  String get appLock_unlock => 'Отключи';

  @override
  String get appLock_locked => 'NOTORYX Core е заключено';

  @override
  String get appLock_unavailable =>
      'Устройството няма заключване на екрана или то не беше потвърдено.';

  @override
  String get dbEncrypt_title => 'Шифроване на историята';

  @override
  String get dbEncrypt_subtitle =>
      'Шифрова базата със съобщения на устройството с ключ в защитеното хранилище на телефона. Ако ключът се загуби, историята не може да се възстанови, затова пазете резервно копие.';

  @override
  String get dbEncrypt_on => 'Състояние: шифровано';

  @override
  String get dbEncrypt_off => 'Състояние: нешифровано';

  @override
  String get dbEncrypt_failed =>
      'Състояние: неуспешно. Историята е непроменена.';

  @override
  String get dbEncrypt_restart => 'Влиза в сила при следващото стартиране.';

  @override
  String get map_showWaypoints => 'Показвай запазените точки и маршрути';

  @override
  String get appLock_sosNoTarget =>
      'Първо отключете и изберете кой да получи вашия SOS.';

  @override
  String get notification_replyAction => 'Отговор';

  @override
  String get notification_replyHint => 'Напишете отговор';

  @override
  String get notification_markRead => 'Маркирай като прочетено';

  @override
  String get notification_you => 'Вие';

  @override
  String outbox_waiting(int count) {
    return 'Чакат радиото: $count';
  }

  @override
  String get outbox_cantQueue =>
      'Все още няма свързано радио, затова това не може да се запази за по-късно.';

  @override
  String get chat_forward => 'Препрати';

  @override
  String get forward_title => 'Препрати до';

  @override
  String get schedule_tooltip => 'Задръжте, за да изпратите по-късно';

  @override
  String schedule_for(String time) {
    return 'Изпраща се $time';
  }

  @override
  String get schedule_pastTime => 'Изберете бъдещ час.';

  @override
  String get report_open => 'Изпрати доклад';

  @override
  String get report_title => 'Полеви доклад';

  @override
  String get report_salute => 'SALUTE (какво видяхте)';

  @override
  String get report_nineLine => '9-Line (медицинска евакуация)';

  @override
  String get report_send => 'Изпрати доклада';

  @override
  String report_parts(int count) {
    return 'Брой съобщения: $count';
  }

  @override
  String get report_sent => 'Докладът е изпратен';

  @override
  String get contacts_addTooltip => 'Добавяне на контакт';

  @override
  String get dbEncrypt_covers =>
      'Обхваща и контакти, ключове на канали, точки, запазени маршрути, чернови и чакащи съобщения.';

  @override
  String get auto_title => 'Автоматизация';

  @override
  String get auto_add => 'Добавяне на правило';

  @override
  String get auto_intro =>
      'Правилата работят само докато приложението е отворено. Всяко се задейства, когато условието му стане вярно, най-много веднъж на 15 минути. Правилата, които изпращат съобщения, са ограничени общо до 3 изпращания на 10 минути и са означени като автоматични.';

  @override
  String get auto_trigBattery => 'Батерията на радиото падне под';

  @override
  String get auto_trigTime => 'Всеки ден в';

  @override
  String get auto_trigEnter => 'Вляза в зона';

  @override
  String get auto_trigLeave => 'Изляза от зона';

  @override
  String get auto_trigHeard => 'Възел се чуе отново';

  @override
  String get auto_trigQuiet => 'Възел замлъкне';

  @override
  String auto_edit(String name) {
    return 'Редактиране на $name';
  }

  @override
  String get auto_new => 'Ново правило';

  @override
  String get auto_editTitle => 'Редактиране на правило';

  @override
  String get auto_delete => 'Изтриване на правило';

  @override
  String get auto_needName => 'Дайте име на правилото.';

  @override
  String get auto_needArea => 'Въведете географска ширина и дължина на зоната.';

  @override
  String get auto_needNode => 'Изберете възел.';

  @override
  String get auto_needMessage => 'Напишете съобщението.';

  @override
  String get auto_needTarget => 'Изберете получател.';

  @override
  String get auto_name => 'Име на правилото';

  @override
  String get auto_when => 'Кога';

  @override
  String auto_below(int percent) {
    return 'Под $percent%';
  }

  @override
  String get auto_time => 'Час';

  @override
  String get auto_latitude => 'Ширина';

  @override
  String get auto_longitude => 'Дължина';

  @override
  String get auto_usePosition => 'Използвай позицията на радиото';

  @override
  String auto_radius(int meters) {
    return 'Радиус: $meters м';
  }

  @override
  String get auto_node => 'Възел';

  @override
  String auto_heardWithin(int minutes) {
    return 'Смята се за чут в рамките на $minutes минути';
  }

  @override
  String get auto_notify => 'Уведоми ме';

  @override
  String get auto_send => 'Изпрати съобщение';

  @override
  String get auto_sendTo => 'Изпрати до';

  @override
  String get auto_message => 'Съобщение';

  @override
  String get auto_save => 'Запазване';

  @override
  String get auto_entry => 'Правила за автоматизация';

  @override
  String get auto_entrySub =>
      'Задействане по батерия, час, зона, възел и съобщения; И/ИЛИ';

  @override
  String get auto_trigMessage => 'Пристига съобщение';

  @override
  String get auto_actJoin => 'Присъединяване към хаштаг канал';

  @override
  String get auto_actSound => 'Пусни звук';

  @override
  String get auto_actWebhook => 'Извикай webhook';

  @override
  String get auto_outDone => 'Готово';

  @override
  String get auto_outNotConnected => 'Радиото не е свързано';

  @override
  String get auto_outNoTarget => 'Липсва получател или адрес';

  @override
  String get auto_outWebOff => 'Уеб заявките са изключени';

  @override
  String get auto_outWebFailed => 'Уеб заявката е неуспешна';

  @override
  String get auto_outNoSlot => 'Няма свободно място за канал';

  @override
  String get auto_outFailed => 'Неуспех';

  @override
  String get auto_anyone => 'Всеки';

  @override
  String get auto_webSwitch => 'Разреши уеб заявки (webhooks)';

  @override
  String get auto_webSwitchSub =>
      'Изключено по подразбиране. Webhook действията изискват интернет и се пропускат, докато това е изключено. Всичко останало работи само по радио.';

  @override
  String get auto_andJoin => ' и ';

  @override
  String get auto_orJoin => ' или ';

  @override
  String get auto_needsInternet => 'Изисква интернет';

  @override
  String get auto_recent => 'Последни изпълнения';

  @override
  String get auto_needCondition => 'Добавете поне едно условие.';

  @override
  String get auto_needAction => 'Добавете поне едно действие.';

  @override
  String get auto_conditions => 'Условия';

  @override
  String get auto_actions => 'Действия';

  @override
  String get auto_addCondition => 'Добави условие';

  @override
  String get auto_addAction => 'Добави действие';

  @override
  String auto_remove(String item) {
    return 'Премахни $item';
  }

  @override
  String get auto_combine => 'Изпълни правилото, когато';

  @override
  String get auto_combineAny => 'Някое (ИЛИ)';

  @override
  String get auto_combineAll => 'Всички (И)';

  @override
  String get auto_combineAnyHint =>
      'Изпълнява се, когато настъпи някое от условията.';

  @override
  String get auto_combineAllHint =>
      'Изпълнява се, когато настъпи едно условие и всички останали са в сила в този момент, напр. „в 18:00 И батерия под 30%“.';

  @override
  String get auto_editCondition => 'Условие';

  @override
  String get auto_editAction => 'Действие';

  @override
  String get auto_done => 'Готово';

  @override
  String get auto_contains => 'Съобщението съдържа (по избор)';

  @override
  String get auto_from => 'От';

  @override
  String get auto_do => 'Направи';

  @override
  String get auto_webhookHint =>
      'Изисква интернет. Изпраща името на правилото, час, батерия, възел и текст като JSON. Работи само докато уеб заявките са разрешени.';

  @override
  String get auto_webhookUrl => 'Адрес на webhook (https://…)';

  @override
  String get auto_channelName => 'Хаштаг канал, напр. #туризъм';

  @override
  String get auto_needChannel => 'Въведете името на канала.';

  @override
  String get auto_needUrl => 'Въведете уеб адрес, започващ с https://';

  @override
  String auto_placeholders(String list) {
    return 'Можете да използвате $list';
  }

  @override
  String get teamSetup_title => 'Настройка на екип';

  @override
  String get teamSetup_toolSub =>
      'Споделяне на настройки на радиото, канали и маршрути';

  @override
  String get teamSetup_share => 'Споделяне';

  @override
  String get teamSetup_receive => 'Получаване';

  @override
  String get teamSetup_warning =>
      'Това включва ключове на канали. Всеки с този файл или QR код и паролата може да чете тези канали. Кажете паролата лично или по друг начин, никога заедно с файла.';

  @override
  String get teamSetup_radio => 'Настройки на радиото';

  @override
  String get teamSetup_channels => 'Канали и техните ключове';

  @override
  String get teamSetup_notPublic => 'Без публичния канал';

  @override
  String get teamSetup_places => 'Точки и маршрути';

  @override
  String get teamSetup_passHint => 'Парола (поне 12 знака)';

  @override
  String get teamSetup_create => 'Създаване';

  @override
  String get teamSetup_tooBig =>
      'Твърде много за QR код. Споделете го като файл.';

  @override
  String get teamSetup_shareFile => 'Споделяне като файл';

  @override
  String get teamSetup_scanTitle => 'Сканиране на настройка на екип';

  @override
  String get teamSetup_wrongPass => 'Грешна парола или повреден файл.';

  @override
  String get teamSetup_notFile => 'Това не е валиден екипен файл.';

  @override
  String get teamSetup_openFile => 'Отваряне на файл';

  @override
  String get teamSetup_scanQr => 'Сканиране на QR код';

  @override
  String get teamSetup_pass => 'Парола';

  @override
  String get teamSetup_open => 'Отваряне';

  @override
  String teamSetup_channelsList(String names) {
    return 'Канали: $names';
  }

  @override
  String teamSetup_placesCount(int waypoints, int routes) {
    return 'Точки: $waypoints, маршрути: $routes';
  }

  @override
  String teamSetup_radioDetail(String details) {
    return 'Настройки на радиото: $details';
  }

  @override
  String get teamSetup_radioWarn =>
      'Изключено по подразбиране. Проверете дали са законни при вас. Друга честота ви изважда от текущата мрежа.';

  @override
  String get teamSetup_connectFirst =>
      'Свържете радио, за да добавите канали или промените настройки.';

  @override
  String get teamSetup_apply => 'Прилагане';

  @override
  String teamSetup_done(String summary) {
    return 'Готово: $summary.';
  }

  @override
  String teamSetup_stopped(String summary, String error) {
    return 'Спряно по средата ($summary): $error';
  }

  @override
  String teamSetup_added(int count) {
    return 'Добавени канали: $count';
  }

  @override
  String teamSetup_addedSkipped(int count, int left) {
    return 'Добавени канали: $count. Вече налични или без място: $left';
  }

  @override
  String get teamSetup_radioChanged => 'настройките на радиото са променени';

  @override
  String get botUi_replyHint =>
      'Кратките отговори пестят ефирно време. Максимум 140 байта с етикета на бота.';

  @override
  String get botUi_shorterReply =>
      'Въведете по-кратък отговор, който не е празен.';

  @override
  String get botUi_addRule => 'Добавяне на правило за отговор';

  @override
  String get botUi_editRule => 'Редактиране на правило';

  @override
  String get botUi_trigger => 'Команда или ключова дума';

  @override
  String get botUi_reply => 'Отговор';

  @override
  String get botUi_matchAnywhere => 'Ключовата дума навсякъде';

  @override
  String get botUi_matchHint =>
      'Изключено означава точно съвпадение без значение от регистъра.';

  @override
  String get botUi_from => 'От';

  @override
  String get botUi_anyContact => 'Всеки разрешен контакт';

  @override
  String get botUi_prevContact => 'Предишно избран контакт';

  @override
  String get botUi_priority =>
      'Включените вградени команди са с предимство. Правилата се изпълняват по реда в списъка.';

  @override
  String get botUi_needTrigger =>
      'Въведете команда и кратък отговор, който не е празен.';

  @override
  String get botUi_title => 'Режим на бот NOTORYX';

  @override
  String get botUi_mode => 'Режим на бот';

  @override
  String get botUi_loading => 'Зареждане на настройките…';

  @override
  String get botUi_off => 'Изключено';

  @override
  String get botUi_onDm => 'Включено — слуша лични съобщения';

  @override
  String botUi_onDmChannels(int count) {
    return 'Включено — слуша лични съобщения и канали: $count';
  }

  @override
  String get botUi_onWaiting => 'Включено — чака връзка с радио';

  @override
  String get botUi_intro =>
      'Безплатно и локално. Работи, докато NOTORYX Core е отворено и свързано с радиото. Заспиване на телефона или затваряне на приложението може да спре отговорите. Кешираните съобщения и натрупаните при свързване се пренебрегват. Отговорите използват обичайната опашка.';

  @override
  String get botUi_away => 'Автоматичен отговор при отсъствие';

  @override
  String get botUi_awayReply => 'Отговор при отсъствие';

  @override
  String get botUi_info => 'Информация за възел / група';

  @override
  String get botUi_infoReply => 'Информационен отговор';

  @override
  String get botUi_checkIn => 'Отговор за чекиране';

  @override
  String get botUi_commands => 'Команди';

  @override
  String get botUi_allowWhere => 'Разреши отговори за местоположение where';

  @override
  String get botUi_whereHint =>
      'Споделя обявените координати на радиото с разрешени контакти. Може да са остарели. Изключено по подразбиране.';

  @override
  String get botUi_custom => 'Персонални команди и правила за ключови думи';

  @override
  String get botUi_airtime => 'Контрол на ефирното време';

  @override
  String get botUi_cooldown => 'Пауза за контакт';

  @override
  String botUi_minutes(int count) {
    return '$count минути';
  }

  @override
  String get botUi_maxReplies =>
      'Максимум отговори на минута (всички контакти)';

  @override
  String get botUi_allowed => 'Разрешени контакти';

  @override
  String get botUi_allowedHint =>
      'Без избор означава всички известни контакти.';

  @override
  String get botUi_recent => 'Скорошна дейност (тази сесия)';

  @override
  String get botUi_noReplies => 'Все още няма отговори от бота.';

  @override
  String get a11y_jumpToBottom => 'Към последното съобщение';

  @override
  String a11y_cluster(int count) {
    return 'Възли тук: $count. Увеличаване';
  }

  @override
  String get a11y_wardrivePing => 'Подробности за пинга';

  @override
  String get a11y_receivedImage => 'Получена снимка';

  @override
  String get a11y_imagePreview => 'Преглед на снимката';

  @override
  String get rcli_title => 'Да се разреши ли отдалечен команден ред?';

  @override
  String rcli_warning(String name) {
    return '$name ще може да изпълнява всякакви команди на радиото ви през мрежата: да сменя името, настройките на радиото и паролите или да го рестартира. Разрешавайте само на хора, на които имате доверие.';
  }

  @override
  String get rcli_allow => 'Разреши';

  @override
  String get rcli_toggle => 'Разреши отдалечен команден ред';

  @override
  String get rcli_toggleHint =>
      'Позволява на този контакт да изпълнява всякакви команди на радиото ви, включително смяна на настройки. MeshCore v1.18+.';

  @override
  String rcli_toggleBlocked(String command) {
    return 'Позволява на този контакт да изпълнява всякакви команди на радиото ви. Последно блокирана: „$command“.';
  }

  @override
  String get rcli_menu => 'Команден ред на неговото радио';

  @override
  String rcli_runsOn(String name) {
    return 'Работи на радиото на $name, само ако ви е разрешил отдалечен команден ред (MeshCore v1.18+). Без отговор означава блокирано или недоставено.';
  }

  @override
  String get bk_title => 'Шифровано резервно копие';

  @override
  String get bk_intro =>
      'Запазва криптирано копие на настройките, контактите, ключовете на каналите, точките и черновите, а по избор и историята на съобщенията. Офлайн карти, снимки и фърмуер на радиото не се включват.';

  @override
  String get bk_keep =>
      'Пазете паролата отделно. Изгубена парола не може да се възстанови.';

  @override
  String get bk_pass => 'Парола (12+ знака)';

  @override
  String get bk_confirm => 'Потвърдете паролата';

  @override
  String get bk_working => 'Обработва се…';

  @override
  String get bk_save => 'Запази шифровано копие';

  @override
  String get bk_mismatch => 'Използвайте поне 12 знака и съвпадащи пароли.';

  @override
  String get bk_done =>
      'Копието е готово. Пазете файла и паролата на сигурно място.';

  @override
  String get bk_share => 'Сподели резервното копие';

  @override
  String get bk_saved =>
      'Резервното копие е запазено. Пазете файла и паролата на сигурно място.';

  @override
  String get bk_cancelled => 'Резервното копие не беше запазено.';

  @override
  String get bk_failed =>
      'Копието не можа да се експортира. Данните ви не са променени.';

  @override
  String get bk_restoreTitle => 'Възстановяване на копие';

  @override
  String get bk_restorePass => 'Парола на копието';

  @override
  String get bk_choose => 'Изберете файл с копие';

  @override
  String get bk_cantOpen => 'Файлът не може да се отвори.';

  @override
  String get bk_wrongPass =>
      'Грешна парола или невалидно копие. Нищо не е променено.';

  @override
  String get bk_confirmTitle => 'Да се възстанови ли това копие?';

  @override
  String bk_confirmBody(int count) {
    return 'Това заменя $count запазени настройки на това устройство, включително контакти, ключове на канали и точки, с тези от резервното копие. Действието не може да бъде отменено.';
  }

  @override
  String get bk_restore => 'Възстанови';

  @override
  String bk_restored(int count) {
    return 'Възстановени настройки: $count. Затворете напълно приложението и го отворете отново.';
  }

  @override
  String get bk_partial =>
      'Възстановяването спря по средата; някои настройки може да са променени. Опитайте отново.';

  @override
  String get bk_history => 'Включи историята на съобщенията';

  @override
  String get bk_historyHint =>
      'Лични и канални съобщения за всяко радио. Файлът ще е по-голям.';

  @override
  String get bk_tooLarge =>
      'Резервното копие е твърде голямо. Изключете историята на съобщенията и опитайте отново.';

  @override
  String bk_confirmHistory(int count) {
    return 'Освен това добавя до $count съобщения към историята. Съобщенията, които вече са на устройството, се запазват.';
  }

  @override
  String bk_restoredHistory(int count) {
    return 'Добавени са $count съобщения към историята.';
  }

  @override
  String get sosSetup_noPeople =>
      'Все още няма хора в контактите ви. Ще се появят, когато някой сподели контакта си или чуете обявата му.';

  @override
  String get sosSetup_channel => 'SOS отива и в канал';

  @override
  String get sosSetup_channelHint => 'Всички в този канал ще видят вашия SOS.';

  @override
  String get sosSetup_none => 'Няма';

  @override
  String get trail_safety =>
      'Данни за пътеки © сътрудници на OpenStreetMap. Може да са непълни или остарели. Маршрутите не се проверяват за безопасност или проходимост, затова не ги използвайте като единствена навигация.';

  @override
  String get ant_title => 'Покритие на антената';

  @override
  String get ant_placeHint =>
      'Задръжте върху картата, за да поставите антената.';

  @override
  String get ant_fromRadio =>
      'Антената е на позицията на радиото ви. Задръжте върху картата, за да я преместите.';

  @override
  String get ant_placed =>
      'Антената е поставена на картата. Задръжте, за да я преместите.';

  @override
  String get ant_height => 'Височина на антената';

  @override
  String get ant_radius => 'Радиус';

  @override
  String get ant_checking => 'Проверка на терена…';

  @override
  String get ant_estimate => 'Оценка на покритието';

  @override
  String get ant_noTerrain =>
      'Височините на терена не можаха да се заредят. Първия път е нужен интернет.';

  @override
  String get ant_legendSignal =>
      'Големи зелени точки: силен сигнал. Малки оранжеви: на границата. Груба оценка от терена и настройките на радиото, с антени 2 dBi. Дърветата и сградите не са включени, затова реалният обхват често е по-малък.';

  @override
  String get ant_legendLos =>
      'Свържете радио за оценка на сигнала. Зелените точки имат пряка видимост до ръчно радио (1,5 м). Груба оценка, не гаранция.';

  @override
  String ant_losSummary(int percent, String km) {
    return 'Пряка видимост до $percent% от точките • най-далеч $km км';
  }

  @override
  String ant_signalSummary(int strong, int marginal, String km) {
    return 'Оценен сигнал: силен в $strong% от района, на границата в $marginal%, използваем до $km км.';
  }

  @override
  String rp_title(String name) {
    return 'Мрежови настройки за $name';
  }

  @override
  String rp_mostNodes(String summary) {
    return 'Повечето възли тук използват $summary. Радиото ви е настроено различно и може да не ги чувате.';
  }

  @override
  String rp_mostNodesCount(int count, String summary) {
    return 'Повечето възли тук ($count на картата на MeshCore) използват $summary. Радиото ви е настроено различно и може да не ги чувате.';
  }

  @override
  String rp_localMesh(String summary) {
    return 'Местната мрежа използва $summary. Радиото ви е настроено различно и може да не я чувате.';
  }

  @override
  String get rp_notNow => 'Не сега';

  @override
  String get rp_review => 'Преглед';

  @override
  String rp_useTitle(String name) {
    return 'Да се използват ли настройките за $name?';
  }

  @override
  String get rp_already => 'Радиото ви вече използва тези настройки.';

  @override
  String get rp_fromMap =>
      'Подадено от собственици на възли в картата на MeshCore, непроверено в ефир.';

  @override
  String rp_updated(String date) {
    return 'Обновено $date. След смяната ще чувате само радиа със същите настройки.';
  }

  @override
  String get rp_powerOnly => 'Мощността на предавателя не се променя.';

  @override
  String get rp_powerHash =>
      'Мощността на предавателя и размерът на хеша на пътя не се променят.';

  @override
  String get rp_apply => 'Приложи към радиото';

  @override
  String rp_setTo(String name) {
    return 'Радиото е настроено за $name.';
  }

  @override
  String rp_failed(String error) {
    return 'Радиото не можа да се промени: $error';
  }

  @override
  String get rp_noArea => 'Няма район от списъка наблизо.';

  @override
  String get rp_noLonger => 'Избраният район вече не е в списъка.';

  @override
  String get rp_autoPrefix => 'Авто: ';

  @override
  String get rp_tileTitle => 'Местни мрежови настройки';

  @override
  String get rp_automatic => 'Автоматично';

  @override
  String get rp_autoSub => 'По позицията на радиото или телефона';

  @override
  String get rp_mapSuffix => 'картата на MeshCore';

  @override
  String get rp_savedList =>
      'Използва се запазеният списък. Обновява се от GitLab при връзка.';

  @override
  String rp_checked(String time) {
    return 'Списъкът е проверен в $time. Райони се добавят чрез pull request.';
  }

  @override
  String get sh_title => 'Споделяне на контакт';

  @override
  String get sh_hint =>
      'Изпраща името и публичния ключ като връзка, с която всеки може да го добави.';

  @override
  String get sh_you => 'Това сте вие.';

  @override
  String get sh_already => 'Вече е в контактите ви.';

  @override
  String get sh_adding => 'Добавяне…';

  @override
  String get sh_add => 'Добави контакт';

  @override
  String sh_added(String name) {
    return '$name е добавен.';
  }

  @override
  String sh_addFailed(String name, String error) {
    return '$name не можа да се добави: $error';
  }

  @override
  String get tr_needArea => 'Първо изтеглете район, който съдържа двете точки.';

  @override
  String get tr_startFar => 'Началото е на повече от 500 м от позната пътека.';

  @override
  String get tr_endFar => 'Краят е на повече от 500 м от позната пътека.';

  @override
  String get tr_notJoined => 'Няма познати пътеки, които свързват тези точки.';

  @override
  String get tr_damaged =>
      'Данните за този район са повредени. Изтрийте го и го изтеглете отново.';

  @override
  String tr_zoomIn(int max, int current) {
    return 'Увеличете: районът може да е до $max км², а този изглед е $current км².';
  }

  @override
  String get tr_downloading => 'Изтегляне на пътеки…';

  @override
  String tr_saved(String size) {
    return 'Запазени са $size пътеки.';
  }

  @override
  String get tr_tooLarge => 'Увеличете към по-малък район.';

  @override
  String get tr_full =>
      'Хранилището за пътеки е пълно (500 MB). Първо изтрийте район.';

  @override
  String get tr_noTrails => 'В този изглед няма пътеки.';

  @override
  String get tr_failed =>
      'Изтеглянето не успя. Сървърът за карти може да е зает; опитайте по-късно.';

  @override
  String tr_routeName(String distance) {
    return 'Маршрут по пътеки $distance';
  }

  @override
  String get tr_savedRoute => 'Запазено в маршрутите ви.';

  @override
  String get tr_areas => 'Изтеглени райони';

  @override
  String tr_used(String size) {
    return 'Използвани $size от 500 MB';
  }

  @override
  String tr_deleteArea(String name) {
    return 'Изтриване на $name';
  }

  @override
  String get tr_title => 'Маршрути по пътеки';

  @override
  String get tr_search => 'Търсене на места';

  @override
  String get tr_start => 'Начало на маршрута';

  @override
  String get tr_end => 'Край на маршрута';

  @override
  String tr_route(String distance) {
    return 'Маршрут: $distance по познати пътеки.';
  }

  @override
  String get tr_tapStart => 'Докоснете картата за начало, после за край.';

  @override
  String get tr_tapEnd => 'Докоснете картата за края.';

  @override
  String get tr_download => 'Изтегли този изглед';

  @override
  String get tr_save => 'Запази маршрута';

  @override
  String get tr_searchLabel => 'Търсене в изтеглените места';

  @override
  String get tr_searchHelp =>
      'Върхове, начала на пътеки, вода, хижи, селища и вашите точки. Избраното става следващата точка от маршрута.';

  @override
  String get tr_nothing =>
      'Нищо не е намерено. Търсенето обхваща само изтеглени райони, а запазените преди търсенето на места трябва да се изтеглят отново.';

  @override
  String get tr_toolSub => 'Офлайн маршрути по изтеглени пътеки';

  @override
  String get place_peak => 'Връх';

  @override
  String get place_pass => 'Седловина';

  @override
  String get place_spring => 'Извор';

  @override
  String get place_hut => 'Хижа';

  @override
  String get place_campsite => 'Къмпинг';

  @override
  String get place_viewpoint => 'Гледка';

  @override
  String get place_shelter => 'Заслон';

  @override
  String get place_trailhead => 'Начало на пътека';

  @override
  String get place_town => 'Селище';

  @override
  String get place_locality => 'Местност';

  @override
  String get place_waypoint => 'Запазена точка';

  @override
  String get sentinel_title => 'Модерация на общността';

  @override
  String get sentinel_toolSubtitle =>
      'Докладвайте спам на модераторите на NOTORYX и вижте отбелязаните възли';

  @override
  String get sentinel_intro =>
      'Сигналите отиват при модераторите на NOTORYX, които преглеждат всеки поотделно. Одобрените забрани се връщат като препоръчителен списък: отбелязаните възли получават етикет и нищо в мрежата не се блокира.';

  @override
  String get sentinel_enable => 'Използване на модерация на общността';

  @override
  String get sentinel_enableSub =>
      'Изключено по подразбиране. Докато е изключено, NOTORYX никога не се свързва със службата за модерация.';

  @override
  String get sentinel_hide => 'Скриване на съобщения от отбелязани податели';

  @override
  String get sentinel_hideSub =>
      'Само съобщения в канали. Можете да го изключите по всяко време.';

  @override
  String sentinel_synced(String time) {
    return 'Списъкът със забрани е обновен $time';
  }

  @override
  String get sentinel_neverSynced => 'Списъкът със забрани още не е изтеглен';

  @override
  String sentinel_flaggedCount(int count) {
    return 'Отбелязани възли: $count';
  }

  @override
  String sentinel_queued(int count) {
    return 'Сигнали, чакащи изпращане: $count';
  }

  @override
  String get sentinel_refresh => 'Обнови сега';

  @override
  String get sentinel_yourNode => 'Вашият възел';

  @override
  String get sentinel_yourNodeClear => 'Вашият възел не е отбелязан.';

  @override
  String sentinel_yourNodeFlagged(String caseRef) {
    return 'Вашият възел е отбелязан (случай $caseRef). Ако е грешка, можете да обжалвате.';
  }

  @override
  String get sentinel_yourNodeUnknown =>
      'Свържете радио, за да проверите възела си.';

  @override
  String get sentinel_appealPending => 'Жалбата ви се разглежда.';

  @override
  String get sentinel_appeal => 'Обжалване';

  @override
  String get sentinel_appealOther => 'Обжалване по номер на случай';

  @override
  String get sentinel_yourReports => 'Последните ви сигнали';

  @override
  String get sentinel_stateReview => 'Преглежда се от модераторите';

  @override
  String get sentinel_stateClosed => 'Затворен от модераторите';

  @override
  String get sentinel_report => 'Докладване на модераторите';

  @override
  String sentinel_reportTitle(String name) {
    return 'Докладване на $name';
  }

  @override
  String get sentinel_reasonSpam => 'Спам или реклама';

  @override
  String get sentinel_reasonFlooding => 'Претоварване на мрежата';

  @override
  String get sentinel_reasonAbuse => 'Тормоз или обиди';

  @override
  String get sentinel_reasonImpersonation => 'Представяне за друг';

  @override
  String get sentinel_reasonOther => 'Друго';

  @override
  String get sentinel_note => 'Подробности (по избор)';

  @override
  String get sentinel_includeMessage => 'Включване на това съобщение';

  @override
  String get sentinel_sends =>
      'Изпраща ID и име на възела, причината ви и, ако е отметнато, това съобщение. Не вашето име, ключ или местоположение.';

  @override
  String get sentinel_send => 'Изпрати сигнал';

  @override
  String sentinel_sent(String caseRef) {
    return 'Сигналът е изпратен ($caseRef)';
  }

  @override
  String get sentinel_queuedOne =>
      'Няма връзка. Сигналът ще бъде изпратен по-късно.';

  @override
  String sentinel_rejected(String message) {
    return 'Сигналът не е приет: $message';
  }

  @override
  String get sentinel_offPrompt => 'Включване на модерацията на общността?';

  @override
  String get sentinel_turnOn => 'Включи';

  @override
  String get sentinel_flagged => 'Отбелязан';

  @override
  String sentinel_flaggedHint(String caseRef) {
    return 'Отбелязан от модераторите на NOTORYX (случай $caseRef). Само препоръка.';
  }

  @override
  String get sentinel_caseRef => 'Номер на случай (SNT-1234)';

  @override
  String get sentinel_statement => 'Защо забраната трябва да бъде отменена?';

  @override
  String get sentinel_contact =>
      'Контакт (по избор, виждат го само модераторите)';

  @override
  String get sentinel_appealSend => 'Изпрати жалба';

  @override
  String get sentinel_appealReceived =>
      'Жалбата е изпратена. Модератор ще я прегледа.';

  @override
  String get sentinel_appealUnknown => 'Няма случай в MeshCore с този номер.';

  @override
  String get sentinel_appealNotOpen =>
      'Този случай няма активна забрана или вече има чакаща жалба.';

  @override
  String get sentinel_appealTooMany =>
      'Твърде много жалби. Опитайте отново след минута.';

  @override
  String get sentinel_failed =>
      'Службата за модерация е недостъпна. Опитайте по-късно.';

  @override
  String get privacy_netSentinel =>
      'Модерация: само ако включите модерацията на общността. Списъкът със забрани и изпратените от вас сигнали или жалби отиват при модераторите на NOTORYX чрез sentinel-relay.meshmayhem.org.';

  @override
  String get mapTrust_favoritesOnly => 'Само любими';

  @override
  String get mapTrust_favoritesOnlyHint => 'Скрий всички възли без звезда';

  @override
  String get topology_flows => 'Потоци';

  @override
  String get topology_network => 'Мрежа';

  @override
  String get topology_hint =>
      'Пръстените показват броя скокове от вас в центъра. По-дебелите линии са пренесли повече съобщения, по-големите точки са препредали повече. Докоснете точка, за да видите повторителя.';

  @override
  String topology_semantics(int repeaters, int rings) {
    return 'Мрежова диаграма. $repeaters повторителя на $rings пръстена около вас.';
  }

  @override
  String get zones_title => 'Сигнали за зони и пътеки';

  @override
  String get zones_toolSubtitle =>
      'Сигнал, когато някой влезе в зона или излезе от нея, или се отклони от пътека';

  @override
  String get zones_enabled => 'Сигналите са включени';

  @override
  String get zones_enabledHint =>
      'Използва позициите от обявите, които радиото чува, така че сигналът е толкова актуален, колкото последната обява.';

  @override
  String get zones_watch => 'Следи';

  @override
  String get zones_scopeFavorites => 'Любими';

  @override
  String get zones_scopeEveryone => 'Всички';

  @override
  String get zones_includeSelf => 'И моето радио';

  @override
  String get zones_zones => 'Зони';

  @override
  String get zones_none =>
      'Още няма зони. Добавете около лагер, начало на пътека или място за среща.';

  @override
  String get zones_add => 'Добави зона';

  @override
  String get zones_edit => 'Редактирай зона';

  @override
  String get zones_name => 'Име';

  @override
  String get zones_defaultName => 'Зона';

  @override
  String get zones_center => 'Център';

  @override
  String get zones_centerMyRadio => 'Позицията на моето радио';

  @override
  String zones_centerWaypoint(String name) {
    return 'Точка: $name';
  }

  @override
  String get zones_noCenter =>
      'Радиото няма позиция и няма точки. Първо задайте позиция или запазете точка.';

  @override
  String zones_radius(String distance) {
    return 'Радиус: $distance';
  }

  @override
  String get zones_alertOn => 'Сигнал при';

  @override
  String get zones_onEnter => 'Влизане';

  @override
  String get zones_onLeave => 'Излизане';

  @override
  String get zones_onBoth => 'И двете';

  @override
  String get zones_delete => 'Изтрий зона';

  @override
  String zones_full(int count) {
    return 'Можете да имате до $count зони.';
  }

  @override
  String get zones_trail => 'Пътека';

  @override
  String get zones_trailNone => 'Не се следи пътека';

  @override
  String get zones_trailHint =>
      'Изберете маршрут от точки или записан трак. Всеки следен, който се отдалечи повече от лимита, предизвиква сигнал.';

  @override
  String zones_offTrailLimit(String distance) {
    return 'Извън пътеката след $distance';
  }

  @override
  String get zones_you => 'Вие';

  @override
  String zones_trackName(String date, String km) {
    return 'Трак $date · $km км';
  }

  @override
  String zones_alertEnteredTitle(String zone) {
    return 'Влизане в $zone';
  }

  @override
  String zones_alertEnteredBody(String name, String zone) {
    return '$name е в $zone.';
  }

  @override
  String zones_alertLeftTitle(String zone) {
    return 'Излизане от $zone';
  }

  @override
  String zones_alertLeftBody(String name, String zone) {
    return '$name излезе от $zone.';
  }

  @override
  String get zones_alertOffTrailTitle => 'Извън пътеката';

  @override
  String zones_alertOffTrailBody(String name, String distance, String trail) {
    return '$name е на $distance от $trail.';
  }

  @override
  String get fw_title => 'Обнови фърмуера';

  @override
  String get fw_unknownVersion => 'Версията на фърмуера още не е съобщена';

  @override
  String fw_updateAvailable(String version) {
    return 'Има по-нов companion фърмуер: $version';
  }

  @override
  String get fw_upToDate => 'Това радио е с най-новия companion фърмуер.';

  @override
  String get fw_checkFailed => 'Проверката не успя. Може би сте офлайн.';

  @override
  String get fw_checkLatest => 'Провери за последна версия';

  @override
  String get fw_checkPrivacy =>
      'Проверката пита GitHub за списъка с версии на MeshCore. Нищо за радиото ви не се изпраща.';

  @override
  String get fw_stepsTitle => 'Как да обновите';

  @override
  String get fw_step1 =>
      'Първо направете резервно копие. Обновяването може да нулира настройките и контактите.';

  @override
  String get fw_backup => 'Шифровано копие';

  @override
  String get fw_step2 =>
      'На компютър с Chrome или Edge отворете официалния уеб флашър на MeshCore и свържете радиото през USB.';

  @override
  String get fw_openFlasher => 'Отвори уеб флашъра';

  @override
  String get fw_copyLink => 'Копирай връзката';

  @override
  String get fw_linkCopied => 'Връзката е копирана';

  @override
  String get fw_step3 =>
      'Изберете точната си платка, после Companion фърмуер според връзката (Bluetooth, USB или Wi-Fi). Фърмуер за ретранслатор или room server не работи с това приложение.';

  @override
  String get fw_step4 =>
      'След края се свържете отново тук. Ако настройките са нулирани, възстановете копието.';

  @override
  String get fw_cautionTitle => 'Преди да започнете';

  @override
  String get fw_caution =>
      'Заредете радиото и не изключвайте кабела до края. Ако обновяването се провали, радиото обикновено се възстановява с повторно флашване през USB. Това приложение никога не флашва фърмуер само.';

  @override
  String get fw_open => 'Как да обновите фърмуера';

  @override
  String get idKey_title => 'Резервно копие на ключа';

  @override
  String get idKey_tileSubtitle =>
      'Запазване или възстановяване на частния ключ';

  @override
  String get idKey_explainer =>
      'Самоличността на радиото е неговият частен ключ. Пазете копие, за да я пренесете на друго радио или да я върнете след нулиране. Контактите ви ще продължат да ви разпознават.';

  @override
  String get idKey_backupLabel => 'Запазване';

  @override
  String get idKey_showKey => 'Покажи частния ключ';

  @override
  String get idKey_showConfirmTitle => 'Да се покаже ли частният ключ?';

  @override
  String get idKey_showConfirmBody =>
      'Всеки, който види ключа, може да чете личните ви съобщения и да пише от ваше име. Показвайте го само насаме.';

  @override
  String get idKey_show => 'Покажи';

  @override
  String get idKey_copy => 'Копирай ключа';

  @override
  String get idKey_copied =>
      'Ключът е копиран. Пазете го на сигурно място и изчистете клипборда.';

  @override
  String get idKey_importLabel => 'Възстановяване';

  @override
  String get idKey_importHint => 'Поставете частен ключ от 128 hex знака';

  @override
  String get idKey_importInvalid => 'Ключът е точно 128 hex знака (0–9, a–f).';

  @override
  String get idKey_importButton => 'Замени самоличността';

  @override
  String get idKey_importConfirmTitle =>
      'Да се замени ли самоличността на радиото?';

  @override
  String get idKey_importConfirmBody =>
      'Радиото приема самоличността от този ключ. Текущият ключ се губи завинаги, ако не сте го запазили.';

  @override
  String get idKey_importDone => 'Самоличността е заменена.';

  @override
  String get idKey_warning =>
      'Никога не споделяйте този ключ. Който го има, може да чете личните ви съобщения и да се представя за вас.';

  @override
  String get idKey_errNotConnected => 'Първо свържете радио.';

  @override
  String get idKey_errTimeout => 'Радиото не отговори. Опитайте отново.';

  @override
  String get idKey_errDisabled =>
      'Фърмуерът на това радио е с изключено копиране на ключа.';

  @override
  String get idKey_errRejected =>
      'Радиото отказа. Проверете ключа и опитайте отново.';

  @override
  String get hopTie_title => 'Памет за общи ID';

  @override
  String get hopTie_tileSubtitle =>
      'Еднакво именуване на ретранслатори с общ кратък ID';

  @override
  String get hopTie_explainer =>
      'Пътят съдържа само кратък ID за всеки скок и няколко ретранслатора може да го делят. Когато позицията избере един, приложението запомня избора за това място в пътя и го ползва отново, ако няма позиция или два ретранслатора са почти еднакво близо.';

  @override
  String get hopTie_ttl => 'Помни за';

  @override
  String hopTie_days(int days) {
    return '$days дни';
  }

  @override
  String get hopTie_ttlHelp =>
      'Избор, неизползван отново в тези дни, се забравя. От 1 до 180 дни; по подразбиране 30.';

  @override
  String get hopTie_margin => 'Праг на равенство';

  @override
  String get hopTie_marginHelp =>
      'Колко близки (в %) трябва да са разстоянията на два ретранслатора, за да реши запомненият избор. 0 само точно равенство; до 20; по подразбиране 5.';

  @override
  String hopTie_forget(int count) {
    return 'Забрави запомненото ($count)';
  }

  @override
  String get hopTie_less => 'По-малко';

  @override
  String get hopTie_more => 'Повече';

  @override
  String get bk_rolledBack =>
      'Възстановяването не успя, затова всички настройки бяха върнати както бяха. Нищо не е променено.';

  @override
  String get outbox_maybeSent =>
      'Изпращането беше прекъснато, така че съобщението може вече да е изпратено. То е върнато в полето за писане: проверете, преди да го изпратите отново.';

  @override
  String get outbox_tooLong =>
      'Твърде дълго за радиото, затова е върнато в полето за писане, за да го съкратите.';

  @override
  String get rf_title => 'Функции на радиото';

  @override
  String get rf_radioStats => 'Статистика на радиото';

  @override
  String get rf_textCli => 'Текстов команден ред';

  @override
  String get rf_channelData => 'Данни в канала';

  @override
  String get rf_signedPosts => 'Подписани публикации в канала';

  @override
  String get rf_rawPackets => 'Сурови пакети';

  @override
  String get rf_floodCorridor => 'Коридор за препращане (специален фърмуер)';

  @override
  String get rf_supported => 'Поддържа се';

  @override
  String get rf_unsupported => 'Не се поддържа';

  @override
  String get rf_unknown => 'Неизвестно';

  @override
  String get rf_evNotConnected => 'Свържете радио, за да проверите.';

  @override
  String get rf_evNotChecked => 'Още не е проверено.';

  @override
  String get rf_evProbeAnswered => 'Радиото отговори на проверката.';

  @override
  String get rf_evProbeRejected => 'Радиото отговори, че не поддържа това.';

  @override
  String get rf_evDerived => 'Изисква данни в канала и ключа на радиото.';

  @override
  String rf_evVersion(int have, int need) {
    return 'Радиото съобщава протокол v$have; нужен е v$need.';
  }

  @override
  String fieldOps_regionDamaged(int count) {
    return '$count повредени файла с плочки бяха премахнати (непълни или не са изображения). Изтеглете района отново, за да ги замените.';
  }

  @override
  String fieldOps_regionMissingByZoom(String list) {
    return 'Липсващи по ниво на мащаб: $list';
  }

  @override
  String batteryWatch_basis(int count, String days, String confidence) {
    return 'Въз основа на $count измервания за $days дни: $confidence.';
  }

  @override
  String get batteryWatch_confGood => 'ясна тенденция';

  @override
  String get batteryWatch_confLow =>
      'твърде малко или разпръснати, за да е сигурно';

  @override
  String get batteryWatch_maybeFalling =>
      'Може да спада, но още няма достатъчно измервания.';

  @override
  String batteryWatch_gap(String days) {
    return 'Най-дълга пауза без измерване: $days дни.';
  }

  @override
  String get ml_title => 'Картата като списък';

  @override
  String get ml_intro =>
      'Всичко от картата с думи, първо най-близкото. Разстоянията са по права линия от вашето радио. Маршрутът е как съобщенията пътуват по радиото, а не път на терена.';

  @override
  String get ml_nodes => 'Възли';

  @override
  String get ml_waypoints => 'Точки';

  @override
  String get ml_none => 'Няма';

  @override
  String get ml_noOwnPosition =>
      'Разстоянието е неизвестно: радиото ви няма позиция';

  @override
  String ml_heard(String ago) {
    return 'чут $ago';
  }

  @override
  String get ml_showMap => 'Покажи картата';

  @override
  String ml_route(String hops) {
    return 'радиомаршрут: $hops';
  }

  @override
  String ml_routeVia(String hops, String ids) {
    return 'радиомаршрут: $hops през $ids';
  }

  @override
  String get ml_routeNone => 'все още няма известен радиомаршрут';

  @override
  String ml_hop(int index, int total, String name) {
    return 'Радиопреход $index от $total: $name';
  }

  @override
  String ml_distanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'север',
      'ne': 'североизток',
      'e': 'изток',
      'se': 'югоизток',
      's': 'юг',
      'sw': 'югозапад',
      'w': 'запад',
      'nw': 'северозапад',
      'other': '',
    });
    return '$distance на $_temp0';
  }

  @override
  String get mapHub_introAll =>
      'Всички инструменти за покритие и карти на едно място: виж докъде стига радиото ти, после подготви карти и региони за без интернет.';

  @override
  String get mapHub_coverageSection => 'Покритие';

  @override
  String get coverageModes_capture => 'Запис';

  @override
  String get coverageModes_wardrive => 'Уордрайв';

  @override
  String get coverageModes_hexagons => 'Шестоъгълници';

  @override
  String get coverageModes_gaps => 'Пропуски';

  @override
  String get coverageModes_antenna => 'Антена';

  @override
  String get coverageModes_hunt => 'Търсене';

  @override
  String get coverageModes_entryHint =>
      'Запис, уордрайв, шестоъгълници, търсене на пропуски и инструменти за антени на едно място';

  @override
  String get mapHub_mapsSection => 'Карти';

  @override
  String get bastionTools_mapHintAll =>
      'Запис на покритие, wardrive, шестоъгълници на покритие, покритие и търсене с антена, офлайн карти и региони';

  @override
  String get toolsMoved_title => 'Някои инструменти са преместени';

  @override
  String toolsMoved_body(String mapHub, String repeaterTools) {
    return 'Wardrive, шестоъгълниците на покритие, покритието на антена и търсенето с антена вече са заедно в раздела „$mapHub“. Инструментите за ретранслатори, които бяха показани два пъти, вече са само в раздела „$repeaterTools“. Търсенето тук пак ги намира.';
  }

  @override
  String get toolsMoved_ok => 'Разбрах';

  @override
  String get deliv_failedMarker => 'Не е доставено';

  @override
  String deliv_failedMarkerHint(String name) {
    return 'Последното ти съобщение до $name не е доставено. Показва защо и как да се поправи.';
  }

  @override
  String get deliv_retryFlood => 'Повтори чрез наводняване';

  @override
  String get deliv_pickRoute => 'Избери маршрут и повтори';

  @override
  String get map_toolLocate => 'Къде съм';

  @override
  String get map_toolAdvert => 'Обява';

  @override
  String get map_toolFilter => 'Филтър';

  @override
  String get map_toolTraffic => 'Трафик';

  @override
  String get map_toolSearch => 'Търсене';

  @override
  String get map_toolFitAll => 'Покажи всички';

  @override
  String get map_toolOptions => 'Опции';

  @override
  String get traffic_kindAdvert => 'Обява';

  @override
  String get traffic_kindDirect => 'Лично съобщение';

  @override
  String get traffic_kindChannel => 'Съобщение в канал';

  @override
  String get traffic_kindAck => 'Потвърждение';

  @override
  String get traffic_kindTrace => 'Трасиране';

  @override
  String get traffic_kindPath => 'Път';

  @override
  String get traffic_listening => 'Изчакване на пакети…';

  @override
  String get traffic_unknownSender => 'Неизвестен подател';

  @override
  String traffic_heardFrom(String name, String snr) {
    return 'Чуто от $name · $snr dB';
  }

  @override
  String traffic_heardDirect(String snr) {
    return 'Чуто директно · $snr dB';
  }

  @override
  String traffic_lastHop(String name, String snr) {
    return 'Последен скок $name · $snr dB';
  }

  @override
  String traffic_flood(int hops) {
    return 'Flood $hops';
  }

  @override
  String get traffic_direct => 'Директно';

  @override
  String traffic_notOnMapCount(int count) {
    return '$count не са на картата';
  }

  @override
  String traffic_ageSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String traffic_notOnMapList(String names) {
    return 'Не са на картата: $names';
  }

  @override
  String get traffic_filterTitle => 'Видове пакети за показване';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Нулиране на алгоритъма за маршрутизация до стойност по подразбиране';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Възстановяване на настройките на алгоритъма за маршрутизация до заводските стойности по подразбиране';

  @override
  String get appSettings_routingResetToDefault =>
      'Настройките на алгоритъма за маршрутизация са нулирани до стойност по подразбиране';

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения са отбелязани като спам',
      one: '1 съобщение е отбелязано като спам',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения са отбелязани като не е спам',
      one: '1 съобщение е отбелязано като не е спам',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_title => 'Филтър за съобщения';

  @override
  String get messageFilter_settingsSubtitle =>
      'Скрива спам и повтарящи се съобщения';

  @override
  String get messageFilter_enabled => 'Филтрирай съобщенията';

  @override
  String get messageFilter_enabledSubtitle => 'Важи за съобщенията в каналите';

  @override
  String get messageFilter_displayTitle => 'Филтрирани съобщения';

  @override
  String get messageFilter_displayPlaceholder =>
      'Показвай малък знак на мястото им';

  @override
  String get messageFilter_displayHide => 'Скрий напълно';

  @override
  String get messageFilter_displayHideHelp =>
      'Скритите съобщения остават в списъка „Филтрирани съобщения“.';

  @override
  String get messageFilter_rulesSection => 'Твоите правила';

  @override
  String get messageFilter_rulesEmpty =>
      'Още няма правила. Добави дума, фраза или име на подател, за да скриваш съобщенията, които съвпадат.';

  @override
  String get messageFilter_addRule => 'Добави правило';

  @override
  String get messageFilter_editRule => 'Редактирай правило';

  @override
  String get messageFilter_rulePattern => 'Дума, фраза или име';

  @override
  String get messageFilter_rulePatternHint => 'напр. meshos';

  @override
  String get messageFilter_ruleWhere => 'Търси в';

  @override
  String get messageFilter_ruleFieldText => 'Текст на съобщението';

  @override
  String get messageFilter_ruleFieldSender => 'Име на подателя';

  @override
  String get messageFilter_ruleFieldBoth => 'И двете';

  @override
  String get messageFilter_ruleMatch => 'Съвпадение';

  @override
  String get messageFilter_ruleMatchContains => 'Съдържа';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Цяла дума';

  @override
  String get messageFilter_ruleMatchExact => 'Точно';

  @override
  String get messageFilter_ruleDeleted => 'Правилото е изтрито';

  @override
  String get messageFilter_ruleSaved => 'Правилото е запазено';

  @override
  String get messageFilter_automaticSection => 'Автоматично';

  @override
  String get messageFilter_duplicates => 'Повтарящи се съобщения';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Същото съобщение, изпратено отново или от няколко подателя';

  @override
  String get messageFilter_repeatSends => 'Изпращания, броени за повторение';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Скриване на съобщение, когато същият подател го изпрати $count пъти в рамките на 10 минути';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Повтарящи се символи';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Дълги поредици от един и същ знак, като „aaaaaaaaaaaaaaaaaaaa“';

  @override
  String get messageFilter_learning => 'Учи се от натискането на „Спам“';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam примера за спам и $notSpam примера, които не са спам';
  }

  @override
  String get messageFilter_resetLearning => 'Нулирай наученото';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Да се забрави ли всичко, научено от натискането на „Спам“ и „Не е спам“? Правилата ти се запазват.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Филтрирани съобщения ($count)';
  }

  @override
  String get messageFilter_filteredMessagesEmpty => 'Нищо не е филтрирано.';

  @override
  String get messageFilter_ghostSingle =>
      'Скрито съобщение · Докосни, за да го видиш';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрити съобщения · Докосни, за да ги видиш',
      one: '$count скрито съобщение · Докосни, за да го видиш',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Показва се скрито съобщение · Докосни, за да го скриеш';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показват се $count скрити съобщения · Докосни, за да ги скриеш',
      one: 'Показва се 1 скрито съобщение · Докосни, за да го скриеш',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Филтрирано: съвпада с „$pattern“';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Филтрирано: подател „$pattern“';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Филтрирано: повтарящи се символи';

  @override
  String get messageFilter_reasonDuplicate =>
      'Филтрирано: повтарящо се съобщение';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Филтрирано: същото съобщение от няколко подателя';

  @override
  String get messageFilter_reasonLearned =>
      'Филтрирано: прилича на съобщения, които си отбелязал като спам';

  @override
  String get messageFilter_reasonManual =>
      'Филтрирано: ти го отбеляза като спам';

  @override
  String get messageFilter_notSpam => 'Не е спам';

  @override
  String get messageFilter_hideAgain => 'Скрий';

  @override
  String get messageFilter_markSpam => 'Отбележи като спам';

  @override
  String get messageFilter_markedSpam => 'Отбелязано като спам';

  @override
  String get messageFilter_markedNotSpam => 'Отбелязано като не е спам';

  @override
  String get messageFilter_filterSender => 'Филтрирай този подател';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Да се скрият ли всички съобщения от „$name“?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Филтрирай съобщения като това…';

  @override
  String get messageFilter_channelToggle =>
      'Филтрирай съобщенията в този канал';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Скрито от твоя филтър за съобщения';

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
  String get stale_setting => 'Отбелязване на възлите като остарели след';

  @override
  String get stale_settingHint =>
      'Контакти и повторители, които не са чути толкова време, се отбелязват като остарели в списъка и избледняват на картата.';

  @override
  String get stale_off => 'Изкл.';

  @override
  String stale_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч',
    );
    return '$_temp0';
  }

  @override
  String stale_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни',
      one: '1 ден',
    );
    return '$_temp0';
  }

  @override
  String stale_badge(String age) {
    return 'остарял · $age';
  }

  @override
  String get rangeRings_toggle => 'Кръгове на разстояние';

  @override
  String get rangeRings_hint =>
      'Кръгове на разстояние около вашата позиция, според изгледа';

  @override
  String get rangeRings_noPosition =>
      'Позицията ви още не е известна, затова кръговете на разстояние не могат да се начертаят.';

  @override
  String get sarneg_title => 'Кодова дума SARNEG';

  @override
  String get sarneg_toolSubtitle =>
      'Изпращайте координати и честоти като кодови букви';

  @override
  String get sarneg_intro =>
      'Уговорете дума от 10 букви без повтаряща се буква. Първата буква означава 0, следващата 1 и т.н., така че числата в съобщението се изпращат като букви.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG скрива числата (координати, честоти, часове) от случаен слушател. Това не е криптиране: който чуе няколко съобщения, може да разгадае думата. За важни неща използвайте частни канали.';

  @override
  String get sarneg_noWord => 'На този телефон още няма кодова дума.';

  @override
  String get sarneg_typeWord => 'Въведете дума';

  @override
  String get sarneg_scanOrPaste => 'Сканиране или поставяне';

  @override
  String get sarneg_change => 'Промяна';

  @override
  String get sarneg_share => 'Споделяне';

  @override
  String get sarneg_forget => 'Забравяне';

  @override
  String get sarneg_forgetTitle => 'Да се забравят ли кодовите думи?';

  @override
  String get sarneg_forgetBody =>
      'Вече получените съобщения остават, но този телефон вече няма да може да ги декодира.';

  @override
  String get sarneg_cancel => 'Отказ';

  @override
  String get sarneg_save => 'Запазване';

  @override
  String get sarneg_done => 'Готово';

  @override
  String get sarneg_todayWord => 'Думата за днес';

  @override
  String get sarneg_todayWordDated => 'Думата за днес (с дата)';

  @override
  String get sarneg_show => 'Показване на думата';

  @override
  String get sarneg_hide => 'Скриване на думата';

  @override
  String get sarneg_datedTitle => 'Думи за определени дни';

  @override
  String get sarneg_datedHint =>
      'В тези дни думата с дата замества основната. Минали дни се премахват.';

  @override
  String get sarneg_addDay => 'Добавяне на ден';

  @override
  String sarneg_removeDay(String day) {
    return 'Премахване на $day';
  }

  @override
  String get sarneg_dayPickerHelp => 'Ден за тази дума';

  @override
  String sarneg_wordForDay(String day) {
    return 'Дума за $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'Най-много $count думи с дата';
  }

  @override
  String get sarneg_setTitle => 'Задаване на кодова дума';

  @override
  String get sarneg_changeTitle => 'Промяна на кодовата дума';

  @override
  String get sarneg_problemLength => 'Използвайте точно 10 букви';

  @override
  String get sarneg_problemLetters =>
      'Използвайте само латинските букви от A до Z';

  @override
  String get sarneg_problemRepeats => 'Никоя буква не може да се повтаря';

  @override
  String get sarneg_tryTitle => 'Ръчно кодиране или декодиране';

  @override
  String get sarneg_numbersToEncode => 'Числа за кодиране';

  @override
  String get sarneg_lettersToDecode => 'Букви за декодиране';

  @override
  String get sarneg_copy => 'Копиране';

  @override
  String get sarneg_copied => 'Копирано';

  @override
  String get sarneg_shareTitle => 'Споделяне на кодовата дума';

  @override
  String get sarneg_shareBody =>
      'Покажете го на екипа си лично. Всеки, който го сканира, може да чете вашите SARNEG съобщения.';

  @override
  String get sarneg_copyText => 'Копиране като текст';

  @override
  String get sarneg_copiedPrivate =>
      'Копирано. Поставяйте го само на лично място.';

  @override
  String get sarneg_importTitle => 'Получаване на кодова дума';

  @override
  String get sarneg_scanQr => 'Сканиране на QR код';

  @override
  String get sarneg_pasteLabel => 'Или поставете текста';

  @override
  String get sarneg_useWord => 'Използване на тази дума';

  @override
  String get sarneg_saved => 'Кодовата дума е запазена';

  @override
  String get sarneg_badShare => 'Това не е валидна кодова дума SARNEG';

  @override
  String get sarneg_cameraOff =>
      'Камерата не е налична. Поставете текста по-долу.';

  @override
  String get sarneg_composeTitle => 'Изпращане на числа в SARNEG';

  @override
  String get sarneg_composeHint =>
      'Цифрите се изпращат като кодови букви. Другите думи се изпращат както са.';

  @override
  String get sarneg_numbersToSend => 'Числа за изпращане';

  @override
  String get sarneg_addPosition => 'Добавяне на моята позиция';

  @override
  String get sarneg_goesOutAs => 'Ще бъде изпратено като';

  @override
  String get sarneg_putInMessage => 'Поставяне в съобщението';

  @override
  String get sarneg_needWord =>
      'Първо задайте кодовата дума на екипа. Всеки, който трябва да чете числата, се нуждае от същата дума.';

  @override
  String get sarneg_locationOff =>
      'Местоположението е изключено за това приложение';

  @override
  String get sarneg_noFix =>
      'Още няма определена позиция. Опитайте отново на открито.';

  @override
  String get sarneg_composeTooltip => 'Изпращане на числа в SARNEG';

  @override
  String get sarneg_tapToDecode => 'SARNEG · докоснете за декодиране';

  @override
  String get sarneg_noWordSet => 'SARNEG · няма зададена кодова дума';

  @override
  String sarneg_decoded(String text) {
    return 'Декодирано: $text';
  }

  @override
  String get sarneg_decodeA11y => 'Декодиране на SARNEG числа';

  @override
  String get sarneg_wordHidden => 'Кодовата дума е скрита';

  @override
  String get discoveredContacts_importNodes => 'Импортиране на възли';

  @override
  String get discoveredContacts_importHint =>
      'Чете връзки към контакти, публични ключове или списък с възли в JSON или CSV. Добавят се към този списък, не към радиото.';

  @override
  String get discoveredContacts_importFromFile => 'От файл';

  @override
  String get discoveredContacts_importFromClipboard => 'От клипборда';

  @override
  String get discoveredContacts_importFailed => 'Не може да се прочете';

  @override
  String get discoveredContacts_importNone => 'Не са намерени възли';

  @override
  String get discoveredContacts_importNotConnected => 'Първо свържете радиото';

  @override
  String discoveredContacts_importResult(int added, int updated, int skipped) {
    return 'Нови: $added, обновени: $updated, пропуснати: $skipped';
  }

  @override
  String home_knownNodes(int chats, int repeaters, int rooms) {
    return 'Чатове $chats · Ретранслатори $repeaters · Стаи $rooms';
  }

  @override
  String home_radioHolds(int count, int max) {
    return 'Радиото пази контакти: $count от $max';
  }

  @override
  String get wardrive_modeDiscovery => 'Откриване';

  @override
  String get wardrive_modeTrace => 'Проследяване';

  @override
  String get wardrive_modeChannel => 'Канал';

  @override
  String get wardrive_modeHybrid => 'Хибриден';

  @override
  String get wardrive_repeaters => 'ретранслатора';

  @override
  String get wardrive_skipped => 'пропуснати';

  @override
  String get wardrive_pingNow => 'Пинг сега';

  @override
  String get wardrive_settings => 'Настройки за wardrive';

  @override
  String wardrive_gpsAccuracy(int metres) {
    return 'GPS ±$metres м';
  }

  @override
  String get wardrive_noGps => 'Няма GPS от телефона';

  @override
  String wardrive_noise(int dbm) {
    return 'Шум $dbm dBm';
  }

  @override
  String get wardrive_passiveOn => 'Записва се чут трафик';

  @override
  String get wardrive_waitChannel =>
      'Добавете канала #wardriving за пингове по канал.';

  @override
  String get wardrive_waitTraceTarget =>
      'Изберете ретранслатор за проследяване в настройките за wardrive.';

  @override
  String get wardrive_waitMove => 'Изчаква се да се преместите 25 м.';

  @override
  String get wardrive_waitCovered =>
      'Тук вече има покритие, пингът се пропуска.';

  @override
  String get wardrive_interval => 'Пинг на всеки';

  @override
  String get wardrive_waitForMove => 'Само след 25 м движение';

  @override
  String get wardrive_skipCovered => 'Пропускай вече покрити квадрати';

  @override
  String wardrive_skipDays(int days) {
    return 'Покрит: ретранслатор ви е чул там в последните $days дни';
  }

  @override
  String get wardrive_passive => 'Записвай чутия трафик';

  @override
  String get wardrive_passiveHint =>
      'Безплатно покритие от пакети, които радиото и без това чува. Без ефирно време.';

  @override
  String get wardrive_traceTarget => 'Ретранслатор за проследяване';

  @override
  String get wardrive_none => 'Няма';

  @override
  String get wardrive_carRepeater => 'Моят ретранслатор в колата';

  @override
  String get wardrive_carRepeaterHint =>
      'Винаги се пренебрегва: точно до вас е';

  @override
  String get wardrive_ignoreStrong =>
      'Пренебрегвай сигнали от −30 dBm и по-силни';

  @override
  String get wardrive_background => 'Продължавай с изключен екран';

  @override
  String get wardrive_backgroundHint =>
      'Android показва известие по време на обиколка.';

  @override
  String get wardrive_recordNoise => 'Записвай нивото на шума';

  @override
  String get wardrive_pickRepeater => 'Изберете ретранслатор';

  @override
  String get wardrive_noRepeaters =>
      'Още няма ретранслатори с известен ключ. Първо добавете един като контакт.';

  @override
  String get wardrive_kindPassive => 'Трафик, чут сам по себе си';

  @override
  String get wardrive_kindSkipped => 'Пропуснат: вече покрит';

  @override
  String get wardrive_notifTitle => 'Wardrive работи';

  @override
  String get wardrive_notifText =>
      'Проследява се позицията ви за картата на покритието';

  @override
  String wardrive_replyHere(String here) {
    return 'Чухте го при $here dB';
  }

  @override
  String wardrive_replyThere(String there) {
    return 'Чу ви при $there dB';
  }

  @override
  String get wardrive_replyRelayed => 'Предаде пинга ви';

  @override
  String get wardrive_explainTrace =>
      'Всеки пинг е проследяване без скокове до избрания ретранслатор: измерва колко добре се чувате в двете посоки.';

  @override
  String get wardrive_explainChannel =>
      'Всеки пинг е съобщение до #wardriving. Ретранслаторите, които го предават, показват, че достигате по-широката мрежа, но всеки пинг залива цялата мрежа, затова ползвайте дълъг интервал.';

  @override
  String get wardrive_explainHybrid =>
      'Пинговете за откриване и по канал се редуват: близки ретранслатори при единия, по-широката мрежа при следващия.';

  @override
  String get wardrive_legendBothWays => 'В двете посоки';

  @override
  String get wardrive_legendRepeaterOnly => 'Само ретранслатор';

  @override
  String get wardrive_legendPassive => 'Пасивно';

  @override
  String get wardrive_legendNoAnswer => 'Без отговор';

  @override
  String get wardrive_legendSkipped => 'Пропуснат';

  @override
  String wardrive_squareSize(int metres) {
    return 'Квадрати от $metres м';
  }

  @override
  String get wardrive_thisDrive => 'Тази обиколка';

  @override
  String get wardrive_allDrives => 'Всички обиколки';

  @override
  String get wardrive_squareTitle => 'Подробности за квадрата';

  @override
  String wardrive_squareSummary(int pings, int heard, int passive) {
    return 'Пингове: $pings · чути: $heard · пасивни: $passive';
  }

  @override
  String wardrive_squareLast(String time) {
    return 'последно $time';
  }

  @override
  String get wardrive_showOnly => 'Само този';

  @override
  String wardrive_showingOnly(String name) {
    return 'Само $name';
  }

  @override
  String get wardrive_clearFilter => 'Покажи всички';

  @override
  String get wardrive_repeaterStats => 'Статистика за ретранслаторите';

  @override
  String wardrive_statsLine(int squares, String best, String avg) {
    return 'Квадрати: $squares · най-добро $best dB · средно $avg dB';
  }

  @override
  String wardrive_farthest(String km) {
    return 'най-далеч $km км';
  }

  @override
  String get wardrive_noRepeatersHeard => 'Още няма чути ретранслатори.';

  @override
  String get wardrive_squareNoRepeaters =>
      'Тук не отговори нито един ретранслатор.';

  @override
  String get wardrive_noiseTitle => 'Ниво на шума';

  @override
  String get wardrive_noiseEmpty =>
      'Тази обиколка няма измервания на шума. Включете Записвай нивото на шума в настройките за wardrive.';

  @override
  String wardrive_noiseSummary(int low, int high, int avg) {
    return 'От $low до $high dBm, средно $avg dBm';
  }

  @override
  String get wardrive_noiseHint =>
      'Тихо е около −120 до −100 dBm. Над −90 dBm обхватът е натоварен или нещо наблизо шуми и далечината пада. Зелените маркери са чути, червените — не; докоснете един за ретранслаторите му.';

  @override
  String get wardrive_export => 'Експорт на тази обиколка';

  @override
  String get wardrive_exportHint => 'Споделя обиколката като файл.';

  @override
  String get wardrive_formatGpx =>
      'Точки и маршрут, за повечето приложения с карти';

  @override
  String get wardrive_formatKml => 'Цветни карфици, за Google Earth';

  @override
  String get wardrive_formatCsv => 'Ред за всеки ретранслатор, за таблици';

  @override
  String get wardrive_formatGeojson =>
      'Всичко, и може да се импортира обратно в приложението';

  @override
  String get wardrive_exportFailed => 'Обиколката не можа да се експортира.';

  @override
  String get wardrive_import => 'Импорт на обиколка';

  @override
  String get wardrive_importFailed =>
      'Този файл не е обиколка, експортирана от приложението като GeoJSON.';

  @override
  String wardrive_imported(int pings) {
    return 'Обиколката е добавена в историята ($pings пинга).';
  }

  @override
  String get wardrive_importDuplicate => 'Тази обиколка вече е в историята ви.';

  @override
  String get wardriveGuide_title => 'Ръководство за wardriving';

  @override
  String get wardriveGuide_startTitle => 'Първи стъпки';

  @override
  String get wardriveGuide_startBody =>
      'Свържете радиото, изберете режим и докоснете Старт. Първият пинг тръгва веднага, след това по един на всеки интервал, докато се движите.\n\nДокоснете Пинг сега, за да пингнете на място. Стоп запазва обиколката в историята, където можете да я видите отново, да я експортирате или изтриете.';

  @override
  String get wardriveGuide_modesTitle => 'Режимите';

  @override
  String get wardriveGuide_modesBody =>
      'Откриването моли ретранслаторите в пряк обхват да отговорят. Без скокове е, така че ползва ефирно време само там, където сте, и измерва двете посоки.\n\nПроследяването пингва избран ретранслатор и измерва връзката в двете посоки. Така виждате докъде стига един ретранслатор.\n\nКанал изпраща кратко съобщение до #wardriving. Ретранслаторите, които го предават, показват, че достигате по-широката мрежа, но всеки пинг залива цялата мрежа: ползвайте дълъг интервал.\n\nХибридният редува Откриване и Канал. С включено Записвай чутия трафик пакетите, които радиото и без това чува, също влизат в картата, без ефирно време.';

  @override
  String get wardriveGuide_coloursTitle => 'Какво означават цветовете';

  @override
  String get wardriveGuide_coloursBody =>
      'Картата е разделена на квадрати от 100 или 300 м.\n\nЗелено: ретранслатор ви е чул и вие него. Тюркоазено: ретранслатор е предал пинга, но е известна само едната посока. Синьо: само трафик, чут сам по себе си. Червено: пингнахте и никой не отговори. Кехлибарена рамка: пингове са пропуснати, защото квадратът вече е покрит.\n\nДокоснете квадрат за ретранслаторите му. Докоснете Само този или изберете ретранслатор в статистиката, за да видите само неговото покритие, оцветено по сигнал.';

  @override
  String get wardriveGuide_airtimeTitle => 'Добри маниери в ефира';

  @override
  String get wardriveGuide_airtimeBody =>
      'Всеки пинг ползва споделено ефирно време. Откриването и Проследяването са без скокове: чуват ги само близките ретранслатори. Пинговете по канал минават през цялата мрежа.\n\nОставете включени правилото за 25 м и пропускането на покрити квадрати: заедно те пречат да пингвате едно и също място отново и отново. В натоварена мрежа пингвайте на 60 с или по-рядко. Пасивният запис е безплатен: само слуша.';

  @override
  String get wardriveGuide_antennaTitle => 'Антени и ретранслатори в колата';

  @override
  String get wardriveGuide_antennaBody =>
      'Резултатите зависят от антената. Антена на покрива чува много повече от такава в колата. Ползвайте всеки път една и съща настройка, за да сравнявате обиколките.\n\nРетранслатор в колата би отговарял на всеки пинг и би скрил реалното покритие. Изберете го като Моят ретранслатор в колата и той винаги ще се пренебрегва. Всичко, чуто при −30 dBm или по-силно, е до вас и също се пренебрегва.';

  @override
  String get wardriveGuide_screenOffTitle => 'Изключен екран и батерия';

  @override
  String get wardriveGuide_screenOffBody =>
      'Включете Продължавай с изключен екран, за да заключите телефона по време на обиколка. Android показва известие, а GPS продължава да работи.\n\nТова харчи повече батерия: зареждайте телефона при дълги обиколки.';

  @override
  String get wardriveGuide_shareTitle => 'Споделяне на обиколки';

  @override
  String get wardriveGuide_shareBody =>
      'Експортирайте обиколка от менюто като GPX или KML за приложения с карти, CSV за таблици или GeoJSON. Само GeoJSON пази всичко и може да се импортира обратно, на този или друг телефон.\n\nЕкспортираните файлове съдържат позициите и часовете ви. Споделяйте ги само с хора, на които имате доверие.';

  @override
  String get sarneg_randomWord => 'Случайна дума';

  @override
  String get sarneg_wellKnownWord =>
      'Тази дума е публикувана в публични ръководства, затова всеки може да я опита. Случайна дума е по-сигурна.';

  @override
  String get sarneg_clipboardClears => 'Клипбордът се изчиства след 1 минута.';

  @override
  String get sarneg_autoClear => 'Изчиства се след 1 минута без въвеждане.';

  @override
  String get sarneg_optionsTitle => 'Настройки';

  @override
  String get sarneg_exactClear =>
      'Изчистване на копирания текст точно след минута';

  @override
  String get sarneg_exactClearOn =>
      'Вкл. Копираният текст SARNEG се изчиства след една минута.';

  @override
  String get sarneg_exactClearOff =>
      'Изкл. Android може да го изчисти до минута по-късно. Докоснете, за да разрешите будилници за това приложение.';

  @override
  String get sarneg_keepZone => 'Зоната на мрежата остава явна';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 се изпраща като 17s KSAC. Зоната рядко е тайна и други SARNEG инструменти я четат така.';

  @override
  String get sarneg_noMarker => 'Изпращане без маркера [SARNEG]';

  @override
  String get sarneg_noMarkerHint =>
      'Слушателите не могат да разберат, че има скрити числа. Екипът ви трябва да включи „Декодиране на немаркирани съобщения“.';

  @override
  String get sarneg_readUnmarked => 'Декодиране на немаркирани съобщения';

  @override
  String get sarneg_readUnmarkedHint =>
      'Съобщение без маркер получава ред за декодиране, когато всичките му главни букви са от думата за деня.';

  @override
  String get sarneg_wipeAfter => 'Изтриване на всички думи след дата';

  @override
  String get sarneg_wipeAfterOff =>
      'Изключено. Думите с дата се изтриват, щом денят им мине.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Всички думи се изтриват след $day.';
  }

  @override
  String get sarneg_remove => 'Премахване';

  @override
  String get sarneg_sardotTitle => 'Отправна точка SARDOT';

  @override
  String get sarneg_sardotHint =>
      'Изпращайте посока и разстояние от тайна точка вместо позиция. Уговорете точката лично: тя никога не се изпраща.';

  @override
  String get sarneg_sardotSet => 'Отправната точка е зададена';

  @override
  String get sarneg_sardotNone => 'Няма отправна точка';

  @override
  String get sarneg_useMyPosition => 'Моята позиция';

  @override
  String get sarneg_typePoint => 'Въвеждане на точка';

  @override
  String get sarneg_pointLabel => 'Ширина, дължина';

  @override
  String get sarneg_pointInvalid =>
      'Въведете ширина, дължина, например 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'Добавяне на SARDOT от моята позиция';

  @override
  String get sarneg_showOnMap => 'Показване на картата';

  @override
  String get sarneg_mapTitle => 'Декодирана позиция';

  @override
  String get sarneg_authTitle => 'Число и буква на деня';

  @override
  String get sarneg_authHint =>
      'Проверка и отговор: казват число, вие отговаряте с числото, което допълва до числото на деня. Пази се само на този телефон.';

  @override
  String get sarneg_numberOfDay => 'Число на деня (0 до 99)';

  @override
  String get sarneg_letterOfDay => 'Буква на деня';

  @override
  String get sarneg_notSet => 'Не е зададено';

  @override
  String get sarneg_numberInvalid => 'Използвайте число от 0 до 99';

  @override
  String get sarneg_letterInvalid => 'Използвайте една буква от A до Z';

  @override
  String get sarneg_challenge => 'Числото, което казаха';

  @override
  String sarneg_reply(int number) {
    return 'Отговор: $number';
  }

  @override
  String get sarneg_noReply =>
      'Няма валиден отговор: числото е по-голямо от числото на деня.';

  @override
  String get sarneg_maybeUnmarked => 'Може би SARNEG · докоснете за декодиране';

  @override
  String get sarneg_guideTitle => 'SARNEG или истинско шифриране?';

  @override
  String get sarneg_guideBody =>
      'SARNEG заменя цифрите с букви чрез една обща дума. Всеки, който чуе няколко съобщения, може да разгадае думата, така че тя пази числата само от случаен слушател. Това не е шифриране.\n\nЗа истинска тайна използвайте частен канал със собствен ключ. Радиото шифрира всичко в него и само хората с ключа могат да го четат.\n\nSARNEG все пак помага допълнително: в общи или публични канали, през ретранслатори и мостове, в логове и екранни снимки, както и срещу някой, който има ключа на канала, но не и кодовата дума.';

  @override
  String channelConflict_banner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count канала в радиото се различават от приложението',
      one: '1 канал в радиото се различава от приложението',
    );
    return '$_temp0';
  }

  @override
  String get channelConflict_review => 'Преглед';

  @override
  String get channelConflict_title => 'Разлики в каналите';

  @override
  String get channelConflict_hint =>
      'Радиото пази различно име или ключ в тези слотове от запазеното в приложението. Може някой да ги е сменил с друго приложение или копието в приложението е старо. Изберете коя версия да остане за всеки слот.';

  @override
  String get channelConflict_allResolved => 'Всички слотове вече съвпадат.';

  @override
  String channelConflict_slot(int index) {
    return 'Слот $index';
  }

  @override
  String get channelConflict_onRadio => 'В радиото';

  @override
  String get channelConflict_inApp => 'Запазено в приложението';

  @override
  String get channelConflict_empty => 'Празно';

  @override
  String channelConflict_key(String fingerprint) {
    return 'ключ $fingerprint';
  }

  @override
  String get channelConflict_nameDiffers => 'Името се различава';

  @override
  String get channelConflict_keyDiffers => 'Ключът се различава';

  @override
  String get channelConflict_keepRadio => 'Запази от радиото';

  @override
  String get channelConflict_useApp => 'Запиши от приложението';

  @override
  String channelConflict_keptRadio(int index) {
    return 'Запазена е версията на радиото в слот $index';
  }

  @override
  String channelConflict_usedApp(int index) {
    return 'Версията на приложението е записана в слот $index';
  }

  @override
  String get history_window24h => '24 ч';

  @override
  String get history_window7d => '7 дни';

  @override
  String get history_window30d => '30 дни';

  @override
  String get statusHistory_title => 'История на състоянието';

  @override
  String get reportCard_title => 'Обобщение';

  @override
  String get reportCard_hint =>
      'Съставено само от вашите проверки на състоянието, пазени на този телефон. Нищо допълнително не се изпраща.';

  @override
  String get reportCard_empty =>
      'Все още няма проверки. Всяка проверка на състоянието допълва обобщението.';

  @override
  String get reportCard_checks => 'Проверки';

  @override
  String get reportCard_restarts => 'Засечени рестарти';

  @override
  String get reportCard_longestUptime => 'Най-дълго време на работа';

  @override
  String get reportCard_battery => 'Батерия';

  @override
  String get reportCard_noise => 'Ниво на шума';

  @override
  String get reportCard_errors => 'Нови грешки';

  @override
  String get reportCard_neighbours => 'Съседи';

  @override
  String get reportCard_exportCsv => 'Експорт в CSV';

  @override
  String reportCard_checksValue(int count, int days) {
    return '$count за $days дни';
  }

  @override
  String reportCard_batteryValue(String now, String low) {
    return '$now сега · най-ниско $low';
  }

  @override
  String reportCard_batteryTrend(String change) {
    return '$change на седмица';
  }

  @override
  String reportCard_noiseValue(String avg, String worst) {
    return 'средно $avg dBm · най-лошо $worst dBm';
  }

  @override
  String reportCard_neighboursValue(int total, int fresh, int gone) {
    return 'чути: $total · нови тази седмица: $fresh · нечути тази седмица: $gone';
  }

  @override
  String get statusHistory_battery => 'Батерия';

  @override
  String get statusHistory_rssi => 'RSSI';

  @override
  String get statusHistory_snr => 'SNR';

  @override
  String get statusHistory_noiseFloor => 'Ниво на шума';

  @override
  String get statusHistory_errors => 'Грешки';

  @override
  String get statusHistory_uptime => 'Време на работа';

  @override
  String get statusHistory_empty =>
      'Всяка проверка на състоянието се пази тук, за да видите как се променя този ретранслатор.';

  @override
  String statusHistory_noneInWindow(String metric) {
    return 'Няма стойности за $metric в този период.';
  }

  @override
  String statusHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Графика $metric, $count стойности, от $low до $high';
  }

  @override
  String statusHistory_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запазени проверки',
      one: '1 запазена проверка',
      zero: 'Няма запазени проверки',
    );
    return '$_temp0';
  }

  @override
  String get statusHistory_clear => 'Изчисти историята';

  @override
  String get statusHistory_clearTitle =>
      'Да се изчисти ли историята на този ретранслатор?';

  @override
  String get statusHistory_clearBody =>
      'Запазените проверки и SNR стойностите на съседите на този ретранслатор се изтриват от телефона.';

  @override
  String snrHistory_trendLabel(String name, int count) {
    return 'SNR тенденция за $name, $count стойности. Докоснете за графика.';
  }

  @override
  String snrHistory_title(String name) {
    return 'SNR на $name';
  }

  @override
  String get snrHistory_hint =>
      'Колко добре ретранслаторът е чувал съседа при всяка заявка, пази се на този телефон.';

  @override
  String snrHistory_summary(int count, String low, String avg, String high) {
    return '$count стойности · мин. $low · средно $avg · макс. $high';
  }

  @override
  String get follow_menu => 'Следвай 15 мин';

  @override
  String get follow_menuHint =>
      'Пита за позицията на няколко минути и чертае следата';

  @override
  String follow_title(String name) {
    return 'Следване на $name';
  }

  @override
  String get follow_askNow => 'Поискай позиция сега';

  @override
  String follow_fromYou(String distance, String direction, int degrees) {
    return '$distance на $direction ($degrees°) от вас';
  }

  @override
  String get follow_waiting => 'Изчакване на позиция…';

  @override
  String get follow_noOwnPosition =>
      'Собствената ви позиция не е известна, затова няма разстояние и посока.';

  @override
  String follow_timeLeftLabel(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Остават около $minutes минути',
      one: 'Остава около 1 минута',
    );
    return '$_temp0';
  }

  @override
  String follow_lastFix(String ago) {
    return 'последна позиция $ago';
  }

  @override
  String follow_secondsAgo(int n) {
    return 'преди $n с';
  }

  @override
  String follow_minutesAgo(int n) {
    return 'преди $n мин';
  }

  @override
  String follow_answers(int answered, int asked) {
    return '$answered/$asked отговорени заявки';
  }

  @override
  String follow_points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count точки',
      one: '1 точка',
    );
    return '$_temp0';
  }

  @override
  String get follow_hint =>
      'Спира само след 15 минути. Контактът трябва да разрешава местоположение в телеметрията, иначе се мести само при обявяване.';

  @override
  String get follow_stop => 'Спри';

  @override
  String get follow_stopped =>
      'Следването е спряно. Стартирайте отново за още 15 минути.';

  @override
  String get follow_start => 'Следвай 15 мин';

  @override
  String get follow_you => 'Вие';

  @override
  String get sensorHistory_title => 'История на сензора';

  @override
  String get sensorHistory_menuHint =>
      'Графики за последния час до денонощие и известия';

  @override
  String get sensorHistory_readNow => 'Прочети сега';

  @override
  String get sensorHistory_window1h => '1 ч';

  @override
  String get sensorHistory_window6h => '6 ч';

  @override
  String get sensorHistory_window24h => '24 ч';

  @override
  String get sensorHistory_empty =>
      'Още няма стойности. Докоснете Прочети сега или включете живи обновления или автоматично опресняване в Телеметрия; всяка стойност се пази тук един ден.';

  @override
  String sensorHistory_updated(String time) {
    return 'Обновено $time';
  }

  @override
  String get sensorHistory_noneInWindow => 'Няма стойности в този период.';

  @override
  String sensorHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Графика $metric, $count стойности, от $low до $high';
  }

  @override
  String get sensorHistory_noAlert => 'Без известие';

  @override
  String sensorHistory_alertWhenAbove(String value) {
    return 'Известие над $value';
  }

  @override
  String sensorHistory_alertWhenBelow(String value) {
    return 'Известие под $value';
  }

  @override
  String get sensorHistory_setAlert => 'Известие…';

  @override
  String get sensorHistory_alertDialogTitle => 'Известие за тази стойност';

  @override
  String get sensorHistory_alertDialogHint =>
      'Получавате известие, когато нова стойност премине граница. Оставете поле празно, за да не се ползва.';

  @override
  String get sensorHistory_above => 'Над';

  @override
  String get sensorHistory_below => 'Под';

  @override
  String get sensorHistory_belowMustBeLower =>
      'Трябва да е под горната граница';

  @override
  String get sensorHistory_removeAlert => 'Премахни';

  @override
  String get sensorHistory_alertTitle => 'Известие от сензор';

  @override
  String sensorHistory_alertAbove(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name: $what е $value, над $limit';
  }

  @override
  String sensorHistory_alertBelow(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name: $what е $value, под $limit';
  }

  @override
  String get sensorHistory_unknownNode => 'Сензор';

  @override
  String get coverageHex_notoryxTitle => 'Карта на покритието NOTORYX';

  @override
  String get coverageHex_notoryxShare =>
      'Споделяне с картата на покритието NOTORYX';

  @override
  String get coverageHex_notoryxShareHint =>
      'Публична карта на реалното покритие на MeshCore. Нищо не се изпраща, докато не се съгласите.';

  @override
  String get coverageHex_notoryxConsent =>
      'Телефонът ви изпраща какво е чуло радиото във всеки шестоъгълник (около 0,9 km): сила на сигнала, брой пакети, директно чутите репитери и 15-минутен интервал. Никога не изпраща GPS следата или точното ви местоположение. Изпраща и публичните обявления на репитерите (име и позиция), за да може картата да ги назове. Качванията са подписани с ключ за покритие, отделен от радиото ви, така че можете да ги изтриете по-късно.';

  @override
  String get coverageHex_notoryxAnonymousNote =>
      'Анонимните качвания не могат да бъдат изтрити по-късно.';

  @override
  String get coverageHex_mapperName => 'Име на картографа (по избор)';

  @override
  String get coverageHex_mapperNameHint =>
      'Показва се само на членовете на NOTORYX. Оставете празно, за да останете без име.';

  @override
  String get coverageHex_shareAction => 'Споделяне';

  @override
  String get coverageHex_notNow => 'Не сега';

  @override
  String get coverageHex_stopSharing => 'Спиране на споделянето';

  @override
  String get coverageHex_eraseUploads => 'Изтриване на моите качвания';

  @override
  String get coverageHex_eraseConfirm =>
      'Да се изтрие ли всичко, което този телефон е качил в картата на покритието NOTORYX? Това не може да бъде отменено.';

  @override
  String coverageHex_erased(String count) {
    return 'Изтрити са $count измервания от картата.';
  }

  @override
  String get coverageHex_eraseFailed =>
      'Изтриването не успя. Проверете връзката и опитайте отново.';

  @override
  String get coverageHex_openMap => 'Отваряне на картата на покритието';

  @override
  String get coverageHex_trimDrives =>
      'Скриване на началото и края на всяко пътуване';

  @override
  String get coverageHex_trimDrivesHint =>
      'Първите и последните 2 шестоъгълника от всяка сесия остават на този телефон, така че картите не могат да покажат къде живеете или паркирате.';

  @override
  String get fleet_title => 'Флот';

  @override
  String get fleet_toolSubtitle =>
      'Състояние, тенденции и групови настройки на вашите ретранслатори';

  @override
  String get fleet_addRepeater => 'Добави ретранслатор';

  @override
  String get fleet_agoNow => 'току-що';

  @override
  String fleet_agoMinutes(int count) {
    return 'преди $count мин';
  }

  @override
  String fleet_agoHours(int count) {
    return 'преди $count ч';
  }

  @override
  String fleet_agoDays(int count) {
    return 'преди $count дни';
  }

  @override
  String get fleet_alreadyListed => 'Този ретранслатор вече е във вашия флот.';

  @override
  String fleet_asking(String name) {
    return 'Питане на $name…';
  }

  @override
  String get fleet_badAddress =>
      'Въведете адрес като 192.168.1.20 или 192.168.1.20:8484.';

  @override
  String get fleet_badKey => 'Поставете пълния 64-символен публичен ключ.';

  @override
  String get fleet_battery => 'Батерия';

  @override
  String get fleet_batteryTrend => 'Батерия (V)';

  @override
  String fleet_bulkApply(int count) {
    return 'Изпрати към ретранслатори: $count';
  }

  @override
  String get fleet_bulkBadValue =>
      'Тази стойност не е разрешена за тази настройка.';

  @override
  String fleet_bulkChange(String current, String target) {
    return '$current → $target';
  }

  @override
  String fleet_bulkConfirmBody(String setting, String value, int count) {
    return 'Да се зададе $setting = $value на ретранслатори ($count)? Всеки се променя по радиото, през поне 20 секунди.';
  }

  @override
  String get fleet_bulkConfirmTitle => 'Промяна на ретранслаторите?';

  @override
  String get fleet_bulkIntro =>
      'Изберете настройка и стойност. Първо се четат текущите стойности; нищо не се променя, докато не потвърдите.';

  @override
  String get fleet_bulkPreview => 'Какво би се променило';

  @override
  String get fleet_bulkRead => 'Прочети текущите стойности';

  @override
  String get fleet_bulkRepeaters => 'Ретранслатори';

  @override
  String fleet_bulkSame(String target) {
    return 'Вече $target';
  }

  @override
  String get fleet_bulkSend => 'Изпрати';

  @override
  String get fleet_bulkSetting => 'Настройка';

  @override
  String get fleet_bulkTitle => 'Групови настройки';

  @override
  String get fleet_bulkValue => 'Нова стойност';

  @override
  String fleet_days(int count) {
    return '$count дни';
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
      'Още няма ретранслатори. Докоснете +, за да добавите свой.';

  @override
  String get fleet_errorLogin => 'Входът е отказан';

  @override
  String get fleet_errorNoContact => 'Не е в контактите на радиото';

  @override
  String get fleet_errorOther => 'Неуспех';

  @override
  String get fleet_errorTimeout => 'Няма отговор';

  @override
  String get fleet_firmware => 'Фърмуер';

  @override
  String get fleet_heardRepeaters => 'Чути ретранслатори';

  @override
  String get fleet_lastHeard => 'Последно чут';

  @override
  String fleet_lastPollFailed(String reason, String when) {
    return 'Последно питане: $reason, $when';
  }

  @override
  String get fleet_lastSnr => 'Последен SNR';

  @override
  String get fleet_name => 'Име';

  @override
  String get fleet_needsRadio => 'Свържете радио, за да питате.';

  @override
  String get fleet_neighbours => 'Съседи';

  @override
  String get fleet_noHeard => 'Няма чути ретранслатори извън вашия флот.';

  @override
  String get fleet_noHistory => 'Няма данни за този период.';

  @override
  String get fleet_noiseFloor => 'Ниво на шума';

  @override
  String get fleet_noiseTrend => 'Ниво на шума (dBm)';

  @override
  String get fleet_password => 'Администраторска парола';

  @override
  String get fleet_passwordHint =>
      'Пази се в защитеното хранилище на този телефон. Изпраща се само до ретранслатора, по радиото.';

  @override
  String get fleet_passwordOptional => 'Администраторска парола (по избор)';

  @override
  String get fleet_passwordSaved => 'Паролата е обновена';

  @override
  String get fleet_pasteKey => 'Или поставете ключ';

  @override
  String get fleet_pollAll => 'Питай всички';

  @override
  String fleet_pollHint(int seconds) {
    return 'По един ретранслатор, през $seconds s, за да се пести ефирно време.';
  }

  @override
  String get fleet_pollNow => 'Питай сега';

  @override
  String fleet_progress(int done, int total) {
    return '$done от $total';
  }

  @override
  String get fleet_publicKey => 'Публичен ключ';

  @override
  String get fleet_remove => 'Премахни от флота';

  @override
  String fleet_removeBody(String name) {
    return 'Да се премахне $name с историята и паролата от този телефон?';
  }

  @override
  String get fleet_removeTitle => 'Премахване на ретранслатора?';

  @override
  String get fleet_stationAddress => 'Адрес на станцията';

  @override
  String get fleet_statusFirmwareBehind => 'Стар фърмуер';

  @override
  String get fleet_statusHealthy => 'Изправен';

  @override
  String get fleet_statusLowBattery => 'Слаба батерия';

  @override
  String get fleet_statusQuiet => 'Мълчи';

  @override
  String get fleet_statusUnknown => 'Непитан';

  @override
  String get fleet_stop => 'Спри';

  @override
  String get fleet_sync => 'Синхронизирай';

  @override
  String fleet_syncDone(int count) {
    return 'Синхронизирано: нови записи: $count.';
  }

  @override
  String get fleet_syncFailed => 'Станцията не е достъпна.';

  @override
  String get fleet_syncHint =>
      'Копира история от станция NOTORYX Ops във вашата мрежа. Само чете; паролите никога не напускат този телефон.';

  @override
  String get fleet_syncSignIn =>
      'Станцията изисква вход. Синхронизацията работи със станции без акаунти.';

  @override
  String get fleet_syncStation => 'Синхронизация от станция';

  @override
  String get fleet_uptime => 'Време на работа';

  @override
  String fleet_uptimeDays(int days, int hours) {
    return '$days дни $hours ч';
  }

  @override
  String fleet_uptimeHours(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get fleet_waiting => 'Изчакване…';

  @override
  String get contacts_fullWarning =>
      'Списъкът с контакти на това радио е пълен и не може да добавя нови възли. Премахнете някои контакти, за да освободите място.';

  @override
  String get analyzer_missedChat => 'Пропуснат чат от CoreScope';

  @override
  String get analyzer_missedChatHint =>
      'Показва съобщения в канали от района, които радиото ви не е чуло, прочетени от този анализатор. Само каналите, към които сте се присъединили. Нищо от радиото ви не се изпраща.';

  @override
  String get analyzer_area => 'Район';

  @override
  String get analyzer_areaAll => 'Целият сървър';

  @override
  String get analyzer_areaHint =>
      'Кодове на региони, разделени със запетаи, например ORD или ORD,MDW. Оставете празно за всичко, което чува този сървър.';

  @override
  String get analyzer_areaInvalid =>
      'Използвайте кодове от 3 или 4 букви, разделени със запетаи';

  @override
  String get analyzer_missedChatOffline =>
      'Анализаторът не е достъпен в момента';

  @override
  String get channels_viaCoreScope => 'чрез CoreScope';

  @override
  String get channels_viaCoreScopeSemantics =>
      'Получено чрез CoreScope, не е чуто от вашето радио';

  @override
  String get channelPath_sourceCoreScope => 'CoreScope';

  @override
  String get channelPath_viaCoreScopeNoRfPath =>
      'Това съобщение дойде от анализатор CoreScope. Вашето радио не го е чуло, затова няма радиомаршрут от вашето радио.';

  @override
  String get bookmarks_title => 'Отметки';

  @override
  String get bookmarks_add => 'Добави отметка';

  @override
  String get bookmarks_remove => 'Премахни отметката';

  @override
  String get bookmarks_added => 'Отметката е добавена';

  @override
  String get bookmarks_removed => 'Отметката е премахната';

  @override
  String get bookmarks_share => 'Сподели отметките';

  @override
  String get bookmarks_filterAll => 'Всички';

  @override
  String get bookmarks_filterDirect => 'Лични';

  @override
  String get bookmarks_filterChannels => 'Канали';

  @override
  String get bookmarks_empty => 'Все още няма отметки';

  @override
  String get bookmarks_emptyHint =>
      'Задръжте съобщение и изберете „Добави отметка“, за да го запазите тук дори след изчистване на чата.';

  @override
  String get manualTrace_menuItem => 'Трасиране на пътя по хешове';

  @override
  String get manualTrace_inputLabel => 'Хешове на репитери';

  @override
  String manualTrace_helper(String example) {
    return 'Пример: $example. Разделяйте със запетаи или интервали.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Хопове ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Непознат възел';

  @override
  String get manualTrace_run => 'Пусни трасиране на пътя';

  @override
  String get manualTrace_notConnected =>
      'Свържете се с радио, за да пуснете трасиране';

  @override
  String get manualTrace_errorInvalidHex =>
      'Позволени са само шестнадесетични знаци (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Всеки хеш трябва да има четен брой шестнадесетични знаци, съответстващ на размера на хопа';

  @override
  String get manualTrace_errorMixedWidths =>
      'Всички хешове трябва да са с еднаква дължина';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Хешовете трябва да са 1, 2 или 3 байта (2, 4 или 6 шестнадесетични знаци)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Пътят е твърде дълъг (максимум $max байта)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Твърде много хопове за трасиране в една заявка. Премахнете няколко хопа или изберете „Както е въведено“.';

  @override
  String get manualTrace_roundTrip => 'Отиване и връщане';

  @override
  String get manualTrace_asEntered => 'Както е въведено';

  @override
  String get manualTrace_roundTripHint =>
      'Трасето минава през тези хопове и се връща по същия път.';

  @override
  String get manualTrace_asEnteredHint =>
      'Трасето следва точно тези хопове. Добавете сами хоповете обратно към вас.';

  @override
  String get manualTrace_menuHint =>
      'Въведете хешовете на ретранслаторите и проследете пътя, без GPS';

  @override
  String get imageSend_viewOriginal => 'Оригинал';

  @override
  String get imageSend_viewReconstruction => 'Какво виждат получателите';

  @override
  String get imageSend_preparingPreview => 'Подготовка на прегледа…';

  @override
  String get imageSend_tryAnother => 'Опитай друга версия';

  @override
  String get imageSend_versionsHint =>
      'Всяка версия се възстановява малко по-различно. Изберете тази, която най-много прилича на вашата снимка.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Версия $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пакета',
      one: '1 пакет',
    );
    return '$_temp0';
  }

  @override
  String imageSend_echoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ретранслатора предадоха всяка част',
      one: '1 ретранслатор предаде всяка част',
    );
    return '$_temp0';
  }

  @override
  String get tcpFound_title => 'В ТАЗИ МРЕЖА';

  @override
  String get tcpFound_searching =>
      'Търсене на радиостанции в тази Wi-Fi мрежа…';

  @override
  String get tcpFound_failed => 'Тази мрежа не може да бъде претърсена';

  @override
  String get tcpFound_hint =>
      'Тук се показват радиостанции с Wi-Fi фърмуер за компаньон, които се обявяват. Иначе въведете адреса по-долу.';

  @override
  String get tak_title => 'Споделяне с TAK';

  @override
  String get tak_toolHint =>
      'Показване на възлите от мрежата на картата в ATAK, iTAK или WinTAK';

  @override
  String get tak_intro =>
      'Изпраща местоположенията на това радио и на възлите, чути през последния ден, към TAK приложение на всеки 30 секунди, за да се виждат на картата му. Може също да показва на картата на това приложение какво съобщава вашето TAK приложение.';

  @override
  String get tak_enable => 'Изпращане към TAK';

  @override
  String get tak_off => 'Изключено';

  @override
  String tak_lastSent(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изпратени $count точки в $time',
      one: 'Изпратена 1 точка в $time',
    );
    return '$_temp0';
  }

  @override
  String tak_error(String error) {
    return 'Неуспешно изпращане: $error';
  }

  @override
  String get tak_unsupported => 'Не е налично в уеб версията';

  @override
  String get tak_target => 'ИЗПРАЩАНЕ ДО';

  @override
  String get tak_host => 'Адрес';

  @override
  String get tak_port => 'UDP порт';

  @override
  String get tak_targetHint =>
      '127.0.0.1 порт 4242 е ATAK на този телефон. За друго устройство въведете неговия адрес и UDP входен порт. Изключете изпращането, за да ги промените.';

  @override
  String get tak_badTarget => 'Въведете адрес и порт от 1 до 65535';

  @override
  String get tak_consentTitle =>
      'Да се изпращат ли местоположенията на възлите?';

  @override
  String tak_consentBody(String target) {
    return 'Имената и местоположенията на това радио и на чутите възли ще се изпращат некриптирани до $target на всеки 30 секунди, докато не изключите това. Изпращайте ги само към TAK приложение, на което имате доверие.';
  }

  @override
  String get tak_consentAgree => 'Изпращане';

  @override
  String get chat_deliveredRouted => 'по маршрут';

  @override
  String get chat_deliveredFlood => 'наводняване';

  @override
  String get coords_showOnMap => 'Покажи на картата';

  @override
  String get coords_openInMapsApp => 'Отвори в приложение за карти';

  @override
  String get contactsSettings_autoAddMaxHopsTitle =>
      'Автоматично добавяй само близки възли';

  @override
  String get contactsSettings_autoAddMaxHopsNoLimit =>
      'Без ограничение на скоковете';

  @override
  String get contactsSettings_autoAddMaxHopsDirect => 'Само директни (0 скока)';

  @override
  String contactsSettings_autoAddMaxHopsValue(int count) {
    return 'До $count скока';
  }

  @override
  String get chat_retryByFlood => 'опит с наводняване';

  @override
  String get botCmd_signal =>
      'Отговаря със сигнала (SNR), с който е пристигнало съобщението, и броя скокове.';

  @override
  String get botUi_allowLocation => 'Разреши отговори where и dist';

  @override
  String get botUi_locationHint =>
      'where изпраща обявените координати на радиото; dist казва на подателя колко далеч и в каква посока е. Само в лични съобщения, никога в канали. Позицията може да е стара. Изключено по подразбиране.';

  @override
  String get appSettings_notificationPreview => 'Преглед на съобщенията';

  @override
  String get appSettings_notificationPreviewFull =>
      'Показване на подателя и съобщението';

  @override
  String get appSettings_notificationPreviewLockScreen =>
      'Без показване на заключения екран';

  @override
  String get appSettings_notificationPreviewHidden =>
      'Скриване на подателя и съобщението';

  @override
  String get appSettings_notificationPreviewNote =>
      'SOS, отметките и спешните сигнали винаги се показват изцяло. На iPhone и Mac заключеният екран следва системните настройки за известия.';

  @override
  String get notification_hiddenTitle => 'Ново съобщение';

  @override
  String get notification_hiddenBody =>
      'Отворете приложението, за да го прочетете.';

  @override
  String get update_check => 'Проверка за актуализации';

  @override
  String get update_checking => 'Проверка…';

  @override
  String get update_upToDate => 'Имате най-новата версия.';

  @override
  String update_available(String version) {
    return 'Налична е версия $version.';
  }

  @override
  String get update_open => 'Отваряне на страницата за изтегляне';

  @override
  String get update_failed =>
      'Проверката не успя. Опитайте отново, когато сте онлайн.';

  @override
  String get privacy_netUpdates =>
      'Актуализации: когато докоснете „Проверка за актуализации“, списъкът с версии от хранилището за издания на приложението в GitLab.';

  @override
  String get homeQuick_announce => 'Обяви';

  @override
  String gettingStarted_title(int done) {
    return 'Първи стъпки: $done от 3';
  }

  @override
  String get gettingStarted_connect => 'Свържете радиото';

  @override
  String get gettingStarted_channels => 'Присъединете се към местните канали';

  @override
  String get gettingStarted_test => 'Изпратете тестово съобщение';

  @override
  String tools_showAll(int count) {
    return 'Показване на всички инструменти (още $count)';
  }

  @override
  String get tools_showFewer => 'Показване на по-малко инструменти';

  @override
  String get gettingStarted_teamCode =>
      'Имате код за настройка на екипа? Сканирайте го';

  @override
  String get ant_keep => 'Запази това място за сравнение';

  @override
  String get ant_compareTitle => 'Сравнени места, най-доброто първо';

  @override
  String get ant_compareClear => 'Изчисти';

  @override
  String get ant_best => 'Най-добро';

  @override
  String ant_spotLine(String label, int percent, String km) {
    return 'Място $label: използваемо за $percent% от района, до $km км';
  }

  @override
  String get messages_noneUnread => 'Всичко е прочетено.';

  @override
  String pathTrace_nameHopTitle(String id) {
    return 'Именуване на повторител $id';
  }

  @override
  String get pathTrace_nameHopHint =>
      'Приложението не е чуло обявата на този повторител и знае само краткия му ID. Дайте му име, което ще разпознаете. Името остава на това устройство и се използва само когато ID не може да се свърже с познат възел.';

  @override
  String get pathTrace_nameHopLabel => 'Име';

  @override
  String get pathTrace_nameHopClear => 'Премахване на името';

  @override
  String get pathTrace_tapToName => 'Докоснете за име';

  @override
  String get messages_pin => 'Закачи';

  @override
  String get messages_unpin => 'Откачи';

  @override
  String get messages_pinned => 'Закачено';

  @override
  String get messages_markRead => 'Маркирай като прочетено';

  @override
  String messages_draft(String text) {
    return 'Чернова: $text';
  }

  @override
  String get messages_inMessages => 'В съобщенията';

  @override
  String get gdfu_title => 'Обновяване на фърмуера по радио';

  @override
  String get gdfu_toolSubtitle =>
      'Обновяване на ретранслатор през LoRa чрез GDFU прокси';

  @override
  String get gdfu_intro =>
      'Изпраща нов фърмуер към ретранслатор nRF52840 по радиото. Нужен е GDFU прокси (Heltec V3 с фърмуер за GDFU прокси) близо до ретранслатора, а ретранслаторът трябва да има GDFU буутлоудър за същата честотна лента.';

  @override
  String get gdfu_proxyTitle => 'Прокси';

  @override
  String get gdfu_findProxy => 'Намери прокси';

  @override
  String get gdfu_searching => 'Търсене…';

  @override
  String get gdfu_proxyHint =>
      'Включете проксито и го дръжте в обхвата на Bluetooth на този телефон.';

  @override
  String gdfu_proxyFirmware(String version) {
    return 'Фърмуер на проксито $version';
  }

  @override
  String get gdfu_band => 'Честотна лента';

  @override
  String gdfu_txPower(int dbm) {
    return 'Мощност на предаване: $dbm dBm';
  }

  @override
  String get gdfu_txPowerHint =>
      'Ретранслаторът използва същата мощност по време на обновяването. Спазвайте ограниченията за вашата лента и лиценз.';

  @override
  String gdfu_settingFailed(String reason) {
    return 'Проксито не прие промяната: $reason';
  }

  @override
  String get gdfu_firmwareTitle => 'Фърмуер';

  @override
  String get gdfu_chooseFile => 'Изберете файл с фърмуер (.zip)';

  @override
  String gdfu_packageApp(String size) {
    return 'Приложение, $size KB';
  }

  @override
  String gdfu_packageBootloader(String size) {
    return 'Буутлоудър, $size KB';
  }

  @override
  String gdfu_badFile(String reason) {
    return 'Този файл не може да бъде изпратен: $reason';
  }

  @override
  String get gdfu_removesRadioDfu =>
      'Този буутлоудър би премахнал обновяването по радио от ретранслатора, затова приложението няма да го изпрати.';

  @override
  String get gdfu_repeatersTitle => 'Ретранслатори, готови за обновяване';

  @override
  String get gdfu_bootloaderHint =>
      'Превключете ретранслатора в режим на обновяване: влезте в него и изпратете start ota от командния му ред. Ще се появи тук до около 10 секунди.';

  @override
  String get gdfu_noRepeaters =>
      'Все още няма ретранслатор в режим на обновяване.';

  @override
  String get gdfu_unknownBoard => 'Неизвестна платка';

  @override
  String get gdfu_otherBand => 'в друга лента';

  @override
  String get gdfu_start => 'Започни обновяването';

  @override
  String get gdfu_confirmTitle => 'Да се обнови ли този ретранслатор?';

  @override
  String get gdfu_confirmBody =>
      'Дръжте този екран отворен и телефона близо до проксито до края. Може да отнеме няколко минути.';

  @override
  String get gdfu_phaseChecking => 'Проверка на проксито';

  @override
  String get gdfu_phaseSelecting => 'Свързване с ретранслатора';

  @override
  String get gdfu_phaseStarting =>
      'Изчакване ретранслаторът да изтрие стария си фърмуер';

  @override
  String get gdfu_phaseSending => 'Изпращане на фърмуера';

  @override
  String get gdfu_phaseFinishing => 'Завършване';

  @override
  String get gdfu_phaseVerifying =>
      'Проверка дали ретранслаторът се рестартира';

  @override
  String gdfu_progressBytes(String done, String total) {
    return '$done от $total KB';
  }

  @override
  String get gdfu_keepOpen =>
      'Дръжте този екран отворен до края на обновяването.';

  @override
  String get gdfu_success =>
      'Обновяването завърши. Ретранслаторът се рестартира с новия фърмуер.';

  @override
  String gdfu_failed(String reason) {
    return 'Обновяването не бе успешно: $reason';
  }

  @override
  String get gdfu_cancelled => 'Обновяването е отменено.';

  @override
  String get quietRadio_setting => 'Известие при замлъкнало радио';

  @override
  String get quietRadio_settingHint =>
      'Известяване, когато свързаното радио не чува нищо известно време';

  @override
  String quietRadio_minutes(int count) {
    return 'След $count мин';
  }

  @override
  String get quietRadio_title => 'Радиото ви замлъкна';

  @override
  String quietRadio_body(int minutes) {
    return 'Нищо не е чуто от $minutes мин. Може да е спряло да приема или в мрежата е тихо. Отворете приложението, за да проверите.';
  }

  @override
  String get regionsCard_read => 'Прочети регионите';

  @override
  String get regionsCard_hint =>
      'Ретранслаторът отхвърля flood съобщенията за всеки изключен регион.';

  @override
  String get regionsCard_unscoped => '* (без регион)';

  @override
  String get regionsCard_home => 'Основен регион';

  @override
  String get regionsCard_apply => 'Приложи';

  @override
  String get regionsCard_revert => 'Отмени';

  @override
  String get regionsCard_outOfPlace =>
      'Списъкът беше твърде дълъг за един отговор, затова някои региони не са на мястото си.';

  @override
  String get regionsCard_incomplete =>
      'Списъкът на ретранслатора е отрязан. Тук може да липсват региони.';

  @override
  String get regionsCard_noReply => 'Няма отговор от ретранслатора.';

  @override
  String get regionsCard_unsupported =>
      'Този ретранслатор не върна списък с региони. Фърмуерът му може да е твърде стар или да не сте влезли като администратор.';

  @override
  String regionsCard_notChanged(String region) {
    return 'Промяната на $region не можа да бъде потвърдена. Обновете, за да видите текущото състояние.';
  }

  @override
  String get regionsCard_notSaved =>
      'Променено, но не е запазено. Промяната се губи, ако ретранслаторът се рестартира. Докоснете Приложи, за да опитате отново.';

  @override
  String get linkSilent_status => 'Свързано, но мълчи';

  @override
  String linkSilent_body(String name, String time) {
    return '$name: връзката още е налице, но от $time не е изпратено нищо и няма отговор. Това не е същото като прекъсната връзка: връзката работи, но нищо не преминава.';
  }

  @override
  String linkSilent_bodyNoTime(String name) {
    return '$name: връзката още е налице, но няма отговор. Това не е същото като прекъсната връзка: връзката работи, но нищо не преминава.';
  }

  @override
  String get linkSilent_reconnect => 'Свържи отново';

  @override
  String get linkSilent_setting => 'Проверка за мълчаща връзка';

  @override
  String get linkSilent_settingHint =>
      'Когато свързаното радио не изпраща нищо на приложението толкова време, приложението му задава въпрос. Ако то не отговори, се показва като свързано, но мълчи.';

  @override
  String get checkIn_labelNeedHelp => 'Нужна ми е помощ';

  @override
  String get checkIn_labelPickMeUp => 'Вземете ме';

  @override
  String get fieldOps_kindSweep => 'Проверка';

  @override
  String get sweep_title => 'Проверка: добре ли сте?';

  @override
  String get sweep_hint =>
      'Пита всички контакти от похода наведнъж, след което показва кой е отговорил и кой не.';

  @override
  String get sweep_ask => 'Попитай всички';

  @override
  String get sweep_askAgain => 'Попитай тези, които не са отговорили';

  @override
  String get sweep_clear => 'Изчисти';

  @override
  String get sweep_confirmTitle => 'Да попитам ли всички дали са добре?';

  @override
  String sweep_startedAt(String time) {
    return 'Запитано в $time';
  }

  @override
  String sweep_summary(int answered, int total) {
    return 'Отговорили: $answered от $total';
  }

  @override
  String get sweep_noAnswer => 'Още няма отговор';

  @override
  String sweep_answeredAt(String status, String time) {
    return '$status в $time';
  }

  @override
  String get sweep_replied => 'Получен отговор';

  @override
  String sweep_requestTitle(String name) {
    return '$name пита: добре ли сте?';
  }

  @override
  String sweep_requestHint(String name) {
    return 'Отговорът ви стига само до $name.';
  }

  @override
  String get sweep_dismiss => 'Не сега';

  @override
  String notification_sweepNeedsHelp(String name, String status) {
    return '$name отговаря: $status';
  }

  @override
  String get appLock_pinTitle => 'PIN за отключване';

  @override
  String get appLock_pinOn => 'Включено. Заключеният екран приема и този PIN.';

  @override
  String get appLock_pinOff =>
      'Изключено. Добавете PIN, за да отключвате с въвеждането му.';

  @override
  String get appLock_pinNeedsLock =>
      'Първо включете заключването на приложението.';

  @override
  String get appLock_pinSet => 'Задай PIN';

  @override
  String get appLock_pinChange => 'Смени PIN';

  @override
  String get appLock_pinField => 'PIN';

  @override
  String get appLock_pinRepeat => 'Повторете PIN';

  @override
  String get appLock_pinRule => 'Използвайте от 4 до 8 цифри.';

  @override
  String get appLock_pinMismatch => 'Двата PIN не съвпадат.';

  @override
  String get appLock_pinSameAsOther =>
      'Изберете PIN, който се различава от другия ви PIN.';

  @override
  String get appLock_pinWrong => 'Грешен PIN.';

  @override
  String appLock_pinBlocked(int seconds) {
    return 'Твърде много опити. Изчакайте $seconds сек.';
  }

  @override
  String get appLock_pinUnlock => 'Отключи с PIN';

  @override
  String get duress_title => 'PIN при принуда';

  @override
  String get duress_off =>
      'Изключено. Втори PIN, който отваря приложението и тихо предупреждава екипа ви.';

  @override
  String get duress_on => 'Включено';

  @override
  String get duress_intro =>
      'Ако някой ви принуди да отворите приложението, въведете този PIN вместо своя. Приложението се отваря както обикновено и предупреждава екипа ви на заден план. Нищо на екрана не показва, че го е направило.';

  @override
  String get duress_set => 'Задай PIN при принуда';

  @override
  String get duress_change => 'Смени PIN при принуда';

  @override
  String get duress_needsPin => 'Първо задайте PIN за отключване.';

  @override
  String get duress_actionTitle => 'Какво изпраща';

  @override
  String get duress_actionSos => 'SOS';

  @override
  String get duress_actionSosHint =>
      'Изпраща вашия SOS с местоположението ви до получателите на SOS и го повтаря. Банерът SOS остава скрит.';

  @override
  String get duress_actionMessage => 'Мое съобщение';

  @override
  String get duress_actionMessageHint =>
      'Изпраща текста по-долу веднъж до получателите ви на SOS.';

  @override
  String get duress_messageLabel => 'Съобщение';

  @override
  String get duress_messageDefault =>
      'Нужна ми е помощ. Не отговаряйте на това съобщение.';

  @override
  String duress_recipients(String names) {
    return 'Получатели: $names';
  }

  @override
  String get duress_noRecipients =>
      'Още нямате получатели на SOS. Първо изберете контакти от похода или канал за SOS, иначе PIN при принуда няма да предупреди никого.';

  @override
  String get duress_limits =>
      'Имайте предвид ограниченията. Нужно е свързано радио. Отговорите от екипа ви пак пристигат като обикновени съобщения и известия. За да прекратите скрит SOS, заключете приложението и го отключете със собствения си PIN. Тогава банерът SOS се показва и можете да го спрете както обикновено.';

  @override
  String get tak_receiveSection => 'ПРИЕМАНЕ ОТ TAK';

  @override
  String get tak_receiveEnable => 'Показване на TAK контакти на картата';

  @override
  String tak_receiveListening(int port) {
    return 'Слуша на UDP порт $port. Още нищо не е чуто.';
  }

  @override
  String tak_receiveStatus(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count на картата, последно чути в $time',
      one: '$count на картата, последно чут в $time',
    );
    return '$_temp0';
  }

  @override
  String tak_receiveError(String error) {
    return 'Слушането не успя: $error';
  }

  @override
  String get tak_receivePort => 'Слушане на UDP порт';

  @override
  String get tak_receiveHint =>
      'Във вашето TAK приложение добавете изход, който изпраща към това устройство на този порт. На същия телефон използвайте 127.0.0.1. Всеки в същата мрежа може да изпраща маркери тук и те не се проверяват, затова включвайте това само в мрежа, на която имате доверие. Нищо от полученото не се изпраща към mesh мрежата. Изключете приемането, за да смените порта.';

  @override
  String get tak_badReceivePort => 'Въведете порт от 1024 до 65535';

  @override
  String get tak_markerKindContact => 'TAK контакт';

  @override
  String get tak_markerKindMarker => 'TAK маркер';

  @override
  String tak_markerHeard(String time) {
    return 'Съобщено в $time';
  }

  @override
  String get tak_markerSource => 'От TAK приложение. Не е проверено.';

  @override
  String lookalike_title(String trusted) {
    return 'Името прилича на $trusted';
  }

  @override
  String lookalike_body(String name, String trusted) {
    return '$name е друго радио от $trusted, но името му изглежда почти същото. Всеки може да избере всяко име, затова проверете със собственика, преди да му се доверите.';
  }

  @override
  String sos_repeatsEnded(int sends) {
    return 'Изпратено $sends пъти. Повторенията приключиха; още няма отговор.';
  }

  @override
  String sos_nextRepeatAt(int sends, String time) {
    return 'Изпратено $sends пъти. Следващо в $time. Повтаря се, докато някой отговори или го спрете.';
  }

  @override
  String get safety_beaconSos => 'SOS';

  @override
  String get safety_beaconDrill =>
      'Учебен SOS. Само тренировка, не е истинска спешност.';

  @override
  String get safety_beaconAllClear => 'SOS отменен, всичко е наред';

  @override
  String safety_beaconPosition(String position) {
    return 'Позиция $position';
  }

  @override
  String get duress_limitsSignature =>
      'В канал скритият SOS се изпраща без подписа, който носи обикновеният SOS. Човек, който проверява подписите, може да ги различи.';
}
