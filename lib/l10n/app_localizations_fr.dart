// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'NOTORYX Core';

  @override
  String get nav_contacts => 'Contacts';

  @override
  String get nav_channels => 'Canaux';

  @override
  String get nav_map => 'Carte';

  @override
  String get nav_messages => 'Messages';

  @override
  String get nav_nodes => 'Nœuds';

  @override
  String get nav_radio => 'Radio';

  @override
  String get messages_title => 'Messages';

  @override
  String get messages_filterAll => 'Tous';

  @override
  String get messages_filterDirect => 'Directs';

  @override
  String get messages_filterChannels => 'Canaux';

  @override
  String messages_filterWithUnread(String label, int count) {
    return '$label · $count';
  }

  @override
  String get messages_search => 'Rechercher des messages';

  @override
  String get messages_searchHint => 'Rechercher des conversations';

  @override
  String get messages_closeSearch => 'Fermer la recherche';

  @override
  String get messages_manageChannels => 'Gérer les canaux';

  @override
  String get messages_new => 'Nouveau';

  @override
  String get messages_newDirect => 'Écrire à un nœud';

  @override
  String get messages_newChannel => 'Ajouter ou rejoindre un canal';

  @override
  String get messages_empty => 'Aucune conversation pour l\'instant';

  @override
  String get messages_emptyHint =>
      'Les messages des nœuds et des canaux s\'affichent ici.';

  @override
  String get messages_noMatches =>
      'Aucune conversation ne correspond à votre recherche';

  @override
  String messages_you(String text) {
    return 'Vous : $text';
  }

  @override
  String get messages_yesterday => 'Hier';

  @override
  String messages_unreadCount(int count) {
    return '$count non lus';
  }

  @override
  String get reachability_twoWay => 'Dans les deux sens';

  @override
  String get reachability_theyHeardYou => 'Il vous a entendu';

  @override
  String get reachability_noAnswerYet => 'Pas encore de réponse';

  @override
  String get chats_jumpToUnread => 'Aller aux non lus';

  @override
  String radioStatus_connectedVia(String transport) {
    return 'Connecté via $transport';
  }

  @override
  String get radioStatus_bluetooth => 'Bluetooth';

  @override
  String get radioStatus_usb => 'USB';

  @override
  String get radioStatus_tcp => 'Wi‑Fi (TCP)';

  @override
  String radioStatus_battery(int percent) {
    return 'Batterie $percent %';
  }

  @override
  String get radioStatus_openRadio => 'Ouvrir les détails de la radio';

  @override
  String get radioOverview_battery => 'Batterie';

  @override
  String radioOverview_firmware(String version) {
    return 'Firmware $version';
  }

  @override
  String get radioOverview_sendAdvert => 'Envoyer une annonce';

  @override
  String get radioOverview_stats => 'Statistiques radio';

  @override
  String get accessControl_title => 'Contrôle d\'accès';

  @override
  String get accessControl_hubSubtitle =>
      'Qui peut se connecter sans mot de passe';

  @override
  String get accessControl_explainRepeater =>
      'Les personnes de cette liste se connectent sans mot de passe. Les admins peuvent modifier les paramètres ; Lecture seule et Lecture et écriture reçoivent aussi la télémétrie complète.';

  @override
  String get accessControl_explainRoom =>
      'Les admins de cette liste se connectent sans mot de passe et peuvent gérer le salon. Les membres du salon rejoignent avec le mot de passe du salon.';

  @override
  String get accessControl_roleReadOnly => 'Lecture seule';

  @override
  String get accessControl_roleReadWrite => 'Lecture et écriture';

  @override
  String get accessControl_roleAdmin => 'Admin';

  @override
  String get accessControl_you => 'Vous';

  @override
  String get accessControl_unknownNode => 'Nœud inconnu';

  @override
  String get accessControl_add => 'Ajouter';

  @override
  String get accessControl_addTitle => 'Ajouter à la liste d\'accès';

  @override
  String get accessControl_pickContact => 'Choisir un contact';

  @override
  String get accessControl_noContacts =>
      'Aucun contact à ajouter. Les nœuds apparaissent ici dès que vous avez reçu leur annonce.';

  @override
  String get accessControl_changeRole => 'Changer le rôle';

  @override
  String get accessControl_remove => 'Retirer l\'accès';

  @override
  String accessControl_removeConfirm(String name) {
    return 'Retirer $name de la liste d\'accès ? Le mot de passe sera alors nécessaire pour se connecter.';
  }

  @override
  String get accessControl_removeSelfWarning =>
      'C\'est vous. Si vous vous retirez, il vous faudra le mot de passe admin pour gérer à nouveau ce nœud.';

  @override
  String get accessControl_unknownKeyNote =>
      'Absent de vos contacts. Changer son rôle nécessite un firmware de nœud plus récent ; le retirer fonctionne toujours.';

  @override
  String get accessControl_prefixUnsupported =>
      'Le firmware de ce nœud ne peut pas changer le rôle d\'une personne absente de vos contacts. Vous pouvez toujours la retirer.';

  @override
  String get accessControl_empty => 'Personne n\'est sur la liste d\'accès';

  @override
  String get accessControl_emptyHint =>
      'Ajoutez des personnes pour qu\'elles se connectent sans mot de passe.';

  @override
  String get accessControl_loading => 'Demande de la liste d\'accès au nœud…';

  @override
  String get accessControl_timeout =>
      'Le nœud n\'a pas répondu. Vérifiez le chemin et réessayez.';

  @override
  String get accessControl_maybeIncomplete =>
      'Ce nœud a envoyé une page complète et son firmware ne peut pas en envoyer plus ; des entrées peuvent manquer.';

  @override
  String get accessControl_saved => 'Liste d\'accès mise à jour';

  @override
  String accessControl_failed(String reply) {
    return 'Le nœud a refusé la modification : $reply';
  }

  @override
  String get companionCli_title => 'Ligne de commande';

  @override
  String get companionCli_tileSubtitle =>
      'Exécuter des commandes sur votre radio';

  @override
  String get companionCli_warning =>
      'Les commandes s\'exécutent sur votre radio connectée et peuvent modifier ses paramètres ou la redémarrer.';

  @override
  String get companionCli_hint => 'Saisissez une commande, p. ex. ver';

  @override
  String get companionCli_send => 'Exécuter la commande';

  @override
  String get companionCli_noReply =>
      'Pas de réponse. La radio est peut-être en train de redémarrer.';

  @override
  String get companionCli_empty =>
      'Essayez l\'une des commandes ci-dessus ou saisissez la vôtre.';

  @override
  String get wifi_title => 'Wi‑Fi';

  @override
  String get wifi_tileSubtitle => 'Connecter votre radio à un réseau Wi‑Fi';

  @override
  String get wifi_unsupported =>
      'Le firmware de cette radio n\'inclut pas le Wi‑Fi.';

  @override
  String get wifi_enabled => 'Utiliser le Wi‑Fi';

  @override
  String get wifi_status => 'État';

  @override
  String get wifi_connected => 'Connecté';

  @override
  String wifi_connectedIp(String ip) {
    return 'Connecté · $ip';
  }

  @override
  String get wifi_disconnected => 'Non connecté';

  @override
  String get wifi_network => 'Nom du réseau (SSID)';

  @override
  String get wifi_password => 'Mot de passe';

  @override
  String get wifi_passwordKeep =>
      'Laissez vide pour garder le mot de passe actuel';

  @override
  String get wifi_save => 'Enregistrer';

  @override
  String get wifi_forget => 'Oublier le réseau';

  @override
  String get wifi_forgetConfirm =>
      'Supprimer de la radio le réseau et le mot de passe enregistrés ?';

  @override
  String get wifi_rebootNeeded =>
      'Enregistré. Redémarrez la radio pour appliquer les changements Wi‑Fi.';

  @override
  String get wifi_rebootNow => 'Redémarrer la radio';

  @override
  String get wifi_rebootConfirm =>
      'Redémarrer la radio maintenant ? L\'appli se déconnectera et vous devrez vous reconnecter.';

  @override
  String get wifi_loadFailed =>
      'Impossible de lire les paramètres Wi‑Fi de la radio.';

  @override
  String get wifi_retry => 'Réessayer';

  @override
  String wifi_saveFailed(String reply) {
    return 'La radio n\'a pas accepté la modification : $reply';
  }

  @override
  String get accessControl_refresh => 'Actualiser';

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_ok => 'D\'accord';

  @override
  String get common_connect => 'Connecter';

  @override
  String get common_unknownDevice => 'Appareil inconnu';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_deleteAll => 'Tout supprimer';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_done => 'Terminé';

  @override
  String get common_edit => 'Modifier';

  @override
  String get common_add => 'Ajouter';

  @override
  String get common_settings => 'Paramètres';

  @override
  String get common_disconnect => 'Déconnecter';

  @override
  String get common_connected => 'Connecté';

  @override
  String get common_disconnected => 'Déconnecté';

  @override
  String get common_create => 'Créer';

  @override
  String get common_continue => 'Continuer';

  @override
  String get common_share => 'Partager';

  @override
  String get common_copy => 'Copier';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_hide => 'Masquer';

  @override
  String get common_remove => 'Supprimer';

  @override
  String get common_enable => 'Activer';

  @override
  String get common_disable => 'Désactiver';

  @override
  String get common_undo => 'Annuler';

  @override
  String get messageStatus_sent => 'Envoyé';

  @override
  String get messageStatus_delivered => 'Livré';

  @override
  String get messageStatus_pending => 'Envoi en cours';

  @override
  String get messageStatus_failed => 'Échec de l\'envoi';

  @override
  String get messageStatus_repeated => 'Reçu plusieurs fois';

  @override
  String get urlImage_enable => 'Activer les images par URL';

  @override
  String get urlImage_possible =>
      'Image par URL possible ; activez-la dans les Paramètres.';

  @override
  String get common_reboot => 'Redémarrer';

  @override
  String get common_loading => 'Chargement...';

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
  String get common_autoRefresh => 'Actualisation automatique';

  @override
  String get common_interval => 'Intervalle';

  @override
  String get scanner_title => 'NOTORYX Core';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Établir une connexion via TCP';

  @override
  String get tcpHostLabel => 'Adresse IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected =>
      'Entrez l\'adresse de destination et connectez-vous.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Connexion à $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Une adresse IP est obligatoire.';

  @override
  String get tcpErrorPortInvalid =>
      'La taille du port doit être comprise entre 1 et 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Le protocole TCP n\'est pas pris en charge sur cette plateforme.';

  @override
  String get tcpErrorTimedOut => 'La connexion TCP a expiré.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Échec de la connexion TCP : $error';
  }

  @override
  String get usbScreenTitle => 'Connectez via USB';

  @override
  String get usbScreenSubtitle =>
      'Sélectionnez un périphérique série détecté et connectez-vous directement à votre nœud MeshCore.';

  @override
  String get usbScreenStatus => 'Sélectionnez un périphérique USB';

  @override
  String get usbScreenNote =>
      'La communication série USB est active sur les appareils Android et les plateformes de bureau compatibles.';

  @override
  String get usbScreenEmptyState =>
      'Aucun périphérique USB n\'a été trouvé. Veuillez en brancher un et rafraîchir la page.';

  @override
  String get usbErrorPermissionDenied => 'L\'accès via USB a été refusé.';

  @override
  String get usbErrorDeviceMissing =>
      'Le périphérique USB sélectionné n\'est plus disponible.';

  @override
  String get usbErrorInvalidPort => 'Sélectionnez un périphérique USB valide.';

  @override
  String get usbErrorBusy =>
      'Une autre demande de connexion USB est déjà en cours.';

  @override
  String get usbErrorNotConnected => 'Aucun appareil USB n\'est connecté.';

  @override
  String get usbErrorOpenFailed =>
      'Impossible d\'ouvrir l\'appareil USB sélectionné.';

  @override
  String get usbErrorConnectFailed =>
      'Impossible de se connecter à l\'appareil USB sélectionné.';

  @override
  String get usbErrorUnsupported =>
      'La communication série USB n\'est pas prise en charge sur cette plateforme.';

  @override
  String get usbErrorAlreadyActive => 'Une connexion USB est déjà établie.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Aucun appareil USB n\'a été sélectionné.';

  @override
  String get usbErrorPortClosed => 'La connexion USB n\'est pas établie.';

  @override
  String get usbErrorConnectTimedOut =>
      'La connexion a expiré. Assurez-vous que l\'appareil dispose du firmware USB Companion.';

  @override
  String get usbFallbackDeviceName =>
      'Dispositif de communication série sur le Web';

  @override
  String get usbStatus_notConnected => 'Sélectionnez un périphérique USB';

  @override
  String get usbStatus_connecting => 'Connexion au périphérique USB...';

  @override
  String get usbStatus_searching => 'Recherche de périphériques USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Échec de la connexion USB : $error';
  }

  @override
  String get scanner_scanning => 'Recherche de périphériques...';

  @override
  String get scanner_connecting => 'Connexion en cours...';

  @override
  String get scanner_disconnecting => 'Déconnexion...';

  @override
  String get scanner_notConnected => 'Non connecté';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connecté à $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Recherche des appareils MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Appuyez sur Scanner pour trouver les appareils MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get scanner_stop => 'Arrêter';

  @override
  String get scanner_scan => 'Scanner';

  @override
  String get scanner_bluetoothOff => 'Le Bluetooth est désactivé.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Veuillez activer le Bluetooth pour rechercher des appareils.';

  @override
  String get scanner_chromeRequired => 'Navigateur Chrome requis';

  @override
  String get scanner_chromeRequiredMessage =>
      'Cette application web nécessite Google Chrome ou un navigateur basé sur Chromium pour le support Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Activer le Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'La fonctionnalité Bluetooth n\'est pas disponible dans le navigateur. Veuillez vous connecter via USB à la place.';

  @override
  String get device_quickSwitch => 'Basculement rapide';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settingsHub_radio => 'Radio et nœud';

  @override
  String get settingsHub_messaging => 'Discussions et messages';

  @override
  String get settingsHub_locationSharing => 'Position et partage';

  @override
  String get settingsHub_notificationsBattery => 'Notifications et batterie';

  @override
  String get settingsHub_appearance => 'Apparence et langue';

  @override
  String get settingsHub_backupExport => 'Sauvegarde et export';

  @override
  String get settingsHub_diagnostics => 'Diagnostic';

  @override
  String get settingsHub_all => 'Tous les réglages';

  @override
  String get settings_deviceInfo => 'Informations du périphérique';

  @override
  String get settings_appSettings => 'Paramètres de l\'application';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifications, messagerie et préférences de carte';

  @override
  String get settings_nodeSettings => 'Paramètres du nœud';

  @override
  String get settings_nodeName => 'Nom du nœud';

  @override
  String get settings_nodeNameNotSet => 'Non défini';

  @override
  String get settings_nodeNameHint => 'Entrer le nom du nœud';

  @override
  String get settings_nodeNameUpdated => 'Nom mis à jour';

  @override
  String get settings_radioSettings => 'Paramètres Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Fréquence, puissance, facteur d\'espacement';

  @override
  String get settings_radioSettingsUpdated => 'Paramètres radio mis à jour';

  @override
  String get settings_regionSettings => 'Régions';

  @override
  String get settings_regionSettingsSubtitle => 'Gérer les régions stockées';

  @override
  String get settings_corridorRegion => 'Région du corridor';

  @override
  String get settings_corridorRegionDefault => '#corridor (par défaut)';

  @override
  String get settings_corridorRegionHelp =>
      'Les paquets de corridor de diffusion sont marqués avec cette région. Les répéteurs sans firmware de corridor ne les transmettent que s\'ils autorisent cette région. Laissez vide pour l\'étiquette par défaut #corridor.';

  @override
  String get settings_corridorRegionHint => 'Nom de la région';

  @override
  String get settings_corridorRegionUseDefault =>
      'Utiliser la valeur par défaut';

  @override
  String get settings_corridorRegionUpdated => 'Région du corridor mise à jour';

  @override
  String get settings_corridorRegionFailed =>
      'Impossible de mettre à jour la région du corridor';

  @override
  String get settings_regionManagement_screenTitle => 'Gestion de région';

  @override
  String get regionsDirectory_title => 'Régions et annuaire';

  @override
  String get regionsDirectory_subtitle =>
      'Vos régions, les régions des répéteurs et l\'annuaire des canaux';

  @override
  String get regionsDirectory_none => 'Aucune';

  @override
  String regionsDirectory_saved(int count) {
    return '$count enregistrées';
  }

  @override
  String get regionsDirectory_setupHint =>
      'Indiquer à un répéteur les régions qu\'il doit relayer';

  @override
  String get settings_regionNameHint => 'Entrer le nom de la région';

  @override
  String get settings_regionAddRegion => 'Ajouter une région';

  @override
  String get settings_regionFetchRegions =>
      'Récupérer les régions à partir des répéteurs';

  @override
  String get settings_regionFetchRegionsFail =>
      'Aucune région n\'a été trouvée';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Cette région a déjà été ajoutée';

  @override
  String get settings_regionName => 'Nom de la région';

  @override
  String get settings_regionDeleted => 'Région supprimée';

  @override
  String get settings_deleteRegion => 'Supprimer la région';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Supprimez $region de la liste des régions ?';
  }

  @override
  String get settings_location => 'Emplacement';

  @override
  String get settings_locationSubtitle => 'Coordonnées GPS';

  @override
  String get settings_locationUpdated => 'Emplacement mis à jour';

  @override
  String get settings_locationBothRequired =>
      'Entrez la latitude et la longitude.';

  @override
  String get settings_locationInvalid => 'Latitude ou longitude invalide.';

  @override
  String get settings_locationGPSEnable => 'Activer le GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Activer la mise à jour automatique de la localisation via GPS';

  @override
  String get settings_locationIntervalSec =>
      'Intervalle de mise à jour du GPS (secondes)';

  @override
  String get settings_locationIntervalInvalid =>
      'L\'intervalle doit être compris entre 60 et 86400 secondes.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Paramètres de contact';

  @override
  String get settings_contactSettingsSubtitle =>
      'Paramètres pour l\'ajout de contacts';

  @override
  String get settings_privacyMode => 'Mode de confidentialité';

  @override
  String get settings_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get settings_privacyModeToggle =>
      'Activez le mode confidentialité pour masquer votre nom et votre localisation dans les annonces.';

  @override
  String get settings_privacyModeEnabled => 'Mode de confidentialité activé';

  @override
  String get settings_privacyModeDisabled =>
      'Mode de confidentialité désactivé';

  @override
  String get settings_privacy => 'Paramètres de confidentialité';

  @override
  String get settings_privacySubtitle => 'Contrôlez les informations partagées';

  @override
  String get settings_privacySettingsDescription =>
      'Choisissez les informations que votre appareil partage avec les autres.';

  @override
  String get settings_denyAll => 'Refuser tout';

  @override
  String get settings_allowByContact => 'Autoriser par drapeaux de contact';

  @override
  String get settings_allowAll => 'Autoriser tout';

  @override
  String get settings_telemetryBaseMode => 'Mode de base Télémétrie';

  @override
  String get settings_telemetryLocationMode =>
      'Mode de localisation de la télémétrie';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Mode d\'environnement de la télémétrie';

  @override
  String get settings_advertLocation => 'Localisation de l\'annonce';

  @override
  String get settings_advertLocationSubtitle =>
      'Inclure la localisation dans l\'annonce';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Annonce zéro saut automatique lors de la mise à jour GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Lorsque la position GPS change, envoyer une annonce zéro saut (nécessite la position dans l\'annonce).';

  @override
  String get settings_multiAck => 'Plusieurs accusés de réception';

  @override
  String get settings_telemetryModeUpdated =>
      'Le mode télémétrie a été mis à jour';

  @override
  String get settings_actions => 'Actions';

  @override
  String get settings_deleteAllPaths => 'Supprimer tous les chemins';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Effacer toutes les données de chemin des contacts.';

  @override
  String get settings_sendAdvertisement => 'S\'annoncer';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Diffuser la présence maintenant';

  @override
  String get settings_advertisementSent => 'Annonce envoyée';

  @override
  String get settings_syncTime => 'Synchroniser l\'heure';

  @override
  String get settings_syncTimeSubtitle =>
      'Régler l\'heure de l\'appareil sur celle du téléphone.';

  @override
  String get settings_timeSynchronized => 'Heure synchronisée';

  @override
  String get settings_refreshContacts => 'Actualiser les contacts';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recharger la liste des contacts depuis l\'appareil';

  @override
  String get settings_rebootDevice => 'Redémarrer l\'appareil';

  @override
  String get settings_rebootDeviceSubtitle => 'Redémarrer l\'appareil MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Êtes-vous sûr de vouloir redémarrer l\'appareil ? Vous serez déconnecté.';

  @override
  String get settings_debug => 'Débogage';

  @override
  String get settings_companionDebugLog => 'Journal de débogage associé';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Commandes, réponses et données brutes pour les protocoles BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Journal de débogage de l\'application';

  @override
  String get settings_appDebugLogSubtitle =>
      'Messages de débogage de l\'application';

  @override
  String get settings_about => 'À propos';

  @override
  String settings_aboutVersion(String version) {
    return 'NOTORYX Core v$version';
  }

  @override
  String get settings_aboutLegalese =>
      'NOTORYX Core • Conçu avec des composants open source de MeshCore Open';

  @override
  String get settings_aboutDescription =>
      'Client Flutter open source pour les appareils de réseau maillé LoRa MeshCore.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Données d\'élévation LOS : Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nom';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoStatus => 'État';

  @override
  String get settings_infoBattery => 'Batterie';

  @override
  String get settings_infoPublicKey => 'Clé publique';

  @override
  String get settings_infoContactsCount => 'Nombre de contacts';

  @override
  String get settings_infoChannelCount => 'Nombre de canaux';

  @override
  String get settings_infoHardware => 'Matériel';

  @override
  String get settings_infoFirmware => 'Firmware';

  @override
  String get settings_presets => 'Préréglages';

  @override
  String get settings_frequency => 'Fréquence (MHz)';

  @override
  String get settings_frequencyHelper => '300,0 - 2 500,0';

  @override
  String get settings_frequencyInvalid => 'Fréquence invalide (300-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bande passante';

  @override
  String get settings_spreadingFactor => 'Facteur d\'étalement (SF)';

  @override
  String get settings_codingRate => 'Taux de codage (CR)';

  @override
  String get settings_txPower => 'Puissance TX (dBm)';

  @override
  String get settings_txPowerHelper => '0 - 22';

  @override
  String get settings_txPowerInvalid => 'Puissance TX invalide (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Répétition hors réseau';

  @override
  String get settings_clientRepeatSubtitle =>
      'Permettre à cet appareil de relayer les paquets du maillage pour les autres.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Pour les transmissions hors réseau, il est nécessaire d\'utiliser les fréquences de 433, 869 ou 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Erreur : $message';
  }

  @override
  String get appSettings_title => 'Paramètres de l\'application';

  @override
  String get appSettings_appearance => 'Apparence';

  @override
  String get appSettings_theme => 'Thème';

  @override
  String get appSettings_themeSystem => 'Défaut système';

  @override
  String get appSettings_themeLight => 'Clair';

  @override
  String get appSettings_themeDark => 'Sombre';

  @override
  String get appSettings_language => 'Langue';

  @override
  String get appSettings_languageSystem => 'Par défaut du système';

  @override
  String get appSettings_languageEn => 'Anglais';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Espagnol';

  @override
  String get appSettings_languageDe => 'Allemand';

  @override
  String get appSettings_languagePl => 'Polonais';

  @override
  String get appSettings_languageSl => 'Slovène';

  @override
  String get appSettings_languagePt => 'Portugais';

  @override
  String get appSettings_languageIt => 'Italien';

  @override
  String get appSettings_languageZh => 'Chinois';

  @override
  String get appSettings_languageSv => 'Suédois';

  @override
  String get appSettings_languageNl => 'Néerlandais';

  @override
  String get appSettings_languageSk => 'Slovaque';

  @override
  String get appSettings_languageBg => 'Bulgare';

  @override
  String get appSettings_languageRu => 'Russe';

  @override
  String get appSettings_languageUk => 'Ukrainien';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 octet';

  @override
  String get repeater_pathHashModeOption1 => '1 à 2 octets';

  @override
  String get repeater_pathHashModeOption2 => '2 à 3 octets';

  @override
  String get repeater_pathHashModeOption3 => '3 à 4 octets';

  @override
  String get appSettings_enableMessageTracing =>
      'Activer le traçage des messages';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Afficher les métadonnées détaillées de routage et de synchronisation des messages';

  @override
  String get appSettings_notifications => 'Notifications';

  @override
  String get appSettings_enableNotifications => 'Activer les notifications';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Recevoir des notifications pour les messages et les annonces';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permission de notification refusée';

  @override
  String get appSettings_notificationsEnabled => 'Notifications activées';

  @override
  String get appSettings_notificationsDisabled => 'Notifications désactivées';

  @override
  String get appSettings_messageNotifications => 'Notifications de messages';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Afficher une notification lors de la réception de nouveaux messages';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notifications des messages de canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Afficher une notification lors de la réception des messages de canal';

  @override
  String digest_body(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages de plus sur ce canal animé',
      one: '1 message de plus sur ce canal animé',
    );
    return '$_temp0';
  }

  @override
  String get appSettings_channelDigest => 'Résumer les canaux animés';

  @override
  String get appSettings_channelDigestSubtitle =>
      'Après 5 alertes en 10 minutes, un canal envoie un résumé toutes les 15 minutes. Mentions, SOS, check-ins et messages directs alertent toujours.';

  @override
  String get appSettings_advertisementNotifications =>
      'Notifications d\'annonces';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Afficher une notification lors de la découverte de nouveaux nœuds';

  @override
  String get appSettings_messaging => 'Messagerie';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Effacer le chemin après le nombre maximal de tentatives';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Réinitialiser le chemin de contact après 5 tentatives d\'envoi infructueuses';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Les chemins seront effacés après 5 échecs.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Les chemins ne seront pas effacés automatiquement.';

  @override
  String get appSettings_autoRouteRotation => 'Rotation automatique du routage';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Alterner entre les meilleurs chemins et le mode flood';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotation automatique du routage activée';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotation automatique du routage désactivée';

  @override
  String get appSettings_maxRouteWeight => 'Poids maximal du chemin';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Poids maximal qu\'un chemin peut accumuler grâce aux livraisons réussies.';

  @override
  String get appSettings_initialRouteWeight => 'Poids initial de l\'itinéraire';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Poids de départ pour les nouveaux chemins découverts';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Incrément du poids de succès';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Poids ajouté à un chemin après une livraison réussie.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Décrément du poids d\'échec';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Poids retiré d\'un chemin après une tentative de livraison infructueuse.';

  @override
  String get appSettings_maxMessageRetries =>
      'Nombre maximal de tentatives d\'envoi';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Nombre de tentatives avant de marquer un message comme ayant échoué.';

  @override
  String get appSettings_battery => 'Batterie';

  @override
  String get appSettings_batteryChemistry => 'Chimie de la batterie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Définir par appareil ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connectez un appareil pour choisir';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'Tension élevée LiPo (3,0-4,35 V)';

  @override
  String get appSettings_mapDisplay => 'Affichage de la carte';

  @override
  String get appSettings_showRepeaters => 'Afficher les répéteurs';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Afficher les nœuds répéteurs sur la carte';

  @override
  String get appSettings_showChatNodes => 'Afficher les nœuds de discussion';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Afficher les nœuds de chat sur la carte';

  @override
  String get appSettings_showOtherNodes => 'Afficher d\'autres nœuds';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Afficher d\'autres types de nœuds sur la carte';

  @override
  String get appSettings_timeFilter => 'Filtre du temps';

  @override
  String get appSettings_timeFilterShowAll => 'Afficher tous les nœuds';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Afficher les nœuds des $hours dernières heures';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtre temporel de la carte';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Afficher les nœuds découverts au cours de :';

  @override
  String get appSettings_allTime => 'Tout le temps';

  @override
  String get appSettings_lastHour => 'Dernière heure';

  @override
  String get appSettings_last6Hours => 'Dernières 6 heures';

  @override
  String get appSettings_last24Hours => 'Dernières 24 heures';

  @override
  String get appSettings_lastWeek => 'La semaine dernière';

  @override
  String get appSettings_rasterTileSource => 'Source de tuiles raster';

  @override
  String get appSettings_stadiaEndpoint => 'Point de terminaison Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Clé API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Requis pour l’utilisation de Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configuré : $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Entrez votre clé API Stadia Maps. Cette application l’utilise pour les requêtes de tuiles raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache de carte hors ligne';

  @override
  String get appSettings_unitsTitle => 'Unités';

  @override
  String get appSettings_unitsMetric => 'Métrique (m/km/°C)';

  @override
  String get appSettings_unitsImperial => 'Impérial (ft / mi / °F)';

  @override
  String get appSettings_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Zone sélectionnée (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Débogage';

  @override
  String get appSettings_appDebugLogging =>
      'Journalisation des débogages de l\'application';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Journaliser les messages de débogage de l\'application pour le dépannage.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Journalisation de débogage de l\'application activée';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Journalisation de débogage de l\'application désactivée';

  @override
  String get contacts_title => 'Contacts';

  @override
  String get contacts_noContacts => 'Aucun contact trouvé.';

  @override
  String get contacts_contactsWillAppear =>
      'Les contacts apparaîtront lorsque les appareils diffuseront leur annonce.';

  @override
  String get contacts_unread => 'Non lu';

  @override
  String get contacts_searchContactsNoNumber => 'Rechercher des contacts...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Rechercher $number$str contacts...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Rechercher $number$str Favoris...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Rechercher $number$str utilisateurs...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Rechercher $number$str Répéteurs...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Rechercher $number$str room server...';
  }

  @override
  String get contacts_noUnreadContacts => 'Aucun contact non lu';

  @override
  String get contacts_noContactsFound => 'Aucun contact ou groupe trouvé.';

  @override
  String get contacts_deleteContact => 'Supprimer le contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Supprimer $contactName des contacts ?';
  }

  @override
  String get contacts_manageRepeater => 'Gérer le répéteur';

  @override
  String get contacts_manageRoom => 'Gérer le room server';

  @override
  String get contacts_roomLogin => 'Connexion au room server';

  @override
  String get contacts_openChat => 'Ouvrir le chat';

  @override
  String get contacts_editGroup => 'Modifier le groupe';

  @override
  String get contacts_deleteGroup => 'Supprimer le groupe';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Supprimer le groupe \"$groupName\" ?';
  }

  @override
  String get contacts_newGroup => 'Nouveau groupe';

  @override
  String get contacts_moreOptions => 'Plus d\'options';

  @override
  String get contacts_searchOpen => 'Rechercher des contacts';

  @override
  String get contacts_searchClose => 'Recherche avancée';

  @override
  String get contacts_groupName => 'Nom du groupe';

  @override
  String get contacts_groupNameRequired => 'Le nom du groupe est obligatoire.';

  @override
  String get contacts_groupNameReserved => 'Ce nom de groupe est réservé';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Le groupe \"$name\" existe déjà.';
  }

  @override
  String get contacts_filterContacts => 'Filtrer les contacts...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Aucun contact ne correspond à votre filtre.';

  @override
  String get contacts_noMembers => 'Aucun membre';

  @override
  String get contacts_lastSeenNow => 'À l\'instant';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 heure';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours heures';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 jour';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days jours';
  }

  @override
  String get contact_info => 'Informations de contact';

  @override
  String get contact_settings => 'Paramètres de contact';

  @override
  String get contact_telemetry => 'Télémétrie';

  @override
  String get contact_lastSeen => 'Vu pour la dernière fois';

  @override
  String get contact_clearChat => 'Effacer la conversation';

  @override
  String get contact_teleBase => 'Base de télémétrie';

  @override
  String get contact_teleBaseSubtitle =>
      'Autoriser le partage du niveau de batterie et de la télémétrie de base';

  @override
  String get contact_teleLoc => 'Emplacement de télémétrie';

  @override
  String get contact_teleLocSubtitle =>
      'Autoriser le partage des données de localisation';

  @override
  String get contact_teleEnv => 'Environnement Télémétrie';

  @override
  String get contact_teleEnvSubtitle =>
      'Autoriser le partage des données des capteurs d\'environnement';

  @override
  String get channels_title => 'Canaux';

  @override
  String get channels_noChannelsConfigured => 'Aucun canal configuré';

  @override
  String get channels_addPublicChannel => 'Ajouter un canal public';

  @override
  String get channels_searchChannels => 'Rechercher des canaux...';

  @override
  String get channels_noChannelsFound => 'Aucun canal trouvé';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Public';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_viaMqtt => 'via MQTT';

  @override
  String get channels_viaMqttSemantics =>
      'Reçu via MQTT, non entendu par votre radio';

  @override
  String get channels_private => 'Privé';

  @override
  String get channels_editChannel => 'Modifier le canal';

  @override
  String get channels_muteChannel => 'Désactiver les notifications du canal';

  @override
  String get channels_unmuteChannel => 'Réactiver les notifications du canal';

  @override
  String get channels_notifyMode => 'Notifications';

  @override
  String get channels_notifyAll => 'Tous les messages';

  @override
  String get channels_notifyMentions => 'Seulement si on me mentionne';

  @override
  String get channels_notifyMuted => 'Muet';

  @override
  String get channels_deleteChannel => 'Supprimer le canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Échec de la suppression du canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" supprimé';
  }

  @override
  String get channels_addChannel => 'Ajouter un canal';

  @override
  String get channels_channelIndexLabel => 'Index du canal';

  @override
  String get channels_channelName => 'Nom du canal';

  @override
  String get channels_usePublicChannel => 'Utiliser le canal public';

  @override
  String get channels_standardPublicPsk => 'PSK public standard';

  @override
  String get channels_pskHex => 'PSK (Hexadécimal)';

  @override
  String get channels_generateRandomPsk => 'Générer une PSK aléatoire';

  @override
  String get channels_enterChannelName => 'Veuillez entrer un nom de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'La PSK doit contenir 32 caractères hexadécimaux.';

  @override
  String channels_channelAdded(String name) {
    return 'Le canal \"$name\" a été ajouté';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Modifier le Canal $index';
  }

  @override
  String get channels_smazCompression => 'Compression SMAZ';

  @override
  String get channels_cyr2latCompression => 'Compression Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Remplace certains caractères cyrilliques par des caractères latins lors de l\'envoi.';

  @override
  String get channels_cyr2latSettingsHeading => 'Paramètres Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Liste des remplacements';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Modifier la configuration JSON des remplacements de caractères';

  @override
  String get channels_cyr2latSettingsDialogHint =>
      'Tableau de remplacement JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorrect : $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Le canal \"$name\" a été mis à jour';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Ajouter un profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nom du profil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Le nom du profil ne peut pas être vide';

  @override
  String get settings_cyr2latProfileAdded => 'Profil ajouté avec succès';

  @override
  String get settings_cyr2latProfileUpdated => 'Profil mis à jour avec succès';

  @override
  String get settings_cyr2latProfileEdit => 'Modifier le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Supprimer le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil supprimé avec succès';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le profil \"$name\" ?';
  }

  @override
  String get channels_publicChannelAdded => 'Canal public ajouté';

  @override
  String get channels_sortBy => 'Trier par';

  @override
  String get channels_sortManual => 'Manuel';

  @override
  String get channels_sortAZ => 'A à Z';

  @override
  String get channels_sortLatestMessages => 'Derniers messages';

  @override
  String get channels_sortUnread => 'Non lus';

  @override
  String get channels_createPrivateChannel => 'Créer un Canal Privé';

  @override
  String get channels_createPrivateChannelDesc =>
      'Sécurisé avec une clé secrète.';

  @override
  String get channels_joinPrivateChannel => 'Rejoindre un Canal Privé';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Entrer manuellement une clé secrète.';

  @override
  String get channels_joinPublicChannel => 'Rejoindre le canal public';

  @override
  String get channels_joinPublicChannelDesc =>
      'Tout le monde peut rejoindre ce canal.';

  @override
  String get channels_joinHashtagChannel => 'Rejoindre un Canal Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'N\'importe qui peut rejoindre les canaux #hashtag.';

  @override
  String get channels_scanQrCode => 'Scanner un QR code';

  @override
  String get channels_scanQrCodeComingSoon => 'Bientôt disponible';

  @override
  String get channels_enterHashtag => 'Entrez le hashtag';

  @override
  String get channels_hashtagHint => 'ex. #equipe';

  @override
  String channels_regionSetTo(String region) {
    return 'Région : $region';
  }

  @override
  String get channels_scopeWholeMesh => 'Tout le maillage';

  @override
  String get channels_scopeExplainer =>
      'Seuls les relais réglés sur la région d\'un canal relaient ses messages. Avec Tout le maillage, tout relais qui les entend le fait.';

  @override
  String get channels_noRegionsYet =>
      'Pas encore de régions. Ajoutez-en une dans les réglages de région, puis choisissez-la ici.';

  @override
  String get channels_regionSaveFailed =>
      'Impossible d\'enregistrer la région du canal. Réessayez.';

  @override
  String get channels_regionNotSet => 'Région : aucune';

  @override
  String get channels_regionSelect_Title => 'Choisissez une région';

  @override
  String get channels_clearRegion => 'Zone dégagée';

  @override
  String get chat_noMessages => 'Aucun message pour le moment';

  @override
  String get chat_sendMessage => 'Envoyer un message';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Envoyer un message à $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Envoyer un message pour commencer';

  @override
  String get chat_originalMessageNotFound => 'Message d\'origine non trouvé';

  @override
  String chat_replyingTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String get chat_location => 'Emplacement';

  @override
  String get chat_typeMessage => 'Saisir un message...';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Message trop long (max $maxBytes octets).';
  }

  @override
  String chat_airtimeEstimate(String seconds) {
    return '≈$seconds s d\'émission';
  }

  @override
  String get chat_messageCopied => 'Message copié';

  @override
  String get chat_messageDeleted => 'Message supprimé';

  @override
  String get chat_retryingMessage => 'Nouvelle tentative d\'envoi du message';

  @override
  String chat_retryCount(int current, int max) {
    return 'Essai $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Sélectionner une action d’envoi';

  @override
  String get chat_sendGif => 'Envoyer un GIF';

  @override
  String get chat_limitToArea => 'Limiter à une zone';

  @override
  String get chat_limitToAreaTitle => 'Envoyer seulement dans…';

  @override
  String get chat_limitToAreaHelp =>
      'Les répéteurs dotés du firmware de corridor de diffusion ne relaient le message que dans cette zone. Les autres répéteurs l\'ignorent, sauf s\'ils autorisent votre région de corridor.';

  @override
  String chat_limitToAreaRadius(int km) {
    return '$km km autour de vous';
  }

  @override
  String chat_limitToAreaActive(int km) {
    return 'Uniquement dans un rayon de $km km';
  }

  @override
  String get chat_limitToAreaOff => 'Aucune limite';

  @override
  String get chat_limitToAreaNeedsPosition =>
      'Définissez la position de votre radio pour limiter les messages à une zone.';

  @override
  String get chat_sendImageLora => 'Envoyer une image via MeshCore';

  @override
  String get chat_imagePickFailed => 'Je n\'ai pas pu ouvrir cette image';

  @override
  String get chat_receivedGif => 'Reçu un GIF';

  @override
  String get chat_reply => 'Répondre';

  @override
  String get chat_addReaction => 'Ajouter une réaction';

  @override
  String get chat_me => 'Moi';

  @override
  String get reaction_report => 'Réactions emoji';

  @override
  String get emojiCategorySmileys => 'Émojis';

  @override
  String get emojiCategoryGestures => 'Gestes';

  @override
  String get emojiCategoryHearts => 'Cœurs';

  @override
  String get emojiCategoryObjects => 'Objets';

  @override
  String get gifPicker_title => 'Choisir un GIF';

  @override
  String get gifPicker_searchHint => 'Rechercher des GIF...';

  @override
  String get gifPicker_poweredBy => 'Propulsé par GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Aucun GIF trouvé';

  @override
  String get gifPicker_failedLoad => 'Impossible de charger les GIFs';

  @override
  String get gifPicker_failedSearch => 'Recherche de GIFs échouée';

  @override
  String get gifPicker_noInternet => 'Aucune connexion internet';

  @override
  String get debugLog_appTitle => 'Journal de débogage de l\'application';

  @override
  String get debugLog_bleTitle => 'Journal de débogage BLE';

  @override
  String get debugLog_copyLog => 'Copier le journal';

  @override
  String get debugLog_clearLog => 'Effacer le journal';

  @override
  String get debugLog_copied => 'Journal de débogage copié';

  @override
  String get debugLog_bleCopied => 'Journal BLE copié';

  @override
  String get debugLog_noEntries => 'Aucun journal de débogage pour le moment.';

  @override
  String get debugLog_enableInSettings =>
      'Activer le débogage de l\'application dans les paramètres';

  @override
  String get debugLog_frames => 'Cadres';

  @override
  String get debugLog_rawLogRx => 'Enregistrement brut - RX';

  @override
  String get debugLog_noBleActivity =>
      'Pas d\'activité BLE enregistrée pour le moment.';

  @override
  String debugFrame_length(int count) {
    return 'Longueur du cadre : $count octets';
  }

  @override
  String debugFrame_command(String value) {
    return 'Commande : 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Message :';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Clé publique de destination : $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Timestamp : $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Indicateurs : 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Type de texte : $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Texte brut';

  @override
  String debugFrame_text(String text) {
    return '- Texte : \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dump hexadécimal :';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sauts',
      one: 'saut',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Supprimer le chemin';

  @override
  String get chat_noPathHistoryYet =>
      'Aucun historique de parcours disponible.\nEnvoyez un message pour découvrir les parcours.';

  @override
  String get chat_pathCleared =>
      'Chemin effacé. Le prochain message redécouvrira la route.';

  @override
  String get chat_fullPath => 'Chemin complet';

  @override
  String get routing_title => 'Routage';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Manuel';

  @override
  String get routing_modeAutoHint =>
      'Sélectionne automatiquement le meilleur chemin connu, et utilise le flood si aucun chemin n\'est connu.';

  @override
  String get routing_modeFloodHint =>
      'Diffusion via tous les répéteurs. La méthode la plus fiable, mais qui utilise plus de temps d\'antenne.';

  @override
  String get routing_modeManualHint =>
      'Envoie toujours selon le chemin exact que vous avez défini.';

  @override
  String get routing_currentRoute => 'Route actuelle';

  @override
  String get routing_directNoHops => 'Direct — sans relais';

  @override
  String get routing_noPathYet =>
      'Aucun chemin pour le moment. Le prochain message passera en flood jusqu\'à ce qu\'une route soit découverte.';

  @override
  String get routePick_open => 'Vue et choix de route';

  @override
  String get routePick_openHint =>
      'Voir la qualité de chaque saut et choisir une route plus fiable';

  @override
  String routePick_title(String name) {
    return 'Route vers $name';
  }

  @override
  String get routePick_current => 'Route actuelle';

  @override
  String get routePick_flooding =>
      'Pas de route fixe : les messages inondent le maillage jusqu’à ce qu’une route soit apprise.';

  @override
  String get routePick_direct => 'Direct';

  @override
  String routePick_hopUnknown(String id) {
    return 'Relais $id';
  }

  @override
  String get routePick_notMeasured => 'Pas encore mesuré';

  @override
  String get routePick_measure => 'Mesurer cette route';

  @override
  String get routePick_measuring => 'Traçage…';

  @override
  String get routePick_measured => 'Mesuré à l’instant.';

  @override
  String get routePick_noAnswer =>
      'Pas de réponse au traçage. Un relais de la route est peut-être hors de portée.';

  @override
  String get routePick_floodDone =>
      'Route effacée. Le prochain message inondera pour en trouver une nouvelle.';

  @override
  String get routePick_suggested => 'Suggérée';

  @override
  String routePick_suggestBody(String route, int score) {
    return 'Une route plus fiable : $route (score $score).';
  }

  @override
  String get routePick_use => 'Utiliser';

  @override
  String routePick_useLabel(String route) {
    return 'Utiliser la route $route';
  }

  @override
  String get routePick_options => 'Routes au choix';

  @override
  String get routePick_optionsHint =>
      'Chaque route entendue pour ce contact, notée de 0 à 100 selon le signal des liens, l’historique de livraison, la longueur et la fraîcheur.';

  @override
  String get routePick_none =>
      'Aucune route entendue. Envoyez un message pour en découvrir une.';

  @override
  String get routePick_other => 'Autres choix';

  @override
  String get routePick_build => 'Composer une route';

  @override
  String get routePick_flood => 'Laisser le maillage trouver une route';

  @override
  String get routePick_explainer =>
      'La mesure envoie un traçage le long de la route et retour : chaque lien entre relais est mesuré dans les deux sens. Le dernier lien vers le contact ne peut pas être tracé. Les mesures sont gardées 30 jours et valent pour toute route utilisant le même lien.';

  @override
  String routePick_score(int score) {
    return 'Score $score sur 100';
  }

  @override
  String routePick_hopLabel(
    int number,
    String name,
    String quality,
    String out,
    String back,
  ) {
    return 'Saut $number : $name. Lien $quality, aller $out décibels, retour $back décibels.';
  }

  @override
  String get routePick_lastLink =>
      'Dernier lien vers le contact : non mesurable par traçage';

  @override
  String routePick_linkLine(String out, String back) {
    return 'Aller $out dB · retour $back dB';
  }

  @override
  String routePick_optionLine(int score, int hops) {
    return 'Score $score · sauts : $hops';
  }

  @override
  String routePick_record(int ok, int tries) {
    return 'livrés $ok sur $tries';
  }

  @override
  String routePick_weakest(String snr) {
    return 'lien le plus faible $snr dB';
  }

  @override
  String get routePick_inUse => 'Utilisée';

  @override
  String get routing_floodBroadcast => 'Diffusion via tous les répéteurs';

  @override
  String get routing_editPath => 'Modifier le chemin';

  @override
  String get routing_forgetPath => 'Oublier le chemin';

  @override
  String get routing_knownPaths => 'Chemins connus';

  @override
  String get routing_knownPathsHint => 'Touchez un chemin pour l\'utiliser.';

  @override
  String get routing_inUse => 'En cours d\'utilisation';

  @override
  String get routing_qualityStrong => 'Premier saut fort';

  @override
  String get routing_qualityGood => 'Premier saut correct';

  @override
  String get routing_qualityFair => 'Premier saut moyen';

  @override
  String get routing_qualityWorked => 'A déjà fonctionné';

  @override
  String get routing_qualityFlood => 'Entendu via flood';

  @override
  String get routing_qualityUntested => 'Non testé';

  @override
  String routing_lastWorked(String when) {
    return 'a fonctionné $when';
  }

  @override
  String get routing_neverWorked => 'jamais confirmé';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes livrés, $failures échoués';
  }

  @override
  String get routing_floodDelivery => 'Livraison flood';

  @override
  String get pathEditor_title => 'Créer un chemin';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count sur 64 sauts';
  }

  @override
  String get pathEditor_noHops =>
      'Aucun saut pour le moment. Touchez les répéteurs ci-dessous pour les ajouter dans l\'ordre, ou enregistrez sans saut pour envoyer directement.';

  @override
  String get pathEditor_addHops => 'Ajouter les sauts dans l\'ordre';

  @override
  String get pathEditor_searchRepeaters => 'Rechercher des répétiteurs';

  @override
  String get pathEditor_advancedHex => 'Avancé : chemin hexadécimal brut';

  @override
  String get pathEditor_hexLabel => 'Préfixes hexadécimaux';

  @override
  String get pathEditor_hexHelper =>
      'Deux caractères hexadécimaux par saut, séparés par des virgules.';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Invalide : $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 sauts';

  @override
  String get pathEditor_usePath => 'Utiliser ce chemin';

  @override
  String get pathEditor_removeHop => 'Supprimer le saut';

  @override
  String get pathEditor_unknownHop => 'Répéteur non identifié';

  @override
  String get chat_pathSavedLocally =>
      'Sauvegardé localement. Connectez-vous pour synchroniser.';

  @override
  String get chat_pathDeviceConfirmed => 'Appareil confirmé.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'L\'appareil n\'a pas encore été confirmé.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Chemin';

  @override
  String get chat_publicKey => 'Clé publique';

  @override
  String get chat_compressOutgoingMessages =>
      'Compresser les messages sortants';

  @override
  String get chat_floodForced => 'Flood (forcé)';

  @override
  String get chat_directForced => 'Direct (forcé)';

  @override
  String chat_hopsForced(int count) {
    return '$count sauts (forcés)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'Point d\'intérêt partagé';

  @override
  String chat_unread(int count) {
    return 'Non lu : $count';
  }

  @override
  String get chat_markAsUnread => 'Signaler comme non lu';

  @override
  String get chat_newMessages => 'Nouveaux messages';

  @override
  String get chat_openLink => 'Ouvrir le lien ?';

  @override
  String get chat_openLinkConfirmation =>
      'Voulez-vous ouvrir ce lien dans votre navigateur ?';

  @override
  String get chat_open => 'Ouvrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Impossible d\'ouvrir le lien : $url';
  }

  @override
  String get chat_invalidLink => 'Format de lien invalide';

  @override
  String get map_title => 'Carte des nœuds';

  @override
  String get map_searchHint => 'Rechercher par nom ou ID de nœud';

  @override
  String get map_activity => 'Activité';

  @override
  String get map_online => 'En ligne';

  @override
  String get map_recent => 'Récents';

  @override
  String get map_stale => 'Rancide';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Masqué';

  @override
  String get map_centerOnNode => 'Centrer sur le nœud';

  @override
  String get map_details => 'Détails';

  @override
  String get map_noGps => 'Aucun GPS';

  @override
  String get map_noResults => 'Aucun nœud correspondant';

  @override
  String get map_lineOfSight => 'Ligne de vue';

  @override
  String get map_losScreenTitle => 'Ligne de vue';

  @override
  String get map_noNodesWithLocation =>
      'Aucun nœud avec des données de localisation';

  @override
  String get map_nodesNeedGps =>
      'Les nœuds doivent partager leurs coordonnées GPS\npour apparaître sur la carte.';

  @override
  String map_nodesCount(int count) {
    return 'Nœuds : $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Épingles : $count';
  }

  @override
  String get map_chat => 'Conversation';

  @override
  String get map_repeater => 'Répéteur';

  @override
  String get map_room => 'Room server';

  @override
  String get map_sensor => 'Capteur';

  @override
  String get map_pinDm => 'Épingle (DM)';

  @override
  String get map_pinPrivate => 'Épingle (privé)';

  @override
  String get map_pinPublic => 'Épingle (public)';

  @override
  String get map_lastSeen => 'Vu pour la dernière fois';

  @override
  String get map_disconnectConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter de cet appareil ?';

  @override
  String get map_from => 'Depuis';

  @override
  String get map_source => 'Source';

  @override
  String get map_flags => 'Drapeaux';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Chemin';

  @override
  String get map_location => 'Localisation';

  @override
  String get map_estLocation => 'Localisation estimée';

  @override
  String get map_publicKey => 'Clé publique';

  @override
  String get map_publicKeyPrefixHint => 'p. ex. ab12';

  @override
  String get map_shareMarkerHere => 'Partager le marqueur ici';

  @override
  String get map_setAsMyLocation => 'Définir comme ma localisation';

  @override
  String get floodCorridor_title => 'Corridor de diffusion';

  @override
  String get floodCorridor_previewToHere =>
      'Aperçu du corridor de diffusion jusqu\'ici';

  @override
  String get floodCorridor_requesting =>
      'Demande d\'un corridor à votre radio…';

  @override
  String get floodCorridor_unsupported =>
      'Le firmware de votre radio ne prend pas en charge les corridors de diffusion.';

  @override
  String get floodCorridor_noProposal =>
      'Votre radio n\'a pas pu proposer de corridor. Vérifiez qu\'une position est définie.';

  @override
  String floodCorridor_circleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cercles',
      one: '1 cercle',
    );
    return '$_temp0';
  }

  @override
  String floodCorridor_repeatersInside(int inside, int total) {
    return '$inside sur $total répéteurs connus à l\'intérieur';
  }

  @override
  String get floodCorridor_straightLine =>
      'Ligne droite : aucun répéteur connu sur le trajet';

  @override
  String get floodCorridor_followsRepeaters => 'Suit vos répéteurs connus';

  @override
  String get floodCorridor_horizonLimited =>
      'Les répéteurs connus n\'atteignent pas la cible ; le reste est une ligne droite';

  @override
  String get floodCorridor_thinStretch =>
      'Une partie du corridor compte peu de répéteurs connus';

  @override
  String get floodCorridor_moreCoverage =>
      'Exiger plus de couverture de répéteurs';

  @override
  String get floodCorridor_previewNote =>
      'Aperçu uniquement. Les répéteurs sans firmware de corridor n\'appliquent pas les corridors.';

  @override
  String get map_pinLabel => 'Libellé de l\'épingle';

  @override
  String get map_label => 'Étiquette';

  @override
  String get map_pointOfInterest => 'Point d\'intérêt';

  @override
  String get map_sendToContact => 'Envoyer au contact';

  @override
  String get map_sendToChannel => 'Envoyer sur le canal';

  @override
  String get map_noChannelsAvailable => 'Aucun canal disponible';

  @override
  String get map_publicLocationShare => 'Partage public de localisation';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Vous êtes sur le point de partager une localisation dans $channelLabel. Ce canal est public et toute personne disposant de la PSK peut la voir.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connectez-vous à un appareil pour partager des marqueurs';

  @override
  String get map_filterNodes => 'Filtrer les nœuds';

  @override
  String get map_nodeTypes => 'Types de nœuds';

  @override
  String get map_chatNodes => 'Nœuds de chat';

  @override
  String get map_repeaters => 'Répéteurs';

  @override
  String get map_otherNodes => 'Autres nœuds';

  @override
  String get map_showOverlaps => 'Chevauchements de clés de répéteur';

  @override
  String get map_keyPrefix => 'Préfixe de clé';

  @override
  String get map_filterByKeyPrefix => 'Filtrer par préfixe de clé';

  @override
  String get map_publicKeyPrefix => 'Préfixe de clé publique';

  @override
  String get map_markers => 'Marqueurs';

  @override
  String get map_showSharedMarkers => 'Afficher les marqueurs partagés';

  @override
  String get map_showGuessedLocations =>
      'Afficher les emplacements estimés des nœuds';

  @override
  String get map_showDiscoveryContacts => 'Afficher les contacts de découverte';

  @override
  String get map_guessedLocation => 'Localisation estimée';

  @override
  String get map_lastSeenTime => 'Vu pour la dernière fois';

  @override
  String get map_sharedPin => 'Épingle partagée';

  @override
  String get map_sharedAt => 'Partagé';

  @override
  String get map_joinRoom => 'Rejoindre le room server';

  @override
  String get map_manageRepeater => 'Gérer le répéteur';

  @override
  String get map_tapToAdd =>
      'Appuyez sur les nœuds pour les ajouter au chemin.';

  @override
  String get map_runTrace => 'Exécuter la traçage de chemin';

  @override
  String get map_runTraceWithReturnPath => 'Revenir sur le même chemin.';

  @override
  String get map_removeLast => 'Supprimer le dernier';

  @override
  String get map_pathTraceCancelled => 'Traçage de chemin annulé';

  @override
  String get mapCache_title => 'Cache de carte hors ligne';

  @override
  String get mapCache_selectAreaFirst =>
      'Sélectionnez d\'abord une zone à mettre en cache';

  @override
  String get mapCache_noTilesToDownload =>
      'Aucune tuile à télécharger pour cette zone.';

  @override
  String get mapCache_downloadTilesTitle => 'Télécharger les tuiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Télécharger $count tuiles pour une utilisation hors ligne ?';
  }

  @override
  String get mapCache_downloadAction => 'Télécharger';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tuiles mises en cache';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tuiles mises en cache ($failed en échec)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Effacer le cache hors ligne';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Supprimer toutes les tuiles de carte mises en cache ?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Le cache hors ligne a été effacé.';

  @override
  String get mapCache_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String get mapCache_cacheArea => 'Zone à mettre en cache';

  @override
  String get mapCache_useCurrentView => 'Utiliser la vue actuelle';

  @override
  String get mapCache_zoomRange => 'Plage de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimation des tuiles : $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '$completed / $total téléchargées';
  }

  @override
  String get mapCache_downloadTilesButton => 'Télécharger les tuiles';

  @override
  String get mapCache_clearCacheButton => 'Vider le cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Téléchargements échoués : $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Résumé des tuiles en cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Les téléchargements hors ligne en masse sont désactivés pour $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Les téléchargements hors ligne en masse sont désactivés pour $source dans cette configuration de l\'app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tuiles en cache pour la source : $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'En cache dans la zone/le zoom choisis : $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Taille approximative du cache : $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, O $west';
  }

  @override
  String get time_justNow => 'Maintenant';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minutes auparavant';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h auparavant';
  }

  @override
  String time_daysAgo(int days) {
    return '$days jours avant';
  }

  @override
  String get time_hour => 'heure';

  @override
  String get time_hours => 'heures';

  @override
  String get time_day => 'jour';

  @override
  String get time_days => 'jours';

  @override
  String get time_week => 'semaine';

  @override
  String get time_weeks => 'semaines';

  @override
  String get time_month => 'mois';

  @override
  String get time_months => 'mois';

  @override
  String get time_minutes => 'minutes';

  @override
  String get time_allTime => 'Tout le temps';

  @override
  String get dialog_disconnect => 'Déconnecter';

  @override
  String get dialog_disconnectConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter de cet appareil ?';

  @override
  String get login_repeaterLogin => 'Connexion au répéteur';

  @override
  String get login_roomLogin => 'Connexion au room server';

  @override
  String get login_password => 'Mot de passe';

  @override
  String get login_enterPassword => 'Entrez votre mot de passe';

  @override
  String get login_savePassword => 'Sauvegarder le mot de passe';

  @override
  String get login_savePasswordSubtitle =>
      'Le mot de passe sera stocké en toute sécurité sur cet appareil.';

  @override
  String get login_repeaterDescription =>
      'Entrez le mot de passe du répéteur pour accéder aux paramètres et à l\'état.';

  @override
  String get login_roomDescription =>
      'Entrez le mot de passe de la pièce pour accéder aux paramètres et à l\'état.';

  @override
  String get login_routing => 'Redirection';

  @override
  String get login_routingMode => 'Mode de routage';

  @override
  String get login_autoUseSavedPath => 'Auto (utiliser le chemin sauvegardé)';

  @override
  String get login_forceFloodMode => 'Mode tout le réseau forcé';

  @override
  String get login_managePaths => 'Gérer les chemins';

  @override
  String get login_login => 'Connexion';

  @override
  String login_attempt(int current, int max) {
    return 'Essayer $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Connexion échouée : $error';
  }

  @override
  String get login_failedMessage =>
      'Connexion échouée. Soit le mot de passe est incorrect, soit le relais est injoignable.';

  @override
  String relogin_done(String name) {
    return 'Radio reconnectée : reconnecté à $name.';
  }

  @override
  String relogin_failed(String name) {
    return 'Radio reconnectée, mais $name n\'a pas répondu à la nouvelle connexion. Reconnectez-vous avant de modifier les réglages.';
  }

  @override
  String get login_failRadioOffline =>
      'Votre radio n\'est pas connectée, la connexion n\'a donc pas été envoyée. Connectez-la et réessayez.';

  @override
  String get login_failSend =>
      'Votre radio n\'a pas accepté la demande de connexion. Reconnectez-la et réessayez.';

  @override
  String login_failNoAnswerPath(int hops, String option, String section) {
    return 'Aucune réponse par le chemin enregistré ($hops sauts). Il est peut-être périmé : activez “$option” dans $section et réessayez. Un mauvais mot de passe ne reçoit pas de réponse non plus.';
  }

  @override
  String get login_failRejected =>
      'Le relais a répondu et refusé le mot de passe.';

  @override
  String get login_failNoAnswerFlood =>
      'Aucune réponse par inondation. Le relais est peut-être hors de portée, éteint ou occupé, ou le mot de passe est faux (les relais n\'y répondent pas). Réessayez plus près.';

  @override
  String get common_reload => 'Recharger';

  @override
  String get common_clear => 'Effacer';

  @override
  String get path_currentPathLabel => 'Chemin actuel';

  @override
  String get path_noRepeatersFound => 'Aucun répéteur ou room server trouvé.';

  @override
  String get repeater_management => 'Gestion des répéteurs';

  @override
  String get room_management => 'Gestion du room server';

  @override
  String get repeater_guest => 'Informations sur les répéteurs';

  @override
  String get room_guest => 'Informations sur le serveur';

  @override
  String get repeater_managementTools => 'Outils de Gestion';

  @override
  String get repeater_guestTools => 'Outils pour les invités';

  @override
  String get repeater_status => 'État';

  @override
  String get repeater_statusSubtitle =>
      'Afficher l\'état, les statistiques et les voisins du répéteur';

  @override
  String get repeater_telemetry => 'Télémetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Afficher la télémétrie des capteurs et les statistiques du système';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Envoyer des commandes au répéteur';

  @override
  String get repeater_neighbors => 'Voisins';

  @override
  String get repeater_neighborsSubtitle => 'Afficher les voisins de saut nuls.';

  @override
  String get repeater_settings => 'Paramètres';

  @override
  String get repeater_settingsSubtitle =>
      'Configurer les paramètres du répéteur';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronisation de l\'horloge après la connexion';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Envoyer automatiquement une notification \"synchronisation de l\'heure\" après une connexion réussie.';

  @override
  String repeater_cliLateReply(String command, String reply) {
    return 'Réponse tardive à « $command » : $reply';
  }

  @override
  String repeater_clockWrongNotice(String name) {
    return 'L\'horloge de $name est fausse. Ses annonces paraîtront anciennes.';
  }

  @override
  String get repeater_clockSyncAction => 'Synchroniser';

  @override
  String repeater_clockSyncDone(String name) {
    return 'L\'horloge de $name correspond maintenant à votre téléphone.';
  }

  @override
  String repeater_clockAhead(String name) {
    return 'L\'horloge de $name est en avance sur votre téléphone et ne peut pas être reculée.';
  }

  @override
  String repeater_clockSyncFailed(String name) {
    return 'Impossible de régler l\'horloge de $name. Essayez Paramètres → Synchroniser l\'heure maintenant.';
  }

  @override
  String get repeater_statusTitle => 'État du répéteur';

  @override
  String get repeater_routingMode => 'Mode de routage';

  @override
  String get repeater_refresh => 'Rafraîchir';

  @override
  String get repeater_autoCheck =>
      'Vérifier toutes les 15 minutes tant que c\'est ouvert';

  @override
  String get repeater_autoCheckStarted =>
      'État vérifié toutes les 15 minutes tant que cet écran reste ouvert. Chaque vérification est une requête radio.';

  @override
  String get repeater_autoCheckStopped => 'Vérification automatique arrêtée.';

  @override
  String get repeater_statusRequestTimeout =>
      'Demande de statut délai dépassé.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Erreur lors du chargement du statut : $error';
  }

  @override
  String get repeater_systemInformation => 'Informations Système';

  @override
  String get repeater_battery => 'Batterie';

  @override
  String get repeater_clockAtLogin => 'Horloge (au démarrage)';

  @override
  String get repeater_uptime => 'Disponibilité';

  @override
  String get repeater_queueLength => 'Longueur de la file d\'attente';

  @override
  String get repeater_debugFlags => 'Marqueurs de débogage';

  @override
  String get repeater_radioStatistics => 'Statistiques Radio';

  @override
  String get repeater_lastRssi => 'Dernier RSSI';

  @override
  String get repeater_lastSnr => 'Dernier SNR';

  @override
  String get repeater_noiseFloor => 'Niveau de Bruit';

  @override
  String get repeater_txAirtime => 'TX Airtime';

  @override
  String get repeater_rxAirtime => 'RX Airtime';

  @override
  String get repeater_chanUtil => 'Utilisation du canal';

  @override
  String get repeater_packetStatistics => 'Statistiques des paquets';

  @override
  String get repeater_sent => 'Envoyé';

  @override
  String get repeater_received => 'Reçu';

  @override
  String get repeater_duplicates => 'Doublons';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days jours ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total : $total, Tout le réseau : $flood, Direct : $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total : $total, Tout le réseau : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Tout le réseau : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total : $total';
  }

  @override
  String get repeater_settingsTitle => 'Paramètres du répéteur';

  @override
  String get repeater_basicSettings => 'Paramètres de base';

  @override
  String get repeater_repeaterName => 'Nom du répéteur';

  @override
  String get repeater_repeaterNameHelper => 'Afficher le nom de ce répéteur';

  @override
  String get repeater_adminPassword => 'Mot de passe Administrateur';

  @override
  String get repeater_adminPasswordHelper => 'Mot de passe d\'accès complet';

  @override
  String get repeater_guestPassword => 'Mot de passe invité';

  @override
  String get repeater_guestPasswordHelper =>
      'Accès en lecture seule avec mot de passe';

  @override
  String get repeater_radioSettings => 'Paramètres Radio';

  @override
  String get repeater_frequencyMhz => 'Fréquence (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX Puissance';

  @override
  String get repeater_txPowerHelper => '1 à 30 dBm';

  @override
  String get repeater_bandwidth => 'Bande passante';

  @override
  String get repeater_spreadingFactor => 'Facteur de répartition (SF)';

  @override
  String get repeater_codingRate => 'Taux de codage (CR)';

  @override
  String get repeater_locationSettings => 'Paramètres de localisation';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper =>
      'Degrés décimaux (par exemple, 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper =>
      'Degrés décimaux (par exemple, -122,4194)';

  @override
  String get repeater_features => 'Fonctionnalités';

  @override
  String get repeater_packetForwarding => 'Mode répéteur';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Activer le répéteur pour transmettre des paquets';

  @override
  String get repeater_guestAccess => 'Accès Invité';

  @override
  String get repeater_guestAccessSubtitle =>
      'Autoriser l\'accès invité en lecture seule';

  @override
  String get repeater_privacyMode => 'Mode de confidentialité';

  @override
  String get repeater_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get repeater_advertisementSettings => 'Paramètres d\'annonces';

  @override
  String get repeater_localAdvertInterval =>
      'Intervalle des annonces Locale (0 saut)';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get repeater_floodAdvertInterval =>
      'Intervalle des annonces à tout le réseau (flood)';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours heures';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervalle d\'annonces cryptées';

  @override
  String get repeater_dangerZone => 'Zone dangereuse';

  @override
  String get repeater_rebootRepeater => 'Redémarrer Répéteur';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Réinitialiser l\'appareil répéteur';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Êtes-vous sûr de vouloir redémarrer ce répéteur ?';

  @override
  String get repeater_regenerateIdentityKey => 'Ré générer la clé d\'identité';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Générer une nouvelle paire de clés publique/privée';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Cela générera une nouvelle identité pour le répéteur. Continuer ?';

  @override
  String get repeater_eraseFileSystem => 'Supprimer le système de fichiers';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formater le système de fichiers du répéteur';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'AVERTISSEMENT : Cela effacera toutes les données du répéteur. Cela ne peut pas être annulé !';

  @override
  String get repeater_eraseSerialOnly =>
      'Erase n\'est disponible que via la console série.';

  @override
  String repeater_commandSent(String command) {
    return 'Commande envoyée : $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Erreur lors de l\'envoi de la commande : $error';
  }

  @override
  String get repeater_confirm => 'Confirmer';

  @override
  String get repeater_settingsSaved =>
      'Les paramètres ont été enregistrés avec succès.';

  @override
  String get repeater_settingsConfirmed =>
      'Réglages enregistrés et confirmés par le relais';

  @override
  String repeater_settingsUnconfirmed(int count) {
    return 'Réglages enregistrés, mais $count n\'ont pas pu être relus pour confirmation';
  }

  @override
  String repeater_readBackMismatch(String key, String value) {
    return '$key se relit comme $value';
  }

  @override
  String get repeater_rxGain => 'Augmentation du rendement de RX';

  @override
  String get repeater_rxGainHelper =>
      'Meilleure sensibilité, consommation de courant plus élevée (uniquement pour les modèles SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain =>
      'Renforcer les gains de RX grâce à la mise à jour';

  @override
  String get repeater_multiAcks => 'Plusieurs accusés de réception';

  @override
  String get repeater_multiAcksSubtitle =>
      'Valider les messages via plusieurs chemins pour une meilleure livraison.';

  @override
  String get repeater_refreshMultiAcks =>
      'Renvoyer plusieurs accusés de réception';

  @override
  String get repeater_networkHealth => 'Santé du réseau';

  @override
  String get repeater_loopDetect => 'Détection de boucles';

  @override
  String get repeater_loopDetectHelper =>
      'Envoyer des paquets de données qui semblent former des boucles de routage.';

  @override
  String get repeater_loopDetectOff => 'Désactivé';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Modéré';

  @override
  String get repeater_loopDetectStrict => 'Strict';

  @override
  String get repeater_dutyCycle => 'Cycle de fonctionnement';

  @override
  String get repeater_dutyCycleHelper =>
      'Pourcentage maximal de temps d\'antenne';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informations sur le propriétaire';

  @override
  String get repeater_ownerInfoHelper =>
      'Métadonnées publiques pour cet appareil';

  @override
  String get repeater_refreshOwnerInfo =>
      'Rafraîchir les informations du propriétaire';

  @override
  String get repeater_floodMax => 'Nombre maximal de sauts en flood';

  @override
  String get repeater_floodMaxHelper =>
      'Nombre maximal de paquets de données qu\'un flux peut transmettre (0-64)';

  @override
  String get repeater_advancedSettings => 'Avancé';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Réglages avancés pour les opérateurs expérimentés';

  @override
  String get repeater_pathHashMode => 'Mode de hachage de chemin';

  @override
  String get repeater_pathHashModeHelper =>
      'Octets utilisés pour encoder l\'ID de ce routeur dans les balises de détection de flux/boucles. 0 = 1 octet (256 ID, jusqu\'à 64 sauts), 1 = 2 octets (65 000 ID, jusqu\'à 32 sauts), 2 = 3 octets (16 millions d\'ID, jusqu\'à 21 sauts). Les versions 1.13 et antérieures utilisent des chemins multi-octets ; à partir de la version 1.14, cela n\'est plus nécessaire.';

  @override
  String get repeater_keySettings => 'Modifier les clés d\'identité';

  @override
  String get repeater_keySettingsSubtitle =>
      'Modifier la paire de clés publique/privée';

  @override
  String get repeater_prvKey => 'Clé privée';

  @override
  String get repeater_prvKeyHelper =>
      'Une nouvelle clé privée pour le répéteur, une chaîne hexadécimale de 128 caractères.';

  @override
  String get repeater_generatePrvKey => 'Générez une paire de clés aléatoire';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Arrêter la recherche de la paire de clés';

  @override
  String get repeater_pubKey => 'Clé publique';

  @override
  String get repeater_pubKeyHelper =>
      'Voici la clé publique associée à la clé privée générée. Vous ne pouvez pas la définir directement.';

  @override
  String get repeater_pubKeyPrefix => 'Préfixe souhaité';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Trouvez une clé publique qui commence par ces chiffres hexadécimaux. Nombre de tentatives nécessaires : $tries.';
  }

  @override
  String get repeater_txDelay => 'Délai de transmission en flood';

  @override
  String get repeater_txDelayHelper =>
      'Intervalle de retransmission pour le trafic flood, en multipliant le temps d\'émission des paquets (0-2, valeur par défaut : 0,5). Une valeur plus élevée réduit les collisions, mais ralentit la transmission.';

  @override
  String get repeater_directTxDelay => 'Délai de transmission direct';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervalle de retransmission pour le trafic direct (non flood), en multipliant le temps de transmission des paquets (0-2, valeur par défaut : 0,3).';

  @override
  String get repeater_intThresh => 'Seuil de perturbation';

  @override
  String get repeater_intThreshHelper =>
      'Seuil dépassé pour la calibration du niveau de bruit de la radio, afin de rejeter les interférences supérieures à ce niveau. 0 désactive – ne mettez cette valeur que si vous constatez des erreurs RX dans une bande de fréquences bruyante.';

  @override
  String get repeater_agcResetInterval =>
      'Intervalle de réinitialisation de l\'AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'À quelle fréquence réinitialiser le contrôle automatique du gain de la radio pour revenir à un état normal ? Chaque seconde, ou à chaque multiple de 4. Désactiver la réinitialisation périodique avec 0.';

  @override
  String get repeater_actionsTitle => 'Actions';

  @override
  String get repeater_sendAdvert => 'Envoyer une annonce flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Diffuser une annonce flood via le réseau.';

  @override
  String get repeater_sendAdvertZeroHop => 'Envoyer une annonce sans relais';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Diffuser une annonce d\'un seul saut (sans relais)';

  @override
  String get repeater_clockSync => 'Synchroniser l\'heure maintenant';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envoyez l\'heure de votre téléphone au répéteur.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action a réussi';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action a échoué : $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Paramètres sauvegardés — redémarrer le répéteur pour appliquer les modifications.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Certaines configurations ont échoué : $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Erreur lors de la sauvegarde des paramètres : $error';
  }

  @override
  String get repeater_refreshBasicSettings =>
      'Rafraîchir les paramètres de base';

  @override
  String get repeater_refreshRadioSettings => 'Rafraîchir les paramètres Radio';

  @override
  String get repeater_refreshTxPower => 'Rafraîchir la puissance TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Rafraîchir le routage des paquets';

  @override
  String get repeater_refreshGuestAccess => 'Rafraîchir l\'accès invité';

  @override
  String get repeater_refreshPrivacyMode =>
      'Rafraîchir le Mode Confidentialité';

  @override
  String repeater_refreshed(String label) {
    return '$label rafraîchi';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Erreur lors du rafraîchissement de $label';
  }

  @override
  String get repeater_cliTitle => 'CLI du répéteur';

  @override
  String get repeater_debugNextCommand => 'Déboguer la prochaine commande';

  @override
  String get repeater_commandHelp => 'Aide';

  @override
  String get repeater_clearHistory => 'Effacer l\'historique';

  @override
  String get repeater_noCommandsSent =>
      'Aucune commande n\'a encore été envoyée.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Saisissez une commande ci-dessous ou utilisez les commandes rapides';

  @override
  String get repeater_enterCommandHint => 'Entrer la commande...';

  @override
  String get repeater_previousCommand => 'Commande précédente';

  @override
  String get repeater_nextCommand => 'Prochaine commande';

  @override
  String get repeater_enterCommandFirst => 'Entrez d\'abord une commande';

  @override
  String get repeater_cliCommandFrameTitle => 'Frame de commande CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obtenir le nom';

  @override
  String get repeater_cliQuickGetRadio => 'Obtenir la radio';

  @override
  String get repeater_cliQuickGetTx => 'Obtenir TX';

  @override
  String get repeater_cliQuickNeighbors => 'Voisins';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Diffuser';

  @override
  String get repeater_cliQuickClock => 'Horloge';

  @override
  String get repeater_cliQuickClockSync => 'Synchronisation de l\'horloge';

  @override
  String get repeater_cliQuickDiscovery => 'Découvrir les voisins';

  @override
  String get repeater_cliHelpAdvert => 'Envoie un paquet d\'annonce';

  @override
  String get repeater_cliHelpReboot =>
      'Redémarre l\'appareil. (Note, vous risquez d\'obtenir \'Timeout\' ce qui est normal)';

  @override
  String get repeater_cliHelpClock =>
      'Affiche l\'heure actuelle par l\'horloge de chaque appareil.';

  @override
  String get repeater_cliHelpPassword =>
      'Définit un nouveau mot de passe administrateur pour l\'appareil.';

  @override
  String get repeater_cliHelpVersion =>
      'Affiche la version du périphérique et la date de construction du micrologiciel.';

  @override
  String get repeater_cliHelpClearStats =>
      'Réinitialise divers compteurs de statistiques à zéro.';

  @override
  String get repeater_cliHelpSetAf => 'Définit le facteur de temps d\'air.';

  @override
  String get repeater_cliHelpSetTx =>
      'Définit la puissance de transmission LoRa en dBm (réinitialisation requise pour appliquer).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Active ou désactive le rôle du répéteur pour ce nœud.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Room server) Si \"activé\", alors un mot de passe vide permettra la connexion, mais ne permettra pas de publier dans la pièce. (lecture seule uniquement)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Définit le nombre maximal de sauts pour les paquets de balayage entrants (si >= max, le paquet n\'est pas acheminé).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Définit le seuil d\'interférence (en dB). La valeur par défaut est de 14. Définir sur 0 désactive la détection des interférences de canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Définit l\'intervalle pour réinitialiser le contrôleur de gain automatique. Mettez à 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Active ou désactive la fonctionnalité « double ACKs ».';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Définit l\'intervalle entre chaque émission d\'une annonce locale (sans relais). Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Définit l\'intervalle du minuteur en heures pour envoyer un paquet d\'annonce massive. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Définit/met à jour le mot de passe de l\'invité. (pour les répéteurs, les connexions d\'invités peuvent envoyer la requête \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Définit le nom de l\'annonce.';

  @override
  String get repeater_cliHelpSetLat =>
      'Définit la latitude de la carte des annonces. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetLon =>
      'Définit la longitude de la carte de l\'annonce. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Définit complètement de nouveaux paramètres de radio et les enregistre dans les préférences. Nécessite une commande \"redémarrage\" pour les appliquer.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Paramètres (expérimental) de base pour appliquer un léger délai aux paquets reçus, en fonction de la force du signal/score. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Définit un facteur multiplié par le temps de fonctionnement en mode vers tout le réseau (flood) pour un paquet et avec un système de slot aléatoire, afin de retarder son envoi (pour diminuer la probabilité de collisions).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Identique à txdelay, mais pour appliquer un délai aléatoire au transfert des paquets en mode direct.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Activer/Désactiver le pont.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Définir le délai avant de renvoyer les paquets.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Choisissez si le pont retransmettra les paquets reçus ou les paquets transmis.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Définir la vitesse de communication série pour les ponts Rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Définir le secret du pont pour les ponts espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Définit un facteur personnalisé pour ajuster la tension de la batterie signalée (uniquement pris en charge sur certains cartes).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Définit des paramètres radio temporaires pour le nombre de minutes donné, puis revient aux paramètres radio d\'origine. (ne sauvegarde pas dans les préférences).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifie l’ACL. Supprime l’entrée correspondante (par préfixe de clé publique) si \"permissions\" est égal à zéro. Ajoute une nouvelle entrée si la clé publique hexadécimale a une longueur complète et n’est pas actuellement dans l’ACL. Met à jour l’entrée en fonction du préfixe de clé publique. Les bits de permission varient en fonction du rôle du firmware, mais les 2 bits inférieurs sont : 0 (Invité), 1 (Lecture seule), 2 (Lecture/écriture), 3 (Administrateur).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtenir le type de pont : aucun, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Démarre l\'enregistrement des paquets dans le système de fichiers.';

  @override
  String get repeater_cliHelpLogStop =>
      'Arrêter de journaliser les paquets vers le système de fichiers.';

  @override
  String get repeater_cliHelpLogErase =>
      'Supprime les journaux de paquets du système de fichiers.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Affiche une liste d\'autres nœuds répéteurs entendus via des annonces sans relais. Chaque ligne est id-préfixe-hexadécimal:timestamp:snr-fois-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Supprime la première entrée correspondante (par préfixe de clé publique (hexadécimal)) de la liste des voisins.';

  @override
  String get repeater_cliHelpRegion =>
      '(série uniquement) Liste toutes les régions définies et les autorisations actuelles d\'annonces sur tout le réseau (flood).';

  @override
  String get repeater_cliHelpRegionLoad =>
      'REMARQUE : il s\'agit d\'une invocation multi-commande spéciale. Chaque commande subséquente est un nom de région (indenté avec des espaces pour indiquer la hiérarchie parent, avec un minimum d\'un espace). Terminé par l\'envoi d\'une ligne vide/commande.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Recherche la région avec le préfixe de nom donné (ou \"\" pour l\'étendue globale). Répond avec \"-> nom-de-région (nom-parent) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Ajoute ou met à jour une définition de région avec le nom donné.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Supprime une définition de région avec le nom donné.';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Définit les autorisations de \"Flot\" pour la région donnée. (\'\' pour la portée globale/héritée)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Supprime l\'autorisation \'F\'lood\' pour la région donnée. (NOTE : à ce stade, il n\'est pas conseillé de l\'utiliser sur l\'étendue globale/héritée !! )';

  @override
  String get repeater_cliHelpRegionHome =>
      'Répond avec la région \'maison\' actuelle. (Note appliquée nulle part pour l\'instant, réservée à une utilisation future)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Définit la région \'maison\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Conserve la liste/la carte des régions dans le stockage.';

  @override
  String get repeater_cliHelpGps =>
      'Affiche l’état du GPS. Lorsque le GPS est éteint, il répond uniquement « éteint », si allumé, il répond avec « allumé », l’état, la correction, le nombre de satellites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Activer/désactiver le GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronise l\'heure du nœud avec l\'horloge GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Définit la position du nœud aux coordonnées GPS et enregistre les préférences.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Donne la configuration de l\'annonce de la localisation du nœud :\n- none : ne pas inclure la localisation dans les annonces\n- share : partager la localisation GPS (du SensorManager)\n- prefs : annoncer la localisation stockée dans les préférences';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Définit la configuration de l\'annonce de localisation.';

  @override
  String get repeater_commandsListTitle => 'Liste des commandes';

  @override
  String get repeater_commandsListNote =>
      'NOTE : pour les diverses commandes « set »..., il existe également une commande « get »...';

  @override
  String get repeater_general => 'Général';

  @override
  String get repeater_settingsCategory => 'Paramètres';

  @override
  String get repeater_bridge => 'Pont';

  @override
  String get repeater_logging => 'Journalisation';

  @override
  String get repeater_neighborsRepeaterOnly => 'Voisins (Uniquement répéteur)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestion des régions (uniquement pour le répéteur)';

  @override
  String get repeater_regionNote =>
      'Les commandes de région ont été introduites pour gérer les définitions et les autorisations des régions.';

  @override
  String get repeater_gpsManagement => 'Gestion GPS';

  @override
  String get repeater_gpsNote =>
      'La commande GPS a été introduite pour gérer les sujets liés à la localisation.';

  @override
  String get repeater_getCategory => 'Obtenir des valeurs';

  @override
  String get repeater_powerMgmt => 'Gestion de l\'énergie';

  @override
  String get repeater_sensors => 'Capteurs';

  @override
  String get repeater_cliHelpPowerOff =>
      'Éteint l\'appareil. (aucune réponse n\'est attendue)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Réinitialise l\'horloge à une époque connue et redémarre l\'appareil.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envoie une publicité sans intermédiaire (uniquement aux voisins immédiats).';

  @override
  String get repeater_cliHelpStartOta =>
      'Démarre une mise à jour du firmware par voie radio sur les cartes prises en charge.';

  @override
  String get repeater_cliHelpTime =>
      'Définit l\'heure de l\'appareil sur les secondes de l\'époque Unix spécifiée. L\'heure ne peut pas reculer.';

  @override
  String get repeater_cliHelpBoard =>
      'Indique le fabricant du panneau / l\'identifiant du matériel.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envoie une requête de découverte de nœuds aux voisins proches. (Uniquement pour les répéteurs)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indique si le mode d\'économie d\'énergie est activé ou désactivé.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Active ou désactive le mode d\'économie d\'énergie (si pris en charge).';

  @override
  String get repeater_cliHelpErase =>
      '(Uniquement pour les appareils) Formate le système de fichiers de l\'appareil. Efface tous les paramètres et les contacts.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Définit le cycle de transmission maximal autorisé en pourcentage (de 1 à 100). Ajuste automatiquement le facteur de temps d\'émission.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Uniquement pour les séries) Remplace la clé privée d\'identification de l\'appareil. Un redémarrage est nécessaire pour appliquer. Génère une nouvelle clé publique.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Uniquement pour les SX126x) Active le gain RX amplifié pour une meilleure sensibilité à des courants plus élevés.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Définit la chaîne d\'informations de contact du propriétaire, qui figure dans les annonces. Utilisez \'|\' pour les sauts de ligne.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Définit le mode de hachage de chemin. 0 = mode ancien, 1 = mode standard, 2 = mode strict. Influence la façon dont les chemins de routage sont correspondus.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Définit la sensibilité de la détection des boucles de routage : désactivée, minimale, modérée ou stricte.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Uniquement pour les modèles série) Permet de régler rapidement la fréquence. Redémarrage nécessaire. Il est préférable d\'utiliser l\'option \"réglage radio\" pour configurer tous les paramètres radio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Définit le canal WiFi (de 1 à 14) utilisé par le pont.';

  @override
  String get repeater_cliHelpGetName => 'Affiche le nom du nœud configuré.';

  @override
  String get repeater_cliHelpGetRole =>
      'Indique le rôle du firmware (répéteur, serveur de pièce, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Affiche la clé publique du dispositif.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Uniquement pour les séries) Affiche la clé privée de l\'appareil. Traitez-la comme une information confidentielle.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indique si le transfert de paquets (en tant que routeur) est activé ou désactivé.';

  @override
  String get repeater_cliHelpGetTx => 'Indique la puissance actuelle en dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Affiche la fréquence radio configurée en MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Affiche tous les paramètres radio : fréquence, largeur de bande, facteur de dispersion, taux de codage.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Uniquement pour les SX126x) Affiche l\'état du gain amplifié de la réception.';

  @override
  String get repeater_cliHelpGetAf =>
      'Indique le facteur de temps d\'antenne actuel.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Affiche le cycle de fonctionnement actuel autorisé en pourcentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Indique le seuil d\'interférence du canal en dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Indique l\'intervalle de réinitialisation de l\'AGC en secondes.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indique si le mode \"double ACK\" est activé (1) ou désactivé (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indique si l\'accès en lecture seule pour les invités est autorisé.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Indique l\'intervalle publicitaire local en minutes.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Indique l\'intervalle publicitaire pour la diffusion de l\'annonce en heures.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Affiche le mot de passe invité configuré.';

  @override
  String get repeater_cliHelpGetLat => 'Affiche la latitude configurée.';

  @override
  String get repeater_cliHelpGetLon => 'Affiche la longitude configurée.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Affiche la valeur de base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Indique le facteur de délai de transmission en mode flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Indique le facteur de délai direct.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Indique le nombre maximal de fois où le niveau de l\'eau a atteint son point culminant.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Affiche la chaîne d\'informations de contact du propriétaire.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Affiche le mode \"hash de chemin\" (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Illustre la sensibilité à la détection des boucles.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Uniquement pour les séries) Liste les entrées de contrôle d\'accès sur un répéteur.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indique si le pont est activé.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Indique le délai du pont en millisecondes.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indique si le pont transmet des paquets RX ou TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Uniquement pour le pont RS232) Affiche la vitesse de communication du pont.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Affiche le canal WiFi du pont.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Uniquement pour le pont ESPNow) Affiche la clé partagée du pont.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Uniquement pour le NRF52) Affiche la version du chargeur initial.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Affiche le multiplicateur de l\'ADC (mise à l\'échelle de la tension de la batterie).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indique si le système dispose de fonctionnalités de gestion de l\'alimentation.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indique la source d\'alimentation actuelle : externe ou batterie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Indique les raisons les plus récentes de réinitialisation et d\'arrêt.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Affiche la tension de la batterie au démarrage, en millivolts (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lit une valeur de configuration personnalisée pour un capteur en utilisant une touche.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Crée une configuration personnalisée pour un capteur.';

  @override
  String get repeater_cliHelpSensorList =>
      'Affiche toutes les configurations de capteurs personnalisées, avec une pagination à partir d\'un index de départ optionnel.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Affiche la portée régionale par défaut actuelle.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Définit la portée régionale par défaut. Utilisez \"<null>\" pour la réinitialiser.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Énumère les régions autorisant la circulation des véhicules en cas de flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Liste les régions qui interdisent la circulation en cas de flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Uniquement pour les séries) Affiche des statistiques au niveau des paquets.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Uniquement pour les séries) Affiche les statistiques de la radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Uniquement pour les séries) Affiche les statistiques du micrologicem intégré.';

  @override
  String get telemetry_receivedData => 'Données de télémétrie reçues';

  @override
  String get telemetry_requestTimeout => 'Demande de télémétrie expirée.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Erreur lors du chargement de la télémétrie : $error';
  }

  @override
  String get telemetry_noData => 'Aucune donnée de télémétrie disponible.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batterie';

  @override
  String get telemetry_voltageLabel => 'Tension';

  @override
  String get telemetry_mcuTemperatureLabel => 'Température du MCU';

  @override
  String get telemetry_temperatureLabel => 'Température';

  @override
  String get telemetry_currentLabel => 'Actuellement';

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
  String get telemetry_digitalInputLabel => 'Entrée numérique';

  @override
  String get telemetry_digitalOutputLabel => 'Sortie numérique';

  @override
  String get telemetry_analogInputLabel => 'Entrée analogique';

  @override
  String get telemetry_analogOutputLabel => 'Sortie analogique';

  @override
  String get telemetry_genericLabel => 'Capteur générique';

  @override
  String get telemetry_luminosityLabel => 'Luminosité';

  @override
  String get telemetry_presenceLabel => 'Présence';

  @override
  String get telemetry_humidityLabel => 'Humidité';

  @override
  String get telemetry_accelerometerLabel => 'Accéléromètre';

  @override
  String get telemetry_pressureLabel => 'Pression';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Fréquence';

  @override
  String get telemetry_percentageLabel => 'Pourcentage';

  @override
  String get telemetry_concentrationLabel => 'Concentration';

  @override
  String get telemetry_powerLabel => 'Puissance';

  @override
  String get telemetry_distanceLabel => 'Distance';

  @override
  String get telemetry_energyLabel => 'Énergie';

  @override
  String get telemetry_directionLabel => 'Direction';

  @override
  String get telemetry_timeLabel => 'Heure';

  @override
  String get telemetry_gyrometerLabel => 'Gyromètre';

  @override
  String get telemetry_colourLabel => 'Couleur';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interrupteur';

  @override
  String get telemetry_polylineLabel => 'Polyligne';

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
  String get telemetry_autoFetchQuantity => 'Nombre de requêtes';

  @override
  String get telemetry_error => 'Impossible de récupérer les données';

  @override
  String get neighbors_receivedData => 'Données des voisins reçues';

  @override
  String get neighbors_requestTimedOut => 'Les voisins demandent un délai.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Erreur lors du chargement des voisins : $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Répéteurs Voisins';

  @override
  String get neighbors_noData =>
      'Aucune donnée concernant les voisins disponible.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Clé publique inconnue $pubkey';
  }

  @override
  String get neighbors_heardUnknown => 'Heard: before clock was set';

  @override
  String neighbors_heardAgo(String time) {
    return 'Écouté : $time auparavant';
  }

  @override
  String get channelPath_title => 'Chemin de paquet';

  @override
  String get channelPath_viewMap => 'Afficher la carte';

  @override
  String get channelPath_otherObservedPaths => 'Autres chemins observés';

  @override
  String get channelPath_repeaterHops => 'Sauts du répéteur';

  @override
  String get channelPath_noHopDetails =>
      'Les détails de l\'envoi ne sont pas fournis pour ce paquet.';

  @override
  String get channelPath_sourceLabel => 'Source';

  @override
  String get channelPath_sourceMqtt => 'MQTT';

  @override
  String get channelPath_viaMqttNoRfPath =>
      'Ce message est arrivé par MQTT. Votre radio ne l\'a pas entendu, il n\'y a donc pas de chemin radio depuis votre radio.';

  @override
  String get channelPath_messageDetails => 'Détails du message';

  @override
  String get channelPath_senderLabel => 'Expéditeur';

  @override
  String get channelPath_timeLabel => 'Temps';

  @override
  String get channelPath_repeatsLabel => 'Répétitions';

  @override
  String channelPath_pathLabel(int index) {
    return 'Chemin $index';
  }

  @override
  String get channelPath_observedLabel => 'Observé';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Chemin observé $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Aucune donnée de localisation';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Inconnu';

  @override
  String get channelPath_floodPath => 'Tout le réseau';

  @override
  String get channelPath_directPath => 'Afficher';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total sauts';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed sur $total sauts';
  }

  @override
  String get channelPath_mapTitle => 'Carte du chemin';

  @override
  String get channelPath_noRepeaterLocations =>
      'Aucune position de répéteur disponible pour ce chemin.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Chemin $index (Principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Chemin';

  @override
  String get channelPath_observedPathHeader => 'Chemin observé';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Aucun détail de saut disponible pour ce paquet.';

  @override
  String get channelPath_unknownRepeater => 'Répéteur Inconnu';

  @override
  String get community_title => 'Communauté';

  @override
  String get community_create => 'Créer une Communauté';

  @override
  String get community_createDesc =>
      'Créer une nouvelle communauté et la partager via QR code.';

  @override
  String get community_join => 'Rejoindre';

  @override
  String get community_joinTitle => 'Rejoindre la communauté';

  @override
  String community_joinConfirmation(String name) {
    return 'Souhaitez-vous rejoindre la communauté \"$name\" ?';
  }

  @override
  String get community_scanQr => 'Scanner un QR code de communauté';

  @override
  String get community_scanInstructions =>
      'Pointez l\'appareil photo vers un QR code de communauté.';

  @override
  String get community_showQr => 'Afficher le QR Code';

  @override
  String get community_publicChannel => 'Communauté Publique';

  @override
  String get community_hashtagChannel => 'Hashtag Communauté';

  @override
  String get community_name => 'Nom de la communauté';

  @override
  String get community_enterName => 'Entrez le nom de la communauté';

  @override
  String community_created(String name) {
    return 'Communauté \"$name\" créée';
  }

  @override
  String community_joined(String name) {
    return 'Rejoint la communauté \"$name\"';
  }

  @override
  String get community_qrTitle => 'Partager Communauté';

  @override
  String community_qrInstructions(String name) {
    return 'Scanner ce QR code pour rejoindre $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Les canaux hashtag de la communauté ne sont accessibles qu\'aux membres de la communauté';

  @override
  String get community_invalidQrCode => 'QR code de communauté non valide';

  @override
  String get community_alreadyMember => 'Déjà membre';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Vous êtes déjà membre de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Ajouter un Canal Public de la Communauté';

  @override
  String get community_addPublicChannelHint =>
      'Ajouter automatiquement le canal public pour cette communauté';

  @override
  String get community_noCommunities =>
      'Aucun groupe n\'a été rejoint pour le moment.';

  @override
  String get community_scanOrCreate =>
      'Scanner un QR code ou créer une communauté pour commencer';

  @override
  String get community_manageCommunities => 'Gérer les Communautés';

  @override
  String get community_delete => 'Quitter la communauté';

  @override
  String community_deleteConfirm(String name) {
    return 'Quitter \"$name\" ?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Cela supprimera également $count canal/canaux et leurs messages.';
  }

  @override
  String community_deleted(String name) {
    return 'Communauté \"$name\" quittée';
  }

  @override
  String get community_regenerateSecret => 'Régénérer le secret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Régénérer la clé secrète pour \"$name\" ? Tous les membres devront scanner le nouveau QR code pour continuer à communiquer.';
  }

  @override
  String get community_regenerate => 'Régénérer';

  @override
  String community_secretRegenerated(String name) {
    return 'Mot de passe secret régénéré pour \"$name\"';
  }

  @override
  String get community_updateSecret => 'Mettre à jour le secret';

  @override
  String community_secretUpdated(String name) {
    return 'Modification secrète mise à jour pour \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scanner le nouveau QR code pour mettre à jour le mot de passe pour \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Ajouter un Hashtag Communauté';

  @override
  String get community_addHashtagChannelDesc =>
      'Ajouter un canal hashtag pour cette communauté';

  @override
  String get community_selectCommunity => 'Sélectionner Communauté';

  @override
  String get community_regularHashtag => 'Hashtag régulier';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag public (tout le monde peut rejoindre)';

  @override
  String get community_communityHashtag => 'Hashtag de la communauté';

  @override
  String get community_communityHashtagDesc =>
      'Exclusif aux membres de la communauté';

  @override
  String community_forCommunity(String name) {
    return 'Pour $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrer et trier';

  @override
  String get listFilter_sortBy => 'Trier par';

  @override
  String get listFilter_latestMessages => 'Derniers messages';

  @override
  String get listFilter_heardRecently => 'Écoute récemment';

  @override
  String get listFilter_az => 'A à Z';

  @override
  String get listFilter_fewestHops => 'Moins de sauts';

  @override
  String get contacts_sectionLive => 'En direct (moins de 15 min)';

  @override
  String get contacts_sectionToday => 'Aujourd\'hui';

  @override
  String get contacts_sectionThisWeek => 'Cette semaine';

  @override
  String get contacts_sectionOlder => 'Plus anciens';

  @override
  String get listFilter_filters => 'Filtres';

  @override
  String get listFilter_all => 'Tout';

  @override
  String get listFilter_favorites => 'Préférences';

  @override
  String get listFilter_addToFavorites => 'Ajouter à mes favoris';

  @override
  String get listFilter_removeFromFavorites => 'Supprimer des favoris';

  @override
  String get listFilter_users => 'Utilisateurs';

  @override
  String get listFilter_repeaters => 'Répéteurs';

  @override
  String get listFilter_roomServers => 'Serveurs de salle';

  @override
  String get listFilter_unreadOnly => 'Messages non lus seulement';

  @override
  String get listFilter_newGroup => 'Nouveau groupe';

  @override
  String get traceCard_title => 'Fiche de trace';

  @override
  String get traceCard_open => 'Partager la fiche de trace';

  @override
  String traceCard_from(String name) {
    return 'De $name';
  }

  @override
  String traceCard_to(String name) {
    return 'Vers $name';
  }

  @override
  String traceCard_sentAt(String time) {
    return 'Envoyé $time';
  }

  @override
  String traceCard_roundTrip(String seconds) {
    return 'Aller-retour $seconds s';
  }

  @override
  String traceCard_hops(int count) {
    return 'Sauts : $count';
  }

  @override
  String get traceCard_backToYou => 'Retour vers vous';

  @override
  String traceCard_distance(String distance) {
    return 'Parcours $distance';
  }

  @override
  String traceCard_weakest(String snr) {
    return 'Lien le plus faible $snr';
  }

  @override
  String get traceCard_noMap =>
      'Aucune position connue pour ce parcours, donc pas de carte.';

  @override
  String get traceCard_guessed => 'position estimée';

  @override
  String get traceCard_mapLabel => 'Carte de l\'aller-retour';

  @override
  String get traceCard_shareImage => 'Partager l\'image';

  @override
  String get traceCard_shareText => 'Partager le texte';

  @override
  String get traceCard_shareFailed =>
      'Impossible de partager la fiche de trace.';

  @override
  String get traceCard_snrUnknown => 'pas de SNR';

  @override
  String get pathTrace_you => 'Vous';

  @override
  String get pathTrace_failed => 'Échec du traçage du chemin.';

  @override
  String get pathTrace_notAvailable => 'Le traçage du chemin est indisponible.';

  @override
  String get pathTrace_refreshTooltip => 'Actualiser le traçage du chemin';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Un ou plusieurs des sauts manquent d\'une localisation !';

  @override
  String get pathTrace_clearTooltip => 'Effacer le chemin';

  @override
  String get losSelectStartEnd =>
      'Sélectionnez les nœuds de début et de fin pour LOS.';

  @override
  String losRunFailed(String error) {
    return 'Échec de la vérification de la ligne de vue : $error';
  }

  @override
  String get losClearAllPoints => 'Effacer tous les points';

  @override
  String get losRunToViewElevationProfile =>
      'Exécutez LOS pour afficher le profil d\'altitude';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Appuyez sur les nœuds ou appuyez longuement sur la carte pour des points personnalisés';

  @override
  String get losShowDisplayNodes => 'Afficher les nœuds d\'affichage';

  @override
  String get losCustomPoints => 'Points personnalisés';

  @override
  String losCustomPointLabel(int index) {
    return 'Personnalisé $index';
  }

  @override
  String get losPointA => 'Point A';

  @override
  String get losPointB => 'Point B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A : $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B : $value $unit';
  }

  @override
  String get losRun => 'Exécuter la LOS';

  @override
  String get losNoElevationData => 'Aucune donnée d\'altitude';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS clair, clairance minimale $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloqué par $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS : vérification...';

  @override
  String get losStatusNoData => 'LOS : aucune donnée';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS : $clear/$total clair, $blocked bloqué, $unknown inconnu';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Données d\'altitude indisponibles pour un ou plusieurs échantillons.';

  @override
  String get losErrorInvalidInput =>
      'Données de points/d\'altitude non valides pour le calcul de la LOS.';

  @override
  String get losRenameCustomPoint => 'Renommer le point personnalisé';

  @override
  String get losPointName => 'Nom du point';

  @override
  String get losShowPanelTooltip => 'Afficher le panneau LOS';

  @override
  String get losHidePanelTooltip => 'Masquer le panneau LOS';

  @override
  String get losElevationAttribution =>
      'Données d’altitude : Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizon radio';

  @override
  String get losLegendLosBeam => 'Ligne de visée';

  @override
  String get losLegendTerrain => 'Terrain';

  @override
  String get losLegendFresnel => 'Zone de Fresnel';

  @override
  String losFresnelClear(int percent) {
    return 'Zone de Fresnel dégagée à $percent% au point le plus serré. 60% ou plus, c\'est bien.';
  }

  @override
  String losFresnelPartial(int percent) {
    return 'Zone de Fresnel dégagée à seulement $percent% au point le plus serré. Visez 60% ou plus : montez une antenne ou déplacez un point.';
  }

  @override
  String get losFresnelBlocked =>
      'Le relief coupe la zone de Fresnel et le faisceau. Montez une antenne ou déplacez un point.';

  @override
  String get compass_openHint => 'M\'y diriger';

  @override
  String get compass_onTarget => 'Droit devant';

  @override
  String compass_turnRight(int degrees) {
    return 'Tournez de $degrees° à droite';
  }

  @override
  String compass_turnLeft(int degrees) {
    return 'Tournez de $degrees° à gauche';
  }

  @override
  String compass_bearing(int degrees, String point) {
    return 'Cap $degrees° $point';
  }

  @override
  String get compass_noSensor =>
      'Cet appareil n\'a pas de boussole : la flèche est dessinée avec le nord en haut.';

  @override
  String get compass_calibrate =>
      'La boussole est imprécise. Faites quelques huit avec le téléphone pour la calibrer.';

  @override
  String get compass_magneticNote =>
      'Orientation sur le nord magnétique tant que votre position est inconnue.';

  @override
  String get compass_noPosition =>
      'Votre position est encore inconnue. Autorisez la localisation du téléphone ou définissez la position de la radio.';

  @override
  String get compass_noNodePosition =>
      'Ce nœud n\'a pas partagé sa position : rien à viser.';

  @override
  String get compass_usePhoneLocation => 'Utiliser la position du téléphone';

  @override
  String get compass_sourcePhone => 'Votre position vient du GPS du téléphone.';

  @override
  String get compass_sourceRadio => 'Votre position vient de la radio.';

  @override
  String get nodeLook_menu => 'Photo ou couleur';

  @override
  String nodeLook_title(String name) {
    return 'Apparence de $name';
  }

  @override
  String get nodeLook_hint =>
      'Uniquement sur ce téléphone. Jamais envoyé sur le maillage.';

  @override
  String get nodeLook_choosePhoto => 'Choisir une photo';

  @override
  String get nodeLook_removePhoto => 'Retirer la photo';

  @override
  String get nodeLook_clear => 'Utiliser l\'apparence par défaut';

  @override
  String nodeLook_colorN(int index) {
    return 'Couleur $index';
  }

  @override
  String get nodeLook_photoFailed =>
      'Impossible d\'utiliser cette photo. Essayez-en une autre.';

  @override
  String get bg_title => 'Arrière-plan';

  @override
  String get bg_kindTheme => 'Halo du thème';

  @override
  String get bg_kindSolid => 'Couleur';

  @override
  String get bg_kindLinear => 'Dégradé';

  @override
  String get bg_kindMesh => 'Fondu maillé';

  @override
  String get bg_kindPhoto => 'Photo';

  @override
  String get bg_color1 => 'Première couleur';

  @override
  String get bg_color2 => 'Deuxième couleur';

  @override
  String bg_colorN(int index) {
    return 'Couleur $index';
  }

  @override
  String get bg_dim => 'Assombrir';

  @override
  String get bg_blur => 'Flou';

  @override
  String get bg_choosePhoto => 'Choisir une photo';

  @override
  String get bg_reset => 'Revenir à l\'arrière-plan du thème';

  @override
  String get bg_hint =>
      'Les cartes en verre dépoli se posent dessus. Augmentez Assombrir si le texte est difficile à lire.';

  @override
  String get bg_previewTitle => 'Aperçu';

  @override
  String get bg_previewBody => 'Voici le texte sur une carte en verre.';

  @override
  String get bg_photoNotBackedUp =>
      'La photo reste sur ce téléphone et n\'est pas incluse dans les sauvegardes.';

  @override
  String get bg_photoFailed =>
      'Impossible d\'utiliser cette photo. Essayez-en une autre.';

  @override
  String get losBlockedSpotsTitle => 'Places occupés';

  @override
  String get losBlockedSpotsHint =>
      'Sélectionnez un emplacement bloqué pour le mettre en évidence sur la carte.';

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
  String get losSelectedObstructionTitle => 'Obstruction sélectionnée';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqué par $obstruction, à une hauteur de $heightUnit, à une distance de $distanceFromA par rapport à A et à une distance de $distanceFromB par rapport à B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Fréquence';

  @override
  String get losFrequencyInfoTooltip => 'Voir les détails du calcul';

  @override
  String get losFrequencyDialogTitle => 'Calcul de l’horizon radio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'À partir de k=$baselineK à $baselineFreq MHz, le calcul ajuste le facteur k pour la bande actuelle de $frequencyMHz MHz, ce qui définit la limite incurvée de l\'horizon radio.';
  }

  @override
  String get contacts_pathTrace => 'Traçage de chemin';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Tracer le chemin vers le répéteur';

  @override
  String get contacts_repeaterPing => 'Pinguer le répéteur';

  @override
  String get contacts_roomPathTrace => 'Traçage du chemin vers le room server';

  @override
  String get contacts_roomPing => 'Pinguer le room server';

  @override
  String get contacts_chatTraceRoute => 'Tracer le chemin';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Tracer l\'itinéraire vers $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Le presse-papiers est vide.';

  @override
  String get contacts_pasteNotContact =>
      'Ce n’est pas un contact MeshCore. Copiez un lien ou une annonce meshcore://, puis réessayez.';

  @override
  String get contacts_invalidAdvertFormat => 'Données de contact non valides';

  @override
  String get contacts_contactImported => 'Le contact a été importé.';

  @override
  String get contacts_contactImportFailed =>
      'Échec de l\'importation du contact.';

  @override
  String get contacts_zeroHopAdvert => 'Annonce Zero saut';

  @override
  String get contacts_floodAdvert => 'Annonce à tout le réseau';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copier l\'annonce dans le presse-papiers';

  @override
  String get contacts_addContactFromClipboard =>
      'Ajouter un contact depuis le presse-papiers';

  @override
  String get contacts_ShareContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get contacts_ShareContactZeroHop => 'Partager un contact par annonce';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Envoyer un contact par annonce.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Échec de l\'envoi du contact.';

  @override
  String get contacts_contactAdvertCopied =>
      'Annonce copiée dans le presse-papiers.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'La copie de l\'annonce vers le presse-papiers a échoué.';

  @override
  String get notification_activityTitle => 'Activité MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages',
      one: 'message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages de canal',
      one: 'message de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nouveaux nœuds',
      one: 'nouveau nœud',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nouveau $contactType découvert';
  }

  @override
  String get notification_receivedNewMessage => 'Nouveau message reçu';

  @override
  String get settings_gpxExportRepeaters =>
      'Exporter les répéteurs / room servers au format GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exporte les répéteurs / roomserver avec une localisation vers un fichier GPX.';

  @override
  String get settings_gpxExportContacts =>
      'Exporter les compagnons au format GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exporte les compagnons avec un emplacement vers un fichier GPX.';

  @override
  String get settings_gpxExportAll =>
      'Exporter tous les contacts au format GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exporte tous les contacts avec une localisation vers un fichier GPX.';

  @override
  String get settings_gpxExportSuccess => 'Fichier GPX exporté avec succès.';

  @override
  String get settings_gpxExportNoContacts => 'Aucun contact à exporter.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Non pris en charge sur votre appareil/Système d\'exploitation';

  @override
  String get settings_gpxExportError =>
      'Une erreur s\'est produite lors de l\'exportation.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Emplacements des répéteurs et room servers';

  @override
  String get settings_gpxExportChat => 'Emplacements des compagnons';

  @override
  String get settings_gpxExportAllContacts =>
      'Tous les emplacements des contacts';

  @override
  String get settings_gpxExportShareText =>
      'Données de carte exportées à partir de NOTORYX Core';

  @override
  String get settings_gpxExportShareSubject =>
      'NOTORYX Core exporter les données de carte GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Répéteurs à proximité';

  @override
  String get snrIndicator_lastSeen => 'Vu pour la dernière fois';

  @override
  String get contactsSettings_title => 'Paramètres des contacts';

  @override
  String get contactsSettings_autoAddTitle => 'Découverte automatique';

  @override
  String get contactsSettings_otherTitle =>
      'Autres paramètres liés aux contacts';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Ajouter automatiquement les utilisateurs';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les utilisateurs découverts';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Ajouter automatiquement les répéteurs';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les répéteurs découverts';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Ajouter automatiquement les room servers';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les room servers découverts';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Ajouter automatiquement les capteurs';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les capteurs découverts.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Écraser le plus ancien';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Lorsque la liste de contacts est pleine, le contact le plus ancien non favori sera remplacé.';

  @override
  String get discoveredContacts_Title => 'Contacts découverts';

  @override
  String get discoveredContacts_noMatching => 'Aucun contact correspondant';

  @override
  String get discoveredContacts_searchHint =>
      'Rechercher des contacts découverts';

  @override
  String get discoveredContacts_contactAdded => 'Contact ajouté';

  @override
  String get discoveredContacts_addContact => 'Ajouter un contact';

  @override
  String get discoveredContacts_copyContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get discoveredContacts_deleteContact => 'Supprimer le contact';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Supprimer tous les contacts découverts';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Êtes-vous sûr de vouloir supprimer tous les contacts découverts ?';

  @override
  String get chat_sendCooldown =>
      'Veuillez patienter un instant avant de réessayer.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Accéder au message le plus ancien non lu';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Lorsque vous ouvrez une conversation contenant des messages non lus, faites défiler la page jusqu\'au premier message non lu, plutôt que jusqu\'au dernier.';

  @override
  String get appSettings_languageHu => 'Hongrois';

  @override
  String get appSettings_languageJa => 'Japonais';

  @override
  String get appSettings_languageKo => 'Coréen';

  @override
  String get radioStats_tooltip =>
      'Statistiques des radios et des réseaux sans fil';

  @override
  String get radioStats_screenTitle => 'Statistiques de radio';

  @override
  String get radioStats_notConnected =>
      'Connectez-vous à un appareil pour visualiser les statistiques de la radio.';

  @override
  String get radioStats_firmwareTooOld =>
      'Les statistiques radio nécessitent un firmware compatible v8 ou une version ultérieure.';

  @override
  String get radioStats_waiting => 'En attente des données…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Niveau de bruit : $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Dernier RSSI : $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Dernier SNR : $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Temps d\'antenne TX (total) : $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Temps d\'antenne RX (total) : $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Niveau de bruit (dBm) sur les échantillons récents.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Niveau de bruit : $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting =>
      'Récupération des statistiques de la radio…';

  @override
  String get radioStats_settingsTile => 'Statistiques de radio';

  @override
  String get radioStats_settingsSubtitle =>
      'Niveau de bruit, RSSI, rapport signal/bruit (SNR) et temps d\'antenne';

  @override
  String get translation_title => 'Traduction';

  @override
  String get imageMessages_enableTitle => 'Messages avec images';

  @override
  String get imageMessages_enableSubtitle =>
      'Envoyer des images via le maillage. Nécessite un téléchargement unique du modèle d\'image.';

  @override
  String get imageMessages_modelSectionTitle => 'Modèle d\'image';

  @override
  String get imageMessages_downloadModel => 'Télécharger';

  @override
  String get imageMessages_cancelDownload => 'Annuler';

  @override
  String get imageMessages_removeModel => 'Supprimer le modèle';

  @override
  String get imageMessages_modelReady => 'Prêt';

  @override
  String get imageMessages_modelNotPublished =>
      'Non publié — cette version ne peut pas le télécharger.';

  @override
  String get imageMessages_downloadFailed =>
      'Le modèle d\'image ne pouvait pas être téléchargé.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Traiter automatiquement les images';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruisez chaque image dès son arrivée. Cela utilise environ 2 Go de mémoire pendant une seconde à chaque fois ; désactivez la reconstruction au toucher pour éviter cela.';

  @override
  String get translation_enableTitle => 'Activer la traduction';

  @override
  String get translation_enableSubtitle =>
      'Traduire les messages entrants et permettre la traduction avant l\'envoi.';

  @override
  String get translation_composerTitle => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerSubtitle =>
      'Contrôle l\'état par défaut de l\'icône de traduction du composant.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduire automatiquement les messages';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduit automatiquement les messages pour les notifications et pour les discussions ou les canaux.';

  @override
  String get translation_translateMessage => 'Traduire le message';

  @override
  String get translation_targetLanguage => 'Langue cible';

  @override
  String get translation_useAppLanguage =>
      'Utiliser la langue de l\'application';

  @override
  String get translation_downloadedModelLabel => 'Modèle téléchargé';

  @override
  String get translation_presetModelLabel => 'Modèle Hugging Face préconfiguré';

  @override
  String get translation_manualUrlLabel => 'URL du modèle manuel';

  @override
  String get translation_downloadModel => 'Télécharger le modèle';

  @override
  String get translation_downloading => 'Téléchargement...';

  @override
  String get translation_working => 'Au travail...';

  @override
  String get translation_stop => 'Arrêtez';

  @override
  String get translation_mergingChunks =>
      'Fusion des fragments téléchargés dans le fichier final...';

  @override
  String get translation_downloadedModels => 'Modèles téléchargés';

  @override
  String get translation_deleteModel => 'Supprimer le modèle';

  @override
  String get translation_modelDownloaded => 'Modèle de traduction téléchargé.';

  @override
  String get translation_downloadStopped =>
      'Le téléchargement a été interrompu.';

  @override
  String translation_downloadFailed(String error) {
    return 'Échec du téléchargement : $error';
  }

  @override
  String get translation_enterUrlFirst => 'Entrez d\'abord l\'URL du modèle.';

  @override
  String get scanner_linuxPairingShowPin => 'Afficher le code PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Masquer le code PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'Code PIN pour la connexion Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Entrez le code PIN pour $deviceName (laissez vide si nécessaire).';
  }

  @override
  String get translation_messageTranslation => 'Traduction du message';

  @override
  String get translation_translateBeforeSending => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerEnabledHint =>
      'Les messages seront traduits avant d\'être envoyés.';

  @override
  String get translation_composerDisabledHint =>
      'Envoyez des messages dans la langue originale, telle que vous l\'avez tapée.';

  @override
  String translation_translateTo(String language) {
    return 'Traduire en $language';
  }

  @override
  String get translation_translationOptions => 'Options de traduction';

  @override
  String get translation_systemLanguage => 'Langue du système';

  @override
  String get background_serviceTitle => 'MeshCore en cours d\'exécution';

  @override
  String get background_serviceText => 'Maintien de la connexion BLE';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Supprimé $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Échec de la mise à jour du canal : $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Répéteur';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Capteur';

  @override
  String get contact_typeUnknown => 'Inconnu';

  @override
  String get map_zoomIn => 'Zoom avant';

  @override
  String get map_zoomOut => 'Zoom arrière';

  @override
  String get map_centerMap => 'Centrer la carte';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth nécessite un navigateur Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID : $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmé';

  @override
  String get pathTrace_legendInferred => 'Position déduite';

  @override
  String get pathMap_viewSingle => 'Simple';

  @override
  String get pathMap_viewCombined => 'Combiné';

  @override
  String get pathMap_play => 'Lecture';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Rejouer';

  @override
  String get pathMap_stepBack => 'Saut précédent';

  @override
  String get pathMap_stepForward => 'Saut suivant';

  @override
  String get pathMap_animationOn => 'Afficher l\'animation des paquets';

  @override
  String get pathMap_animationOff => 'Masquer l\'animation des paquets';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Saut $current sur $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Chemins observés : $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alternative $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segment partagé';

  @override
  String get pathMap_legendEstimated => 'Segment estimé';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilisé par $count chemins';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sauts n\'ont pas de localisation — le chemin indiqué est partiel',
      one: 'Un saut n\'a pas de localisation — le chemin indiqué est partiel',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Afficher tout';

  @override
  String get pathMap_hidePath => 'Masquer le chemin';

  @override
  String get pathMap_showPath => 'Afficher le chemin';

  @override
  String get pathMap_collapsePanel => 'Réduire le panneau';

  @override
  String get pathMap_expandPanel => 'Développer le panneau';

  @override
  String get pathMap_noLocation => 'Aucune localisation';

  @override
  String get pathMap_followPacket => 'Verrouiller la vue sur le paquet';

  @override
  String get pathMap_unfollowPacket => 'Déverrouiller la vue du paquet';

  @override
  String get imageSend_title => 'Envoyer l\'image';

  @override
  String get imageSend_cropNote =>
      'Redimensionné à 512 × 512 · le rapport d’aspect n’a pas été conservé';

  @override
  String get imageSend_originalSize =>
      'Texte original\n\nVeuillez traduire le texte suivant en français :';

  @override
  String get imageSend_onAirSize => 'En direct';

  @override
  String get imageSend_quality => 'Qualité';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Haut';

  @override
  String get imageSend_packetsLabel => 'Paquets';

  @override
  String get imageSend_airtimeLabel => 'Durée de diffusion';

  @override
  String get imageSend_sizeLabel => 'Charge utile';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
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
  String get imageSend_radioUnknownTitle => 'Réglages de la radio inconnus';

  @override
  String get imageSend_radioUnknownBody =>
      'Connectez-vous à un appareil afin que l\'heure de diffusion puisse être calculée.';

  @override
  String get imageSend_longSendTitle => 'Longue transmission';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Cela maintiendra la chaîne pendant environ $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routage des inondations : chaque répéteur dans la zone retransmet chaque paquet, de sorte que le canal reste occupé plus longtemps que cela.';

  @override
  String get imageSend_parityTitle => 'Paquet de récupération';

  @override
  String get imageSend_paritySubtitle =>
      'Un paquet supplémentaire. Les messages de groupe ne sont pas reconnus, ce qui permet au destinataire de reconstruire l\'image si un seul paquet est perdu.';

  @override
  String get imageSend_send => 'Envoyer';

  @override
  String get imageSend_cancel => 'Annuler';

  @override
  String get imageSend_encodeFailed => 'Cette image ne peut pas être encodée.';

  @override
  String get imageSend_codecDownloading =>
      'Le modèle d\'image est toujours en téléchargement.';

  @override
  String get imageSend_codecUnavailable =>
      'L\'envoi d\'images n\'est pas disponible sur cet appareil.';

  @override
  String get imageSend_codecDisabled =>
      'Les messages d\'images sont désactivés dans les paramètres.';

  @override
  String get imageSend_deviceUnsupported =>
      'Cette radio ne peut pas envoyer de paquets d\'images. Connectez un appareil exécutant le firmware compagnon version 13 ou ultérieure.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Les images se déplacent en tant que données de groupe, elles ne peuvent donc être envoyées que sur un canal — et non par message direct.';

  @override
  String get imageSend_tooLarge =>
      'Cette image a été encodée en plus de paquets que le format de maillage ne permet.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return 'Image envoyée en $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'L\'image n\'a pas pu être envoyée : $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envoi de l\'image — paquet $sent sur $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nœud $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received sur $total paquets';
  }

  @override
  String get receivedImage_queued => 'En attendant de décoder';

  @override
  String get receivedImage_tapToDecode => 'Tapez pour décoder';

  @override
  String get receivedImage_decoding => 'Reconstitution… d’environ 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Image incomplète — $received sur $total paquets reçus';
  }

  @override
  String get receivedImage_corrupt =>
      'L\'image ne pouvait pas être reconstruite';

  @override
  String get receivedImage_decoderMissing =>
      'Image reçue — le décodage de l\'image est interrompu';

  @override
  String get receivedImage_evicted => 'Image non stockée';

  @override
  String get receivedImage_retry => 'Réessayez';

  @override
  String get receivedImage_decodeAgain => 'Décoder à nouveau';

  @override
  String get receivedImage_openSettings => 'Mettre en place';

  @override
  String get receivedImage_tapToProcess => 'Tapez pour traiter';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return '$bytes octets · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes minutes $seconds secondes';
  }

  @override
  String get bastion_tagline => 'La communication sans infrastructure.';

  @override
  String get bastion_nodes => 'Nœuds';

  @override
  String get bastion_repeaters => 'Répéteurs';

  @override
  String get bastion_active1h => 'Actifs 1 h';

  @override
  String get bastion_mapCoverage => 'Carte + couverture';

  @override
  String get bastion_routeIntelligence => 'Analyse des routes';

  @override
  String get bastion_repeaterTools => 'Outils répéteur';

  @override
  String get bastion_fieldStats => 'Stats terrain';

  @override
  String get bastion_fieldOps => 'Sortie + opérations terrain';

  @override
  String get bastion_coverageCapture => 'Capture de couverture';

  @override
  String get bastion_mapAttribution =>
      'Données cartographiques © contributeurs OpenStreetMap ; tuiles du fournisseur choisi';

  @override
  String bastion_observationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count observations',
      one: '1 observation',
    );
    return '$_temp0';
  }

  @override
  String bastion_uniqueNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds uniques',
      one: '1 nœud unique',
    );
    return '$_temp0';
  }

  @override
  String bastion_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String bastion_minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get sos_holdHint =>
      'Maintenez 2 secondes. Envoie votre position à vos contacts de sortie toutes les 5 minutes jusqu\'à ce que quelqu\'un réponde.';

  @override
  String sos_holdHintChannel(String channel) {
    return 'Maintenez 2 secondes. Envoie votre position à vos contacts de sortie et à $channel toutes les 5 minutes jusqu\'à ce que quelqu\'un réponde.';
  }

  @override
  String sos_notSent(String error) {
    return 'SOS non envoyé : $error';
  }

  @override
  String sos_acknowledged(String name) {
    return 'Accusé de réception par $name. Répétitions arrêtées.';
  }

  @override
  String get sos_waitingForRadio => 'En attente de l\'envoi par la radio…';

  @override
  String get sos_active => 'SOS ACTIF';

  @override
  String get sos_stop => 'ARRÊTER';

  @override
  String get sos_imSafe => 'JE SUIS EN SÉCURITÉ';

  @override
  String get sos_holdSemantics => 'SOS. Maintenez pour envoyer.';

  @override
  String get sos_readerSemantics =>
      'SOS. Touchez deux fois, puis confirmez pour envoyer.';

  @override
  String get sos_confirmPrompt => 'Envoyer le SOS maintenant ?';

  @override
  String get sos_confirmSend => 'ENVOYER SOS';

  @override
  String get sos_keepHolding => 'CONTINUEZ…';

  @override
  String get sos_holdForSos => 'MAINTENIR POUR SOS';

  @override
  String get sos_blockStorage =>
      'Résolvez d\'abord l\'erreur de stockage du journal de terrain.';

  @override
  String get sos_blockNotConnected =>
      'Connectez votre radio MeshCore pour envoyer un SOS.';

  @override
  String get sos_blockNoTarget =>
      'Choisissez des contacts de sortie ou un canal SOS dans Planifier la sortie.';

  @override
  String get checkIn_labelOk => 'Tout va bien';

  @override
  String get checkIn_labelAtCamp => 'Au camp';

  @override
  String get checkIn_labelDelayed => 'En retard';

  @override
  String get checkIn_labelHeadingBack => 'Sur le retour';

  @override
  String get checkIn_blockLoading => 'Chargement de votre sortie…';

  @override
  String get checkIn_blockStorage =>
      'Résolvez l\'erreur de stockage du journal de terrain avant d\'envoyer.';

  @override
  String get checkIn_blockBusy =>
      'Un pointage est en cours d\'envoi. Veuillez patienter.';

  @override
  String get checkIn_blockNoContacts =>
      'Choisissez des contacts de sortie dans Planifier la sortie.';

  @override
  String get checkIn_blockRosterIncomplete =>
      'Certains contacts de sortie ne sont pas disponibles. Vérifiez votre liste.';

  @override
  String get checkIn_blockNotConnected =>
      'Connectez votre radio MeshCore pour pointer.';

  @override
  String get checkIn_blockNotActive =>
      'Démarrez votre sortie pour activer les pointages.';

  @override
  String get checkIn_notSent => 'Non envoyé';

  @override
  String checkIn_deliveredToOne(String name) {
    return 'Remis à $name';
  }

  @override
  String checkIn_deliveredToAll(int count) {
    return 'Remis aux $count contacts';
  }

  @override
  String checkIn_deliveredSome(String delivered, String total) {
    return 'Remis à $delivered sur $total';
  }

  @override
  String checkIn_notDeliveredTo(String names) {
    return 'Non remis : $names';
  }

  @override
  String get checkIn_waitingForRest => 'En attente des autres';

  @override
  String get checkIn_aContact => 'un contact';

  @override
  String get checkIn_statusPending => 'En attente';

  @override
  String get checkIn_statusSent => 'Envoyé';

  @override
  String get checkIn_statusDelivered => 'Remis';

  @override
  String get checkIn_statusFailed => 'Échec';

  @override
  String get checkIn_explainPending =>
      'En file d\'attente locale. Cela ne confirme ni la transmission radio ni la réception.';

  @override
  String get checkIn_explainSent =>
      'La radio a accepté l\'envoi. Aucun accusé de remise n\'a été enregistré.';

  @override
  String get checkIn_explainDelivered =>
      'L\'app a enregistré un accusé de remise. Cela ne prouve pas que la personne l\'a lu.';

  @override
  String get checkIn_explainFailed =>
      'Aucune remise confirmée. Vérifiez la connexion radio, la joignabilité du destinataire et l\'historique des tentatives.';

  @override
  String get checkIn_explainUnknown =>
      'L\'état de remise n\'est pas disponible. Ne supposez pas que ce message est arrivé.';

  @override
  String get tripBrief_heading => 'NOTORYX • Résumé de sortie MeshCore';

  @override
  String tripBrief_trip(String name) {
    return 'Sortie : $name';
  }

  @override
  String tripBrief_status(String status) {
    return 'Statut : $status';
  }

  @override
  String get tripBrief_active => 'Active';

  @override
  String get tripBrief_stopped => 'Arrêtée';

  @override
  String tripBrief_contacts(String names) {
    return 'Contacts : $names';
  }

  @override
  String get tripBrief_noneSelected => 'Aucun sélectionné';

  @override
  String get tripBrief_unavailableContact =>
      'Contact indisponible (vérifiez la liste)';

  @override
  String tripBrief_overdueAfter(int minutes) {
    return 'Activité en retard après : $minutes minutes (ce téléphone alerte quand un contact devient silencieux)';
  }

  @override
  String tripBrief_reminder(String value) {
    return 'Rappel de pointage : $value';
  }

  @override
  String tripBrief_reminderEvery(int minutes) {
    return 'toutes les $minutes minutes sans pointage';
  }

  @override
  String tripBrief_choices(String choices) {
    return 'Choix de pointage : $choices';
  }

  @override
  String tripBrief_position(String value) {
    return 'Position radio dans les pointages : $value';
  }

  @override
  String get tripBrief_includedMayBeStale => 'Incluse ; peut être obsolète';

  @override
  String tripBrief_battery(String value) {
    return 'Batterie radio dans les pointages : $value';
  }

  @override
  String get tripBrief_included => 'Incluse';

  @override
  String get tripBrief_off => 'Désactivée';

  @override
  String get tripBrief_review =>
      'Vérifiez les destinataires et le message avant d\'envoyer un pointage.';

  @override
  String get tripBrief_noProof =>
      'En file d\'attente ou envoyé ne prouve pas la remise. Un accusé de réception ne prouve pas la lecture.';

  @override
  String get tripBrief_overdueMeaning =>
      'En retard signifie aucune activité récente du contact ; ce n\'est pas une urgence confirmée.';

  @override
  String get tripBrief_automations =>
      'Les automatisations de terrain ne fonctionnent que lorsque l\'app est active. Convenez d\'un plan distinct en cas de contact manqué.';

  @override
  String get tripBrief_sharesOnly =>
      'Ce résumé partage seulement des informations ; il n\'envoie pas de message radio et ne démarre pas de sortie.';

  @override
  String get fieldOps_title => 'Opérations terrain NOTORYX Core';

  @override
  String get fieldOps_tabTrip => 'Sortie';

  @override
  String get fieldOps_tabReady => 'Prêt';

  @override
  String get fieldOps_tabLog => 'Journal';

  @override
  String get fieldOps_tabAuto => 'Auto';

  @override
  String get fieldOps_tabCoverage => 'Couverture';

  @override
  String get fieldOps_tabConnection => 'Connexion';

  @override
  String get fieldOps_diagnostics => 'Diagnostic';

  @override
  String get fieldOps_storageLoadError =>
      'Impossible de charger les données de terrain. Les données enregistrées sont conservées ; les automatisations restent désactivées.';

  @override
  String get fieldOps_storageSaveError =>
      'Impossible d\'enregistrer les données de terrain. Automatisations arrêtées ; les données déjà enregistrées sont conservées.';

  @override
  String get fieldOps_regionHint =>
      'Sélectionnez une zone et des niveaux de zoom dans Cartes hors ligne.';

  @override
  String fieldOps_regionLabel(String source, String minZoom, String maxZoom) {
    return '$source • zoom $minZoom–$maxZoom';
  }

  @override
  String fieldOps_mapVerifyFailed(String error) {
    return 'Impossible de vérifier la zone de carte : $error';
  }

  @override
  String fieldOps_tripActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sortie active • $count contacts',
      one: 'Sortie active • 1 contact',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_tripStopped =>
      'Sortie arrêtée. Démarrez-la quand vous êtes prêt.';

  @override
  String fieldOps_reminderAt(String time) {
    return 'Rappel de pointage à $time';
  }

  @override
  String fieldOps_quietTooLong(String names) {
    return 'Silencieux trop longtemps : $names';
  }

  @override
  String get fieldOps_planTrip => 'Planifier la sortie';

  @override
  String get fieldOps_endTrip => 'Terminer la sortie';

  @override
  String get fieldOps_startTrip => 'Démarrer la sortie';

  @override
  String get fieldOps_tripBrief => 'Résumé de sortie';

  @override
  String get fieldOps_connectRadio => 'Connecter la radio';

  @override
  String get fieldOps_previewedCheckIns => 'Pointages avec aperçu';

  @override
  String get fieldOps_previewedCheckInsHint =>
      'Choisissez un statut, vérifiez les destinataires réels et le message, puis envoyez. En file d\'attente ne veut pas dire remis.';

  @override
  String get fieldOps_tripRoster => 'Liste de la sortie';

  @override
  String get fieldOps_rosterEmpty =>
      'Choisissez jusqu\'à six contacts de discussion connus dans Planifier la sortie.';

  @override
  String get fieldOps_rosterCaveat =>
      '« Entendu pour la dernière fois » prouve une activité passée. Cela n\'établit pas la joignabilité actuelle. Les badges de retard signifient aucune activité récente du contact, pas une urgence confirmée.';

  @override
  String get fieldOps_offlineMaps => 'Cartes hors ligne';

  @override
  String get fieldOps_checkingTiles => 'Vérification des tuiles enregistrées…';

  @override
  String fieldOps_cachedTiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuiles en cache.',
      one: '1 tuile en cache.',
    );
    return '$_temp0 Cela ne garantit pas que tout votre itinéraire est couvert.';
  }

  @override
  String get fieldOps_downloadAreas =>
      'Télécharger / inspecter les zones hors ligne';

  @override
  String fieldOps_lastCheckIn(String time) {
    return 'Dernier pointage, $time';
  }

  @override
  String fieldOps_deliveryChip(String name, String status) {
    return '$name : $status';
  }

  @override
  String get fieldOps_contactFallback => 'Contact';

  @override
  String fieldOps_resendFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Renvoyer aux $count non remis',
      one: 'Renvoyer à 1 non remis',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_memberUnavailable => 'Contact sélectionné indisponible';

  @override
  String get fieldOps_memberUnavailableHint =>
      'Vérifiez cette sortie avant d\'envoyer.';

  @override
  String fieldOps_lastActivity(int minutes) {
    return 'Dernière activité il y a $minutes min';
  }

  @override
  String fieldOps_lastActivityOverdue(int minutes) {
    return 'Dernière activité il y a $minutes min • en retard';
  }

  @override
  String get fieldOps_noCheckInRecorded =>
      'Aucun pointage enregistré dans ce journal.';

  @override
  String get fieldOps_tripMap => 'Carte de la sortie';

  @override
  String get fieldOps_tripMapEmpty =>
      'Aucun contact sélectionné n\'a encore annoncé de coordonnées.';

  @override
  String get fieldOps_lastPositions => 'Dernières positions annoncées';

  @override
  String get fieldOps_positionsCaveat =>
      'Les positions peuvent être obsolètes. Cette carte ne suit pas le GPS du téléphone et ne prouve pas que les membres sont actuellement ici.';

  @override
  String get fieldOps_briefPreviewTitle => 'Aperçu du résumé de sortie';

  @override
  String get fieldOps_briefPreviewHint =>
      'Contient les noms de la sortie et des contacts. Vérifiez avant de partager. Les coordonnées, clés et historiques de messages sont omis.';

  @override
  String get fieldOps_shareBrief => 'Partager le résumé';

  @override
  String get fieldOps_briefSubject => 'Résumé de sortie NOTORYX Core';

  @override
  String get fieldOps_tripName => 'Nom de la sortie';

  @override
  String get fieldOps_defaultTripName => 'Ma sortie';

  @override
  String get fieldOps_includePosition => 'Inclure la position radio annoncée';

  @override
  String get fieldOps_includePositionHint =>
      'Peut être obsolète ; le partage est désactivé par défaut.';

  @override
  String get fieldOps_includeBattery => 'Inclure la batterie de la radio';

  @override
  String get fieldOps_overdueLabel =>
      'M\'alerter quand un contact est silencieux pendant';

  @override
  String get fieldOps_reminderLabel => 'Me rappeler de pointer';

  @override
  String get fieldOps_reminderHelper =>
      'Une notification du téléphone, même si NOTORYX Core est fermé.';

  @override
  String get fieldOps_reminderOff => 'Désactivé';

  @override
  String fieldOps_reminderAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Après $count minutes sans pointage',
      one: 'Après 1 minute sans pointage',
    );
    return '$_temp0';
  }

  @override
  String get fieldOps_sosChannelLabel => 'Le SOS est aussi envoyé au canal';

  @override
  String get fieldOps_sosChannelNone => 'Aucun';

  @override
  String get fieldOps_selectContacts =>
      'Sélectionnez jusqu\'à six contacts de discussion connus';

  @override
  String get fieldOps_sendCheckInTitle => 'Envoyer le pointage ?';

  @override
  String fieldOps_recipients(String names) {
    return 'À : $names';
  }

  @override
  String get fieldOps_sendCheckInHint =>
      'Utilise des envois de messages directs normaux. La remise sera suivie dans le journal de terrain.';

  @override
  String get fieldOps_send => 'Envoyer';

  @override
  String get sosRelay_title => 'Relais SOS';

  @override
  String get sosRelay_enable =>
      'Relayer les SOS qu’aucun répéteur n’a transmis';

  @override
  String get sosRelay_needsFirmware =>
      'Nécessite le firmware radio v1.16 ou plus récent';

  @override
  String get sosRelay_noneYet => 'Aucun SOS relayé pour l’instant';

  @override
  String sosRelay_relayedCount(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquets SOS relayés, le dernier à $time',
      one: '1 paquet SOS relayé, le dernier à $time',
    );
    return '$_temp0';
  }

  @override
  String get sosRelay_explainer =>
      'Quand votre radio entend un SOS directement de l’expéditeur et qu’aucun répéteur ne le transmet dans les 15 secondes environ, NOTORYX le renvoie une fois, sans modification, pour qu’il atteigne un répéteur que vous entendez mais pas l’expéditeur. Seuls les SOS de vos canaux sont relayés. Consomme un peu de batterie et de temps d’antenne, donc désactivé par défaut.';

  @override
  String get fieldOps_beforeYouLeave => 'Avant de partir';

  @override
  String get fieldOps_radioConnected => 'Radio connectée';

  @override
  String get fieldOps_connectHint => 'Connectez-vous en Bluetooth, USB ou TCP.';

  @override
  String get fieldOps_radioBattery => 'Batterie de la radio';

  @override
  String get fieldOps_batteryUnknown => 'Inconnue ; inspectez la radio.';

  @override
  String fieldOps_batteryDetail(String percent) {
    return '$percent % • chargez pour la sortie prévue.';
  }

  @override
  String get fieldOps_tripContacts => 'Contacts de la sortie';

  @override
  String fieldOps_tripContactsDetail(String available, String selected) {
    return '$available/$selected disponibles. Vérifiez qu\'ils ont des radios et des canaux compatibles.';
  }

  @override
  String get fieldOps_offlineArea => 'Zone de carte hors ligne sélectionnée';

  @override
  String get fieldOps_checkingFiles => 'Vérification des fichiers locaux…';

  @override
  String fieldOps_regionStatus(
    String available,
    String expected,
    String missing,
  ) {
    return '$available/$expected fichiers de tuiles disponibles ; $missing manquants. Ceci est un instantané ; ouvrez la zone hors ligne avant de partir.';
  }

  @override
  String get fieldOps_locationChoice => 'Partage de position';

  @override
  String get fieldOps_locationOptedIn =>
      'Activé : les coordonnées annoncées par la radio peuvent être obsolètes.';

  @override
  String get fieldOps_locationOff =>
      'Le partage est désactivé. Vos pointages omettent les coordonnées.';

  @override
  String get fieldOps_automationAvailability =>
      'Disponibilité des automatisations';

  @override
  String get fieldOps_automationAvailabilityDetail =>
      'Fonctionne uniquement quand cette app est active. La veille, la fermeture ou la perte de la radio peuvent empêcher les actions programmées.';

  @override
  String get fieldOps_readinessCaveat =>
      'Les vérifications sont indicatives ; elles ne prouvent pas la portée radio et ne garantissent pas la remise des messages.';

  @override
  String get fieldOps_radio => 'Radio';

  @override
  String get fieldOps_refreshChecks => 'Actualiser les vérifications';

  @override
  String get fieldOps_searchLog => 'Rechercher dans le journal de terrain';

  @override
  String get fieldOps_kindAll => 'Tout';

  @override
  String get fieldOps_kindCheckIn => 'Pointage';

  @override
  String get fieldOps_kindReceived => 'Reçu';

  @override
  String get fieldOps_kindNote => 'Note';

  @override
  String get fieldOps_kindDeadZone => 'Zone blanche';

  @override
  String get fieldOps_kindRadio => 'Radio';

  @override
  String get fieldOps_kindAutomation => 'Automatisation';

  @override
  String get fieldOps_kindMissed => 'Manqué';

  @override
  String get fieldOps_kindSos => 'SOS';

  @override
  String get fieldOps_kindTrip => 'Sortie';

  @override
  String get fieldOps_kindOverdue => 'En retard';

  @override
  String get fieldOps_addNote => 'Ajouter une note';

  @override
  String get fieldOps_exportJson => 'Exporter en JSON';

  @override
  String get fieldOps_deleteLog => 'Supprimer le journal';

  @override
  String get fieldOps_logSubject => 'Journal de terrain NOTORYX Core';

  @override
  String get fieldOps_logCaveat =>
      'Stocké localement, jusqu\'à 1 000 entrées. Les exports peuvent contenir des clés de contacts, des messages et des positions ; vérifiez avant de partager.';

  @override
  String get fieldOps_noEntries => 'Aucune entrée correspondante.';

  @override
  String get fieldOps_tripUnspecified => 'Sortie non précisée';

  @override
  String fieldOps_entryStatus(String status, String explanation) {
    return '$status : $explanation';
  }

  @override
  String fieldOps_entryPosition(String latitude, String longitude) {
    return 'Position radio annoncée enregistrée $latitude, $longitude (peut être obsolète)';
  }

  @override
  String get fieldOps_noteTitle => 'Observation de terrain';

  @override
  String get fieldOps_noteLabel => 'Qu\'avez-vous observé ?';

  @override
  String get fieldOps_deadZone => 'Zone blanche signalée';

  @override
  String get fieldOps_deadZoneHint =>
      'Votre observation, pas une prévision de couverture vérifiée.';

  @override
  String get fieldOps_savePosition => 'Enregistrer la position radio annoncée';

  @override
  String fieldOps_positionDetail(String latitude, String longitude) {
    return '$latitude, $longitude • peut être obsolète ; pas le GPS du téléphone';
  }

  @override
  String get fieldOps_noPosition => 'Aucune coordonnée annoncée utilisable';

  @override
  String get fieldOps_deleteLogTitle => 'Supprimer le journal de terrain ?';

  @override
  String get fieldOps_deleteLogBody =>
      'Cela supprime toutes les entrées enregistrées sur ce téléphone. Les réglages de la sortie sont conservés.';

  @override
  String get fieldOps_localAutomations => 'Automatisations locales';

  @override
  String get fieldOps_enableForTrip => 'Activer pour cette sortie';

  @override
  String get fieldOps_automationsCaveat =>
      'Désactivées après chaque redémarrage de l\'app. Les règles ne fonctionnent que lorsque l\'app est active. Les actions programmées manquées apparaissent dans le journal de terrain et ne sont jamais rejouées en rafale. Les pointages automatiques sont limités à un lot toutes les 10 minutes.';

  @override
  String get fieldOps_openBotMode => 'Ouvrir le mode bot NOTORYX';

  @override
  String get fieldOps_ruleEnabled => 'Règle activée';

  @override
  String get fieldOps_dryRun => 'Simulation';

  @override
  String get fieldOps_dryRunHint =>
      'Enregistrer l\'action sans envoyer ni notifier.';

  @override
  String get fieldOps_then => 'Alors';

  @override
  String get fieldOps_actionLog => 'Écrire dans le journal de terrain';

  @override
  String get fieldOps_actionNotify => 'Afficher une notification locale';

  @override
  String get fieldOps_actionCheckIn =>
      'Envoyer « I\'m OK » aux contacts de la sortie';

  @override
  String get fieldOps_batteryThreshold => 'Batterie inférieure ou égale à';

  @override
  String fieldOps_nextDue(String time) {
    return 'Prochaine échéance : $time';
  }

  @override
  String get fieldOps_nextDueNone => 'Prochaine échéance : non programmée';

  @override
  String get fieldOps_previewInLog => 'Aperçu dans le journal';

  @override
  String get fieldOps_allowNotifications => 'Autoriser les notifications';

  @override
  String get fieldOps_triggerReconnect => 'QUAND la radio se reconnecte';

  @override
  String get fieldOps_triggerDisconnect => 'QUAND la radio se déconnecte';

  @override
  String get fieldOps_triggerLowBattery =>
      'QUAND la batterie de la radio franchit le seuil';

  @override
  String get fieldOps_triggerNewNode => 'QUAND un nouveau nœud est ajouté';

  @override
  String get fieldOps_triggerRepeater => 'QUAND un nouveau répéteur est ajouté';

  @override
  String get fieldOps_triggerScheduled => 'QUAND un pointage programmé est dû';

  @override
  String get fieldOps_explainConnection => 'Expliquer ma connexion';

  @override
  String fieldOps_connectionState(String state, String transport) {
    return 'État : $state • $transport';
  }

  @override
  String get fieldOps_connectedCaveat =>
      'Le téléphone a une connexion radio. Cela seul n\'établit pas de route vers vos destinataires.';

  @override
  String get fieldOps_disconnectedHint =>
      'Aucune connexion radio active. Vérifiez les autorisations Bluetooth, l\'alimentation et la portée de la radio ; USB/TCP sont disponibles depuis Connecter la radio.';

  @override
  String fieldOps_awaitingConfirmation(int count) {
    return 'Pointages de sortie en attente de confirmation : $count';
  }

  @override
  String get fieldOps_staleCaveat =>
      'Les heures de dernière vue et les positions annoncées des nœuds peuvent être obsolètes. L\'analyse des routes montre les routes apprises lors des tentatives observées ; elle n\'invente pas de chemins.';

  @override
  String get fieldOps_routeIntelligence => 'Analyse des routes';

  @override
  String get fieldOps_coverageIntelligence => 'Analyse de couverture';

  @override
  String get fieldOps_coverageIntelligenceHint =>
      'Comparez les observations enregistrées entre deux sessions de terrain. Les points marquent les positions radio annoncées de l\'enregistreur où des nœuds ont été entendus. Ils n\'impliquent pas une couverture continue. Les instantanés RSSI/SNR ne sont pas des mesures par nœud.';

  @override
  String get fieldOps_captureSession => 'Capturer une session';

  @override
  String get fieldOps_refreshHistory => 'Actualiser l\'historique';

  @override
  String get fieldOps_noCoverageSessions =>
      'Aucune session de couverture enregistrée pour l\'instant.';

  @override
  String get fieldOps_sessionA => 'Session A • sarcelle';

  @override
  String get fieldOps_sessionB => 'Session B • ambre';

  @override
  String fieldOps_uniqueCompare(String a, String b) {
    return 'A : $a nœuds uniques • B : $b nœuds uniques';
  }

  @override
  String fieldOps_overlap(String shared, String onlyA, String onlyB) {
    return 'Communs : $shared • Seulement A : $onlyA • Seulement B : $onlyB';
  }

  @override
  String get fieldOps_compareCaveat =>
      'Ne pas entendre un nœud pendant une session n\'établit pas une zone blanche. Les conditions et la durée d\'observation diffèrent.';

  @override
  String get fieldOps_heardTooltip =>
      'Observation d\'un nœud entendu ; pas la preuve d\'une liaison réussie';

  @override
  String get fieldOps_noteTooltip =>
      'Note locale aux coordonnées radio annoncées ; peut être obsolète.';

  @override
  String get bastionHome_aboutTooltip => 'À propos de NOTORYX Core';

  @override
  String get bastionHome_getStarted => 'Commencer';

  @override
  String get bastionHome_getStartedHint =>
      'Connectez votre radio et vérifiez votre premier message';

  @override
  String get bastionHome_planYourTrip => 'Planifiez votre sortie';

  @override
  String get bastionHome_tripActive => 'Sortie active';

  @override
  String get bastionHome_tripStopped => 'Sortie arrêtée';

  @override
  String bastionHome_tripSummary(String state, String contacts, String unread) {
    return '$state • $contacts contacts • $unread messages non lus';
  }

  @override
  String get bastionHome_checkInOk => 'Pointer : tout va bien';

  @override
  String get bastionHome_checkInHint =>
      'Vérifiez les contacts et le message avant d\'envoyer. Suivez les accusés de réception dans le journal de terrain.';

  @override
  String bastionHome_lastCheckIn(String summary) {
    return 'Dernier pointage : $summary';
  }

  @override
  String get bastionHome_connectRadio => 'Connecter la radio';

  @override
  String get bastionHome_connectRadioHint =>
      'Connexions MeshCore en Bluetooth, USB et TCP';

  @override
  String get bastionHome_liveDiagnostics => 'Diagnostic en direct';

  @override
  String get bastionHome_liveDiagnosticsHint =>
      'État de la radio, signal, appareil et outils de trames';

  @override
  String get bastionHome_meshDiscovery => 'Découverte du maillage';

  @override
  String get bastionHome_meshDiscoveryHint =>
      'Trouvez des nœuds et inspectez le maillage autour de vous';

  @override
  String get bastionHome_fieldOpsHint =>
      'Résumé de sortie, préparation, journal de terrain, automatisations et comparaison de couverture';

  @override
  String get bastionHome_fieldTools => 'Outils de terrain NOTORYX';

  @override
  String get bastionHome_statusActive => 'ACTIF';

  @override
  String get bastionHome_consoleOnline => 'Console de terrain en ligne';

  @override
  String get bastionHome_consoleReady => 'Console de terrain prête';

  @override
  String get bastionHome_consoleHint =>
      'Connectez une radio pour activer le tableau de bord en direct.';

  @override
  String bastionHome_battery(String value) {
    return 'Bat $value';
  }

  @override
  String get bastionTools_title => 'Outils de terrain';

  @override
  String get bastionTools_backup => 'Sauvegarde chiffrée';

  @override
  String get bastionTools_backupHint =>
      'Enregistrez réglages, contacts et clés, avec l\'historique des discussions en option';

  @override
  String get bastionTools_fieldOpsHint =>
      'Pointages, préparation, journal de terrain, automatisations et comparaisons';

  @override
  String get bastionTools_pathAnalysis => 'Analyse des chemins';

  @override
  String get bastionTools_pathHint =>
      'Routes, découverte et analyse des chemins';

  @override
  String get bastionTools_repeaterHint =>
      'État, connexion, télémétrie, voisins et administration';

  @override
  String get bastionTools_statsHint =>
      'Comptages du maillage en direct et activité des contacts';

  @override
  String get bastionTools_diagnostics => 'Diagnostic';

  @override
  String get bastionTools_diagnosticsHint =>
      'État de la radio, informations sur l\'appareil, trames brutes et export';

  @override
  String get bastionTools_about => 'À propos + crédits';

  @override
  String get bastionTools_aboutHint =>
      'Version de NOTORYX Core, déclaration d\'indépendance et licences open source';

  @override
  String get bastionAbout_title => 'À propos + Crédits';

  @override
  String get bastionAbout_intro =>
      'Une application compagnon communautaire indépendante pour les réseaux MeshCore. NOTORYX Core n\'est pas une app officielle MeshCore et l\'inclusion de ressources communautaires n\'implique ni partenariat ni approbation.';

  @override
  String get bastionAbout_version => 'Version';

  @override
  String get bastionAbout_openSource => 'Fondation open source';

  @override
  String get bastionAbout_openSourceBody =>
      'NOTORYX Core est construit à partir du code open source MeshCore Open sous licence MIT, qu\'il modifie. Le travail sur la couverture crédite aussi, le cas échéant, la MeshMapper Flutter App sous licence MIT.';

  @override
  String get bastionAbout_community => 'La communauté d\'abord';

  @override
  String get bastionAbout_communityBody =>
      'Les ressources de créateurs tiers restent la propriété de leurs créateurs respectifs. Aucune propriété ni aucun partenariat n\'est sous-entendu.';

  @override
  String get bastionAbout_legalese =>
      'NOTORYX Core • Compagnon MeshCore indépendant';

  @override
  String get bastionAbout_licenses => 'Licences open source';

  @override
  String get whatsNew_title => 'Nouveautés';

  @override
  String get whatsNew_new => 'Nouveau';

  @override
  String get whatsNew_fixed => 'Corrigé';

  @override
  String get whatsNew_installed => 'Installée';

  @override
  String get whatsNew_englishOnly => 'Les notes de version sont en anglais.';

  @override
  String get whatsNew_unavailable =>
      'Impossible de charger les notes de version.';

  @override
  String get bastionSetup_title => 'Bien démarrer avec NOTORYX Core';

  @override
  String get bastionSetup_intro =>
      'Connectez-vous, choisissez un contact, puis vérifiez un message. Vous pouvez revenir à ce guide depuis le tableau de bord à tout moment.';

  @override
  String get bastionSetup_step1 => '1. Connectez votre radio MeshCore';

  @override
  String bastionSetup_connectedTo(String device, String transport) {
    return 'Connecté à $device via $transport.';
  }

  @override
  String get bastionSetup_noRadio => 'Aucune radio connectée pour l\'instant.';

  @override
  String get bastionSetup_step1Power =>
      'Allumez une radio compagnon MeshCore. Ouvrez Connecter la radio et choisissez Bluetooth, USB ou TCP. Accordez les autorisations demandées pour la connexion choisie.';

  @override
  String get bastionSetup_step1Bluetooth =>
      'Si la recherche Bluetooth est vide, vérifiez que le Bluetooth est activé et que NOTORYX Core dispose de l\'autorisation Appareils à proximité dans les réglages des applications Android. Suivez toute autre demande d\'autorisation affichée par le scanner.';

  @override
  String get bastionSetup_connectionDiagnostics => 'Diagnostic de connexion';

  @override
  String get bastionSetup_step2 => '2. Choisissez un contact de discussion';

  @override
  String get bastionSetup_step2Body =>
      'Demandez à un partenaire proche ayant des réglages radio MeshCore compatibles d\'annoncer son nœud. Choisissez ci-dessous un contact de discussion connu ; les répéteurs sont gérés séparément.';

  @override
  String get bastionSetup_noContacts =>
      'Aucun contact de discussion disponible. Connectez votre radio et ouvrez Découverte du maillage.';

  @override
  String get bastionSetup_testRecipient => 'Destinataire de test';

  @override
  String get bastionSetup_meshDiscovery => 'Découverte du maillage';

  @override
  String get bastionSetup_step3 => '3. Envoyez et vérifiez un message';

  @override
  String get bastionSetup_step3Body =>
      'Ouvrez la discussion, écrivez un court message de test, vérifiez le destinataire et touchez Envoyer. Revenez ici pour voir le dernier message sortant enregistré depuis l\'ouverture de ce guide.';

  @override
  String get bastionSetup_openTestChat => 'Ouvrir la discussion de test';

  @override
  String get bastionSetup_connectFirst =>
      'Connectez votre radio pour ouvrir la discussion de test.';

  @override
  String get bastionSetup_chooseRecipient =>
      'Choisissez d\'abord un destinataire.';

  @override
  String get bastionSetup_noTestMessage =>
      'Aucun message de test sortant enregistré pendant cette session du guide.';

  @override
  String bastionSetup_latestMessage(String status, String time) {
    return 'Dernier message : $status • $time';
  }

  @override
  String get bastionSetup_confirmReceipt =>
      'Demandez à votre partenaire de confirmer la réception ou de répondre. Un accusé de réception enregistré ne prouve pas la lecture. Vérifiez la connexion et le destinataire si un message échoue.';

  @override
  String get bastionSetup_step4 => '4. Préparez-vous pour le terrain';

  @override
  String get bastionSetup_step4Body =>
      'Planifiez vos contacts de sortie et inspectez les zones de carte téléchargées. Le mode bot et les automatisations de terrain sont désactivés au départ ; les automatisations de terrain ne fonctionnent que lorsque l\'app est active.';

  @override
  String get bastionSetup_tripTools => 'Outils de sortie et de préparation';

  @override
  String get bastionDiag_title => 'Diagnostic';

  @override
  String get bastionDiag_export => 'Exporter le diagnostic';

  @override
  String get diagTimeline_title => 'Historique de connexion';

  @override
  String get diagTimeline_empty =>
      'Aucun changement de connexion depuis le lancement de l\'app.';

  @override
  String get diagTimeline_causeUser => 'à votre demande';

  @override
  String get diagTimeline_causeLinkLost => 'liaison perdue';

  @override
  String get diagTimeline_causeReconnect => 'nouvelle tentative auto';

  @override
  String get diagTimeline_causeAutoConnect => 'connecté automatiquement';

  @override
  String get diagTimeline_causeApp => 'fermé par l\'app';

  @override
  String get bastionDiag_channels => 'Canaux';

  @override
  String get bastionDiag_radio => 'Radio';

  @override
  String get bastionDiag_frequency => 'Fréquence';

  @override
  String get bastionDiag_bandwidth => 'Bande passante';

  @override
  String get bastionDiag_spreadingFactor => 'Facteur d\'étalement';

  @override
  String get bastionDiag_codingRate => 'Taux de codage';

  @override
  String get bastionDiag_txPower => 'Puissance d\'émission';

  @override
  String get bastionDiag_noiseFloor => 'Plancher de bruit';

  @override
  String get bastionDiag_device => 'Appareil';

  @override
  String get bastionDiag_name => 'Nom';

  @override
  String get bastionDiag_manufacturer => 'Fabricant';

  @override
  String get bastionDiag_firmware => 'Micrologiciel';

  @override
  String get bastionDiag_battery => 'Batterie';

  @override
  String get bastionDiag_transport => 'Transport';

  @override
  String get bastionDiag_deepTools => 'Outils avancés';

  @override
  String get bastionDiag_liveStats => 'Stats radio en direct';

  @override
  String get bastionDiag_liveStatsHint =>
      'Bruit, RSSI, SNR et temps d\'antenne';

  @override
  String get bastionDiag_frameDebug => 'Débogage trames / BLE';

  @override
  String get bastionDiag_frameDebugHint =>
      'Inspectez les trames reçues décodées et brutes';

  @override
  String get bastionDiag_appLog => 'Journal de débogage de l\'app';

  @override
  String get bastionDiag_appLogHint =>
      'Consultez les événements de diagnostic de l\'application';

  @override
  String get rxSignalStats_title => 'Signal depuis le démarrage';

  @override
  String get rxSignalStats_subtitle => 'RSSI et SNR de tous les paquets reçus';

  @override
  String rxSignalStats_packets(int count) {
    return '$count paquets';
  }

  @override
  String get rxSignalStats_empty => 'Aucun paquet reçu pour l\'instant';

  @override
  String get rxSignalStats_emptyHint =>
      'Gardez l\'appli ouverte et la radio allumée pour recueillir des statistiques.';

  @override
  String get bastionDiag_online => 'Radio en ligne';

  @override
  String get bastionDiag_offline => 'Radio hors ligne';

  @override
  String get bastionDiag_offlineHint =>
      'Connectez un compagnon MeshCore pour alimenter le diagnostic en direct.';

  @override
  String get coverage_title => 'Capture de couverture';

  @override
  String get coverage_leaveBlocked =>
      'Arrêtez et enregistrez la session avant de partir.';

  @override
  String get coverage_savedSessions => 'Sessions enregistrées';

  @override
  String get coverage_caveat =>
      'RSSI/SNR sont des instantanés radio et peuvent appartenir à un autre paquet. Les positions sont des coordonnées annoncées par la radio, pas le GPS du téléphone ni une preuve de couverture. Cyan : enregistreur ; ambre : nœud annoncé. Aucune interpolation n\'est effectuée.';

  @override
  String get coverage_captureActive => 'Capture active';

  @override
  String get coverage_fieldSession => 'Session de couverture terrain';

  @override
  String get coverage_connectedBody =>
      'NOTORYX Core enregistre les nœuds nouvellement entendus pendant cette session, y compris les données de route, les métadonnées de nœud/position et l\'instantané RSSI/SNR radio disponible le plus proche.';

  @override
  String get coverage_disconnectedBody =>
      'Connectez une radio avant de commencer. La capture de couverture enregistre les observations du maillage en direct depuis la radio compagnon connectée.';

  @override
  String get coverage_observations => 'Observations';

  @override
  String get coverage_uniqueNodes => 'Nœuds uniques';

  @override
  String get coverage_elapsed => 'Écoulé';

  @override
  String get coverage_radioConnected => 'Radio connectée';

  @override
  String get coverage_noRadio => 'Aucune radio';

  @override
  String get coverage_gpsReady => 'GPS radio prêt';

  @override
  String get coverage_noGps => 'Pas de GPS radio';

  @override
  String get coverage_stopSave => 'Arrêter + enregistrer';

  @override
  String get coverage_start => 'Démarrer une session de couverture';

  @override
  String get coverage_exportJson => 'Exporter JSON';

  @override
  String get coverage_exportCsv => 'Exporter CSV';

  @override
  String get coverage_liveObservations => 'Observations en direct';

  @override
  String get coverage_waiting => 'En attente d\'activité du maillage';

  @override
  String get coverage_waitingBody =>
      'Démarrez une session et les nœuds actifs nouvellement entendus apparaîtront ici. Les valeurs RSSI/SNR sont des instantanés radio et ne peuvent pas toujours être attribuées à un paquet précis.';

  @override
  String get coverage_signalNa => 'signal n/d';

  @override
  String get coverage_snrNa => 'SNR n/d';

  @override
  String get coverage_gpsUnavailable => 'GPS radio indisponible';

  @override
  String coverage_pathLine(String path, String location) {
    return 'Chemin : $path  •  $location';
  }

  @override
  String get coverage_pathFlood => 'diffusion';

  @override
  String get coverage_pathDirect => 'direct';

  @override
  String get coverage_shareSubject => 'Session de couverture NOTORYX Core';

  @override
  String get coverage_shareText =>
      'Export de capture de couverture NOTORYX Core';

  @override
  String get coverage_historyTitle => 'Sessions de couverture enregistrées';

  @override
  String coverage_loadFailed(String error) {
    return 'Impossible de charger les sessions : $error';
  }

  @override
  String get coverage_deleteTitle => 'Supprimer la session enregistrée ?';

  @override
  String coverage_deleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count observations seront supprimées de cet appareil.',
      one: '1 observation sera supprimée de cet appareil.',
    );
    return '$_temp0';
  }

  @override
  String coverage_deleteFailed(String error) {
    return 'Impossible de supprimer la session : $error';
  }

  @override
  String get coverage_retention =>
      'Les 20 sessions terminées les plus récentes sont conservées. Partagez celles que vous voulez garder. Les captures interrompues peuvent être rouvertes ci-dessous.';

  @override
  String get coverage_noSessions =>
      'Aucune session enregistrée pour l\'instant. Arrêtez une capture pour l\'enregistrer.';

  @override
  String get coverage_interrupted => 'Capture interrompue';

  @override
  String get coverage_saved => 'Enregistrée';

  @override
  String get coverage_deleteTooltip => 'Supprimer la session';

  @override
  String coverage_exportFailed(String error) {
    return 'Échec de l\'export : $error';
  }

  @override
  String get coverage_sessionTitle => 'Session de couverture';

  @override
  String get coverage_shareJson => 'Partager JSON';

  @override
  String get coverage_shareCsv => 'Partager CSV';

  @override
  String coverage_snapshotDetail(String rssi, String snr, String age) {
    return '$rssi dBm • SNR $snr dB • âge de l\'instantané $age ms';
  }

  @override
  String get coverage_unknown => 'inconnu';

  @override
  String coverage_pathValue(String path) {
    return 'chemin $path';
  }

  @override
  String get coverage_recorder => 'Enregistreur';

  @override
  String get coverage_noCoordinates =>
      'Aucune coordonnée utilisable dans cette session. Les observations restent disponibles ci-dessous.';

  @override
  String get coverage_osmAttribution =>
      '© contributeurs OpenStreetMap • fond de carte en ligne';

  @override
  String get fieldStats_title => 'Analyse de terrain';

  @override
  String get fieldStats_chatNodes => 'Nœuds de discussion';

  @override
  String get fieldStats_rooms => 'Salons';

  @override
  String get fieldStats_sensors => 'Capteurs';

  @override
  String get fieldStats_direct => 'Directs';

  @override
  String get mapHub_captureHint =>
      'Démarrez et arrêtez une session de couverture terrain';

  @override
  String get mapHub_badgeNew => 'NOUVEAU';

  @override
  String get mapHub_liveMap => 'Carte du maillage en direct';

  @override
  String get mapHub_liveMapHint =>
      'Nœuds, répéteurs, positions, routes et outils de carte';

  @override
  String get mapHub_badgeLive => 'DIRECT';

  @override
  String get mapHub_offlinePacks => 'Packs de cartes hors ligne';

  @override
  String get mapHub_offlinePacksHint =>
      'Mettez en cache les tuiles pour les sorties et les zones sans réseau';

  @override
  String get mapHub_badgeOffline => 'HORS LIGNE';

  @override
  String get mapHub_regions => 'Profils de région';

  @override
  String get mapHub_regionsHint =>
      'Gérez et récupérez les définitions régionales du maillage';

  @override
  String get replay_title => 'Rejouer une journée';

  @override
  String get replay_entryHint => 'Revoir où l’équipe est allée un jour donné';

  @override
  String get replay_badge => 'Historique';

  @override
  String get replay_day => 'Jour';

  @override
  String get replay_team => 'Équipe';

  @override
  String get replay_everyone => 'Tout le monde';

  @override
  String get replay_emptyTeam =>
      'Aucune position d’équipe ce jour-là. Les coéquipiers apparaissent quand ils partagent des positions suivies sur un canal. Essayez Tout le monde pour les annonces des nœuds.';

  @override
  String get replay_emptyEveryone =>
      'Aucune position enregistrée ce jour-là. Ce téléphone enregistre désormais les positions annoncées par les nœuds tant que l’app est ouverte.';

  @override
  String replay_mapSummary(String time, int count) {
    return 'Carte à $time : $count affichés';
  }

  @override
  String get replay_play => 'Lire';

  @override
  String get replay_pause => 'Pause';

  @override
  String get replay_speed => 'Vitesse';

  @override
  String replay_speedValue(int minutes) {
    return '$minutes min par seconde';
  }

  @override
  String replay_showNode(String name) {
    return 'Afficher ou masquer $name';
  }

  @override
  String get replay_notYet => 'Pas encore vu à cette heure';

  @override
  String replay_lastSeen(String time, String lat, String lon) {
    return 'Vu pour la dernière fois à $time à $lat, $lon';
  }

  @override
  String get replay_explainer =>
      'Les positions d’équipe viennent des positions suivies partagées sur les canaux. Tout le monde ajoute les positions annoncées par les nœuds, que ce téléphone enregistre quand l’app est ouverte et garde 30 jours. Rien n’est envoyé.';

  @override
  String get mapHub_badgeRegions => 'RÉGIONS';

  @override
  String get routes_title => 'Analyse des routes';

  @override
  String get routes_headline =>
      'Voyez comment le trafic circule dans le maillage.';

  @override
  String get routes_body =>
      'NOTORYX Core classe les routes enregistrées à l\'aide de l\'historique de chemins déjà appris lors de vraies tentatives de messages et de découvertes.';

  @override
  String get routes_routes => 'Routes';

  @override
  String get routes_success => 'Succès';

  @override
  String get routes_failed => 'Échecs';

  @override
  String get routes_routeMap => 'Carte des routes';

  @override
  String get routes_routeMapHint => 'Inspectez nœuds et chemins';

  @override
  String get routes_discover => 'Découvrir';

  @override
  String get routes_discoverHint => 'Trouvez de nouvelles routes';

  @override
  String get routes_learned => 'Routes apprises';

  @override
  String get routes_none => 'Pas encore d\'historique de routes';

  @override
  String get routes_noneBody =>
      'Utilisez le maillage normalement ou lancez une découverte. NOTORYX Core affichera ici les routes apprises dès que l\'historique de chemins sera disponible.';

  @override
  String get routes_direct => 'DIRECT';

  @override
  String routes_routeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routes',
      one: '1 route',
    );
    return '$_temp0';
  }

  @override
  String routes_best(String path) {
    return 'MEILLEURE  $path';
  }

  @override
  String routes_bestDetail(
    String hops,
    String weight,
    String success,
    String fail,
  ) {
    return '$hops  •  poids $weight  •  $success succès / $fail échecs';
  }

  @override
  String routes_fastest(String ms) {
    return 'Plus rapide connue : $ms ms';
  }

  @override
  String routes_flood(String success, String fail) {
    return 'Diffusion : $success succès / $fail échecs';
  }

  @override
  String get repeaterTools_unnamed => 'Répéteur sans nom';

  @override
  String get repeaterTools_empty =>
      'Aucun répéteur découvert pour l\'instant. Connectez une radio et découvrez d\'abord le maillage.';

  @override
  String get rptTest_title => 'Test des relais proches';

  @override
  String get rptTest_subtitle =>
      'Un appui : quels relais vous entendent directement';

  @override
  String get rptTest_start => 'Tester maintenant';

  @override
  String get rptTest_listening => 'Écoute des réponses…';

  @override
  String rptTest_wait(int seconds) {
    return 'Prochain test dans $seconds s';
  }

  @override
  String rptTest_found(int count) {
    return 'Relais ayant répondu : $count';
  }

  @override
  String get rptTest_none =>
      'Aucun relais à portée directe n’a répondu. Essayez depuis un point plus haut, ou dans une minute. Les relais avec un ancien firmware ne répondent pas à ce test.';

  @override
  String get rptTest_strong => 'Fort';

  @override
  String get rptTest_usable => 'Utilisable';

  @override
  String get rptTest_weak => 'Faible';

  @override
  String rptTest_unknown(String prefix) {
    return 'Relais $prefix';
  }

  @override
  String rptTest_line(String there, String here, String rssi) {
    return 'Vous a entendu à $there dB · entendu à $here dB, $rssi dBm';
  }

  @override
  String rptTest_rowLabel(
    String name,
    String quality,
    String there,
    String here,
    String rssi,
  ) {
    return '$name, $quality. Il vous a entendu à $there décibels. Vous l’avez entendu à $here décibels, $rssi dBm.';
  }

  @override
  String get rptTest_notConnected =>
      'Connectez votre radio pour lancer le test.';

  @override
  String get rptTest_explainer =>
      'Envoie une requête de découverte sans saut : seuls les relais qui entendent directement votre radio répondent. Le premier chiffre indique comment le relais vous a entendu, le second comment vous l’avez entendu. 30 secondes séparent les tests, car les relais limitent leurs réponses.';

  @override
  String get notification_fieldAlertTitle => 'Alerte terrain NOTORYX';

  @override
  String get notification_checkInReminderTitle =>
      'Rappel de pointage NOTORYX Core';

  @override
  String notification_checkInReminderBody(int minutes, String trip) {
    return 'Aucun pointage depuis $minutes minutes sur $trip. Ouvrez NOTORYX Core pour pointer.';
  }

  @override
  String notification_overdueBody(String name, int minutes) {
    return 'Aucune nouvelle de $name depuis $minutes minutes. Ce n\'est pas une urgence confirmée.';
  }

  @override
  String get notification_aTripContact => 'Un contact de la sortie';

  @override
  String notification_checkInNotDelivered(String name) {
    return 'Pointage non remis à $name. Vous pouvez le renvoyer depuis Sortie.';
  }

  @override
  String notification_sosAcknowledged(String name) {
    return 'SOS confirmé par $name';
  }

  @override
  String get settings_batterySaver => 'Économiseur de batterie';

  @override
  String get settings_batterySaverOn =>
      'Activé : batterie de la radio toutes les 10 min, GPS toutes les 5 min, statistiques au plus une fois par minute, vérifications de la sortie toutes les 1–2 min. Messages, alertes et SOS inchangés.';

  @override
  String get settings_batterySaverOff =>
      'Vérifier la radio et la sortie moins souvent pour économiser la batterie du téléphone et de la radio. Messages, alertes et SOS inchangés.';

  @override
  String get settings_readAloud => 'Lire à voix haute les nouveaux messages';

  @override
  String get settings_readAloudHelper =>
      'Tant que NOTORYX Core est ouvert. Les canaux en sourdine restent silencieux. Tout message peut aussi être lu depuis son menu.';

  @override
  String get settings_readAloudOff => 'Désactivé';

  @override
  String get settings_readAloudDirect => 'Messages directs';

  @override
  String get settings_readAloudAll => 'Messages directs et de canal';

  @override
  String get chat_readAloud => 'Lire à voix haute';

  @override
  String get messageSearch_title => 'Rechercher des messages';

  @override
  String get messageSearch_intro =>
      'Recherchez dans tous les messages directs et de canal enregistrés sur ce téléphone.';

  @override
  String messageSearch_noResults(String query) {
    return 'Aucun message ne contient « $query ».';
  }

  @override
  String messageSearch_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String messageSearch_capped(int count) {
    return 'Affichage des $count résultats les plus récents';
  }

  @override
  String get shortcuts_checkIn => 'Pointer';

  @override
  String qsTile_unread(String status, int count) {
    return '$status · $count non lus';
  }

  @override
  String get shortcuts_trip => 'Sortie';

  @override
  String get shortcuts_chats => 'Discussions';

  @override
  String get shortcuts_map => 'Carte';

  @override
  String get sensor_liveUpdates => 'Mises à jour en direct';

  @override
  String get sensor_intro =>
      'Laissez le capteur envoyer ses relevés de lui-même quand ils changent, au lieu de les demander à chaque fois. Nécessite une connexion avec accès en lecture.';

  @override
  String get sensor_watch => 'Surveiller les changements';

  @override
  String get sensor_loadFirst =>
      'Chargez d\'abord la télémétrie pour choisir des relevés.';

  @override
  String sensor_watching(String readings, String time) {
    return 'Surveillance de $readings jusqu\'à $time.';
  }

  @override
  String sensor_watchingRegion(String readings, String time, String region) {
    return 'Surveillance de $readings jusqu\'à $time • région $region.';
  }

  @override
  String get sensor_noChanges => 'Aucun changement signalé pour l\'instant.';

  @override
  String sensor_lastUpdate(String time, int count) {
    return 'Dernière mise à jour $time • $count reçues';
  }

  @override
  String get sensor_stop => 'Arrêter les mises à jour en direct';

  @override
  String sensor_stopUnconfirmed(String error) {
    return 'Arrêté ici ; le capteur n\'a pas confirmé et s\'arrêtera à la fin du délai. $error';
  }

  @override
  String get sensor_dialogBody =>
      'Le capteur vérifie environ une fois par minute et envoie une mise à jour quand un relevé choisi varie de plus que son seuil.';

  @override
  String sensor_readingTitle(String label, String channel) {
    return '$label (canal $channel)';
  }

  @override
  String sensor_readingValue(String label, String channel, String value) {
    return '$label (canal $channel) : $value';
  }

  @override
  String sensor_watchItem(String label, String channel, String delta) {
    return '$label (canal $channel) ±$delta';
  }

  @override
  String sensor_updateOn(String delta) {
    return 'Mise à jour pour une variation de $delta';
  }

  @override
  String get sensor_changeThreshold => 'Modifier le seuil';

  @override
  String sensor_capacity(int max, String used) {
    return 'Le capteur peut surveiller jusqu\'à $max octets de relevés ($used utilisés).';
  }

  @override
  String get sensor_for => 'Durée';

  @override
  String sensor_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String get sensor_start => 'Démarrer';

  @override
  String sensor_thresholdTitle(String label) {
    return 'Seuil de $label';
  }

  @override
  String get sensor_typeTemperature => 'Température';

  @override
  String get sensor_typeHumidity => 'Humidité';

  @override
  String get sensor_typePressure => 'Pression';

  @override
  String get sensor_typeVoltage => 'Tension';

  @override
  String get sensor_typeCurrent => 'Courant';

  @override
  String get sensor_typeLight => 'Luminosité';

  @override
  String get sensor_typeConcentration => 'Concentration';

  @override
  String get sensor_typePercentage => 'Pourcentage';

  @override
  String get sensor_typeAnalogInput => 'Entrée analogique';

  @override
  String get sensor_typeAltitude => 'Altitude';

  @override
  String get setupWizard_title => 'Connecter votre radio';

  @override
  String get setupWizard_choose => '1. Choisir une connexion';

  @override
  String get setupWizard_prepare => '2. Préparer votre radio';

  @override
  String get setupWizard_intro =>
      'Choisissez comment ce téléphone ou cet ordinateur se connectera à votre radio. La radio transporte les messages sur le maillage.';

  @override
  String get setupWizard_bluetooth =>
      'Connexion sans fil à une radio compatible à proximité.';

  @override
  String get setupWizard_noBluetooth =>
      'Le Bluetooth n\'est pas disponible dans ce navigateur. Utilisez l\'appli native ou une connexion USB prise en charge.';

  @override
  String get setupWizard_usb =>
      'Connexion filaire avec un câble de données USB.';

  @override
  String get setupWizard_noUsb =>
      'L\'USB série n\'est pas disponible ici. Utilisez une appli de bureau ou Android prise en charge, ou Chrome avec Web Serial.';

  @override
  String get setupWizard_bluetoothSteps =>
      'Allumez votre radio et gardez-la à proximité. Activez le Bluetooth et autorisez l\'appli à l\'utiliser. Fermez les autres applis connectées à la radio, puis ouvrez la liste des appareils et lancez la recherche.';

  @override
  String get setupWizard_usbSteps =>
      'Branchez une radio allumée avec un câble de données USB ; un câble de charge seule ne fonctionne pas. Fermez les autres applis série. Ouvrez la liste des appareils USB, choisissez votre radio et autorisez l\'accès si demandé.';

  @override
  String get setupWizard_firmwareTitle =>
      'Vérifiez la compatibilité avant de changer de firmware';

  @override
  String get setupWizard_firmware =>
      'Votre radio a besoin d\'un firmware companion MeshCore compatible avec la connexion choisie. La prise en charge dépend de la carte et de la version du firmware ; une prise USB ne garantit pas la prise en charge de l\'USB série. Consultez les instructions de votre carte et de la version installée. Un firmware de répéteur ou de serveur de salon n\'est pas un companion. Un échec de connexion ne signifie pas à lui seul qu\'il faut reflasher.';

  @override
  String get setupWizard_settings =>
      'Ce guide ne flashe pas de firmware et ne modifie pas les paramètres radio. Une fois connecté, utilisez les Paramètres pour la région, la fréquence et les options avancées. Validez les paramètres avec votre maillage local avant de les changer.';

  @override
  String get setupWizard_openBluetooth => 'Ouvrir les appareils Bluetooth';

  @override
  String get setupWizard_openUsb => 'Ouvrir les appareils USB';

  @override
  String get setupWizard_change => 'Changer de type de connexion';

  @override
  String get setupWizard_later => 'Configurer plus tard';

  @override
  String get setupWizard_bluetoothError =>
      'Impossible de se connecter à la radio. Gardez-la allumée et à proximité, vérifiez les autorisations Bluetooth et fermez les autres applis connectées. Relancez ensuite la recherche.';

  @override
  String get setupWizard_scanError =>
      'Impossible de rechercher des radios. Activez le Bluetooth et autorisez l\'accès au Bluetooth ou aux appareils à proximité dans les paramètres du système, puis relancez la recherche.';

  @override
  String get setupWizard_usbError =>
      'Impossible de se connecter en USB. Vérifiez le câble de données et l\'appareil choisi, autorisez l\'accès USB et fermez les autres applis série. Rebranchez le câble et réessayez.';

  @override
  String get connections_title => 'Connexions';

  @override
  String get connections_radioTitle => 'Connexion radio';

  @override
  String get connections_bluetoothOffNotice =>
      'Le Bluetooth est désactivé. Activez-le pour vous reconnecter ; l\'appli réessaiera dès son retour.';

  @override
  String get connections_transport => 'Transport';

  @override
  String connections_lastError(String error) {
    return 'Dernière erreur : $error';
  }

  @override
  String get connections_disconnectRadio => 'Déconnecter la radio';

  @override
  String connections_reconnectTo(String name) {
    return 'Se reconnecter à $name';
  }

  @override
  String get connections_forgetRadio => 'Oublier la radio';

  @override
  String get connections_connectAnother => 'Connecter une autre radio';

  @override
  String get connections_usbSerial => 'USB série';

  @override
  String get connections_tcpIp => 'TCP/IP';

  @override
  String get connections_device => 'Appareil';

  @override
  String get connections_publicKey => 'Clé publique';

  @override
  String get connections_firmware => 'Firmware';

  @override
  String connections_firmwareProtocol(String code) {
    return 'protocole v$code';
  }

  @override
  String get connections_battery => 'Batterie';

  @override
  String get connections_lastRx => 'Dernière réception';

  @override
  String get connections_reconnectFailed =>
      'Impossible de se reconnecter à la radio';

  @override
  String get connections_statusBluetoothOff => 'Le Bluetooth est désactivé';

  @override
  String get connections_statusConnected => 'Connectée';

  @override
  String get connections_statusConnecting => 'Connexion…';

  @override
  String get connections_statusDisconnecting => 'Déconnexion…';

  @override
  String get connections_statusScanning => 'Recherche de radios…';

  @override
  String get connections_statusReconnectingSoon => 'Reconnexion imminente…';

  @override
  String get connections_statusNotConnected => 'Non connectée';

  @override
  String get mqtt_cardTitle => 'Connexion MQTT';

  @override
  String get mqtt_statusNotConfigured => 'Non configuré';

  @override
  String get mqtt_statusDisconnected => 'Déconnecté';

  @override
  String get mqtt_statusConnecting => 'Connexion';

  @override
  String get mqtt_statusConnected => 'Connecté';

  @override
  String get mqtt_statusReconnecting => 'Reconnexion';

  @override
  String get mqtt_statusError => 'Erreur de connexion';

  @override
  String mqtt_broker(String host, int port, String transport) {
    return 'Broker : $host:$port ($transport)';
  }

  @override
  String get mqtt_tokenSignIn => 'Connexion avec un jeton signé par la radio';

  @override
  String mqtt_tokenSignInAs(String username) {
    return 'Connexion avec un jeton signé par la radio en tant que $username…';
  }

  @override
  String get mqtt_connectRadioToSignIn =>
      'Connectez votre radio pour vous identifier';

  @override
  String mqtt_tokenRenewsAt(String time) {
    return 'Le jeton est renouvelé à $time';
  }

  @override
  String mqtt_signedInAs(String username) {
    return 'Identifié en tant que $username';
  }

  @override
  String mqtt_listeningOn(String topic) {
    return 'Écoute sur $topic';
  }

  @override
  String mqtt_packetCounts(int accepted, int duplicate, int invalid) {
    return 'Paquets : $accepted nouveaux, $duplicate doublons, $invalid invalides';
  }

  @override
  String mqtt_retryCount(int attempt, int max) {
    return 'Tentative $attempt sur $max';
  }

  @override
  String get mqtt_sharingWaitsForRadio =>
      'Le partage attend une connexion radio';

  @override
  String mqtt_sharingOn(String topic) {
    return 'Partage sur $topic';
  }

  @override
  String mqtt_willShareOn(String topic) {
    return 'Partagera sur $topic';
  }

  @override
  String mqtt_onlineStatusOn(String topic) {
    return 'Statut en ligne sur $topic';
  }

  @override
  String mqtt_sharedCounts(int shared, int held) {
    return 'Partagés $shared, retenus $held';
  }

  @override
  String get mqtt_addBrokerHint =>
      'Ajoutez un broker pour relier le trafic MeshCore via Internet. La connexion radio fonctionne indépendamment.';

  @override
  String get mqtt_disconnect => 'Déconnecter MQTT';

  @override
  String get mqtt_connect => 'Connecter MQTT';

  @override
  String get mqtt_packetFeed => 'Flux de paquets';

  @override
  String get mqtt_setUpBroker => 'Configurer un broker';

  @override
  String get mqtt_brokerSettings => 'Paramètres du broker';

  @override
  String get mqtt_settingsTitle => 'Paramètres du broker MQTT';

  @override
  String get mqtt_presetLabel => 'Partir d\'un préréglage';

  @override
  String get mqtt_presetCustom => 'Broker personnalisé';

  @override
  String get mqtt_presetLocal => 'Broker local (indiquer l\'adresse)';

  @override
  String get mqtt_presetLetsMeshUs =>
      'Analyseur LetsMesh (États-Unis, communauté)';

  @override
  String get mqtt_presetLetsMeshEu => 'Analyseur LetsMesh (UE, communauté)';

  @override
  String get mqtt_presetLetsMeshNote =>
      'LetsMesh est un analyseur de paquets MeshCore géré par la communauté ; il ne fait pas partie de NOTORYX et n\'est pas cautionné par NOTORYX. Le partage nécessite votre radio connectée et reste désactivé tant que vous ne l\'activez pas.';

  @override
  String get mqtt_hostname => 'Nom d\'hôte du broker';

  @override
  String get mqtt_port => 'Port';

  @override
  String get mqtt_useTls => 'Utiliser TLS';

  @override
  String get mqtt_allowCleartext =>
      'Autoriser le texte clair vers un broker local';

  @override
  String get mqtt_allowCleartextHint =>
      'Uniquement localhost, .local et les hôtes privés 10.x / 192.168.x.';

  @override
  String get mqtt_useWebSocket => 'Utiliser WebSocket';

  @override
  String get mqtt_webSocketPath => 'Chemin WebSocket';

  @override
  String get mqtt_topicPrefix => 'Préfixe de topic';

  @override
  String get mqtt_region => 'Région (facultatif)';

  @override
  String get mqtt_regionHelp =>
      'Code de région de l\'observateur, p. ex. PHL. Laissez vide pour toutes.';

  @override
  String get mqtt_deliverChannel =>
      'Ajouter les messages de canal reçus via MQTT';

  @override
  String get mqtt_deliverChannelHint =>
      'Les messages de vos canaux entendus par des observateurs apparaissent dans vos discussions. Ils ne sont pas envoyés par votre radio.';

  @override
  String get mqtt_sharingTitle => 'Partager en tant qu\'observateur';

  @override
  String get mqtt_share => 'Partager les paquets que ma radio entend';

  @override
  String get mqtt_shareHint =>
      'Publie les annonces et le trafic de canal que reçoit votre radio, avec sa clé publique, la force du signal et la région. Les messages de canal restent chiffrés. Nécessite une région.';

  @override
  String get mqtt_shareDirect => 'Inclure le trafic des messages directs';

  @override
  String get mqtt_shareDirectHint =>
      'Requêtes, réponses et messages directs. Le contenu reste chiffré, mais cela montre quels nœuds communiquent entre eux.';

  @override
  String get mqtt_shareOwn => 'Inclure mes propres messages et annonces';

  @override
  String get mqtt_signInTitle => 'Identification';

  @override
  String get mqtt_authPassword => 'Nom d\'utilisateur et mot de passe';

  @override
  String get mqtt_authToken => 'Jeton signé par la radio';

  @override
  String get mqtt_tokenExplain =>
      'Votre radio signe avec sa propre clé un jeton d\'identification valable une heure, et l\'appli le renouvelle avant son expiration. La clé ne quitte jamais la radio. Le nom d\'utilisateur est v1_ suivi de la clé publique de votre radio.';

  @override
  String get mqtt_radioReady =>
      'Radio connectée : prête pour l\'identification.';

  @override
  String get mqtt_radioNeeded =>
      'Connectez votre radio pour vous identifier. MQTT l\'attend.';

  @override
  String get mqtt_username => 'Nom d\'utilisateur (facultatif)';

  @override
  String get mqtt_password => 'Mot de passe';

  @override
  String get mqtt_keepPassword =>
      'Laissez vide pour garder le mot de passe enregistré.';

  @override
  String get mqtt_credentialsWeb =>
      'Dans le navigateur, les identifiants ne sont conservés que jusqu\'à la fermeture de la page.';

  @override
  String get mqtt_credentialsKeychain =>
      'Les identifiants sont stockés dans le trousseau du système, jamais dans les paramètres de l\'appli ni dans les journaux.';

  @override
  String get mqtt_saveSettings => 'Enregistrer les paramètres';

  @override
  String get mqtt_feedTitle => 'Flux de paquets MQTT';

  @override
  String get mqtt_feedConnect =>
      'Connectez-vous à un broker pour voir les paquets des observateurs.';

  @override
  String mqtt_feedWaiting(String topic) {
    return 'En attente de paquets sur $topic';
  }

  @override
  String get mqtt_feedUnknownObserver => 'Observateur inconnu';

  @override
  String mqtt_feedHeardBy(String observer) {
    return 'Entendu par $observer';
  }

  @override
  String mqtt_feedHopsBytes(int hops, int bytes) {
    return '$hops sauts · $bytes octets';
  }

  @override
  String get mqtt_packetRequest => 'Requête';

  @override
  String get mqtt_packetResponse => 'Réponse';

  @override
  String get mqtt_packetDirectMessage => 'Message direct';

  @override
  String get mqtt_packetAck => 'Accusé de réception';

  @override
  String get mqtt_packetAdvert => 'Annonce';

  @override
  String get mqtt_packetChannelMessage => 'Message de canal';

  @override
  String get mqtt_packetChannelData => 'Données de canal';

  @override
  String get mqtt_packetAnonymousRequest => 'Requête anonyme';

  @override
  String get mqtt_packetPath => 'Chemin';

  @override
  String get mqtt_packetTrace => 'Trace';

  @override
  String get mqtt_packetMultipart => 'Multipartie';

  @override
  String get mqtt_packetControl => 'Contrôle';

  @override
  String mqtt_packetType(int type) {
    return 'Type $type';
  }

  @override
  String get mqtt_routeTransportFlood => 'Diffusion avec transport';

  @override
  String get mqtt_routeFlood => 'Diffusion';

  @override
  String get mqtt_routeDirect => 'Directe';

  @override
  String get mqtt_routeTransportDirect => 'Directe avec transport';

  @override
  String get mqtt_noticeInvalidHost =>
      'Saisissez un nom d\'hôte ou une adresse IPv4 sans schéma ni port.';

  @override
  String get mqtt_noticeInvalidPort =>
      'Le port doit être compris entre 1 et 65535.';

  @override
  String get mqtt_noticeInvalidWebSocketPath =>
      'Le chemin WebSocket doit commencer par / et ne contenir ni requête ni fragment.';

  @override
  String get mqtt_noticeInvalidTopicPrefix =>
      'Le préfixe de topic doit être un chemin MQTT non vide sans caractères génériques.';

  @override
  String get mqtt_noticeInvalidRegion =>
      'La région doit comporter 2 à 8 lettres ou chiffres, comme PHL.';

  @override
  String get mqtt_noticeTlsRequired =>
      'TLS est obligatoire, sauf si l\'accès non sécurisé à un broker local est explicitement autorisé.';

  @override
  String get mqtt_noticeCleartextLocalOnly =>
      'Le MQTT en clair est réservé aux hôtes locaux explicitement autorisés.';

  @override
  String get mqtt_noticeRegionNeededToShare =>
      'Définissez une région pour partager des paquets en tant qu\'observateur.';

  @override
  String mqtt_noticePasswordNeeded(String username) {
    return 'Saisissez le mot de passe de $username.';
  }

  @override
  String get mqtt_noticeNoNetwork =>
      'Pas de connexion réseau. MQTT se reconnectera à son retour.';

  @override
  String get mqtt_noticeSubscriptionRefused =>
      'Le broker a refusé l\'abonnement aux paquets.';

  @override
  String get mqtt_noticeBadCredentials =>
      'Le broker a refusé le nom d\'utilisateur ou le mot de passe.';

  @override
  String get mqtt_noticeNotAuthorized =>
      'Ce compte n\'est pas autorisé sur le broker.';

  @override
  String get mqtt_noticeConnectionRefused => 'Le broker a refusé la connexion.';

  @override
  String get mqtt_noticeUnreachable => 'Le broker est injoignable.';

  @override
  String get mqtt_noticeTlsFailed =>
      'La connexion sécurisée (TLS) n\'a pas pu être établie.';

  @override
  String get mqtt_noticeWebSocketOnly =>
      'Cette plateforme ne prend en charge MQTT que via WebSocket.';

  @override
  String get mqtt_noticeRadioNotConnected =>
      'Connectez votre radio pour vous identifier avec sa clé.';

  @override
  String get mqtt_noticeSigningUnsupported =>
      'Le firmware de cette radio ne permet pas de signer avec sa clé.';

  @override
  String get mqtt_noticeSigningTimeout =>
      'La radio n\'a pas répondu à la demande de signature. Son firmware ne prend peut-être pas en charge la signature.';

  @override
  String get mqtt_noticeSigningTooLong =>
      'Les données sont trop longues pour que la radio les signe.';

  @override
  String get mqtt_noticeSigningRejected =>
      'La radio a refusé de signer les données.';

  @override
  String get scanner_signalStrong => 'Fort';

  @override
  String get scanner_signalGood => 'Bon';

  @override
  String get scanner_signalFair => 'Moyen';

  @override
  String get scanner_signalWeak => 'Faible';

  @override
  String get scanner_nearbyRadios => 'Radios à proximité';

  @override
  String get scanner_lastRadio => 'Dernière radio';

  @override
  String get scanner_reconnect => 'Reconnecter';

  @override
  String get scanner_tcpHint =>
      'Une radio avec un firmware Wi‑Fi sur votre réseau.';

  @override
  String get scanner_tryDemo => 'Essayer une démo';

  @override
  String get scanner_tryDemoHint =>
      'Une radio et un maillage fictifs. Rien n’est envoyé.';

  @override
  String get scanner_otherWays => 'Autres moyens de connexion';

  @override
  String scanner_radiosFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count radios à proximité',
      one: '1 radio à proximité',
    );
    return '$_temp0';
  }

  @override
  String get scanner_searchingTitle => 'Recherche de radios…';

  @override
  String get scanner_findTitle => 'Trouvez votre radio';

  @override
  String get scanner_heroHint =>
      'Allumez votre radio et gardez-la à quelques mètres. Elle doit avoir le firmware MeshCore companion.';

  @override
  String get scanner_tipsTitle => 'Vous ne voyez pas votre radio ?';

  @override
  String get scanner_tipPower => 'Vérifiez qu’elle est allumée et active.';

  @override
  String get scanner_tipFirmware =>
      'Elle doit avoir le firmware MeshCore companion. Les répéteurs et serveurs de salon n’apparaissent pas ici.';

  @override
  String get scanner_tipOtherDevice =>
      'Une radio ne se connecte qu’à un appareil à la fois. Déconnectez-la des autres téléphones ou ordinateurs.';

  @override
  String get connections_internetBridge => 'Pont Internet';

  @override
  String get connections_noRadio => 'Aucune radio';

  @override
  String get connections_radioSettings => 'Réglages radio';

  @override
  String get connections_viewDashboard => 'Voir le tableau des connexions';

  @override
  String get radios_title => 'Radios';

  @override
  String radios_number(int number) {
    return 'Radio $number';
  }

  @override
  String get radios_active => 'Utilisée';

  @override
  String get radios_switch => 'Utiliser cette radio';

  @override
  String get radios_add => 'Ajouter une radio';

  @override
  String get radios_switcher => 'Changer de radio';

  @override
  String get radios_hint =>
      'Vous pouvez rester connecté à plusieurs radios, par exemple une portable et une station de base. L\'app affiche et envoie via la radio utilisée. Les autres restent connectées et leurs messages sont conservés pour quand vous changez.';

  @override
  String get radios_switchNote =>
      'Changer de radio vous ramène à l\'écran d\'accueil. Les bots, l\'automatisation, les alertes, le suivi et le relais SOS fonctionnent sur la radio utilisée.';

  @override
  String radios_removeTitle(String name) {
    return 'Retirer $name ?';
  }

  @override
  String get radios_removeBody =>
      'La radio est déconnectée et oubliée. Ses messages et contacts restent enregistrés.';

  @override
  String radios_unread(int count) {
    return '$count non lus';
  }

  @override
  String radios_backgroundUnread(int count) {
    return '$count non lus sur d\'autres radios';
  }

  @override
  String get radios_continueOn => 'Continuer sur une autre radio';

  @override
  String radios_continueOnName(String name) {
    return 'Continuer sur $name';
  }

  @override
  String get radios_routeDirect => 'Direct';

  @override
  String radios_routeHops(int count) {
    return 'Sauts : $count';
  }

  @override
  String get radios_routeFlood => 'Aucun itinéraire connu';

  @override
  String get channelDirectory_title => 'Annuaire des canaux';

  @override
  String get channelDirectory_subtitle =>
      'Trouvez des canaux hashtag publics près de vous';

  @override
  String get channelDirectory_search => 'Rechercher des canaux ou des lieux';

  @override
  String get channelDirectory_nearYou => 'Près de vous';

  @override
  String get channelDirectory_all => 'Tous les canaux';

  @override
  String get channelDirectory_catAll => 'Tous';

  @override
  String get channelDirectory_catEmergency => 'Urgence';

  @override
  String get channelDirectory_catLocal => 'Local';

  @override
  String get channelDirectory_catGeneral => 'Général';

  @override
  String get channelDirectory_catInterest => 'Centres d’intérêt';

  @override
  String get channelDirectory_catTest => 'Tests';

  @override
  String get channelDirectory_join => 'Rejoindre';

  @override
  String get channelDirectory_joined => 'Rejoint';

  @override
  String get channelDirectory_noMatches =>
      'Aucun canal ne correspond à votre recherche.';

  @override
  String get channelDirectory_connectFirst =>
      'Connectez votre radio pour rejoindre des canaux.';

  @override
  String get channelDirectory_slotsFull =>
      'Tous les emplacements de canaux de votre radio sont utilisés. Supprimez d’abord un canal.';

  @override
  String get channelDirectory_joinFailed =>
      'Impossible d’ajouter le canal. Réessayez.';

  @override
  String get channelDirectory_addHint =>
      'Un canal manque ? Tout le monde peut en proposer un en modifiant la liste partagée sur GitLab.';

  @override
  String get prefixTool_title => 'ID des répéteurs';

  @override
  String get prefixTool_subtitle =>
      'Qui utilise un ID, quels ID se chevauchent et des ID libres pour un nouveau répéteur';

  @override
  String get prefixTool_width => 'Taille de l’ID de chemin';

  @override
  String prefixTool_widthBytes(int bytes) {
    return '$bytes octet(s)';
  }

  @override
  String get prefixTool_includeCompanions =>
      'Inclure les companions et capteurs';

  @override
  String prefixTool_summary(int nodes, int used, int shared) {
    return '$nodes nœuds connus · $used ID utilisés · $shared partagés';
  }

  @override
  String prefixTool_freeOfSpace(int free, int space) {
    return '$free ID libres sur $space';
  }

  @override
  String get prefixTool_lookupHint => 'Rechercher un ID, p. ex. 3D';

  @override
  String prefixTool_lookupFree(String id) {
    return 'Aucun nœud connu n’utilise $id.';
  }

  @override
  String prefixTool_lookupUsed(int count, String id) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds utilisent $id',
      one: '1 nœud utilise $id',
    );
    return '$_temp0';
  }

  @override
  String get prefixTool_shared => 'ID partagés';

  @override
  String get prefixTool_sharedHint =>
      'Les chemins passant par ces ID se ressemblent, sauf si le maillage utilise des ID plus longs.';

  @override
  String get prefixTool_noShared => 'Aucun ID partagé parmi les nœuds connus.';

  @override
  String get prefixTool_free => 'ID libres';

  @override
  String get prefixTool_shuffle => 'Autres suggestions';

  @override
  String get prefixTool_makeKey => 'Créer une clé';

  @override
  String get prefixTool_onlyKnown =>
      'Basé uniquement sur les nœuds entendus par votre radio. Un ID libre ici peut appartenir à un répéteur que vous n’avez pas entendu.';

  @override
  String prefixTool_inUseWarning(String id, String name) {
    return '$id est déjà utilisé par $name.';
  }

  @override
  String get prefixTool_pickFree => 'Choisir un ID libre';

  @override
  String keyGen_title(String id) {
    return 'Clé pour l’ID $id';
  }

  @override
  String keyGen_searching(int tries) {
    return 'Recherche… $tries clés essayées';
  }

  @override
  String get keyGen_publicKey => 'Clé publique';

  @override
  String get keyGen_privateKey => 'Clé privée';

  @override
  String get keyGen_copy => 'Copier';

  @override
  String get keyGen_copied => 'Copié';

  @override
  String get keyGen_secretWarning =>
      'Gardez la clé privée secrète. Quiconque la possède peut se faire passer pour ce nœud.';

  @override
  String get keyGen_howToUse =>
      'Pour un répéteur : ouvrez ses réglages, collez-la comme clé privée et enregistrez. Les radios companion nécessitent un firmware qui autorise l’import de clé.';

  @override
  String get keyGen_tryAgain => 'En créer une autre';

  @override
  String get regionSetup_title => 'Configurer les régions';

  @override
  String get regionSetup_hubSubtitle =>
      'Placer ce répéteur dans l’arbre de régions de votre secteur';

  @override
  String get regionSetup_intro =>
      'Les régions gardent un message dans une zone au lieu d’inonder tout le maillage. Un répéteur ne relaie les messages d’une région que s’il la porte : donnez-lui sa région et toutes celles au-dessus.';

  @override
  String get regionSetup_where => 'Où se trouve le répéteur ?';

  @override
  String get regionSetup_tree => 'Arbre de régions';

  @override
  String get regionSetup_custom => 'Personnalisé';

  @override
  String get regionSetup_region => 'Région la plus locale';

  @override
  String get regionSetup_customLabel =>
      'Régions, de la plus large à la plus locale';

  @override
  String regionSetup_invalidName(String name) {
    return '« $name » n’est pas un nom de région valide. Utilisez des minuscules, chiffres et tirets, 29 caractères maximum.';
  }

  @override
  String regionSetup_tooMany(int max) {
    return 'Un répéteur peut porter au plus $max régions.';
  }

  @override
  String get regionSetup_options => 'Options';

  @override
  String get regionSetup_setDefault =>
      'Définir la région la plus locale par défaut';

  @override
  String get regionSetup_setDefaultBody =>
      'Les annonces du répéteur restent dans cette région.';

  @override
  String get regionSetup_legacy => 'Firmware 1.14';

  @override
  String get regionSetup_legacyBody =>
      'Ajoute region allowf après chaque région. Inutile à partir de 1.15.';

  @override
  String get regionSetup_denyUnscoped =>
      'Ne plus relayer les messages sans région';

  @override
  String get regionSetup_denyUnscopedBody =>
      'À n’activer que lorsque tout votre secteur utilise les régions, sinon les messages des anciennes applis ne passeront pas.';

  @override
  String get regionSetup_commands => 'Commandes';

  @override
  String get regionSetup_copyAll => 'Tout copier';

  @override
  String get regionSetup_copied => 'Copié';

  @override
  String get regionSetup_pickFirst =>
      'Choisissez une région pour voir les commandes.';

  @override
  String regionSetup_sendTo(String name) {
    return 'Envoyer à $name';
  }

  @override
  String get regionSetup_howToSend =>
      'Pour les envoyer, connectez-vous au répéteur et ouvrez Configurer les régions depuis son menu, ou collez-les dans sa ligne de commande.';

  @override
  String get regionSetup_noReply => 'Pas de réponse. Arrêt ici.';

  @override
  String get regionSetup_addToMine => 'Ajouter ces régions à ma liste';

  @override
  String regionSetup_addedToMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count régions ajoutées à votre liste',
      one: '1 région ajoutée à votre liste',
    );
    return '$_temp0';
  }

  @override
  String get trackLog_title => 'Journal de trajet';

  @override
  String get trackLog_subtitle =>
      'Enregistrer une trace avec le GPS de votre radio';

  @override
  String get trackLog_recording => 'Enregistrement';

  @override
  String get trackLog_notRecording => 'Pas d’enregistrement';

  @override
  String get trackLog_noGps =>
      'Votre radio ne donne pas de position GPS. Le journal de trajet nécessite une radio avec le GPS activé.';

  @override
  String get trackLog_start => 'Démarrer l’enregistrement';

  @override
  String get trackLog_stop => 'Arrêter l’enregistrement';

  @override
  String get trackLog_howItWorks =>
      'Utilise la position fournie par votre radio, environ une fois par minute, tant que NOTORYX Core est ouverte. Un point est ajouté après 25 m de déplacement, ou toutes les 15 minutes à l’arrêt.';

  @override
  String get trackLog_snap => 'Arrondir les positions à environ 100 m';

  @override
  String get trackLog_snapBody =>
      'Pour la confidentialité quand vous partagez un trajet.';

  @override
  String get trackLog_saved => 'Trajets enregistrés';

  @override
  String get trackLog_none => 'Aucun trajet pour l’instant.';

  @override
  String get trackLog_export => 'Exporter en GPX';

  @override
  String get trackLog_exportFailed => 'Impossible d’exporter le trajet.';

  @override
  String get trackLog_deleteTitle => 'Supprimer ce trajet ?';

  @override
  String get trackLog_deleteBody =>
      'Il est retiré de cet appareil. Les fichiers GPX exportés ne sont pas concernés.';

  @override
  String trackLog_stats(String km, String duration, int points) {
    return '$km km · $duration · $points points';
  }

  @override
  String trackLog_gpxName(String when) {
    return 'Trajet NOTORYX $when';
  }

  @override
  String get routes_nearbyTitle => 'Meilleurs répéteurs proches';

  @override
  String get routes_nearbyEmptyTitle => 'Aucun répéteur entendu pour l’instant';

  @override
  String get routes_nearbyEmpty =>
      'Les répéteurs que votre radio entend directement apparaissent ici, les plus forts d’abord, au fil du trafic reçu. La liste couvre la dernière heure.';

  @override
  String get routes_unknownRepeater => 'Répéteur inconnu';

  @override
  String routes_nearbyDetail(int count, String ago) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'entendu $count fois',
      one: 'entendu une fois',
    );
    return '$_temp0 · $ago';
  }

  @override
  String routes_minutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'il y a $minutes min',
      one: 'il y a 1 min',
      zero: 'à l’instant',
    );
    return '$_temp0';
  }

  @override
  String routes_via(String names) {
    return 'via $names';
  }

  @override
  String get nav_home => 'Accueil';

  @override
  String get nav_chats => 'Discussions';

  @override
  String get nav_tools => 'Outils';

  @override
  String get nav_settings => 'Réglages';

  @override
  String get nav_more => 'Plus';

  @override
  String get tools_groupApp => 'App et réglages';

  @override
  String get tools_groupField => 'Sur le terrain';

  @override
  String get tools_groupMaps => 'Cartes et couverture';

  @override
  String get tools_groupRouting => 'Routes et répéteurs';

  @override
  String get tools_pathGraph => 'Graphe des chemins';

  @override
  String get tools_pathGraphHint =>
      'Comment les messages vous parviennent : chaque chemin entendu, avec les répéteurs les plus actifs';

  @override
  String get tools_antenna => 'Couverture d’antenne';

  @override
  String get tools_antennaHint =>
      'Estimez jusqu’où une antenne porte sur le terrain';

  @override
  String routes_repeaterWithId(String id) {
    return 'Répéteur $id';
  }

  @override
  String get signedCov_section => 'Rapports signés';

  @override
  String get signedCov_share => 'Partager un rapport signé';

  @override
  String get signedCov_shareHint =>
      'Chaque hexagone est signé avec la clé de couverture de ce téléphone : les modifiés ou inventés se repèrent. Rien ne quitte le téléphone sans partage de votre part.';

  @override
  String get signedCov_check => 'Vérifier un rapport';

  @override
  String get signedCov_checkHint =>
      'Collez un rapport signé pour voir quelles observations sont authentiques';

  @override
  String get signedCov_paste => 'Rapport signé (JSON)';

  @override
  String get signedCov_verify => 'Vérifier';

  @override
  String signedCov_yourKey(String fingerprint) {
    return 'Votre clé de couverture : $fingerprint';
  }

  @override
  String signedCov_result(int accepted, int rejected) {
    return '$accepted observations vérifiées, $rejected rejetées';
  }

  @override
  String signedCov_signer(String fingerprint) {
    return 'Signé par la clé $fingerprint';
  }

  @override
  String get signedCov_unreadable =>
      'Ce n\'est pas un rapport de couverture signé.';

  @override
  String signedCov_rBadSignature(int count) {
    return '$count sans signature ou avec une signature fausse';
  }

  @override
  String signedCov_rMalformed(int count) {
    return '$count endommagées';
  }

  @override
  String signedCov_rImpossible(int count) {
    return '$count avec des valeurs de signal impossibles';
  }

  @override
  String signedCov_rFuture(int count) {
    return '$count datées dans le futur';
  }

  @override
  String get signedCov_empty =>
      'Aucun échantillon de couverture à partager pour l\'instant.';

  @override
  String get signedCov_shareFailed => 'Impossible de partager le rapport.';

  @override
  String get coverageHex_title => 'Hexagones de couverture';

  @override
  String get gapFinder_title => 'Zones blanches';

  @override
  String get gapFinder_hint =>
      'Chaque message direct envoyé compte comme distribué ou échoué dans l\'hexagone où vous étiez (environ 0,9 km). Basé sur 30 jours d\'usage normal ; seuls l\'hexagone et le jour sont gardés, et rien ne quitte ce téléphone.';

  @override
  String get gapFinder_empty =>
      'Aucun envoi compté pour l\'instant. Les messages directs envoyés avec une position connue apparaîtront ici.';

  @override
  String get gapFinder_clear => 'Effacer l\'historique';

  @override
  String get gapFinder_clearBody =>
      'Oublier tous les envois comptés sur ce téléphone ?';

  @override
  String get gapFinder_legendGap => 'Zone blanche : moitié ou plus en échec';

  @override
  String get gapFinder_legendPatchy => 'Irrégulier';

  @override
  String get gapFinder_legendGood => 'Passe';

  @override
  String get gapFinder_legendFew => 'Trop peu d\'envois';

  @override
  String get gapFinder_worst => 'Pires hexagones';

  @override
  String get gapFinder_notEnough => 'Aucun hexagone n\'a encore deux envois.';

  @override
  String gapFinder_cellLine(int failed, int total, int percent) {
    return '$failed sur $total en échec ($percent %)';
  }

  @override
  String gapFinder_summary(int gaps, int cells) {
    return '$gaps zones blanches sur $cells hexagones';
  }

  @override
  String get coverageHex_toolSubtitle =>
      'Cartographiez où votre radio entend le maillage et partagez-le';

  @override
  String get coverageHex_mapCoverage => 'Cartographier la couverture';

  @override
  String get coverageHex_statusOff =>
      'Désactivé. Activez-le en conduisant ou en marchant pour cartographier où votre radio entend le maillage.';

  @override
  String get coverageHex_waitingGps => 'En attente du GPS…';

  @override
  String coverageHex_gpsTooRough(String meters) {
    return 'Précision GPS $meters m : trop imprécise, pas d’enregistrement.';
  }

  @override
  String coverageHex_recording(String meters) {
    return 'Enregistrement. Précision GPS $meters m.';
  }

  @override
  String get coverageHex_hexagons => 'Hexagones';

  @override
  String get coverageHex_samples => 'Échantillons';

  @override
  String get coverageHex_privacyNote =>
      'Utilise le GPS du téléphone tant que ce bouton est activé. Seuls les identifiants d’hexagones (environ 0,9 km) sont partagés, jamais votre position exacte.';

  @override
  String get coverageHex_uploadSection => 'Envoyer aux cartes de couverture';

  @override
  String get coverageHex_wifiOnly => 'Envoyer uniquement en Wi-Fi';

  @override
  String get coverageHex_wifiOnlyHint =>
      'Les échantillons attendent sur le téléphone (jusqu’à 7 jours) le Wi-Fi.';

  @override
  String coverageHex_waiting(String count) {
    return '$count en attente';
  }

  @override
  String get coverageHex_addMap => 'Ajouter une carte de couverture';

  @override
  String get coverageHex_addMapHint =>
      'Tout point d’accès HTTPS qui accepte des données de couverture.';

  @override
  String get coverageHex_uploadNow => 'Envoyer maintenant';

  @override
  String get coverageHex_mapDialogTitle => 'Carte de couverture';

  @override
  String get coverageHex_nameMissing => 'Donnez-lui un nom.';

  @override
  String get coverageHex_url => 'URL d’envoi';

  @override
  String get coverageHex_urlInvalid => 'Doit être une URL https://.';

  @override
  String get coverageHex_apiKey => 'Clé API (facultative)';

  @override
  String get coverageHex_apiKeyHint => 'Envoyée comme X-API-Key.';

  @override
  String get coverageHex_format => 'Format';

  @override
  String get coverageHex_formatHex => 'ID d’hexagones (NOTORYX)';

  @override
  String get coverageHex_formatMeshMapper => 'Compatible MeshMapper';

  @override
  String get coverageHex_privacy => 'Confidentialité';

  @override
  String get coverageHex_privacyLive => 'En direct';

  @override
  String get coverageHex_privacyDelayed => 'Différé de 3 h';

  @override
  String get coverageHex_privacyAnonymous => 'Anonyme, 24 h';

  @override
  String get coverageHex_privacyLiveHint => 'Envoyé sous 15 minutes environ.';

  @override
  String get coverageHex_privacyDelayedHint =>
      'Retenu 3 heures pour que la carte ne montre pas où vous êtes maintenant.';

  @override
  String get coverageHex_privacyAnonymousHint =>
      'Retenu 24 heures, daté au jour près et non signé pour que les envois ne puissent pas être reliés.';

  @override
  String get coverageHex_uploadsOn => 'Envois activés';

  @override
  String coverageHex_sent(String count, String time) {
    return '$count cellules envoyées à $time.';
  }

  @override
  String coverageHex_httpError(String code) {
    return 'La carte a répondu $code ; nouvel essai prévu.';
  }

  @override
  String get coverageHex_unreachable =>
      'Carte injoignable ; nouvel essai prévu.';

  @override
  String get coverageHex_noPermission =>
      'L’autorisation de localisation n’a pas été accordée.';

  @override
  String get coverageHex_noGps => 'Le GPS n’est pas disponible.';

  @override
  String get coverageHex_loadFailed =>
      'Couverture enregistrée illisible ; nouveau départ.';

  @override
  String get mqttExtra_wifiOnly => 'Se connecter uniquement en Wi-Fi';

  @override
  String mqttExtra_backlog(String count) {
    return '$count paquets en attente d’envoi (conservés jusqu’à 72 heures).';
  }

  @override
  String get mqttExtra_add => 'Ajouter un autre broker';

  @override
  String get mqttExtra_addBody =>
      'Partage ce qu’entend votre radio avec un autre broker MQTT, en plus du principal. Il envoie seulement ; il ne renvoie jamais de paquets dans l’app.';

  @override
  String get mqttExtra_separateKey => 'Utiliser une clé distincte';

  @override
  String get mqttExtra_separateKeyHint =>
      'Se connecte avec une clé créée sur ce téléphone plutôt que celle de la radio, pour que ce broker ne puisse pas relier les envois à votre radio.';

  @override
  String mqttExtra_removeTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get mqttExtra_removeBody =>
      'Déconnecte et oublie ses réglages, son mot de passe, sa clé et les paquets en attente.';

  @override
  String mqttExtra_ownKey(String key) {
    return 'Se connecte avec sa propre clé : $key…';
  }

  @override
  String get botWx_title => 'Publier les alertes météo dans un canal';

  @override
  String get botWx_body =>
      'Consulte toutes les 10 minutes le National Weather Service américain pour les alertes graves et extrêmes à la position GPS de la radio (arrondie à 1 km environ) et publie chaque nouvelle une fois. Nécessite Internet sur le téléphone.';

  @override
  String get botWx_channel => 'Publier dans le canal';

  @override
  String get botWx_moderate => 'Inclure les alertes modérées';

  @override
  String get botWx_moderateHint =>
      'Avis en plus des alertes. Plus de messages.';

  @override
  String botWx_lastChecked(String time) {
    return 'Dernière vérification $time.';
  }

  @override
  String get botWx_noPosition =>
      'La radio n’a pas encore indiqué de position GPS.';

  @override
  String get botWx_noChannel => 'Choisissez un canal pour les alertes.';

  @override
  String get botWx_channelGone => 'Le canal choisi n’existe plus.';

  @override
  String botWx_httpError(String code) {
    return 'Le service météo a répondu $code.';
  }

  @override
  String get botWx_unreachable => 'Service météo injoignable.';

  @override
  String get botCmd_sun =>
      'Lever et coucher du soleil à la position GPS de la radio.';

  @override
  String get botCmd_moon => 'Phase de la Lune et part éclairée.';

  @override
  String get botCmd_weather =>
      'Météo actuelle à la radio (Open-Meteo). Envoie la position arrondie à 1 km environ.';

  @override
  String get botCmd_dice => 'Lance des dés : dice, dice 20 ou dice 2d6.';

  @override
  String get botCmd_trace =>
      'Liste les répéteurs par lesquels le message est passé.';

  @override
  String get ping_title => 'Ping de répéteur';

  @override
  String get ping_toolSubtitle =>
      'Temps aller-retour et signal dans les deux sens vers un répéteur proche';

  @override
  String get ping_noRepeaters => 'Aucun répéteur connu pour l’instant';

  @override
  String get ping_choose => 'Choisir un répéteur';

  @override
  String get ping_avgMs => 'ms aller-retour';

  @override
  String get ping_snrThere => 'SNR là-bas';

  @override
  String get ping_snrBack => 'SNR retour';

  @override
  String get ping_loss => 'Perdus';

  @override
  String ping_running(int done, int total) {
    return 'Ping $done sur $total…';
  }

  @override
  String ping_start(int count) {
    return 'Pinguer $count fois';
  }

  @override
  String get ping_results => 'Sondes';

  @override
  String get ping_noReply => 'Pas de réponse';

  @override
  String get ping_noReplyNote =>
      'L\'absence de réponse ne prouve pas que le relais est hors service. La sonde ou sa réponse peut être perdue à cause du bruit ou d\'une collision : réessayez ou testez depuis un autre endroit.';

  @override
  String ping_resultLine(String ms, String snr) {
    return '$ms ms · SNR là-bas $snr';
  }

  @override
  String get ping_explainer =>
      'Chaque sonde est un traçage à un saut : le répéteur note la qualité de réception et la renvoie. Fonctionne avec les répéteurs que votre radio entend directement.';

  @override
  String get hunt_title => 'Recherche d’antenne';

  @override
  String get hunt_toolSubtitle =>
      'Grand indicateur de signal en direct qui clique plus vite quand il se renforce';

  @override
  String get whoRepeat_title => 'Voisins radio';

  @override
  String get whoRepeat_subtitle =>
      'Chaque nœud que votre radio entend directement, les plus forts d\'abord';

  @override
  String get whoRepeat_emptyTitle => 'Pas encore de voisins radio';

  @override
  String get whoRepeat_empty =>
      'Les nœuds que votre radio entend directement apparaissent ici à mesure qu\'elle reçoit du trafic. Gardez l\'appli ouverte pendant que la radio est allumée et la liste se remplit.';

  @override
  String get hunt_noSignal => 'Pas encore de signal';

  @override
  String get hunt_noReply => 'Pas de réponse : déplacez ou tournez l’antenne';

  @override
  String get hunt_heardHere => 'dB reçus ici';

  @override
  String get hunt_best => 'Meilleur';

  @override
  String get hunt_sound => 'Cliquer quand le signal se renforce';

  @override
  String get hunt_soundHint =>
      'Avec une vibration à chaque clic, pour viser sans regarder.';

  @override
  String get hunt_stop => 'Arrêter';

  @override
  String get hunt_start => 'Commencer la recherche';

  @override
  String get hunt_explainer =>
      'Sonde le répéteur environ une fois par seconde. Orientez une antenne directive ou déplacez-vous : le nombre indique la qualité de réception.';

  @override
  String get settings_refreshRate => 'Fréquence d’actualisation';

  @override
  String get settings_refreshFast => 'Rapide';

  @override
  String get settings_refreshNormal => 'Normale';

  @override
  String get settings_refreshSlow => 'Lente';

  @override
  String get settings_refreshFastHint =>
      'Batterie chaque minute, GPS toutes les 30 s. Valeurs plus fraîches, plus de consommation.';

  @override
  String get settings_refreshNormalHint =>
      'Batterie toutes les 2 minutes, GPS chaque minute.';

  @override
  String get settings_refreshSlowHint =>
      'Batterie toutes les 6 minutes, GPS toutes les 3. Économise la batterie.';

  @override
  String get settings_refreshSaverOn =>
      'L’économiseur de batterie est activé et fixe le rythme (batterie toutes les 10 minutes).';

  @override
  String get reach_check => 'Vérifier la portée chez les observateurs';

  @override
  String get reach_title => 'Portée chez les observateurs';

  @override
  String get reach_noHash =>
      'Ce message ne peut pas encore être recherché : aucun répéteur ne l’a renvoyé vers votre radio, son identifiant de paquet est donc inconnu.';

  @override
  String get reach_unreachable =>
      'Analyseur injoignable. Vérifiez la connexion Internet ou l’adresse de l’analyseur dans les réglages.';

  @override
  String get reach_none =>
      'Aucun observateur ne l’a encore entendu. Ils envoient leurs données peu après, revérifiez dans une minute.';

  @override
  String get reach_observers => 'observateurs';

  @override
  String get reach_maxHops => 'sauts max.';

  @override
  String get reach_bestSnr => 'meilleur SNR';

  @override
  String reach_hops(int count) {
    return 'à $count sauts';
  }

  @override
  String get reach_explainer =>
      'Depuis l’analyseur en ligne : observateurs ayant entendu et envoyé ce paquet.';

  @override
  String get reach_checkAgain => 'Revérifier';

  @override
  String get analyzer_title => 'Analyseur en ligne';

  @override
  String get analyzer_url => 'Adresse de l’analyseur';

  @override
  String get analyzer_urlHint =>
      'Un analyseur CoreScope (https://). Utilisez celui de votre région.';

  @override
  String get analyzer_reset => 'Par défaut';

  @override
  String get analyzer_hint =>
      'Sert à vérifier quels observateurs ont entendu vos messages. Une vérification n’envoie que l’identifiant du paquet.';

  @override
  String get analyzer_hopLookup => 'Nommer en ligne les répéteurs inconnus';

  @override
  String get analyzer_hopLookupHint =>
      'Si un identifiant de répéteur n’est pas dans vos contacts, l’analyseur fournit son nom. Seuls les identifiants courts sont envoyés. Un nom finissant par « ? » signifie que plusieurs répéteurs partagent cet identifiant.';

  @override
  String discovered_tray(int count) {
    return 'Canaux entendus à proximité : $count';
  }

  @override
  String get discovered_title => 'Entendus à proximité, non rejoints';

  @override
  String discovered_heard(int count, String time) {
    return 'Entendu $count× · dernier $time';
  }

  @override
  String get discovered_ignore => 'Ignorer';

  @override
  String get discovered_ignoreAll => 'Tout ignorer';

  @override
  String get discovered_joinAll => 'Tout rejoindre';

  @override
  String get discovered_explainer =>
      'Ce sont des canaux publics de l’annuaire sur lesquels votre radio a entendu du trafic. Chacun a été confirmé en déchiffrant un message avec sa clé. Les canaux ignorés restent masqués.';

  @override
  String get mqtt_presetMeshRank => 'MeshRank (communauté)';

  @override
  String get mqtt_presetMeshRankNote =>
      'MeshRank est un classement communautaire des réseaux MeshCore, qui ne fait pas partie de NOTORYX et n’est pas approuvé par lui. Sans connexion : les paquets sont partagés sous la clé et le code de région de votre radio, uniquement une fois le partage activé.';

  @override
  String get pathFilter_title => 'Filtre de largeur de chemin';

  @override
  String get pathFilter_firmwareNote =>
      'Nécessite un firmware de répéteur avec règles de relais (mikecarper/MeshCore). Le firmware officiel MeshCore refuse ces commandes.';

  @override
  String get pathFilter_width => 'Largeur de chemin';

  @override
  String get pathFilter_anyWidth => 'Toute largeur';

  @override
  String pathFilter_bytes(int n) {
    return 'Chemins de $n octets';
  }

  @override
  String get pathFilter_twoOrMore => '2 ou 3 octets (2+)';

  @override
  String get pathFilter_path => 'S’applique à';

  @override
  String get pathFilter_radio => 'Diffusions radio';

  @override
  String get pathFilter_bridge => 'Pont';

  @override
  String get pathFilter_cross => 'Croisement';

  @override
  String get pathFilter_bridgeCross => 'Pont et croisement';

  @override
  String get pathFilter_limit => 'Limiter au lieu de rejeter';

  @override
  String get pathFilter_limitOn => 'Relaie jusqu’à un nombre fixé par minute.';

  @override
  String get pathFilter_drop => 'Les diffusions correspondantes sont rejetées.';

  @override
  String get pathFilter_perMinute => 'Par minute';

  @override
  String get pathFilter_rateInvalid => 'Saisissez de 1 à 65534.';

  @override
  String get pathFilter_reviewNote =>
      'Ceci remplit seulement la ligne de commande. Vérifiez-la, puis appuyez sur Envoyer. Utilisez d’abord « get fr » pour voir les règles.';

  @override
  String get pathFilter_useCommand => 'Utiliser la commande';

  @override
  String get settings_linkPreviews => 'Aperçus de liens';

  @override
  String get settings_linkPreviewsHint =>
      'Affiche le titre d’un lien dans un message. Désactivé par défaut : charger la page révèle votre adresse IP au site.';

  @override
  String get settings_shareNetworkStats =>
      'Partager les statistiques du réseau';

  @override
  String get settings_shareNetworkStatsHint =>
      'Toutes les quelques minutes, envoie à meshmayhem.org le nombre de paquets entendus par votre radio, le meilleur signal, le plus grand nombre de sauts et un court identifiant brouillé pour chaque nœud entendu, pour les chiffres du réseau en direct sur le site. Jamais de messages, de noms ni de positions. Désactivé par défaut : l\'envoi fait connaître votre adresse IP à ce site.';

  @override
  String get guide_title => 'Guide de terrain';

  @override
  String get guide_subtitle =>
      'Bases, batteries par temps froid, solaire et antennes';

  @override
  String get guide_secMesh => 'Rejoindre le maillage';

  @override
  String get guide_mesh1 =>
      'Le téléphone parle à la radio en Bluetooth, USB ou Wi-Fi ; la radio parle au maillage en LoRa. Les messages passent même sans réseau mobile.';

  @override
  String get guide_mesh2 =>
      'Les répéteurs relaient les messages ; chaque relais est un saut. Moins de sauts, livraison plus rapide et fiable.';

  @override
  String get guide_mesh3 =>
      'Restez bref et n’inondez pas les canaux chargés : chaque message utilise du temps d’antenne partagé.';

  @override
  String get guide_secCold => 'Batteries par temps froid';

  @override
  String get guide_cold1 =>
      'Ne chargez pas de batterie lithium sous 0 °C : cela l’abîme définitivement.';

  @override
  String get guide_cold2 =>
      'Gardez la radio sous votre veste. Le froid réduit la capacité, qui revient quand la batterie se réchauffe.';

  @override
  String get guide_cold3 =>
      'Pour les sites fixes en climat froid, le LiFePO4 résiste mieux que le lithium-ion ; un boîtier isolé ou chauffé aide les deux.';

  @override
  String get guide_secSolar => 'Solaire pour répéteurs';

  @override
  String get guide_solar1 =>
      'Un répéteur consomme très peu, mais dimensionnez panneau et batterie pour votre semaine d’hiver la plus sombre, pas un jour d’été.';

  @override
  String get guide_solar2 =>
      'Orientez le panneau vers l’équateur, fortement incliné en hiver ; évitez neige et ombre.';

  @override
  String get guide_secAntenna => 'Antennes et emplacement';

  @override
  String get guide_ant1 =>
      'La hauteur prime sur la puissance : une radio à quelques mètres porte bien plus loin qu’une posée sur un bureau.';

  @override
  String get guide_ant2 =>
      'Gardez l’antenne verticale et loin du métal, et utilisez-en une faite pour votre bande (par exemple 868 MHz en Europe).';

  @override
  String get guide_secMore => 'En savoir plus';

  @override
  String get guide_moreMeshcore => 'Le projet officiel MeshCore';

  @override
  String get guide_moreCascadia =>
      'Guides communautaires : démarrer, wardriving, régions, solaire';

  @override
  String get post_signed => 'Signé';

  @override
  String get post_unverified => 'Non vérifié';

  @override
  String post_signedKnown(String name) {
    return 'Signé par $name, l’un de vos contacts.';
  }

  @override
  String get post_signedUnknownKey =>
      'Signé, mais par aucun de vos contacts. Ajoutez l’expéditeur en contact pour savoir qui c’est.';

  @override
  String get post_unverifiedHint =>
      'Une signature accompagnait ce message mais ne correspond pas. Il a peut-être été modifié en route, ou ne vient pas de la personne indiquée.';

  @override
  String get settings_signPosts => 'Signer tous mes messages de canal';

  @override
  String get settings_signPostsHint =>
      'Un SOS sur un canal est toujours signé. Ceci signe chaque message pour que les autres utilisateurs de NOTORYX sachent que c’est bien vous. Chaque signature ajoute un paquet sur les ondes.';

  @override
  String get tools_search => 'Rechercher outils et réglages';

  @override
  String get tools_noMatches => 'Aucun outil ne correspond à la recherche.';

  @override
  String get tools_bot => 'Mode bot';

  @override
  String get tools_botHint =>
      'Réponses automatiques, commandes et alertes météo sur les canaux';

  @override
  String get botChannels_title => 'Canaux';

  @override
  String get botChannels_hint =>
      'Le bot répond aussi aux commandes dans les canaux activés, dans ce canal. Il n’y envoie jamais de réponse d’absence.';

  @override
  String get botChannels_none => 'Aucun canal sur cette radio pour l’instant.';

  @override
  String get advert_zeroHopHint =>
      'Seulement les radios qui vous entendent directement. Les répéteurs ne le relaient pas.';

  @override
  String get advert_floodHint =>
      'Les répéteurs le propagent dans tout le maillage. Utilise plus de temps d’antenne.';

  @override
  String get radioPresets_custom => 'Personnalisé';

  @override
  String get radioPresets_search => 'Rechercher un préréglage';

  @override
  String get radioPresets_suggested => 'Suggéré pour votre région';

  @override
  String get radioPresets_community => 'Préréglages de la communauté';

  @override
  String get radioPresets_hint =>
      'Ce sont les préréglages suggérés par la communauté MeshCore. Choisissez celui de votre maillage local. Il règle fréquence, bande passante, facteur d’étalement et taux de codage ; votre puissance d’émission ne change pas.';

  @override
  String get mySensors_title => 'Capteurs';

  @override
  String get mySensors_refresh => 'Lire les capteurs';

  @override
  String get mySensors_reading => 'Lecture des capteurs de votre radio…';

  @override
  String get mySensors_failed =>
      'Votre radio n’a pas répondu. Touchez actualiser pour réessayer.';

  @override
  String get mySensors_none => 'Aucune mesure de capteur de votre radio.';

  @override
  String get activeChannels_title => 'Actifs en ligne';

  @override
  String activeChannels_messages(int count) {
    return '$count messages';
  }

  @override
  String activeChannels_source(String host) {
    return 'Canaux utilisés, selon les observateurs de $host. Changez d’analyseur dans les réglages pour voir votre région.';
  }

  @override
  String get fieldOps_checkInChannelLabel =>
      'Les check-ins vont aussi au canal';

  @override
  String get fieldOps_checkInChannelHint =>
      'Signé avec la clé de votre radio, pour que les autres du canal voient que c’est bien vous. Vos contacts de sortie le reçoivent toujours directement.';

  @override
  String get channels_regionUnknown => 'Régional';

  @override
  String channels_regionSemantics(String region) {
    return 'Envoyé à la région $region';
  }

  @override
  String get channels_regionUnknownSemantics =>
      'Envoyé à une région inconnue de l’app';

  @override
  String get timeline_title => 'Chronologie';

  @override
  String get timeline_toolSubtitle =>
      'Messages, nouveaux nœuds, changements de signal et lieux dans un seul fil';

  @override
  String get timeline_refresh => 'Recharger';

  @override
  String get timeline_search => 'Rechercher dans la chronologie';

  @override
  String get timeline_kindMessages => 'Messages';

  @override
  String get timeline_kindNodes => 'Nouveaux nœuds';

  @override
  String get timeline_kindSignal => 'Signal';

  @override
  String get timeline_kindPlaces => 'Lieux';

  @override
  String timeline_messageFrom(String sender, String where) {
    return '$sender dans $where';
  }

  @override
  String timeline_nodeJoined(String name) {
    return 'Entendu pour la première fois : $name';
  }

  @override
  String timeline_signalUp(String name, String from, String to) {
    return '$name : signal en hausse de $from à $to dB';
  }

  @override
  String timeline_signalDown(String name, String from, String to) {
    return '$name : signal en baisse de $from à $to dB';
  }

  @override
  String timeline_placeSaved(String name) {
    return 'Lieu enregistré : $name';
  }

  @override
  String timeline_placeShared(String sender, String where) {
    return '$sender a partagé un lieu dans $where';
  }

  @override
  String get timeline_empty =>
      'Rien pour l\'instant. Messages, nouveaux nœuds, changements de signal et lieux s\'affichent ici.';

  @override
  String get wardrive_title => 'Wardrive';

  @override
  String get wardrive_hint =>
      'Pinguez d’où vous êtes et cartographiez les répéteurs qui vous entendent';

  @override
  String get wardrive_start => 'Démarrer';

  @override
  String get wardrive_stop => 'Arrêter';

  @override
  String get wardrive_pings => 'pings';

  @override
  String get wardrive_heard => 'entendus';

  @override
  String get wardrive_pinging => 'Ping en cours…';

  @override
  String get wardrive_waitPosition =>
      'En attente d’une position GPS de votre téléphone ou radio.';

  @override
  String get wardrive_waitRadio => 'Connectez une radio pour pinguer.';

  @override
  String get wardrive_history => 'Historique';

  @override
  String get wardrive_noSessions => 'Aucun trajet pour l’instant.';

  @override
  String wardrive_sessionSummary(int pings, int heard) {
    return '$pings pings · $heard entendus';
  }

  @override
  String get wardrive_delete => 'Supprimer';

  @override
  String get wardrive_recentre => 'Revenir à ma position';

  @override
  String get wardrive_youAreHere => 'Vous êtes ici';

  @override
  String get wardrive_backToLive => 'Revenir au trajet en cours';

  @override
  String get wardrive_noReplies => 'Aucun répéteur n’a entendu ce ping.';

  @override
  String wardrive_replyDetail(String there, String here) {
    return 'Vous a entendu à $there dB · vous l’avez entendu à $here dB';
  }

  @override
  String get wardrive_explainer =>
      'Chaque ping est une demande de découverte sans relais : seuls les répéteurs à portée directe répondent, rien n’est publié sur un canal. Les positions viennent du GPS de votre téléphone, ou de votre radio à défaut.';

  @override
  String get mapTelemetry_policy =>
      'Les mesures enregistrées sont atténuées après 1 heure et masquées après 24 heures. Actualiser envoie une demande ; le nœud doit autoriser la télémétrie et les capteurs peuvent nécessiter une connexion. La carte ne demande jamais de mises à jour automatiques.';

  @override
  String get autoConnect_title => 'Se connecter automatiquement à ma radio';

  @override
  String get autoConnect_hint =>
      'À l’ouverture de l’app, reconnexion à votre dernière radio sans toucher. Plusieurs essais si elle n’est pas encore à portée.';

  @override
  String get networks_title => 'Réseaux';

  @override
  String get networks_hint => 'Chercher les réseaux proches et les consigner';

  @override
  String get networks_yourNetwork => 'Votre réseau';

  @override
  String get networks_scanTitle => 'Chercher des réseaux';

  @override
  String get networks_scanExplainer =>
      'Votre radio n’entend que les réseaux réglés exactement comme elle : une recherche la règle tour à tour sur chacun, écoute, puis la remet en place. Pendant ce temps, vous êtes hors de votre maillage.';

  @override
  String get networks_listenFor => 'Écoute par réseau';

  @override
  String networks_choose(int count) {
    return 'Réseaux à chercher : $count';
  }

  @override
  String get networks_suggested => 'Suggérés';

  @override
  String get networks_start => 'Lancer la recherche';

  @override
  String get networks_cancel => 'Arrêter la recherche';

  @override
  String networks_listening(String name, int step, int steps) {
    return 'Écoute de $name ($step sur $steps)';
  }

  @override
  String get networks_blockNoRadio => 'Connectez une radio pour chercher.';

  @override
  String get networks_blockSettings => 'En attente des réglages de la radio.';

  @override
  String get networks_blockSos =>
      'Pas pendant un SOS : la recherche vous coupe de votre maillage.';

  @override
  String get networks_blockTrip =>
      'Pas pendant une sortie : la recherche vous coupe de votre maillage.';

  @override
  String get networks_nearby => 'Réseaux à proximité';

  @override
  String get networks_nothingYet =>
      'Aucun réseau entendu pour l’instant. Lancez une recherche.';

  @override
  String networks_heardSummary(int nodes, int packets, String snr) {
    return 'Nœuds $nodes · paquets $packets · SNR $snr dB';
  }

  @override
  String networks_lastHeard(String time) {
    return 'Entendu $time';
  }

  @override
  String networks_timesHeard(int count) {
    return 'Fois entendu : $count';
  }

  @override
  String get networks_saved => 'Réseaux enregistrés';

  @override
  String get networks_noSaved => 'Aucun réseau enregistré.';

  @override
  String get networks_add => 'Ajouter un réseau';

  @override
  String get networks_join => 'Rejoindre';

  @override
  String networks_joinConfirm(String name) {
    return 'Passer votre radio sur $name ? Vous quitterez votre réseau actuel. La puissance d’émission reste la même.';
  }

  @override
  String networks_joined(String name) {
    return 'Votre radio est maintenant sur $name.';
  }

  @override
  String get networks_log => 'Journal des réseaux';

  @override
  String get networks_logEmpty => 'Rien de consigné pour l’instant.';

  @override
  String get networks_showMap => 'Carte';

  @override
  String get networks_exportCsv => 'Exporter en CSV';

  @override
  String get networks_exportGpx => 'Exporter en GPX';

  @override
  String get networks_clearLog => 'Vider le journal';

  @override
  String get networks_clearLogConfirm =>
      'Supprimer tous les réseaux consignés ?';

  @override
  String get networks_name => 'Nom';

  @override
  String get networks_invalid =>
      'Vérifiez les réglages : ils sortent de ce qu’acceptent les radios MeshCore.';

  @override
  String get networks_nodesHeard => 'Nœuds entendus';

  @override
  String get chat_resendNeedsRadio =>
      'Non envoyé : connectez votre radio, puis réessayez. Le message est conservé.';

  @override
  String get quick_title => 'Messages rapides';

  @override
  String get quick_ok => 'OK';

  @override
  String get quick_onMyWay => 'J’arrive';

  @override
  String get quick_atCamp => 'Au camp';

  @override
  String get quick_runningLate => 'En retard';

  @override
  String get quick_needHelp => 'Besoin d’aide';

  @override
  String get quick_copyThat => 'Bien reçu';

  @override
  String get quick_empty =>
      'Aucun message rapide. Touchez Modifier pour en ajouter un.';

  @override
  String get quick_add => 'Nouveau message rapide';

  @override
  String get quick_reset => 'Rétablir les messages par défaut';

  @override
  String get chat_stopRetrying => 'Arrêter les nouvelles tentatives';

  @override
  String chat_addFirstBanner(String name) {
    return '$name ne peut lire vos messages directs et y répondre qu’après vous avoir ajouté comme contact. Sinon, envoyez votre annonce ou partagez votre contact.';
  }

  @override
  String get map_goToMyPosition => 'Aller à ma position';

  @override
  String get map_positionUnavailable =>
      'Votre position n’est pas disponible. Activez la localisation ou définissez la position de la radio.';

  @override
  String get contact_forgetAdvert => 'Oublier la dernière annonce';

  @override
  String get contact_forgetAdvertHint =>
      'Si les annonces de ce nœud ne se mettent plus à jour après une réinitialisation de son horloge, Oublier la dernière annonce laisse passer la suivante.';

  @override
  String get contact_forgetAdvertDone =>
      'C’est fait. La prochaine annonce de ce nœud sera acceptée.';

  @override
  String get networks_modeQuick => 'Rapide';

  @override
  String get networks_modeThorough => 'Approfondi';

  @override
  String get networks_modeQuickHint =>
      'Envoie un court ping sans relais sur chaque réseau et écoute quelques secondes. Trouve les réseaux avec un répéteur à portée.';

  @override
  String get networks_modeThoroughHint =>
      'Écoute seulement, plus longtemps sur chaque réseau. N’envoie rien et trouve aussi les réseaux sans répéteur à portée si quelqu’un émet.';

  @override
  String networks_estimate(String time) {
    return 'environ $time';
  }

  @override
  String discoveredContacts_selected(int count) {
    return '$count sélectionnés';
  }

  @override
  String get discoveredContacts_selectAll => 'Tout sélectionner';

  @override
  String get discoveredContacts_addSelected => 'Ajouter la sélection';

  @override
  String discoveredContacts_addAllShown(int count) {
    return 'Ajouter tous ceux affichés ($count)';
  }

  @override
  String discoveredContacts_addManyTitle(int count) {
    return 'Ajouter $count contacts ?';
  }

  @override
  String discoveredContacts_roomLeft(int room) {
    return 'Votre radio a de la place pour $room contacts de plus.';
  }

  @override
  String discoveredContacts_roomLimit(int room, int count) {
    return 'Votre radio a de la place pour $room contacts de plus : seuls les $room premiers sur $count seront ajoutés.';
  }

  @override
  String discoveredContacts_adding(int done, int total) {
    return 'Ajout de $done sur $total…';
  }

  @override
  String discoveredContacts_addedMany(int count) {
    return 'Contacts ajoutés : $count';
  }

  @override
  String discoveredContacts_addedSome(int added, int failed) {
    return 'Contacts ajoutés : $added. Non ajoutés : $failed.';
  }

  @override
  String get discoveredContacts_radioFull =>
      'La liste de contacts de votre radio est pleine. Supprimez d’abord quelques contacts.';

  @override
  String get fieldIntel_radioNow => 'Radio en ce moment';

  @override
  String get fieldIntel_noRadio =>
      'Connectez votre radio pour les mesures en direct.';

  @override
  String get fieldIntel_noise => 'bruit dBm';

  @override
  String get fieldIntel_lastSnr => 'dernier SNR';

  @override
  String get fieldIntel_lastRssi => 'dernier RSSI';

  @override
  String get fieldIntel_battery => 'batterie V';

  @override
  String fieldIntel_airtime(String sent, String received) {
    return 'Temps d’émission depuis le démarrage de la radio : envoyé $sent, reçu $received';
  }

  @override
  String get fieldIntel_whoAround => 'Qui est dans le coin';

  @override
  String get fieldIntel_m15 => '15 min';

  @override
  String get fieldIntel_h1 => '1 heure';

  @override
  String get fieldIntel_h24 => '24 heures';

  @override
  String get fieldIntel_older => 'Plus ancien';

  @override
  String get fieldIntel_lastHour => 'Dernière heure';

  @override
  String get fieldIntel_chartHint =>
      'Quand chaque nœud a été entendu pour la dernière fois, heure par heure, sur la dernière journée. Touchez une barre pour voir qui.';

  @override
  String get fieldIntel_mix => 'Types de nœuds';

  @override
  String get fieldIntel_reach => 'Portée';

  @override
  String get fieldIntel_hops1 => '1 saut';

  @override
  String get fieldIntel_hops2 => '2 sauts';

  @override
  String get fieldIntel_hops3 => '3+ sauts';

  @override
  String get fieldIntel_noRoute => 'Pas encore de route';

  @override
  String get fieldIntel_distance => 'Les plus proches et les plus loin';

  @override
  String get fieldIntel_noneLocated => 'Aucun de vos contacts n’a de position.';

  @override
  String get fieldIntel_noPosition =>
      'Votre radio n’a pas encore de position : impossible de calculer les distances.';

  @override
  String get fieldIntel_bestRepeaters =>
      'Meilleurs répéteurs entendus en direct';

  @override
  String get fieldIntel_noneDirect =>
      'Aucun répéteur entendu en direct ces 30 dernières minutes.';

  @override
  String get fieldIntel_attention => 'À surveiller';

  @override
  String get fieldIntel_allGood => 'Rien à surveiller.';

  @override
  String fieldIntel_lowBattery(String volts) {
    return 'Batterie faible : $volts V';
  }

  @override
  String fieldIntel_quietFavorite(String ago) {
    return 'Favori non entendu depuis $ago';
  }

  @override
  String get fieldIntel_moreTools => 'Autres outils';

  @override
  String fieldIntel_nodeCount(int count) {
    return 'Nœuds : $count';
  }

  @override
  String get fieldIntel_none => 'Aucun nœud.';

  @override
  String fieldIntel_lastHeard(String ago) {
    return 'Entendu $ago';
  }

  @override
  String get fieldIntel_showOnMap => 'Voir sur la carte';

  @override
  String get fieldIntel_openChat => 'Ouvrir la discussion';

  @override
  String get repeaterTools_login => 'Se connecter';

  @override
  String get repeaterTools_heardDirect => 'Entendu en direct';

  @override
  String get repeaterTools_filterAll => 'Tous';

  @override
  String get repeaterTools_filterLowBattery => 'Batterie faible';

  @override
  String get repeaterTools_hint =>
      'Touchez un répéteur pour ses détails, puis connectez-vous pour l’état, les voisins, la télémétrie et la ligne de commande.';

  @override
  String get repeaterTools_noneMatch => 'Aucun répéteur ici.';

  @override
  String get repeaterTools_toolsTitle => 'Outils';

  @override
  String get repeaterTools_regionSetupHint =>
      'Trouvez l’arbre de régions de votre secteur et copiez ses commandes';

  @override
  String get routes_failingOnly => 'Seulement les routes en échec';

  @override
  String get routes_contactDetails => 'Détails du contact';

  @override
  String get links_contactTitle => 'Ajouter un contact ?';

  @override
  String get links_importAdvert => 'Ajouter ce contact à votre radio ?';

  @override
  String get links_connectFirst =>
      'Connectez d’abord votre radio, puis rouvrez le lien.';

  @override
  String get links_added => 'Contact ajouté';

  @override
  String get links_notContact => 'Ce lien n’est pas un contact MeshCore.';

  @override
  String get radioBuzzer_title => 'Buzzer de la radio';

  @override
  String get radioBuzzer_hint =>
      'La radio bipe à chaque nouveau message. Visible seulement pour les radios avec buzzer.';

  @override
  String get radioBuzzer_failed =>
      'La radio n’a pas accepté le changement. Réessayez.';

  @override
  String get appSettings_floodAttempts => 'Tentatives en inondation';

  @override
  String get appSettings_floodAttemptsSubtitle =>
      'Essais supplémentaires envoyés en inondation après l’échec des essais directs, au cas où la route aurait changé. Chacun utilise plus de temps d’antenne. 0 les désactive.';

  @override
  String get pathGraph_you => 'Vous';

  @override
  String pathGraph_relayed(int count) {
    return '$count messages relayés';
  }

  @override
  String get pathGraph_ambiguousNote =>
      'Cet ID court correspond à plusieurs répéteurs, impossible de l’attribuer à un seul.';

  @override
  String get pathGraph_comesFrom => 'Vient de';

  @override
  String get pathGraph_goesTo => 'Va vers';

  @override
  String get pathGraph_repeaterDetails => 'Détails du répéteur';

  @override
  String get pathGraph_days7 => '7 jours';

  @override
  String get pathGraph_empty =>
      'Aucun chemin de message de canal sur cette période. Les chemins sont collectés à partir des messages de canal reçus quand le traçage est activé.';

  @override
  String pathGraph_summary(int paths, int repeaters) {
    return '$paths chemins entendus · $repeaters répéteurs';
  }

  @override
  String get pathGraph_hashOnly =>
      'Chaque saut est affiché par son préfixe de hachage, ou son nom si vous connaissez le répéteur.';

  @override
  String pathGraph_matched(int count) {
    return '$count sauts courts (1 octet) associés à un répéteur précis grâce à des chemins plus longs.';
  }

  @override
  String pathGraph_matchedAmbiguous(int matched, int ambiguous) {
    return '$matched sauts courts (1 octet) associés à un répéteur précis grâce à des chemins plus longs · $ambiguous encore ambigus (marqués ?).';
  }

  @override
  String get pathGraph_chartHint =>
      'À gauche : répéteurs plus éloignés. À droite : vous. L’épaisseur de la bande indique combien de messages ont pris ce saut. Touchez une case pour voir ce répéteur.';

  @override
  String get pathGraph_busiest => 'Répéteurs les plus actifs';

  @override
  String pathGraph_chartSemantics(String name, int count) {
    return 'Graphe des chemins. Répéteur le plus actif $name, $count messages relayés.';
  }

  @override
  String diag_copied(String label) {
    return 'Copié : $label';
  }

  @override
  String get diag_noChannels => 'Aucun canal sur cette radio.';

  @override
  String get diag_tapToCopy =>
      'Touchez une valeur pour la copier. Tirez vers le bas pour actualiser.';

  @override
  String get diag_storage => 'Stockage';

  @override
  String diag_storageValue(int used, int total) {
    return '$used sur $total Ko';
  }

  @override
  String get rxLog_title => 'Journal RX';

  @override
  String get rxLog_hint => 'Chaque paquet entendu par votre radio, en direct';

  @override
  String get rxLog_empty =>
      'Aucun paquet pour l\'instant. Les paquets entendus par votre radio apparaissent ici dès leur arrivée.';

  @override
  String get rxLog_note =>
      'Conservé en mémoire uniquement, les 2 000 derniers paquets. Rien n\'est enregistré ni envoyé.';

  @override
  String get rxLog_pause => 'Pause';

  @override
  String get rxLog_resume => 'Reprendre';

  @override
  String get rxLog_export => 'Exporter en CSV';

  @override
  String get rxLog_clearConfirm => 'Effacer le journal RX ?';

  @override
  String rxLog_count(int shown, int total) {
    return '$shown affichés · $total entendus';
  }

  @override
  String get rxLog_paused =>
      'En pause : les nouveaux paquets ne sont pas enregistrés';

  @override
  String get rxLog_kindAll => 'Tous';

  @override
  String get rxLog_kindAdvert => 'Annonces';

  @override
  String get rxLog_kindChannel => 'Canal';

  @override
  String get rxLog_kindDirect => 'Directs';

  @override
  String get rxLog_kindAck => 'ACK';

  @override
  String get rxLog_kindPath => 'Chemins';

  @override
  String get rxLog_kindTrace => 'Traces';

  @override
  String get rxLog_kindControl => 'Contrôle';

  @override
  String get rxLog_kindOther => 'Autres';

  @override
  String get rxLog_routeFlood => 'Inondation';

  @override
  String get rxLog_routeDirect => 'Route directe';

  @override
  String get rxLog_heardDirectly => 'Entendu directement';

  @override
  String rxLog_hops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '1 saut',
    );
    return '$_temp0';
  }

  @override
  String rxLog_bytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count octets',
      one: '1 octet',
    );
    return '$_temp0';
  }

  @override
  String get rxLog_own => 'Votre radio';

  @override
  String rxLog_signal(String snr, int rssi) {
    return 'SNR $snr · $rssi dBm';
  }

  @override
  String get rxLog_signalTitle => 'Signal';

  @override
  String get rxLog_route => 'Route';

  @override
  String get rxLog_path => 'Chemin';

  @override
  String get rxLog_payloadType => 'Type de charge';

  @override
  String get rxLog_hash => 'Hash du paquet';

  @override
  String get rxLog_raw => 'Paquet brut';

  @override
  String get rxLog_copyHex => 'Copier l\'hex';

  @override
  String get deliv_title => 'Détails de remise';

  @override
  String get deliv_note => 'Déduit de ce qui est enregistré avec ce message.';

  @override
  String get deliv_queued => 'En file d\'attente';

  @override
  String get deliv_sent => 'Envoyé par votre radio';

  @override
  String get deliv_notSent => 'Non pris en charge par votre radio';

  @override
  String get deliv_attempts => 'Tentatives';

  @override
  String deliv_attemptsValue(int made, int total) {
    return '$made sur $total';
  }

  @override
  String deliv_plan(int direct, int flood) {
    return 'Plan : $direct en direct, puis $flood par inondation';
  }

  @override
  String get deliv_lastRoute => 'Dernière route';

  @override
  String get deliv_routeFlood => 'Inondation par tous les répéteurs';

  @override
  String get deliv_routeNeighbor => 'Direct, sans répéteur';

  @override
  String deliv_routeVia(String path) {
    return 'Direct via $path';
  }

  @override
  String get deliv_confirmed => 'Réception confirmée';

  @override
  String deliv_tripTime(String seconds) {
    return 'Aller-retour $seconds s';
  }

  @override
  String get deliv_waiting => 'En attente de confirmation';

  @override
  String get deliv_noConfirm => 'Aucune confirmation';

  @override
  String deliv_lastHeard(String name) {
    return '$name entendu pour la dernière fois';
  }

  @override
  String deliv_hoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'il y a $hours heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String deliv_vDelivered(String name) {
    return 'Remis. $name l\'a confirmé.';
  }

  @override
  String deliv_vDeliveredFlood(String name) {
    return 'Remis par inondation après l\'échec des tentatives directes. La route enregistrée vers $name n\'est peut-être plus à jour.';
  }

  @override
  String deliv_vPending(int attempt, int total) {
    return 'Toujours en cours : tentative $attempt sur $total.';
  }

  @override
  String get deliv_vNotSent =>
      'Votre radio n\'a jamais pris ce message. Vérifiez qu\'elle est connectée, puis réessayez.';

  @override
  String deliv_vQuiet(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return 'Aucune confirmation. $name n\'a pas été entendu depuis $_temp0 : hors de portée ou éteint ?';
  }

  @override
  String get deliv_vNoFlood =>
      'Aucune confirmation par la route enregistrée, et les tentatives par inondation sont désactivées. Activez-les dans Réglages → Réglages de l\'app → Messagerie, ou réessayez.';

  @override
  String get deliv_vNoAck =>
      'Aucune confirmation par aucune route. Hors de portée, ou leur confirmation n\'a pas pu revenir jusqu\'à vous.';

  @override
  String get favReturn_setting => 'Favoris de retour à portée';

  @override
  String get favReturn_settingHint =>
      'Prévenir quand un favori se fait de nouveau entendre après un silence';

  @override
  String get favReturn_off => 'Désactivé';

  @override
  String favReturn_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Après $count heures',
      one: 'Après 1 heure',
    );
    return '$_temp0';
  }

  @override
  String get favReturn_title => 'De retour à portée';

  @override
  String favReturn_body(String name, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return '$name entendu de nouveau après $_temp0 de silence';
  }

  @override
  String get batteryOpt_title => 'Optimisation de la batterie';

  @override
  String get batteryOpt_off =>
      'Désactivée pour NOTORYX Core : les alertes continuent en arrière-plan.';

  @override
  String get batteryOpt_on =>
      'Activée. Android peut arrêter l\'app en arrière-plan, et les alertes SOS, de pointage et de messages peuvent arriver en retard ou être perdues.';

  @override
  String get batteryOpt_fix => 'Désactiver';

  @override
  String block_sender(String name) {
    return 'Bloquer $name';
  }

  @override
  String get block_confirmBody =>
      'Ses messages de canal sont masqués sur cet appareil et ne vous notifient jamais. Cette personne voit toujours vos messages. Vous pouvez la débloquer dans les Réglages.';

  @override
  String get block_action => 'Bloquer';

  @override
  String block_done(String name) {
    return '$name bloqué';
  }

  @override
  String get mention_suggestions => 'Suggestions de noms';

  @override
  String get block_listTitle => 'Expéditeurs bloqués';

  @override
  String get block_listHint =>
      'Les messages de ces noms sont masqués dans les canaux et ne vous notifient jamais.';

  @override
  String get block_listEmpty => 'Personne n\'est bloqué.';

  @override
  String get block_unblock => 'Débloquer';

  @override
  String block_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloqués',
      one: '1 bloqué',
      zero: 'Personne de bloqué',
    );
    return '$_temp0';
  }

  @override
  String contactTable_nearlyFull(int percent) {
    return 'Liste de contacts de la radio pleine à $percent%';
  }

  @override
  String get contactTable_full => 'La liste de contacts de la radio est pleine';

  @override
  String contactTable_count(int used, int max) {
    return '$used contacts sur $max';
  }

  @override
  String get contactTable_overwriteHint =>
      'Une fois pleine, la radio remplace le contact entendu le moins récemment. Les favoris sont conservés.';

  @override
  String get contactTable_stopHint =>
      'Une fois pleine, la radio n\'ajoute plus les nouveaux contacts qu\'elle entend.';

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
  String get contactTable_freeUp => 'Libérer de la place';

  @override
  String get contactTable_sheetBody =>
      'Les moins récemment entendus d\'abord. Les favoris ne sont pas listés.';

  @override
  String contactTable_lastHeard(String when) {
    return 'Entendu $when';
  }

  @override
  String contactTable_remove(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retirer $count contacts',
      one: 'Retirer 1 contact',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_confirmBody =>
      'Ils sont retirés de la radio et leurs messages sur cet appareil sont supprimés. Action irréversible.';

  @override
  String contactTable_removed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts retirés',
      one: '1 contact retiré',
    );
    return '$_temp0';
  }

  @override
  String get contactTable_noneToSuggest =>
      'Tous les contacts sont des favoris, il n\'y a donc rien à suggérer.';

  @override
  String get adminWait_waiting => 'En attente de réponse';

  @override
  String adminWait_retrying(int attempt, int total) {
    return 'Pas encore de réponse. Nouvel essai ($attempt sur $total)';
  }

  @override
  String adminWait_direct(int hops) {
    String _temp0 = intl.Intl.pluralLogic(
      hops,
      locale: localeName,
      other: 'Direct, $hops sauts',
      one: 'Direct, 1 saut',
      zero: 'Direct',
    );
    return '$_temp0';
  }

  @override
  String adminWait_upTo(int seconds) {
    return 'jusqu\'à $seconds s';
  }

  @override
  String get theme_descBlackout => 'Noir mat, acier et givre. Le style NOTORYX';

  @override
  String get theme_descTactical => 'Olive, gris canon et tons terre';

  @override
  String get theme_descOkabeIto => 'Adapté au daltonisme, très lisible';

  @override
  String get theme_descNightOps =>
      'Rouges atténués sur quasi-noir pour la faible lumière';

  @override
  String get theme_descSeasonal => 'Change avec les saisons et les fêtes';

  @override
  String get theme_descHoliday =>
      'Le père Noël, le lutin, le bonhomme de neige et leurs amis dans la neige';

  @override
  String get theme_selected => 'Sélectionné';

  @override
  String get theme_customBackdropNote =>
      'Votre propre arrière-plan est activé, celui de ce thème est donc masqué.';

  @override
  String get theme_useThemeBackdrop => 'Fond du thème';

  @override
  String get seasonal_season => 'Saison';

  @override
  String seasonal_auto(String season) {
    return 'Automatique ($season en ce moment)';
  }

  @override
  String get seasonal_autoHint =>
      'Suit la date de l\'appareil, avec les saisons de l\'hémisphère nord';

  @override
  String get season_spring => 'Printemps';

  @override
  String get season_summer => 'Été';

  @override
  String get season_autumn => 'Automne';

  @override
  String get season_winter => 'Hiver';

  @override
  String get season_halloween => 'Halloween';

  @override
  String get season_christmas => 'Noël';

  @override
  String get season_valentine => 'Saint-Valentin';

  @override
  String get seasonal_holidays => 'Couleurs des fêtes';

  @override
  String get seasonal_holidaysHint =>
      'Halloween, Noël et la Saint-Valentin à leurs dates';

  @override
  String get coords_setting => 'Format des coordonnées';

  @override
  String get coords_decimal => 'Degrés décimaux';

  @override
  String get coords_dms => 'Degrés, minutes, secondes';

  @override
  String get coords_utm => 'UTM';

  @override
  String get coords_mgrs => 'MGRS';

  @override
  String get coords_copyTitle => 'Copier la position';

  @override
  String coords_copied(String format) {
    return 'Copié en $format';
  }

  @override
  String pathHash_badge(int width) {
    return 'La route utilise des hachages de chemin de $width octets';
  }

  @override
  String pathHash_mismatch(int width) {
    return 'Votre radio utilise $width octets';
  }

  @override
  String get lite_qrPasteHint =>
      'Cette version n\'a pas de scanner photo. Collez plutôt le texte du code QR.';

  @override
  String get lite_qrPasteLabel => 'Texte du code QR';

  @override
  String get theme_darkMode => 'Autre thème en mode sombre';

  @override
  String get theme_darkModeHint =>
      'Utiliser un autre thème lorsque l\'appareil est en mode sombre';

  @override
  String get theme_darkModeTheme => 'Thème du mode sombre';

  @override
  String get batteryWatch_title => 'Surveillance des batteries';

  @override
  String get batteryWatch_toolSubtitle =>
      'Batteries des répéteurs sur les 30 derniers jours';

  @override
  String get batteryWatch_empty =>
      'Aucune mesure de batterie de répéteur pour l\'instant. Ouvrez l\'État ou la Télémétrie d\'un répéteur, et ses mesures sont gardées ici 30 jours.';

  @override
  String get batteryWatch_note =>
      'Les mesures viennent des réponses État et Télémétrie que vous demandez. Rien de plus n\'est émis.';

  @override
  String get batteryWatch_statusLow => 'Batterie faible';

  @override
  String get batteryWatch_statusFalling => 'Baisse rapide';

  @override
  String get batteryWatch_statusQuiet => 'Pas de mesure récente';

  @override
  String get batteryWatch_statusOk => 'Tout va bien';

  @override
  String get batteryWatch_statusUnknown => 'Pas encore assez de mesures';

  @override
  String batteryWatch_emptyIn(String days) {
    return 'Vide dans environ $days jours à ce rythme';
  }

  @override
  String batteryWatch_trend(String volts) {
    return '$volts V par jour sur la dernière semaine';
  }

  @override
  String batteryWatch_lastReading(String age) {
    return 'Dernière mesure : $age';
  }

  @override
  String batteryWatch_readings(int count) {
    return 'Mesures sur 30 jours : $count';
  }

  @override
  String get batteryWatch_history => 'Historique de la batterie';

  @override
  String batteryWatch_chartLabel(int count, String low, String high) {
    return 'Graphique de batterie : $count mesures, entre $low V et $high V';
  }

  @override
  String get batteryWatch_clear => 'Effacer l\'historique';

  @override
  String get batteryWatch_unknownRepeater => 'Répéteur inconnu';

  @override
  String get batteryWatch_cleared => 'Historique effacé';

  @override
  String get a11y_clear => 'Effacer';

  @override
  String get a11y_showOnMap => 'Afficher sur la carte';

  @override
  String get a11y_showHide => 'Afficher ou masquer';

  @override
  String get a11y_flash => 'Flash';

  @override
  String get a11y_switchCamera => 'Changer de caméra';

  @override
  String get a11y_photoLibrary => 'Médiathèque';

  @override
  String get a11y_pauseGif => 'Lire ou mettre en pause le GIF';

  @override
  String get a11y_chooseGif => 'Choisir ce GIF';

  @override
  String get privacy_title => 'Confidentialité';

  @override
  String get privacy_toolSubtitle =>
      'Ce que voient le maillage, ce téléphone et internet';

  @override
  String get privacy_meshHeading => 'Sur le maillage';

  @override
  String get privacy_dmTitle => 'Messages directs';

  @override
  String get privacy_dmBody =>
      'Chiffrés entre votre radio et la sienne. Les répéteurs les transmettent sans pouvoir les lire. Les identifiants courts de l\'expéditeur et du destinataire et la route circulent en clair.';

  @override
  String get privacy_channelTitle => 'Canaux';

  @override
  String get privacy_channelBody =>
      'Chiffrés avec la clé du canal : qui a la clé lit tous les messages. Les clés des canaux publics et hashtag sont connues de tous ; considérez ces canaux comme publics.';

  @override
  String get privacy_advertTitle => 'Annonces et positions';

  @override
  String get privacy_advertBody =>
      'Le nom et la clé publique de votre radio, et sa position si vous la partagez, sont diffusés en clair à tous ceux à portée.';

  @override
  String get privacy_phoneHeading => 'Sur ce téléphone';

  @override
  String get privacy_phoneBody =>
      'Messages, contacts, routes, traces, points de passage, historique des batteries et réglages restent dans le stockage privé de l\'app, protégés seulement par la sécurité du téléphone. Tout ce que vous exportez est lisible par qui détient le fichier.';

  @override
  String get privacy_netHeading => 'Par internet';

  @override
  String get privacy_netIntro =>
      'Seulement quand vous utilisez la fonction qui en a besoin. Chaque requête montre au service votre adresse IP et ce qui a été demandé.';

  @override
  String get privacy_netMaps =>
      'Cartes : tuiles d\'OpenStreetMap, ou de Stadia Maps si vous le choisissez, pour la zone affichée.';

  @override
  String get privacy_netTerrain =>
      'Relief : altitudes d\'Open-Meteo pour la couverture et la ligne de vue.';

  @override
  String get privacy_netModels =>
      'Téléchargements : modèles de traduction et d\'images depuis Hugging Face.';

  @override
  String get privacy_netImages =>
      'Images : recherche de GIF sur Giphy et images des liens pyx.li dans les messages.';

  @override
  String get privacy_netLists =>
      'Listes : préréglages régionaux et annuaire des canaux depuis le dépôt GitLab des versions de l\'app.';

  @override
  String get privacy_netMqtt =>
      'MQTT : uniquement les brokers que vous ajoutez. Si vous activez l\'envoi, les paquets entendus par votre radio y sont publiés. Les mots de passe sont gardés dans le stockage sécurisé du téléphone.';

  @override
  String get privacy_netAnalyzer =>
      'Analyseur : requêtes CoreScope (qui a entendu un paquet, noms des répéteurs) quand vous les utilisez.';

  @override
  String get privacy_notHeading => 'Ce que NOTORYX ne fait pas';

  @override
  String get privacy_notBody =>
      'Pas de compte, pas d\'analytique, pas de publicité, pas de rapports de plantage. Les développeurs ne reçoivent rien, sauf si vous l\'envoyez vous-même.';

  @override
  String get team_title => 'Suivi d\'équipe';

  @override
  String get team_hint =>
      'Partage votre position sur un canal privé pendant la sortie, pour que l\'équipe vous voie sur sa carte. S\'arrête à la fin de la sortie ou après 12 heures.';

  @override
  String get team_channel => 'Canal';

  @override
  String get team_noChannel =>
      'Ajoutez d\'abord un canal privé. Le suivi ne publie jamais sur un canal public ou hashtag.';

  @override
  String get team_every => 'Toutes les';

  @override
  String team_minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get team_needTrip =>
      'Démarrez la sortie pour partager votre position.';

  @override
  String team_lastShared(String age) {
    return 'Dernier partage $age';
  }

  @override
  String get team_waitingGps => 'En attente d\'une position de la radio';

  @override
  String get checklist_title => 'Listes de contrôle';

  @override
  String get checklist_toolSubtitle =>
      'Listes réutilisables avant sortie et pour l\'installation, hors ligne';

  @override
  String get checklist_empty =>
      'Aucune liste. Ajoutez-en une avec le bouton ci-dessous.';

  @override
  String get checklist_add => 'Nouvelle liste';

  @override
  String get checklist_edit => 'Modifier la liste';

  @override
  String get checklist_name => 'Nom';

  @override
  String get checklist_items => 'Éléments, un par ligne';

  @override
  String checklist_itemCount(int count) {
    return 'Éléments : $count';
  }

  @override
  String get checklist_history => 'Passages terminés';

  @override
  String get checklist_noRuns => 'Aucun passage terminé pour l\'instant.';

  @override
  String get checklist_inProgress => 'En cours';

  @override
  String checklist_progress(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String checklist_startedAt(String time) {
    return 'Commencée $time';
  }

  @override
  String checklist_finishedAt(String time) {
    return 'Terminée $time';
  }

  @override
  String get checklist_note => 'Note';

  @override
  String get checklist_finish => 'Terminer et enregistrer';

  @override
  String get checklist_unfinished =>
      'Certains éléments ne sont pas cochés. Enregistrer quand même ?';

  @override
  String get checklist_saveAnyway => 'Enregistrer quand même';

  @override
  String get checklist_export => 'Exporter ou supprimer';

  @override
  String get checklist_exportText => 'Partager en texte';

  @override
  String get checklist_exportJson => 'Partager en JSON';

  @override
  String get checklist_exportFailed =>
      'Impossible de partager l\'enregistrement.';

  @override
  String get checklist_deleteRun => 'Supprimer l\'enregistrement';

  @override
  String get checklist_deleteRunConfirm =>
      'Supprimer cet enregistrement ? C\'est irréversible.';

  @override
  String checklist_deleteConfirm(String name) {
    return 'Supprimer $name ? Ses enregistrements terminés sont conservés.';
  }

  @override
  String get checklist_preTrip => 'Avant une sortie';

  @override
  String get checklist_preTrip1 =>
      'Radio chargée et batterie de rechange emportée';

  @override
  String get checklist_preTrip2 =>
      'Radio appairée au téléphone et message de test envoyé';

  @override
  String get checklist_preTrip3 => 'Cartes hors ligne de la zone enregistrées';

  @override
  String get checklist_preTrip4 =>
      'Itinéraire et heure de retour laissés à un proche';

  @override
  String get checklist_preTrip5 =>
      'Canal de groupe et contacts de l\'équipe vérifiés';

  @override
  String get checklist_preTrip6 => 'SOS et pointage essayés une fois';

  @override
  String get checklist_deploy => 'Installer un nœud';

  @override
  String get checklist_deploy1 => 'Site et autorisation confirmés';

  @override
  String get checklist_deploy2 => 'Antenne fixée et connecteurs étanches';

  @override
  String get checklist_deploy3 => 'Alimentation et solaire vérifiés';

  @override
  String get checklist_deploy4 => 'Réglages radio et région confirmés';

  @override
  String get checklist_deploy5 => 'Message de test entendu via le nœud';

  @override
  String get checklist_deploy6 => 'Position, photos et notes consignées';

  @override
  String get waypoints_title => 'Points de passage';

  @override
  String get waypoints_toolSubtitle =>
      'Lieux et itinéraires enregistrés ; importer ou exporter du GPX';

  @override
  String get waypoints_importFile =>
      'Importer un fichier carte (GPX, KML, GeoJSON)';

  @override
  String get waypoints_importPaste => 'Coller du GPX, KML ou GeoJSON';

  @override
  String get waypoints_export => 'Exporter en GPX';

  @override
  String get waypoints_empty =>
      'Aucun point pour l\'instant. Importez un fichier GPX ou enregistrez un lieu partagé dans une discussion.';

  @override
  String waypoints_waypoints(int count) {
    return 'Points ($count)';
  }

  @override
  String waypoints_routes(int count) {
    return 'Itinéraires ($count)';
  }

  @override
  String waypoints_routeSummary(int points, String km) {
    return '$points points · $km km';
  }

  @override
  String get waypoints_delete => 'Supprimer';

  @override
  String get waypoints_copy => 'Copier les coordonnées';

  @override
  String get waypoints_sendToChannel => 'Envoyer à un canal';

  @override
  String get waypoints_pickChannel => 'Envoyer à quel canal ?';

  @override
  String waypoints_sent(String channel) {
    return 'Envoyé à $channel';
  }

  @override
  String get waypoints_importFailed =>
      'Ce n\'est pas un fichier GPX, KML ou GeoJSON lisible par l\'app.';

  @override
  String get waypoints_pasteHint => 'Collez le texte GPX ici';

  @override
  String get waypoints_import => 'Importer';

  @override
  String waypoints_imported(int waypoints, int routes) {
    return '$waypoints points et $routes itinéraires ajoutés';
  }

  @override
  String get waypoints_save => 'Enregistrer comme point';

  @override
  String get waypoints_unnamed => 'Lieu partagé';

  @override
  String get waypoints_saved => 'Enregistré dans Points de passage';

  @override
  String get waypoints_alreadySaved => 'Déjà dans Points de passage';

  @override
  String get netChange_title => 'Changements du réseau';

  @override
  String get netChange_toolSubtitle =>
      'Répéteurs apparus à proximité ou devenus silencieux';

  @override
  String netChange_newDirect(String name) {
    return 'Nouveau répéteur entendu directement : $name';
  }

  @override
  String netChange_newHops(String name, int hops) {
    return 'Nouveau répéteur à $hops saut : $name';
  }

  @override
  String netChange_wentQuiet(String name, int hours) {
    return '$name est silencieux : pas entendu depuis $hours h';
  }

  @override
  String get netChange_empty =>
      'Aucun changement pour l\'instant. Les répéteurs favoris devenus silencieux et les nouveaux répéteurs proches apparaissent ici.';

  @override
  String get netChange_quietSetting => 'Un répéteur favori devient silencieux';

  @override
  String get netChange_quietHint =>
      'Prévenir quand un répéteur favori n\'a pas été entendu depuis ce délai';

  @override
  String get netChange_newSetting => 'Nouveau répéteur à proximité';

  @override
  String get netChange_newHint =>
      'Prévenir quand un répéteur jamais vu est entendu à un saut au plus';

  @override
  String get netChange_clear => 'Effacer';

  @override
  String get netChange_notifTitle => 'Changement du réseau';

  @override
  String get journal_title => 'Journal des nœuds';

  @override
  String get journal_toolSubtitle =>
      'Chaque nœud déjà entendu, avec comportement, étiquettes et notes';

  @override
  String get journal_empty =>
      'Aucun nœud pour l\'instant. Chaque nœud entendu par votre radio est ajouté ici automatiquement.';

  @override
  String get journal_search => 'Rechercher noms, ID, étiquettes et notes';

  @override
  String get journal_filterAll => 'Tous';

  @override
  String get journal_bSteadyRelay => 'Relais toujours actif';

  @override
  String get journal_bRegular => 'Habitué';

  @override
  String get journal_bRoamer => 'Itinérant';

  @override
  String get journal_bRarelyHeard => 'Rarement entendu';

  @override
  String get journal_bNewcomer => 'Nouveau venu';

  @override
  String get journal_bGoneQuiet => 'Devenu silencieux';

  @override
  String journal_confidence(int percent) {
    return '$percent % de certitude';
  }

  @override
  String journal_eDaysHeard(int heard, int days) {
    return 'Entendu $heard jours sur $days';
  }

  @override
  String journal_eFirstHeard(int hours) {
    return 'Entendu pour la première fois il y a $hours h';
  }

  @override
  String journal_eSilent(int days) {
    return 'Pas entendu depuis $days jours';
  }

  @override
  String journal_ePlaces(int places, int km) {
    return 'Vu à $places endroits distants jusqu\'à $km km';
  }

  @override
  String journal_eSightings(int count) {
    return '$count nouvelles annonces au total';
  }

  @override
  String get journal_noLabel =>
      'Pas encore assez d\'observations pour un libellé.';

  @override
  String journal_firstSeen(String time) {
    return 'Première écoute : $time';
  }

  @override
  String journal_lastSeen(String time) {
    return 'Dernière écoute : $time';
  }

  @override
  String journal_hops(int min, int max) {
    return 'Sauts observés : $min à $max';
  }

  @override
  String get journal_tags => 'Étiquettes';

  @override
  String get journal_addTag => 'Ajouter une étiquette';

  @override
  String get journal_tagHint => 'p. ex. départ de sentier, club, le mien';

  @override
  String journal_removeTag(String tag) {
    return 'Retirer l\'étiquette $tag';
  }

  @override
  String get journal_note => 'Note';

  @override
  String get journal_saveNote => 'Enregistrer la note';

  @override
  String get journal_forget => 'Oublier ce nœud';

  @override
  String journal_forgetConfirm(String name) {
    return 'Retirer $name du journal, avec ses étiquettes et sa note ? S\'il est réentendu, il repart de zéro.';
  }

  @override
  String get journal_forgotten => 'Nœud retiré du journal.';

  @override
  String journal_markLabel(String name) {
    return 'Marque générée pour $name';
  }

  @override
  String get trouble_title => 'Dépannage';

  @override
  String get trouble_toolSubtitle =>
      'Aide pas à pas quand quelque chose ne marche pas';

  @override
  String get trouble_pick => 'Quel est le problème ?';

  @override
  String get trouble_noDelivery => 'Les messages ne sont pas remis';

  @override
  String get trouble_noConnect => 'Impossible de me connecter à ma radio';

  @override
  String get trouble_hearNobody => 'Je n\'entends personne';

  @override
  String get trouble_startHere => 'Commencez ici';

  @override
  String get trouble_resultOk => 'OK';

  @override
  String get trouble_resultProblem => 'Problème';

  @override
  String get trouble_resultUnchecked => 'Vérification impossible';

  @override
  String get trouble_connectedNow =>
      'Vous êtes connecté. Si la connexion tombe souvent, les étapes ci-dessous restent utiles.';

  @override
  String get trouble_allOk =>
      'Toutes les vérifications sont bonnes. Si ça ne marche toujours pas, voyez les étapes ci-dessous.';

  @override
  String get trouble_connected => 'Votre radio est connectée';

  @override
  String get trouble_connectedAdvice =>
      'Connectez d\'abord votre radio : Réglages → Connecter une radio.';

  @override
  String get trouble_routes =>
      'Des routes sont connues vers vos correspondants';

  @override
  String get trouble_routesAdvice =>
      'Les messages vers quelqu\'un sans route connue inondent tout le maillage et arrivent souvent mal. Attendez qu\'il s\'annonce, ou demandez-le-lui, puis réécrivez.';

  @override
  String get trouble_heardRecently =>
      'Vos correspondants ont été entendus dans la dernière journée';

  @override
  String get trouble_heardRecentlyAdvice =>
      'Quelqu\'un qu\'on n\'a pas entendu depuis longtemps est peut-être hors de portée ou éteint. Ses messages ne peuvent pas être confirmés avant son retour.';

  @override
  String get trouble_neighbours => 'Votre radio entend d\'autres nœuds';

  @override
  String get trouble_neighboursAdvice =>
      'Si rien n\'est entendu directement, votre radio n\'atteint pas le maillage d\'ici. Montez l\'antenne, allez plus haut ou rapprochez-vous d\'un répéteur.';

  @override
  String get trouble_bluetooth =>
      'Le Bluetooth est activé et l\'app peut l\'utiliser';

  @override
  String get trouble_bluetoothAdvice =>
      'Vérifiez que le Bluetooth est activé et que NOTORYX Core a l\'autorisation Bluetooth (et sur Android, Appareils à proximité) dans les réglages du téléphone.';

  @override
  String get trouble_otherApp =>
      'Aucun autre téléphone ni app n\'est connecté à la radio';

  @override
  String get trouble_otherAppAdvice =>
      'Une radio ne parle qu\'à une app à la fois. Fermez les autres apps MeshCore ou coupez le Bluetooth des autres téléphones appairés.';

  @override
  String get trouble_inRange => 'La radio est allumée et à proximité';

  @override
  String get trouble_inRangeAdvice =>
      'Vérifiez que la radio est chargée, allumée et à quelques mètres. Redémarrer la radio débloque souvent une connexion figée.';

  @override
  String get trouble_otherTransport => 'Essayer un autre mode de connexion';

  @override
  String get trouble_otherTransportAdvice =>
      'Si le Bluetooth échoue sans cesse, connectez-vous par câble USB, ou en Wi-Fi (TCP) si votre radio le permet.';

  @override
  String get trouble_noise => 'La radio n\'est pas noyée dans le bruit';

  @override
  String get trouble_noiseAdvice =>
      'Un plancher de bruit élevé masque les signaux faibles. Éloignez l\'antenne de l\'électronique, des chargeurs et des régulateurs solaires.';

  @override
  String get trouble_region =>
      'Votre radio utilise les réglages de votre région';

  @override
  String get trouble_regionAdvice =>
      'Avec une fréquence, une largeur de bande ou un facteur d\'étalement différents du maillage local, on n\'entend personne. Comparez Réglages → Radio avec ce qu\'utilise votre région.';

  @override
  String get trouble_antenna => 'L\'antenne est montée';

  @override
  String get trouble_antennaAdvice =>
      'Vérifiez que l\'antenne est bien vissée. N\'émettez jamais sans antenne ; cela peut endommager la radio.';

  @override
  String get mesh_title => 'Santé du maillage';

  @override
  String get mesh_overallGood => 'Le maillage semble en bonne santé';

  @override
  String get mesh_overallFair => 'Le maillage fonctionne, avec des soucis';

  @override
  String get mesh_overallPoor => 'Le maillage a du mal';

  @override
  String get mesh_overallUnknown => 'Pas encore assez de données';

  @override
  String get mesh_gradeGood => 'Bon';

  @override
  String get mesh_gradeFair => 'Moyen';

  @override
  String get mesh_gradePoor => 'Faible';

  @override
  String get mesh_gradeUnknown => 'Pas de données';

  @override
  String get mesh_noise => 'Bruit';

  @override
  String mesh_noiseValue(String dbm) {
    return 'Plancher de bruit $dbm dBm';
  }

  @override
  String get mesh_signal => 'Dernier signal';

  @override
  String mesh_signalValue(String db) {
    return 'SNR $db dB';
  }

  @override
  String get mesh_busy => 'Occupation du canal';

  @override
  String mesh_busyValue(int percent) {
    return 'en émission $percent % des 15 dernières minutes';
  }

  @override
  String get mesh_neighbours => 'Entendus directement';

  @override
  String mesh_neighboursValue(int count) {
    return '$count nœuds dans la dernière heure';
  }

  @override
  String get mesh_delivery => 'Messages directs';

  @override
  String mesh_deliveryValue(int delivered, int total) {
    return '$delivered sur $total remis dans la dernière journée';
  }

  @override
  String get mesh_tipNoise =>
      'Quelque chose à proximité fait du bruit sur cette fréquence. Éloignez l\'antenne de l\'électronique et des chargeurs.';

  @override
  String get mesh_tipSignal =>
      'Le dernier paquet était faible. Montez l\'antenne ou allez plus haut.';

  @override
  String get mesh_tipBusy =>
      'Le canal est chargé. Gardez les messages courts et évitez les inondations.';

  @override
  String get mesh_tipNeighbours =>
      'Peu de nœuds sont entendus directement. Montez l\'antenne ou rapprochez-vous d\'un répéteur.';

  @override
  String get mesh_tipDelivery =>
      'Beaucoup de messages ne sont pas confirmés. Ouvrez un message en échec pour voir où il s\'est arrêté.';

  @override
  String routeHealth_staleTitle(String name) {
    return 'La route vers $name est peut-être périmée';
  }

  @override
  String routeHealth_weakTitle(String name) {
    return 'La route vers $name n\'est pas fiable';
  }

  @override
  String routeHealth_lastWorkedHours(int hours) {
    return 'a fonctionné il y a $hours h';
  }

  @override
  String routeHealth_lastWorkedDays(int days) {
    return 'a fonctionné il y a $days jours';
  }

  @override
  String routeHealth_notHeard(int days) {
    return 'pas entendu depuis $days jours';
  }

  @override
  String routeHealth_failures(int failures, int attempts) {
    return '$failures essais sur $attempts ont échoué';
  }

  @override
  String routeHealth_longPath(int hops) {
    return '$hops sauts';
  }

  @override
  String get routeHealth_useFlood => 'Chercher une nouvelle route';

  @override
  String get routeHealth_keep => 'Garder cette route';

  @override
  String get readiness_sos => 'Destinataires du SOS';

  @override
  String get readiness_sosOk => 'Le SOS a des destinataires.';

  @override
  String get readiness_sosBlocked =>
      'Le SOS n\'a personne à joindre. Ajoutez des contacts de sortie présents dans vos contacts, ou définissez un canal SOS.';

  @override
  String get readiness_routes => 'Routes vers les contacts de sortie';

  @override
  String get readiness_routesOk =>
      'Une route est connue vers chaque contact de sortie.';

  @override
  String readiness_routesMissing(String names) {
    return 'Aucune route connue vers $names. Les messages seront diffusés en inondation jusqu\'à ce qu\'une route soit apprise. Envoyez-leur un message avant de partir.';
  }

  @override
  String get readiness_notifications => 'Notifications';

  @override
  String get readiness_notificationsOk => 'Autorisées.';

  @override
  String get readiness_notificationsOff =>
      'Les notifications sont désactivées : vous n\'entendrez ni réponses, ni pointages, ni alertes.';

  @override
  String get readiness_batteryOpt => 'Optimisation de la batterie';

  @override
  String get readiness_batteryOptOk => 'NOTORYX Core est exempté.';

  @override
  String get readiness_batteryOptOn =>
      'Android peut arrêter l\'app en arrière-plan. Désactivez-la dans Réglages → Réglages de l\'app → Notifications.';

  @override
  String get readiness_blockedTitle => 'Impossible de démarrer la sortie';

  @override
  String readiness_warnTitle(int count) {
    return '$count points à vérifier';
  }

  @override
  String get readiness_startAnyway => 'Démarrer quand même';

  @override
  String get readiness_review => 'Vérifier';

  @override
  String get readiness_summaryReady => 'Prêt à partir';

  @override
  String readiness_summaryWarn(int count) {
    return '$count à vérifier';
  }

  @override
  String get readiness_summaryBlocked => 'Le SOS ne joint personne';

  @override
  String get coords_maidenhead => 'Locator Maidenhead';

  @override
  String get reactions_radioTitle => 'Envoyer les réactions par radio';

  @override
  String get reactions_radioHint =>
      'Chaque réaction est un paquet émis. Automatique les garde sur cet appareil sur la bande européenne 868 MHz, où le temps d\'émission est limité.';

  @override
  String get reactions_radioAuto => 'Automatique';

  @override
  String get reactions_radioOn => 'Oui';

  @override
  String get reactions_radioOff => 'Non (cet appareil)';

  @override
  String get batteryWatch_auto => 'Vérifier automatiquement';

  @override
  String get batteryWatch_autoHint =>
      'Tant qu\'une radio est connectée, l\'app demande régulièrement sa batterie à ce répéteur. Il ne répond que si vous y êtes connecté.';

  @override
  String get batteryWatch_interval => 'Vérifier toutes les';

  @override
  String batteryWatch_hours(int hours) {
    return '$hours h';
  }

  @override
  String get batteryWatch_budget =>
      'Au plus 6 vérifications par heure pour tous les répéteurs, espacées d\'au moins 2 minutes.';

  @override
  String get batteryWatch_add => 'Ajouter un répéteur';

  @override
  String get batteryWatch_pick => 'Choisissez un répéteur à surveiller';

  @override
  String get batteryWatch_noRepeaters =>
      'Aucun répéteur dans vos contacts pour l\'instant.';

  @override
  String batteryWatch_noReply(int count) {
    return 'Pas de réponse aux $count dernières vérifications. Ouvrez le répéteur et reconnectez-vous.';
  }

  @override
  String get batteryWatch_checking => 'Vérification…';

  @override
  String get batteryWatch_alertTitle => 'Batterie du répéteur';

  @override
  String batteryWatch_alertLow(String name, int percent, String volts) {
    return '$name est à $percent % ($volts V).';
  }

  @override
  String batteryWatch_alertFalling(String name, String days) {
    return 'La batterie de $name baisse vite : vide dans environ $days jours à ce rythme.';
  }

  @override
  String batteryWatch_alertSilent(String name, int count) {
    return '$name n\'a pas répondu à $count vérifications de batterie.';
  }

  @override
  String get security_title => 'Sécurité';

  @override
  String get security_toolSubtitle =>
      'Verrouillage de l\'app et historique chiffré';

  @override
  String get appLock_title => 'Verrouillage de l\'app';

  @override
  String get appLock_subtitle =>
      'Demande l\'empreinte, le visage ou le verrouillage de l\'écran à l\'ouverture. Les alertes continuent et le SOS reste sur l\'écran verrouillé.';

  @override
  String get appLock_reason => 'Déverrouiller NOTORYX Core';

  @override
  String get appLock_unlock => 'Déverrouiller';

  @override
  String get appLock_locked => 'NOTORYX Core est verrouillé';

  @override
  String get appLock_unavailable =>
      'Cet appareil n\'a pas de verrouillage d\'écran, ou il n\'a pas pu être confirmé.';

  @override
  String get dbEncrypt_title => 'Chiffrer l\'historique des messages';

  @override
  String get dbEncrypt_subtitle =>
      'Chiffre la base de messages sur cet appareil avec une clé conservée dans le stockage sécurisé du téléphone. Si la clé est perdue, l\'historique est irrécupérable : gardez une sauvegarde.';

  @override
  String get dbEncrypt_on => 'État : chiffré';

  @override
  String get dbEncrypt_off => 'État : non chiffré';

  @override
  String get dbEncrypt_failed =>
      'État : échec. Votre historique n\'a pas changé.';

  @override
  String get dbEncrypt_restart =>
      'Prend effet au prochain démarrage de l\'app.';

  @override
  String get map_showWaypoints =>
      'Afficher les points et itinéraires enregistrés';

  @override
  String get appLock_sosNoTarget =>
      'Déverrouillez d\'abord et choisissez qui reçoit votre SOS.';

  @override
  String get notification_replyAction => 'Répondre';

  @override
  String get notification_replyHint => 'Écrire une réponse';

  @override
  String get notification_markRead => 'Marquer comme lu';

  @override
  String get notification_you => 'Vous';

  @override
  String outbox_waiting(int count) {
    return 'En attente de la radio : $count';
  }

  @override
  String get outbox_cantQueue =>
      'Aucune radio n\'a encore été connectée, ce message ne peut donc pas être gardé pour plus tard.';

  @override
  String get chat_forward => 'Transférer';

  @override
  String get forward_title => 'Transférer à';

  @override
  String get schedule_tooltip => 'Maintenir pour envoyer plus tard';

  @override
  String schedule_for(String time) {
    return 'Envoi : $time';
  }

  @override
  String get schedule_pastTime => 'Choisissez une heure à venir.';

  @override
  String get report_open => 'Envoyer un rapport';

  @override
  String get report_title => 'Rapport de terrain';

  @override
  String get report_salute => 'SALUTE (ce que vous avez vu)';

  @override
  String get report_nineLine => '9-Line (évacuation médicale)';

  @override
  String get report_send => 'Envoyer le rapport';

  @override
  String report_parts(int count) {
    return 'Nombre de messages : $count';
  }

  @override
  String get report_sent => 'Rapport envoyé';

  @override
  String get contacts_addTooltip => 'Ajouter un contact';

  @override
  String get dbEncrypt_covers =>
      'Couvre aussi les contacts, les clés de canal, les points de repère, les itinéraires enregistrés, les brouillons et les messages en attente.';

  @override
  String get auto_title => 'Automatisation';

  @override
  String get auto_add => 'Ajouter une règle';

  @override
  String get auto_intro =>
      'Les règles ne fonctionnent que lorsque l\'application est ouverte. Chacune se déclenche quand sa condition devient vraie, au plus une fois toutes les 15 minutes. Les règles qui envoient des messages sont limitées à 3 envois toutes les 10 minutes au total et sont signalées comme automatisées.';

  @override
  String get auto_trigBattery => 'La batterie de la radio passe sous';

  @override
  String get auto_trigTime => 'Tous les jours à';

  @override
  String get auto_trigEnter => 'J\'entre dans une zone';

  @override
  String get auto_trigLeave => 'Je quitte une zone';

  @override
  String get auto_trigHeard => 'Un nœud est de nouveau entendu';

  @override
  String get auto_trigQuiet => 'Un nœud devient silencieux';

  @override
  String auto_edit(String name) {
    return 'Modifier $name';
  }

  @override
  String get auto_new => 'Nouvelle règle';

  @override
  String get auto_editTitle => 'Modifier la règle';

  @override
  String get auto_delete => 'Supprimer la règle';

  @override
  String get auto_needName => 'Donnez un nom à la règle.';

  @override
  String get auto_needArea =>
      'Saisissez la latitude et la longitude de la zone.';

  @override
  String get auto_needNode => 'Choisissez un nœud.';

  @override
  String get auto_needMessage => 'Écrivez le message.';

  @override
  String get auto_needTarget => 'Choisissez le destinataire.';

  @override
  String get auto_name => 'Nom de la règle';

  @override
  String get auto_when => 'Quand';

  @override
  String auto_below(int percent) {
    return 'Sous $percent %';
  }

  @override
  String get auto_time => 'Heure';

  @override
  String get auto_latitude => 'Latitude';

  @override
  String get auto_longitude => 'Longitude';

  @override
  String get auto_usePosition => 'Utiliser la position de la radio';

  @override
  String auto_radius(int meters) {
    return 'Rayon : $meters m';
  }

  @override
  String get auto_node => 'Nœud';

  @override
  String auto_heardWithin(int minutes) {
    return 'Compte comme entendu dans les $minutes minutes';
  }

  @override
  String get auto_notify => 'M\'avertir';

  @override
  String get auto_send => 'Envoyer un message';

  @override
  String get auto_sendTo => 'Envoyer à';

  @override
  String get auto_message => 'Message';

  @override
  String get auto_save => 'Enregistrer';

  @override
  String get auto_entry => 'Règles d\'automatisation';

  @override
  String get auto_entrySub =>
      'Déclencheurs batterie, heure, zone, nœud et message ; ET/OU';

  @override
  String get auto_trigMessage => 'Un message arrive';

  @override
  String get auto_actJoin => 'Rejoindre un canal hashtag';

  @override
  String get auto_actSound => 'Jouer un son';

  @override
  String get auto_actWebhook => 'Appeler un webhook';

  @override
  String get auto_outDone => 'Fait';

  @override
  String get auto_outNotConnected => 'Radio non connectée';

  @override
  String get auto_outNoTarget => 'Destinataire ou adresse manquant';

  @override
  String get auto_outWebOff => 'Requêtes web désactivées';

  @override
  String get auto_outWebFailed => 'Échec de la requête web';

  @override
  String get auto_outNoSlot => 'Aucun emplacement de canal libre';

  @override
  String get auto_outFailed => 'Échec';

  @override
  String get auto_anyone => 'N’importe qui';

  @override
  String get auto_webSwitch => 'Autoriser les requêtes web (webhooks)';

  @override
  String get auto_webSwitchSub =>
      'Désactivé par défaut. Les actions webhook ont besoin d’internet et sont ignorées tant que ceci est désactivé. Tout le reste fonctionne uniquement par radio.';

  @override
  String get auto_andJoin => ' et ';

  @override
  String get auto_orJoin => ' ou ';

  @override
  String get auto_needsInternet => 'Nécessite internet';

  @override
  String get auto_recent => 'Exécutions récentes';

  @override
  String get auto_needCondition => 'Ajoutez au moins une condition.';

  @override
  String get auto_needAction => 'Ajoutez au moins une action.';

  @override
  String get auto_conditions => 'Conditions';

  @override
  String get auto_actions => 'Actions';

  @override
  String get auto_addCondition => 'Ajouter une condition';

  @override
  String get auto_addAction => 'Ajouter une action';

  @override
  String auto_remove(String item) {
    return 'Retirer $item';
  }

  @override
  String get auto_combine => 'Exécuter la règle quand';

  @override
  String get auto_combineAny => 'Une (OU)';

  @override
  String get auto_combineAll => 'Toutes (ET)';

  @override
  String get auto_combineAnyHint =>
      'S’exécute quand l’une des conditions se produit.';

  @override
  String get auto_combineAllHint =>
      'S’exécute quand une condition se produit et que toutes les autres sont vraies à ce moment, par ex. « à 18:00 ET batterie sous 30 % ».';

  @override
  String get auto_editCondition => 'Condition';

  @override
  String get auto_editAction => 'Action';

  @override
  String get auto_done => 'Terminé';

  @override
  String get auto_contains => 'Le message contient (facultatif)';

  @override
  String get auto_from => 'De';

  @override
  String get auto_do => 'Faire';

  @override
  String get auto_webhookHint =>
      'Nécessite internet. Envoie le nom de la règle, l’heure, la batterie, le nœud et le texte en JSON. Ne fonctionne que si les requêtes web sont autorisées.';

  @override
  String get auto_webhookUrl => 'Adresse du webhook (https://…)';

  @override
  String get auto_channelName => 'Canal hashtag, par ex. #rando';

  @override
  String get auto_needChannel => 'Saisissez le nom du canal.';

  @override
  String get auto_needUrl =>
      'Saisissez une adresse web commençant par https://';

  @override
  String auto_placeholders(String list) {
    return 'Vous pouvez utiliser $list';
  }

  @override
  String get teamSetup_title => 'Configuration d\'équipe';

  @override
  String get teamSetup_toolSub =>
      'Partager réglages radio, canaux et itinéraires';

  @override
  String get teamSetup_share => 'Partager';

  @override
  String get teamSetup_receive => 'Recevoir';

  @override
  String get teamSetup_warning =>
      'Ceci inclut des clés de canal. Toute personne ayant ce fichier ou ce QR code et la phrase secrète peut lire ces canaux. Communiquez la phrase secrète en personne ou autrement, jamais avec le fichier.';

  @override
  String get teamSetup_radio => 'Réglages radio';

  @override
  String get teamSetup_channels => 'Canaux et leurs clés';

  @override
  String get teamSetup_notPublic => 'Pas le canal public';

  @override
  String get teamSetup_places => 'Points de repère et itinéraires';

  @override
  String get teamSetup_passHint => 'Phrase secrète (au moins 12 caractères)';

  @override
  String get teamSetup_create => 'Créer';

  @override
  String get teamSetup_tooBig =>
      'Trop volumineux pour un QR code. Partagez plutôt un fichier.';

  @override
  String get teamSetup_shareFile => 'Partager en fichier';

  @override
  String get teamSetup_scanTitle => 'Scanner la configuration d\'équipe';

  @override
  String get teamSetup_wrongPass =>
      'Phrase secrète incorrecte ou fichier endommagé.';

  @override
  String get teamSetup_notFile => 'Ce n\'est pas un fichier d\'équipe valide.';

  @override
  String get teamSetup_openFile => 'Ouvrir un fichier';

  @override
  String get teamSetup_scanQr => 'Scanner un QR code';

  @override
  String get teamSetup_pass => 'Phrase secrète';

  @override
  String get teamSetup_open => 'Ouvrir';

  @override
  String teamSetup_channelsList(String names) {
    return 'Canaux : $names';
  }

  @override
  String teamSetup_placesCount(int waypoints, int routes) {
    return 'Points : $waypoints, itinéraires : $routes';
  }

  @override
  String teamSetup_radioDetail(String details) {
    return 'Réglages radio : $details';
  }

  @override
  String get teamSetup_radioWarn =>
      'Désactivé par défaut. Vérifiez qu\'ils sont légaux chez vous. Une autre fréquence vous fait quitter votre réseau actuel.';

  @override
  String get teamSetup_connectFirst =>
      'Connectez une radio pour ajouter des canaux ou changer les réglages.';

  @override
  String get teamSetup_apply => 'Appliquer';

  @override
  String teamSetup_done(String summary) {
    return 'Terminé : $summary.';
  }

  @override
  String teamSetup_stopped(String summary, String error) {
    return 'Arrêté en cours ($summary) : $error';
  }

  @override
  String teamSetup_added(int count) {
    return 'Canaux ajoutés : $count';
  }

  @override
  String teamSetup_addedSkipped(int count, int left) {
    return 'Canaux ajoutés : $count. Déjà présents ou sans place : $left';
  }

  @override
  String get teamSetup_radioChanged => 'réglages radio modifiés';

  @override
  String get botUi_replyHint =>
      'Les réponses courtes économisent le temps d\'antenne. 140 octets maximum, étiquette du bot comprise.';

  @override
  String get botUi_shorterReply =>
      'Saisissez une réponse plus courte et non vide.';

  @override
  String get botUi_addRule => 'Ajouter une règle de réponse';

  @override
  String get botUi_editRule => 'Modifier la règle de réponse';

  @override
  String get botUi_trigger => 'Commande ou mot-clé';

  @override
  String get botUi_reply => 'Réponse';

  @override
  String get botUi_matchAnywhere => 'Chercher le mot-clé partout';

  @override
  String get botUi_matchHint =>
      'Désactivé signifie une correspondance exacte, sans tenir compte de la casse.';

  @override
  String get botUi_from => 'De';

  @override
  String get botUi_anyContact => 'Tout contact autorisé';

  @override
  String get botUi_prevContact => 'Contact choisi auparavant';

  @override
  String get botUi_priority =>
      'Les commandes intégrées activées sont prioritaires. Les règles s\'appliquent dans l\'ordre de la liste.';

  @override
  String get botUi_needTrigger =>
      'Saisissez un déclencheur et une réponse courte non vide.';

  @override
  String get botUi_title => 'Mode bot NOTORYX';

  @override
  String get botUi_mode => 'Mode bot';

  @override
  String get botUi_loading => 'Chargement des réglages…';

  @override
  String get botUi_off => 'Désactivé';

  @override
  String get botUi_onDm => 'Activé — écoute des messages directs';

  @override
  String botUi_onDmChannels(int count) {
    return 'Activé — écoute des messages directs et canaux : $count';
  }

  @override
  String get botUi_onWaiting => 'Activé — en attente d\'une connexion radio';

  @override
  String get botUi_intro =>
      'Gratuit et local. Fonctionne tant que NOTORYX Core est ouvert et connecté à la radio. La veille du téléphone ou la fermeture de l\'application peut arrêter les réponses. Les messages en cache et l\'arriéré à la reconnexion sont ignorés. Les réponses passent par la file d\'envoi normale.';

  @override
  String get botUi_away => 'Répondeur d\'absence';

  @override
  String get botUi_awayReply => 'Réponse d\'absence';

  @override
  String get botUi_info => 'Informations nœud / groupe';

  @override
  String get botUi_infoReply => 'Réponse d\'information';

  @override
  String get botUi_checkIn => 'Réponse de pointage';

  @override
  String get botUi_commands => 'Commandes';

  @override
  String get botUi_allowWhere => 'Autoriser les réponses de position where';

  @override
  String get botUi_whereHint =>
      'Partage les coordonnées annoncées par la radio avec les contacts autorisés. Elles peuvent être périmées. Désactivé par défaut.';

  @override
  String get botUi_custom => 'Commandes personnalisées et règles de mots-clés';

  @override
  String get botUi_airtime => 'Contrôle du temps d\'antenne';

  @override
  String get botUi_cooldown => 'Délai par contact';

  @override
  String botUi_minutes(int count) {
    return '$count minutes';
  }

  @override
  String get botUi_maxReplies =>
      'Réponses maximum par minute (tous les contacts)';

  @override
  String get botUi_allowed => 'Contacts autorisés';

  @override
  String get botUi_allowedHint =>
      'Aucune sélection signifie tous les contacts connus.';

  @override
  String get botUi_recent => 'Activité récente (cette session)';

  @override
  String get botUi_noReplies => 'Aucune réponse du bot pour l\'instant.';

  @override
  String get a11y_jumpToBottom => 'Aller au dernier message';

  @override
  String a11y_cluster(int count) {
    return 'Nœuds ici : $count. Zoomer';
  }

  @override
  String get a11y_wardrivePing => 'Détails du ping';

  @override
  String get a11y_receivedImage => 'Image reçue';

  @override
  String get a11y_imagePreview => 'Aperçu de l\'image';

  @override
  String get rcli_title => 'Autoriser la ligne de commande à distance ?';

  @override
  String rcli_warning(String name) {
    return '$name pourra exécuter n\'importe quelle commande sur votre radio via le maillage : changer son nom, ses réglages radio et ses mots de passe, ou la redémarrer. N\'autorisez que des personnes de confiance.';
  }

  @override
  String get rcli_allow => 'Autoriser';

  @override
  String get rcli_toggle => 'Autoriser la ligne de commande à distance';

  @override
  String get rcli_toggleHint =>
      'Permet à ce contact d\'exécuter n\'importe quelle commande sur votre radio, y compris modifier ses réglages. MeshCore v1.18+.';

  @override
  String rcli_toggleBlocked(String command) {
    return 'Permet à ce contact d\'exécuter n\'importe quelle commande sur votre radio. Dernier blocage : « $command ».';
  }

  @override
  String get rcli_menu => 'Ligne de commande sur sa radio';

  @override
  String rcli_runsOn(String name) {
    return 'S\'exécute sur la radio de $name seulement si cette personne vous a autorisé la ligne de commande à distance (MeshCore v1.18+). Sans réponse, elle a été bloquée ou n\'est pas arrivée.';
  }

  @override
  String get bk_title => 'Sauvegarde chiffrée';

  @override
  String get bk_intro =>
      'Enregistre une copie chiffrée des réglages, contacts, clés de canal, points de repère et brouillons, et si vous le souhaitez de l\'historique des messages. Les cartes hors ligne, les photos et le firmware de la radio ne sont pas inclus.';

  @override
  String get bk_keep =>
      'Conservez la phrase secrète à part. Une phrase secrète perdue est irrécupérable.';

  @override
  String get bk_pass => 'Phrase secrète (12+ caractères)';

  @override
  String get bk_confirm => 'Confirmer la phrase secrète';

  @override
  String get bk_working => 'En cours…';

  @override
  String get bk_save => 'Enregistrer la sauvegarde chiffrée';

  @override
  String get bk_mismatch =>
      'Utilisez au moins 12 caractères et des phrases secrètes identiques.';

  @override
  String get bk_done =>
      'Sauvegarde prête. Gardez le fichier et la phrase secrète en lieu sûr.';

  @override
  String get bk_share => 'Partager la sauvegarde';

  @override
  String get bk_saved =>
      'Sauvegarde enregistrée. Conservez le fichier et la phrase secrète en lieu sûr.';

  @override
  String get bk_cancelled => 'La sauvegarde n\'a pas été enregistrée.';

  @override
  String get bk_failed =>
      'Impossible d\'exporter la sauvegarde. Vos données n\'ont pas été modifiées.';

  @override
  String get bk_restoreTitle => 'Restaurer une sauvegarde';

  @override
  String get bk_restorePass => 'Phrase secrète de la sauvegarde';

  @override
  String get bk_choose => 'Choisir le fichier de sauvegarde';

  @override
  String get bk_cantOpen => 'Impossible d\'ouvrir ce fichier.';

  @override
  String get bk_wrongPass =>
      'Phrase secrète incorrecte ou sauvegarde non valide. Rien n\'a été modifié.';

  @override
  String get bk_confirmTitle => 'Restaurer cette sauvegarde ?';

  @override
  String bk_confirmBody(int count) {
    return 'Cela remplace $count réglages enregistrés sur cet appareil, dont les contacts, les clés de canal et les points de repère, par ceux de la sauvegarde. Cette action est irréversible.';
  }

  @override
  String get bk_restore => 'Restaurer';

  @override
  String bk_restored(int count) {
    return '$count réglages restaurés. Fermez complètement l\'application et rouvrez-la pour les utiliser.';
  }

  @override
  String get bk_partial =>
      'Restauration interrompue ; certains réglages ont pu changer. Réessayez.';

  @override
  String get bk_history => 'Inclure l\'historique des messages';

  @override
  String get bk_historyHint =>
      'Messages directs et de canal de toutes les radios. Le fichier sera plus gros.';

  @override
  String get bk_tooLarge =>
      'La sauvegarde est trop volumineuse. Désactivez l\'historique des messages et réessayez.';

  @override
  String bk_confirmHistory(int count) {
    return 'Elle ajoute aussi jusqu\'à $count messages à votre historique. Les messages déjà présents sur cet appareil sont conservés.';
  }

  @override
  String bk_restoredHistory(int count) {
    return '$count messages ajoutés à votre historique.';
  }

  @override
  String get sosSetup_noPeople =>
      'Aucune personne dans vos contacts pour l\'instant. Elles apparaîtront quand quelqu\'un partagera son contact ou que vous entendrez son annonce.';

  @override
  String get sosSetup_channel => 'Le SOS va aussi au canal';

  @override
  String get sosSetup_channelHint =>
      'Tout le monde sur ce canal verra votre SOS.';

  @override
  String get sosSetup_none => 'Aucun';

  @override
  String get trail_safety =>
      'Données de sentiers © contributeurs OpenStreetMap. Elles peuvent être incomplètes ou obsolètes. Les itinéraires ne sont pas vérifiés pour la sécurité ni la praticabilité : ne vous en servez pas comme seule navigation.';

  @override
  String get ant_title => 'Couverture d\'antenne';

  @override
  String get ant_placeHint =>
      'Appuyez longuement sur la carte pour placer l\'antenne.';

  @override
  String get ant_fromRadio =>
      'Antenne à la position de votre radio. Appuyez longuement sur la carte pour la déplacer.';

  @override
  String get ant_placed =>
      'Antenne placée sur la carte. Appuyez longuement pour la déplacer.';

  @override
  String get ant_height => 'Hauteur d\'antenne';

  @override
  String get ant_radius => 'Rayon';

  @override
  String get ant_checking => 'Vérification du relief…';

  @override
  String get ant_estimate => 'Estimer la couverture';

  @override
  String get ant_noTerrain =>
      'Impossible de charger les altitudes du relief. Une connexion internet est nécessaire la première fois.';

  @override
  String get ant_legendSignal =>
      'Grands points verts : signal fort. Petits points orange : limite. Estimation grossière à partir du relief et des réglages de votre radio, avec des antennes de 2 dBi. Arbres et bâtiments non compris : la portée réelle est souvent plus courte.';

  @override
  String get ant_legendLos =>
      'Connectez une radio pour estimer le signal. Les points verts ont une vue directe vers une radio portative (1,5 m). Une estimation grossière, pas une garantie.';

  @override
  String ant_losSummary(int percent, String km) {
    return 'Vue directe vers $percent % des points • le plus loin à $km km';
  }

  @override
  String ant_signalSummary(int strong, int marginal, String km) {
    return 'Signal estimé : fort sur $strong % de la zone, limite sur $marginal %, utilisable jusqu\'à $km km.';
  }

  @override
  String rp_title(String name) {
    return 'Réglages du maillage $name';
  }

  @override
  String rp_mostNodes(String summary) {
    return 'La plupart des nœuds ici utilisent $summary. Votre radio est réglée autrement, vous pourriez ne pas les entendre.';
  }

  @override
  String rp_mostNodesCount(int count, String summary) {
    return 'La plupart des nœuds ici ($count sur la carte MeshCore) utilisent $summary. Votre radio est réglée autrement, vous pourriez ne pas les entendre.';
  }

  @override
  String rp_localMesh(String summary) {
    return 'Le maillage local utilise $summary. Votre radio est réglée autrement, vous pourriez ne pas l\'entendre.';
  }

  @override
  String get rp_notNow => 'Pas maintenant';

  @override
  String get rp_review => 'Vérifier';

  @override
  String rp_useTitle(String name) {
    return 'Utiliser les réglages $name ?';
  }

  @override
  String get rp_already => 'Votre radio utilise déjà ces réglages.';

  @override
  String get rp_fromMap =>
      'Signalé par les propriétaires de nœuds sur la carte MeshCore, non vérifié en ondes.';

  @override
  String rp_updated(String date) {
    return 'Mis à jour le $date. Après le changement, vous n\'entendrez que les radios aux mêmes réglages.';
  }

  @override
  String get rp_powerOnly => 'La puissance d\'émission ne change pas.';

  @override
  String get rp_powerHash =>
      'La puissance d\'émission et la taille du hachage de chemin ne changent pas.';

  @override
  String get rp_apply => 'Appliquer à la radio';

  @override
  String rp_setTo(String name) {
    return 'Radio réglée sur $name.';
  }

  @override
  String rp_failed(String error) {
    return 'Impossible de modifier la radio : $error';
  }

  @override
  String get rp_noArea => 'Aucune zone répertoriée autour de vous.';

  @override
  String get rp_noLonger => 'La zone choisie n\'est plus répertoriée.';

  @override
  String get rp_autoPrefix => 'Auto : ';

  @override
  String get rp_tileTitle => 'Réglages du maillage local';

  @override
  String get rp_automatic => 'Automatique';

  @override
  String get rp_autoSub => 'D\'après la position de votre radio ou téléphone';

  @override
  String get rp_mapSuffix => 'carte MeshCore';

  @override
  String get rp_savedList =>
      'Liste enregistrée utilisée. Elle se met à jour depuis GitLab en ligne.';

  @override
  String rp_checked(String time) {
    return 'Liste vérifiée à $time. Les zones sont ajoutées par pull request.';
  }

  @override
  String get sh_title => 'Partager un contact';

  @override
  String get sh_hint =>
      'Envoie son nom et sa clé publique sous forme de lien que chacun peut toucher pour l\'ajouter.';

  @override
  String get sh_you => 'C\'est vous.';

  @override
  String get sh_already => 'Déjà dans vos contacts.';

  @override
  String get sh_adding => 'Ajout…';

  @override
  String get sh_add => 'Ajouter le contact';

  @override
  String sh_added(String name) {
    return '$name ajouté.';
  }

  @override
  String sh_addFailed(String name, String error) {
    return 'Impossible d\'ajouter $name : $error';
  }

  @override
  String get tr_needArea =>
      'Téléchargez d\'abord une zone contenant les deux points.';

  @override
  String get tr_startFar =>
      'Le départ est à plus de 500 m d\'un sentier connu.';

  @override
  String get tr_endFar => 'L\'arrivée est à plus de 500 m d\'un sentier connu.';

  @override
  String get tr_notJoined => 'Aucun sentier connu ne relie ces points.';

  @override
  String get tr_damaged =>
      'Les données de cette zone sont endommagées. Supprimez-la et téléchargez-la à nouveau.';

  @override
  String tr_zoomIn(int max, int current) {
    return 'Zoomez : une zone peut faire jusqu\'à $max km², et cette vue fait $current km².';
  }

  @override
  String get tr_downloading => 'Téléchargement des sentiers…';

  @override
  String tr_saved(String size) {
    return '$size de sentiers enregistrés.';
  }

  @override
  String get tr_tooLarge => 'Zoomez sur une zone plus petite.';

  @override
  String get tr_full =>
      'Le stockage des sentiers est plein (500 Mo). Supprimez d\'abord une zone.';

  @override
  String get tr_noTrails => 'Aucun sentier dans cette vue.';

  @override
  String get tr_failed =>
      'Échec du téléchargement. Le serveur de cartes est peut-être occupé ; réessayez plus tard.';

  @override
  String tr_routeName(String distance) {
    return 'Itinéraire $distance';
  }

  @override
  String get tr_savedRoute => 'Enregistré dans vos itinéraires.';

  @override
  String get tr_areas => 'Zones téléchargées';

  @override
  String tr_used(String size) {
    return '$size utilisés sur 500 Mo';
  }

  @override
  String tr_deleteArea(String name) {
    return 'Supprimer $name';
  }

  @override
  String get tr_title => 'Itinéraires sur sentiers';

  @override
  String get tr_search => 'Rechercher des lieux';

  @override
  String get tr_start => 'Départ';

  @override
  String get tr_end => 'Arrivée';

  @override
  String tr_route(String distance) {
    return 'Itinéraire : $distance sur des sentiers connus.';
  }

  @override
  String get tr_tapStart =>
      'Touchez la carte pour le départ, puis pour l\'arrivée.';

  @override
  String get tr_tapEnd => 'Touchez la carte pour l\'arrivée.';

  @override
  String get tr_download => 'Télécharger cette vue';

  @override
  String get tr_save => 'Enregistrer l\'itinéraire';

  @override
  String get tr_searchLabel => 'Rechercher dans les lieux téléchargés';

  @override
  String get tr_searchHelp =>
      'Sommets, départs de sentier, eau, refuges, villes et vos points de repère. Un choix devient le prochain point de l\'itinéraire.';

  @override
  String get tr_nothing =>
      'Aucun résultat. La recherche ne couvre que les zones téléchargées ; celles enregistrées avant la recherche de lieux doivent être retéléchargées.';

  @override
  String get tr_toolSub =>
      'Itinéraires hors ligne sur les sentiers téléchargés';

  @override
  String get place_peak => 'Sommet';

  @override
  String get place_pass => 'Col';

  @override
  String get place_spring => 'Source';

  @override
  String get place_hut => 'Refuge';

  @override
  String get place_campsite => 'Camping';

  @override
  String get place_viewpoint => 'Point de vue';

  @override
  String get place_shelter => 'Abri';

  @override
  String get place_trailhead => 'Départ de sentier';

  @override
  String get place_town => 'Ville';

  @override
  String get place_locality => 'Lieu-dit';

  @override
  String get place_waypoint => 'Point de repère enregistré';

  @override
  String get sentinel_title => 'Modération communautaire';

  @override
  String get sentinel_toolSubtitle =>
      'Signaler le spam aux modérateurs NOTORYX et voir les nœuds signalés';

  @override
  String get sentinel_intro =>
      'Les signalements vont aux modérateurs NOTORYX, qui les examinent un par un. Les bannissements approuvés reviennent sous forme de liste indicative : les nœuds signalés reçoivent une étiquette et rien n\'est bloqué sur le maillage.';

  @override
  String get sentinel_enable => 'Utiliser la modération communautaire';

  @override
  String get sentinel_enableSub =>
      'Désactivée par défaut. Tant qu\'elle est désactivée, NOTORYX ne contacte jamais le service de modération.';

  @override
  String get sentinel_hide => 'Masquer les messages des expéditeurs signalés';

  @override
  String get sentinel_hideSub =>
      'Messages de canal uniquement. Vous pouvez le désactiver à tout moment.';

  @override
  String sentinel_synced(String time) {
    return 'Liste des bannissements mise à jour $time';
  }

  @override
  String get sentinel_neverSynced =>
      'Liste des bannissements pas encore téléchargée';

  @override
  String sentinel_flaggedCount(int count) {
    return 'Nœuds signalés : $count';
  }

  @override
  String sentinel_queued(int count) {
    return 'Signalements en attente d\'envoi : $count';
  }

  @override
  String get sentinel_refresh => 'Mettre à jour';

  @override
  String get sentinel_yourNode => 'Votre nœud';

  @override
  String get sentinel_yourNodeClear => 'Votre nœud n\'est pas signalé.';

  @override
  String sentinel_yourNodeFlagged(String caseRef) {
    return 'Votre nœud est signalé (dossier $caseRef). En cas d\'erreur, vous pouvez faire appel.';
  }

  @override
  String get sentinel_yourNodeUnknown =>
      'Connectez une radio pour vérifier votre nœud.';

  @override
  String get sentinel_appealPending => 'Votre appel est en cours d\'examen.';

  @override
  String get sentinel_appeal => 'Faire appel';

  @override
  String get sentinel_appealOther => 'Faire appel d\'un dossier par numéro';

  @override
  String get sentinel_yourReports => 'Vos signalements récents';

  @override
  String get sentinel_stateReview => 'En cours d\'examen par les modérateurs';

  @override
  String get sentinel_stateClosed => 'Clôturé par les modérateurs';

  @override
  String get sentinel_report => 'Signaler aux modérateurs';

  @override
  String sentinel_reportTitle(String name) {
    return 'Signaler $name';
  }

  @override
  String get sentinel_reasonSpam => 'Spam ou publicité';

  @override
  String get sentinel_reasonFlooding => 'Saturation du maillage';

  @override
  String get sentinel_reasonAbuse => 'Harcèlement ou abus';

  @override
  String get sentinel_reasonImpersonation => 'Usurpation d\'identité';

  @override
  String get sentinel_reasonOther => 'Autre';

  @override
  String get sentinel_note => 'Détails (facultatif)';

  @override
  String get sentinel_includeMessage => 'Inclure ce message';

  @override
  String get sentinel_sends =>
      'Envoie l\'ID et le nom du nœud, votre motif et, si coché, ce message. Pas votre nom, votre clé ni votre position.';

  @override
  String get sentinel_send => 'Envoyer le signalement';

  @override
  String sentinel_sent(String caseRef) {
    return 'Signalement envoyé ($caseRef)';
  }

  @override
  String get sentinel_queuedOne =>
      'Pas de connexion. Le signalement sera envoyé plus tard.';

  @override
  String sentinel_rejected(String message) {
    return 'Signalement refusé : $message';
  }

  @override
  String get sentinel_offPrompt => 'Activer la modération communautaire ?';

  @override
  String get sentinel_turnOn => 'Activer';

  @override
  String get sentinel_flagged => 'Signalé';

  @override
  String sentinel_flaggedHint(String caseRef) {
    return 'Signalé par les modérateurs NOTORYX (dossier $caseRef). À titre indicatif.';
  }

  @override
  String get sentinel_caseRef => 'Numéro de dossier (SNT-1234)';

  @override
  String get sentinel_statement =>
      'Pourquoi le bannissement devrait-il être levé ?';

  @override
  String get sentinel_contact =>
      'Contact (facultatif, visible des modérateurs uniquement)';

  @override
  String get sentinel_appealSend => 'Envoyer l\'appel';

  @override
  String get sentinel_appealReceived =>
      'Appel envoyé. Un modérateur l\'examinera.';

  @override
  String get sentinel_appealUnknown =>
      'Aucun dossier MeshCore ne porte ce numéro.';

  @override
  String get sentinel_appealNotOpen =>
      'Ce dossier n\'a pas de bannissement actif, ou un appel est déjà en attente.';

  @override
  String get sentinel_appealTooMany =>
      'Trop d\'appels. Réessayez dans une minute.';

  @override
  String get sentinel_failed =>
      'Impossible de joindre le service de modération. Réessayez plus tard.';

  @override
  String get privacy_netSentinel =>
      'Modération : uniquement si vous activez la modération communautaire. La liste des bannissements et vos signalements ou appels transitent par sentinel-relay.meshmayhem.org vers les modérateurs NOTORYX.';

  @override
  String get mapTrust_favoritesOnly => 'Favoris uniquement';

  @override
  String get mapTrust_favoritesOnlyHint => 'Masquer les nœuds sans étoile';

  @override
  String get topology_flows => 'Flux';

  @override
  String get topology_network => 'Réseau';

  @override
  String get topology_hint =>
      'Les anneaux indiquent le nombre de sauts depuis vous, au centre. Les lignes plus épaisses ont transporté plus de messages, les points plus gros en ont relayé plus. Touchez un point pour voir ce répéteur.';

  @override
  String topology_semantics(int repeaters, int rings) {
    return 'Schéma du réseau. $repeaters répéteurs sur $rings anneaux autour de vous.';
  }

  @override
  String get zones_title => 'Alertes de zone et de sentier';

  @override
  String get zones_toolSubtitle =>
      'Alerte quand quelqu\'un entre dans une zone, en sort, ou s\'écarte d\'un sentier';

  @override
  String get zones_enabled => 'Alertes activées';

  @override
  String get zones_enabledHint =>
      'Utilise les positions des annonces captées par votre radio : une alerte n\'est donc pas plus récente que la dernière annonce.';

  @override
  String get zones_watch => 'Surveiller';

  @override
  String get zones_scopeFavorites => 'Favoris';

  @override
  String get zones_scopeEveryone => 'Tout le monde';

  @override
  String get zones_includeSelf => 'Ma radio aussi';

  @override
  String get zones_zones => 'Zones';

  @override
  String get zones_none =>
      'Aucune zone. Ajoutez-en une autour du camp, d\'un départ de sentier ou d\'un point de rendez-vous.';

  @override
  String get zones_add => 'Ajouter une zone';

  @override
  String get zones_edit => 'Modifier la zone';

  @override
  String get zones_name => 'Nom';

  @override
  String get zones_defaultName => 'Zone';

  @override
  String get zones_center => 'Centre';

  @override
  String get zones_centerMyRadio => 'Position de ma radio';

  @override
  String zones_centerWaypoint(String name) {
    return 'Point : $name';
  }

  @override
  String get zones_noCenter =>
      'Votre radio n\'a pas de position et aucun point n\'est enregistré. Définissez une position ou enregistrez un point d\'abord.';

  @override
  String zones_radius(String distance) {
    return 'Rayon : $distance';
  }

  @override
  String get zones_alertOn => 'Alerter en';

  @override
  String get zones_onEnter => 'Entrée';

  @override
  String get zones_onLeave => 'Sortie';

  @override
  String get zones_onBoth => 'Les deux';

  @override
  String get zones_delete => 'Supprimer la zone';

  @override
  String zones_full(int count) {
    return 'Vous pouvez garder jusqu\'à $count zones.';
  }

  @override
  String get zones_trail => 'Sentier';

  @override
  String get zones_trailNone => 'Aucun sentier surveillé';

  @override
  String get zones_trailHint =>
      'Choisissez un itinéraire de points ou une trace enregistrée. Toute personne surveillée qui s\'en éloigne au-delà de la limite déclenche une alerte.';

  @override
  String zones_offTrailLimit(String distance) {
    return 'Hors sentier au-delà de $distance';
  }

  @override
  String get zones_you => 'Vous';

  @override
  String zones_trackName(String date, String km) {
    return 'Trace $date · $km km';
  }

  @override
  String zones_alertEnteredTitle(String zone) {
    return 'Entrée dans $zone';
  }

  @override
  String zones_alertEnteredBody(String name, String zone) {
    return '$name est dans $zone.';
  }

  @override
  String zones_alertLeftTitle(String zone) {
    return 'Sortie de $zone';
  }

  @override
  String zones_alertLeftBody(String name, String zone) {
    return '$name a quitté $zone.';
  }

  @override
  String get zones_alertOffTrailTitle => 'Hors du sentier';

  @override
  String zones_alertOffTrailBody(String name, String distance, String trail) {
    return '$name est à $distance de $trail.';
  }

  @override
  String get fw_title => 'Mettre à jour le firmware';

  @override
  String get fw_unknownVersion => 'Version du firmware pas encore indiquée';

  @override
  String fw_updateAvailable(String version) {
    return 'Firmware compagnon plus récent disponible : $version';
  }

  @override
  String get fw_upToDate => 'Cette radio a le dernier firmware compagnon.';

  @override
  String get fw_checkFailed =>
      'Vérification impossible. Vous êtes peut-être hors ligne.';

  @override
  String get fw_checkLatest => 'Vérifier la dernière version';

  @override
  String get fw_checkPrivacy =>
      'La vérification demande à GitHub la liste des versions MeshCore. Rien sur votre radio n\'est envoyé.';

  @override
  String get fw_stepsTitle => 'Comment mettre à jour';

  @override
  String get fw_step1 =>
      'Sauvegardez d\'abord. Une mise à jour peut réinitialiser les réglages et contacts de la radio.';

  @override
  String get fw_backup => 'Sauvegarde chiffrée';

  @override
  String get fw_step2 =>
      'Sur un ordinateur avec Chrome ou Edge, ouvrez le flasheur web officiel MeshCore et branchez la radio en USB.';

  @override
  String get fw_openFlasher => 'Ouvrir le flasheur web';

  @override
  String get fw_copyLink => 'Copier le lien';

  @override
  String get fw_linkCopied => 'Lien copié';

  @override
  String get fw_step3 =>
      'Choisissez exactement votre carte, puis le firmware Companion selon votre connexion (Bluetooth, USB ou Wi-Fi). Les firmwares répéteur et room server ne fonctionnent pas avec cette app.';

  @override
  String get fw_step4 =>
      'Une fois terminé, reconnectez-vous ici. Si les réglages ont été réinitialisés, restaurez votre sauvegarde.';

  @override
  String get fw_cautionTitle => 'Avant de commencer';

  @override
  String get fw_caution =>
      'Chargez la radio et gardez le câble branché jusqu\'à la fin. Si une mise à jour échoue, la radio peut en général être récupérée en reflashant en USB. Cette app ne flashe jamais de firmware elle-même.';

  @override
  String get fw_open => 'Comment mettre à jour le firmware';

  @override
  String get idKey_title => 'Sauvegarde de la clé d\'identité';

  @override
  String get idKey_tileSubtitle =>
      'Sauvegarder ou restaurer la clé privée de cette radio';

  @override
  String get idKey_explainer =>
      'L\'identité de votre radio est sa clé privée. Gardez-en une copie pour transférer cette identité vers une autre radio ou la retrouver après une réinitialisation. Vos contacts vous reconnaîtront toujours.';

  @override
  String get idKey_backupLabel => 'Sauvegarder';

  @override
  String get idKey_showKey => 'Afficher la clé privée';

  @override
  String get idKey_showConfirmTitle => 'Afficher la clé privée ?';

  @override
  String get idKey_showConfirmBody =>
      'Quiconque voit cette clé peut lire vos messages directs et envoyer en votre nom. Affichez-la uniquement en privé.';

  @override
  String get idKey_show => 'Afficher';

  @override
  String get idKey_copy => 'Copier la clé';

  @override
  String get idKey_copied =>
      'Clé copiée. Rangez-la en lieu sûr, puis videz le presse-papiers.';

  @override
  String get idKey_importLabel => 'Restaurer';

  @override
  String get idKey_importHint =>
      'Collez une clé privée hexadécimale de 128 caractères';

  @override
  String get idKey_importInvalid =>
      'Une clé compte exactement 128 caractères hexadécimaux (0–9, a–f).';

  @override
  String get idKey_importButton => 'Remplacer l\'identité';

  @override
  String get idKey_importConfirmTitle =>
      'Remplacer l\'identité de cette radio ?';

  @override
  String get idKey_importConfirmBody =>
      'La radio prend l\'identité de cette clé. Sa clé actuelle est perdue définitivement si vous ne l\'avez pas sauvegardée.';

  @override
  String get idKey_importDone => 'Identité remplacée.';

  @override
  String get idKey_warning =>
      'Ne partagez jamais cette clé. Quiconque la possède peut lire vos messages directs et se faire passer pour vous.';

  @override
  String get idKey_errNotConnected => 'Connectez d\'abord une radio.';

  @override
  String get idKey_errTimeout => 'La radio n\'a pas répondu. Réessayez.';

  @override
  String get idKey_errDisabled =>
      'Le firmware de cette radio désactive la sauvegarde de clé.';

  @override
  String get idKey_errRejected =>
      'La radio a refusé. Vérifiez la clé et réessayez.';

  @override
  String get hopTie_title => 'Mémoire des ID partagés';

  @override
  String get hopTie_tileSubtitle =>
      'Nommer toujours de la même façon les répéteurs qui partagent un ID court';

  @override
  String get hopTie_explainer =>
      'Un chemin ne contient qu\'un ID court par saut, et plusieurs répéteurs peuvent le partager. Quand la position en désigne un, l\'app retient ce choix pour cet endroit du chemin et le réutilise s\'il n\'y a pas de position ou si deux répéteurs sont presque aussi proches.';

  @override
  String get hopTie_ttl => 'Retenir pendant';

  @override
  String hopTie_days(int days) {
    return '$days j';
  }

  @override
  String get hopTie_ttlHelp =>
      'Un choix non réutilisé pendant ce nombre de jours est oublié. De 1 à 180 jours ; 30 par défaut.';

  @override
  String get hopTie_margin => 'Marge d\'égalité';

  @override
  String get hopTie_marginHelp =>
      'À quel point (en %) les distances de deux répéteurs doivent être proches pour que le choix retenu décide. 0 = égalité exacte seulement ; jusqu\'à 20 ; 5 par défaut.';

  @override
  String hopTie_forget(int count) {
    return 'Oublier les choix retenus ($count)';
  }

  @override
  String get hopTie_less => 'Moins';

  @override
  String get hopTie_more => 'Plus';

  @override
  String get bk_rolledBack =>
      'La restauration a échoué, tous les réglages ont donc été remis comme avant. Rien n\'a changé.';

  @override
  String get outbox_maybeSent =>
      'L\'envoi a été interrompu, le message est donc peut-être déjà parti. Il est revenu dans la zone de saisie : vérifiez avant de le renvoyer.';

  @override
  String get outbox_tooLong =>
      'Trop long pour la radio : il est revenu dans la zone de saisie pour être raccourci.';

  @override
  String get rf_title => 'Fonctions de la radio';

  @override
  String get rf_radioStats => 'Statistiques radio en direct';

  @override
  String get rf_textCli => 'Ligne de commande texte';

  @override
  String get rf_channelData => 'Données de canal';

  @override
  String get rf_signedPosts => 'Messages de canal signés';

  @override
  String get rf_rawPackets => 'Paquets bruts';

  @override
  String get rf_floodCorridor =>
      'Couloir d\'inondation (firmware personnalisé)';

  @override
  String get rf_supported => 'Pris en charge';

  @override
  String get rf_unsupported => 'Non pris en charge';

  @override
  String get rf_unknown => 'Inconnu';

  @override
  String get rf_evNotConnected => 'Connectez une radio pour vérifier.';

  @override
  String get rf_evNotChecked => 'Pas encore vérifié.';

  @override
  String get rf_evProbeAnswered => 'La radio a répondu à la vérification.';

  @override
  String get rf_evProbeRejected =>
      'La radio a indiqué ne pas le prendre en charge.';

  @override
  String get rf_evDerived =>
      'Nécessite les données de canal et la clé de la radio.';

  @override
  String rf_evVersion(int have, int need) {
    return 'La radio indique le protocole v$have ; il faut v$need.';
  }

  @override
  String fieldOps_regionDamaged(int count) {
    return '$count fichiers de tuiles endommagés ont été supprimés (incomplets ou pas des images). Téléchargez à nouveau la zone pour les remplacer.';
  }

  @override
  String fieldOps_regionMissingByZoom(String list) {
    return 'Manquantes par niveau de zoom : $list';
  }

  @override
  String batteryWatch_basis(int count, String days, String confidence) {
    return 'D\'après $count relevés sur $days jours : $confidence.';
  }

  @override
  String get batteryWatch_confGood => 'une tendance nette';

  @override
  String get batteryWatch_confLow =>
      'trop peu nombreux ou trop dispersés pour être sûr';

  @override
  String get batteryWatch_maybeFalling =>
      'Pourrait baisser, mais il n\'y a pas encore assez de relevés.';

  @override
  String batteryWatch_gap(String days) {
    return 'Plus long intervalle sans relevé : $days jours.';
  }

  @override
  String get ml_title => 'Carte sous forme de liste';

  @override
  String get ml_intro =>
      'Tout ce qui est sur la carte en mots, le plus proche d\'abord. Les distances sont à vol d\'oiseau depuis votre radio. Une route est le trajet radio des messages, pas un chemin sur le terrain.';

  @override
  String get ml_nodes => 'Nœuds';

  @override
  String get ml_waypoints => 'Points de passage';

  @override
  String get ml_none => 'Aucun';

  @override
  String get ml_noOwnPosition =>
      'Distance inconnue : votre radio n\'a pas de position';

  @override
  String ml_heard(String ago) {
    return 'entendu $ago';
  }

  @override
  String get ml_showMap => 'Afficher la carte';

  @override
  String ml_route(String hops) {
    return 'route radio : $hops';
  }

  @override
  String ml_routeVia(String hops, String ids) {
    return 'route radio : $hops via $ids';
  }

  @override
  String get ml_routeNone => 'aucune route radio connue pour l\'instant';

  @override
  String ml_hop(int index, int total, String name) {
    return 'Saut radio $index sur $total : $name';
  }

  @override
  String ml_distanceDir(String distance, String dir) {
    String _temp0 = intl.Intl.selectLogic(dir, {
      'n': 'nord',
      'ne': 'nord-est',
      'e': 'est',
      'se': 'sud-est',
      's': 'sud',
      'sw': 'sud-ouest',
      'w': 'ouest',
      'nw': 'nord-ouest',
      'other': '',
    });
    return '$distance au $_temp0';
  }

  @override
  String get mapHub_introAll =>
      'Tous les outils de couverture et de carte au même endroit : vois jusqu\'où porte ta radio, puis garde cartes et régions prêtes hors ligne.';

  @override
  String get mapHub_coverageSection => 'Couverture';

  @override
  String get coverageModes_capture => 'Capture';

  @override
  String get coverageModes_wardrive => 'Wardrive';

  @override
  String get coverageModes_hexagons => 'Hexagones';

  @override
  String get coverageModes_gaps => 'Zones blanches';

  @override
  String get coverageModes_antenna => 'Antenne';

  @override
  String get coverageModes_hunt => 'Recherche';

  @override
  String get coverageModes_entryHint =>
      'Capture, wardrive, hexagones, zones blanches et outils d\'antenne au même endroit';

  @override
  String get mapHub_mapsSection => 'Cartes';

  @override
  String get bastionTools_mapHintAll =>
      'Relevé de couverture, wardrive, hexagones de couverture, couverture et recherche d\'antenne, cartes hors ligne et régions';

  @override
  String get toolsMoved_title => 'Certains outils ont bougé';

  @override
  String toolsMoved_body(String mapHub, String repeaterTools) {
    return 'Wardrive, hexagones de couverture, couverture d\'antenne et recherche d\'antenne sont maintenant réunis dans $mapHub. Les outils répéteurs qui apparaissaient deux fois sont maintenant seulement dans $repeaterTools. La recherche ici les trouve toujours.';
  }

  @override
  String get toolsMoved_ok => 'Compris';

  @override
  String get deliv_failedMarker => 'Non remis';

  @override
  String deliv_failedMarkerHint(String name) {
    return 'Ton dernier message à $name n\'a pas été remis. Montre pourquoi et comment corriger.';
  }

  @override
  String get deliv_retryFlood => 'Réessayer par inondation';

  @override
  String get deliv_pickRoute => 'Choisir une route, puis réessayer';

  @override
  String get map_toolLocate => 'Localiser';

  @override
  String get map_toolAdvert => 'Annonce';

  @override
  String get map_toolFilter => 'Filtre';

  @override
  String get map_toolTraffic => 'Trafic';

  @override
  String get map_toolSearch => 'Rechercher';

  @override
  String get map_toolFitAll => 'Tout voir';

  @override
  String get map_toolOptions => 'Options';

  @override
  String get traffic_kindAdvert => 'Annonce';

  @override
  String get traffic_kindDirect => 'Message direct';

  @override
  String get traffic_kindChannel => 'Message de canal';

  @override
  String get traffic_kindAck => 'Accusé de réception';

  @override
  String get traffic_kindTrace => 'Trace';

  @override
  String get traffic_kindPath => 'Chemin';

  @override
  String get traffic_listening => 'À l\'écoute des paquets…';

  @override
  String get traffic_unknownSender => 'Expéditeur inconnu';

  @override
  String traffic_heardFrom(String name, String snr) {
    return 'Entendu via $name · $snr dB';
  }

  @override
  String traffic_heardDirect(String snr) {
    return 'Entendu en direct · $snr dB';
  }

  @override
  String traffic_lastHop(String name, String snr) {
    return 'Dernier saut $name · $snr dB';
  }

  @override
  String traffic_flood(int hops) {
    return 'Flood $hops';
  }

  @override
  String get traffic_direct => 'Direct';

  @override
  String traffic_notOnMapCount(int count) {
    return '$count hors carte';
  }

  @override
  String traffic_ageSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String traffic_notOnMapList(String names) {
    return 'Hors carte : $names';
  }

  @override
  String get traffic_filterTitle => 'Types de paquets affichés';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Réinitialiser l\'algorithme de routage';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Restaurer les paramètres de l\'algorithme de routage aux valeurs par défaut';

  @override
  String get appSettings_routingResetToDefault =>
      'Paramètres de l\'algorithme de routage réinitialisés';

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marqués comme spam',
      one: '1 message marqué comme spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages marqués comme pas un spam',
      one: '1 message marqué comme pas un spam',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_title => 'Filtre de messages';

  @override
  String get messageFilter_settingsSubtitle =>
      'Masquer les spams et les messages répétés';

  @override
  String get messageFilter_enabled => 'Filtrer les messages';

  @override
  String get messageFilter_enabledSubtitle =>
      'S\'applique aux messages des canaux';

  @override
  String get messageFilter_displayTitle => 'Messages filtrés';

  @override
  String get messageFilter_displayPlaceholder =>
      'Afficher un petit message à la place';

  @override
  String get messageFilter_displayHide => 'Masquer complètement';

  @override
  String get messageFilter_displayHideHelp =>
      'Les messages masqués restent dans la liste des messages filtrés.';

  @override
  String get messageFilter_rulesSection => 'Vos règles';

  @override
  String get messageFilter_rulesEmpty =>
      'Aucune règle pour l\'instant. Ajoutez un mot, une phrase ou un nom d\'expéditeur pour masquer les messages correspondants.';

  @override
  String get messageFilter_addRule => 'Ajouter une règle';

  @override
  String get messageFilter_editRule => 'Modifier la règle';

  @override
  String get messageFilter_rulePattern => 'Mot, phrase ou nom';

  @override
  String get messageFilter_rulePatternHint => 'p. ex. meshos';

  @override
  String get messageFilter_ruleWhere => 'Chercher dans';

  @override
  String get messageFilter_ruleFieldText => 'Texte du message';

  @override
  String get messageFilter_ruleFieldSender => 'Nom de l\'expéditeur';

  @override
  String get messageFilter_ruleFieldBoth => 'Les deux';

  @override
  String get messageFilter_ruleMatch => 'Correspondance';

  @override
  String get messageFilter_ruleMatchContains => 'Contient';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Mot entier';

  @override
  String get messageFilter_ruleMatchExact => 'Exacte';

  @override
  String get messageFilter_ruleDeleted => 'Règle supprimée';

  @override
  String get messageFilter_ruleSaved => 'Règle enregistrée';

  @override
  String get messageFilter_automaticSection => 'Automatique';

  @override
  String get messageFilter_duplicates => 'Messages répétés';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Le même message envoyé de nouveau, ou par plusieurs expéditeurs';

  @override
  String get messageFilter_repeatSends => 'Envois comptés comme répétition';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Masquer un message lorsque le même expéditeur l\'envoie $count fois en 10 minutes';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Caractères répétés';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Longues séquences d\'un même caractère, comme « aaaaaaaaaaaaaaaaaaaa »';

  @override
  String get messageFilter_learning => 'Apprendre des appuis sur Spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam exemples de spam et $notSpam de non-spam';
  }

  @override
  String get messageFilter_resetLearning => 'Réinitialiser l\'apprentissage';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Oublier tout ce qui a été appris de vos appuis sur Spam et Pas un spam ? Vos règles sont conservées.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Messages filtrés ($count)';
  }

  @override
  String get messageFilter_filteredMessagesEmpty => 'Rien n\'a été filtré.';

  @override
  String get messageFilter_ghostSingle => 'Message masqué · Appuyez pour voir';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages masqués · Appuyez pour voir',
      one: '$count message masqué · Appuyez pour voir',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Message masqué affiché · Appuyez pour masquer';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages masqués affichés · Appuyez pour masquer',
      one: '1 message masqué affiché · Appuyez pour masquer',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Filtré : correspond à « $pattern »';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Filtré : expéditeur « $pattern »';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtré : caractères répétés';

  @override
  String get messageFilter_reasonDuplicate => 'Filtré : message répété';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtré : même message de plusieurs expéditeurs';

  @override
  String get messageFilter_reasonLearned =>
      'Filtré : ressemble aux messages que vous avez marqués comme spam';

  @override
  String get messageFilter_reasonManual =>
      'Filtré : vous avez marqué ce message comme spam';

  @override
  String get messageFilter_notSpam => 'Pas un spam';

  @override
  String get messageFilter_hideAgain => 'Masquer';

  @override
  String get messageFilter_markSpam => 'Marquer comme spam';

  @override
  String get messageFilter_markedSpam => 'Marqué comme spam';

  @override
  String get messageFilter_markedNotSpam => 'Marqué comme pas un spam';

  @override
  String get messageFilter_filterSender => 'Filtrer cet expéditeur';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Masquer tous les messages de « $name » ?';
  }

  @override
  String get messageFilter_filterLikeThis =>
      'Filtrer les messages comme celui-ci…';

  @override
  String get messageFilter_channelToggle => 'Filtrer les messages de ce canal';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Masqué par votre filtre de messages';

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
  String get stale_setting => 'Marquer les nœuds inactifs après';

  @override
  String get stale_settingHint =>
      'Les contacts et répéteurs non entendus depuis ce délai sont marqués inactifs dans la liste et estompés sur la carte.';

  @override
  String get stale_off => 'Désactivé';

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
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String stale_badge(String age) {
    return 'inactif · $age';
  }

  @override
  String get rangeRings_toggle => 'Cercles de distance';

  @override
  String get rangeRings_hint =>
      'Cercles de distance autour de votre position, adaptés à la vue';

  @override
  String get rangeRings_noPosition =>
      'Votre position est encore inconnue, les cercles de distance ne peuvent donc pas être tracés.';

  @override
  String get sarneg_title => 'Mot de code SARNEG';

  @override
  String get sarneg_toolSubtitle =>
      'Envoyez coordonnées et fréquences en lettres codées';

  @override
  String get sarneg_intro =>
      'Convenez d\'un mot de 10 lettres sans lettre répétée. La première lettre vaut 0, la suivante 1, et ainsi de suite : les chiffres d\'un message partent sous forme de lettres.';

  @override
  String get sarneg_notEncryption =>
      'SARNEG cache les nombres (coordonnées, fréquences, heures) à un auditeur occasionnel. Ce n\'est pas du chiffrement : quelqu\'un qui entend quelques messages peut deviner le mot. Utilisez des canaux privés pour tout ce qui compte.';

  @override
  String get sarneg_noWord =>
      'Aucun mot de code sur ce téléphone pour l\'instant.';

  @override
  String get sarneg_typeWord => 'Saisir un mot';

  @override
  String get sarneg_scanOrPaste => 'Scanner ou coller';

  @override
  String get sarneg_change => 'Modifier';

  @override
  String get sarneg_share => 'Partager';

  @override
  String get sarneg_forget => 'Oublier';

  @override
  String get sarneg_forgetTitle => 'Oublier les mots de code ?';

  @override
  String get sarneg_forgetBody =>
      'Les messages déjà reçus restent tels quels, mais ce téléphone ne pourra plus les décoder.';

  @override
  String get sarneg_cancel => 'Annuler';

  @override
  String get sarneg_save => 'Enregistrer';

  @override
  String get sarneg_done => 'Terminé';

  @override
  String get sarneg_todayWord => 'Mot du jour';

  @override
  String get sarneg_todayWordDated => 'Mot du jour (daté)';

  @override
  String get sarneg_show => 'Afficher le mot';

  @override
  String get sarneg_hide => 'Masquer le mot';

  @override
  String get sarneg_datedTitle => 'Mots pour certains jours';

  @override
  String get sarneg_datedHint =>
      'Ces jours-là, le mot daté remplace le mot principal. Les jours passés sont supprimés.';

  @override
  String get sarneg_addDay => 'Ajouter un jour';

  @override
  String sarneg_removeDay(String day) {
    return 'Supprimer $day';
  }

  @override
  String get sarneg_dayPickerHelp => 'Jour pour ce mot';

  @override
  String sarneg_wordForDay(String day) {
    return 'Mot pour le $day';
  }

  @override
  String sarneg_maxDated(int count) {
    return 'Au plus $count mots datés';
  }

  @override
  String get sarneg_setTitle => 'Définir le mot de code';

  @override
  String get sarneg_changeTitle => 'Modifier le mot de code';

  @override
  String get sarneg_problemLength => 'Utilisez exactement 10 lettres';

  @override
  String get sarneg_problemLetters => 'Utilisez uniquement les lettres A à Z';

  @override
  String get sarneg_problemRepeats =>
      'Aucune lettre ne doit apparaître deux fois';

  @override
  String get sarneg_tryTitle => 'Coder ou décoder à la main';

  @override
  String get sarneg_numbersToEncode => 'Nombres à coder';

  @override
  String get sarneg_lettersToDecode => 'Lettres à décoder';

  @override
  String get sarneg_copy => 'Copier';

  @override
  String get sarneg_copied => 'Copié';

  @override
  String get sarneg_shareTitle => 'Partager le mot de code';

  @override
  String get sarneg_shareBody =>
      'Montrez-le à votre équipe en personne. Quiconque le scanne peut lire vos messages SARNEG.';

  @override
  String get sarneg_copyText => 'Copier en texte';

  @override
  String get sarneg_copiedPrivate =>
      'Copié. Collez-le uniquement dans un endroit privé.';

  @override
  String get sarneg_importTitle => 'Recevoir un mot de code';

  @override
  String get sarneg_scanQr => 'Scanner le code QR';

  @override
  String get sarneg_pasteLabel => 'Ou collez le texte';

  @override
  String get sarneg_useWord => 'Utiliser ce mot';

  @override
  String get sarneg_saved => 'Mot de code enregistré';

  @override
  String get sarneg_badShare => 'Ce n\'est pas un mot de code SARNEG valide';

  @override
  String get sarneg_cameraOff =>
      'Caméra indisponible. Collez le texte ci-dessous.';

  @override
  String get sarneg_composeTitle => 'Envoyer des nombres en SARNEG';

  @override
  String get sarneg_composeHint =>
      'Les chiffres partent en lettres codées. Les autres mots sont envoyés tels quels.';

  @override
  String get sarneg_numbersToSend => 'Nombres à envoyer';

  @override
  String get sarneg_addPosition => 'Ajouter ma position';

  @override
  String get sarneg_goesOutAs => 'Partira comme';

  @override
  String get sarneg_putInMessage => 'Insérer dans le message';

  @override
  String get sarneg_needWord =>
      'Définissez d\'abord le mot de code de votre équipe. Tous ceux qui doivent lire les nombres ont besoin du même mot.';

  @override
  String get sarneg_locationOff =>
      'La localisation est désactivée pour cette app';

  @override
  String get sarneg_noFix => 'Pas encore de position. Réessayez à découvert.';

  @override
  String get sarneg_composeTooltip => 'Envoyer des nombres en SARNEG';

  @override
  String get sarneg_tapToDecode => 'SARNEG · touchez pour décoder';

  @override
  String get sarneg_noWordSet => 'SARNEG · aucun mot de code';

  @override
  String sarneg_decoded(String text) {
    return 'Décodé : $text';
  }

  @override
  String get sarneg_decodeA11y => 'Décoder les nombres SARNEG';

  @override
  String get sarneg_wordHidden => 'Mot de code masqué';

  @override
  String get discoveredContacts_importNodes => 'Importer des nœuds';

  @override
  String get discoveredContacts_importHint =>
      'Lit des liens de contact, des clés publiques ou une liste de nœuds en JSON ou CSV. Ils sont ajoutés à cette liste, pas à votre radio.';

  @override
  String get discoveredContacts_importFromFile => 'Depuis un fichier';

  @override
  String get discoveredContacts_importFromClipboard =>
      'Depuis le presse-papiers';

  @override
  String get discoveredContacts_importFailed => 'Lecture impossible';

  @override
  String get discoveredContacts_importNone => 'Aucun nœud trouvé';

  @override
  String get discoveredContacts_importNotConnected =>
      'Connectez d\'abord votre radio';

  @override
  String discoveredContacts_importResult(int added, int updated, int skipped) {
    return '$added nouveaux, $updated mis à jour, $skipped ignorés';
  }

  @override
  String home_knownNodes(int chats, int repeaters, int rooms) {
    return 'Discussions $chats · Relais $repeaters · Salons $rooms';
  }

  @override
  String home_radioHolds(int count, int max) {
    return 'La radio contient $count contacts sur $max';
  }

  @override
  String get wardrive_modeDiscovery => 'Découverte';

  @override
  String get wardrive_modeTrace => 'Trace';

  @override
  String get wardrive_modeChannel => 'Canal';

  @override
  String get wardrive_modeHybrid => 'Hybride';

  @override
  String get wardrive_repeaters => 'relais';

  @override
  String get wardrive_skipped => 'ignorés';

  @override
  String get wardrive_pingNow => 'Pinger';

  @override
  String get wardrive_settings => 'Réglages du wardrive';

  @override
  String wardrive_gpsAccuracy(int metres) {
    return 'GPS ±$metres m';
  }

  @override
  String get wardrive_noGps => 'Pas de GPS du téléphone';

  @override
  String wardrive_noise(int dbm) {
    return 'Bruit $dbm dBm';
  }

  @override
  String get wardrive_passiveOn => 'Trafic entendu enregistré';

  @override
  String get wardrive_waitChannel =>
      'Ajoutez le canal #wardriving pour les pings de canal.';

  @override
  String get wardrive_waitTraceTarget =>
      'Choisissez un relais à tracer dans les réglages du wardrive.';

  @override
  String get wardrive_waitMove => 'En attente d\'un déplacement de 25 m.';

  @override
  String get wardrive_waitCovered => 'Zone déjà couverte, ping ignoré.';

  @override
  String get wardrive_interval => 'Ping toutes les';

  @override
  String get wardrive_waitForMove => 'Seulement après 25 m';

  @override
  String get wardrive_skipCovered => 'Ignorer les carrés déjà couverts';

  @override
  String wardrive_skipDays(int days) {
    return 'Couvert : un relais vous y a entendu dans les $days derniers jours';
  }

  @override
  String get wardrive_passive => 'Enregistrer le trafic entendu';

  @override
  String get wardrive_passiveHint =>
      'Couverture gratuite grâce aux paquets que votre radio entend déjà. Aucun temps d\'antenne.';

  @override
  String get wardrive_traceTarget => 'Relais à tracer';

  @override
  String get wardrive_none => 'Aucun';

  @override
  String get wardrive_carRepeater => 'Mon relais de voiture';

  @override
  String get wardrive_carRepeaterHint =>
      'Toujours ignoré : il est juste à côté de vous';

  @override
  String get wardrive_ignoreStrong => 'Ignorer les signaux de −30 dBm ou plus';

  @override
  String get wardrive_background => 'Continuer écran éteint';

  @override
  String get wardrive_backgroundHint =>
      'Android affiche une notification pendant un trajet.';

  @override
  String get wardrive_recordNoise => 'Enregistrer le bruit de fond';

  @override
  String get wardrive_pickRepeater => 'Choisir un relais';

  @override
  String get wardrive_noRepeaters =>
      'Aucun relais avec une clé connue. Ajoutez-en un comme contact d\'abord.';

  @override
  String get wardrive_kindPassive => 'Trafic entendu seul';

  @override
  String get wardrive_kindSkipped => 'Ignoré : déjà couvert';

  @override
  String get wardrive_notifTitle => 'Wardrive en cours';

  @override
  String get wardrive_notifText =>
      'Suivi de votre position pour la carte de couverture';

  @override
  String wardrive_replyHere(String here) {
    return 'Vous l\'avez entendu à $here dB';
  }

  @override
  String wardrive_replyThere(String there) {
    return 'Vous a entendu à $there dB';
  }

  @override
  String get wardrive_replyRelayed => 'A relayé votre ping';

  @override
  String get wardrive_explainTrace =>
      'Chaque ping est une trace sans saut vers le relais choisi : il mesure la qualité de liaison dans les deux sens.';

  @override
  String get wardrive_explainChannel =>
      'Chaque ping est un message sur #wardriving. Les relais qui le transmettent montrent que vous atteignez le maillage, mais chaque ping inonde tout le maillage : utilisez un intervalle long.';

  @override
  String get wardrive_explainHybrid =>
      'Pings de découverte et de canal en alternance : relais proches à l\'un, maillage étendu au suivant.';

  @override
  String get wardrive_legendBothWays => 'Dans les deux sens';

  @override
  String get wardrive_legendRepeaterOnly => 'Relais seulement';

  @override
  String get wardrive_legendPassive => 'Passif';

  @override
  String get wardrive_legendNoAnswer => 'Pas de réponse';

  @override
  String get wardrive_legendSkipped => 'Ignoré';

  @override
  String wardrive_squareSize(int metres) {
    return 'Carrés de $metres m';
  }

  @override
  String get wardrive_thisDrive => 'Ce trajet';

  @override
  String get wardrive_allDrives => 'Tous les trajets';

  @override
  String get wardrive_squareTitle => 'Détails du carré';

  @override
  String wardrive_squareSummary(int pings, int heard, int passive) {
    return '$pings pings · $heard entendus · $passive passifs';
  }

  @override
  String wardrive_squareLast(String time) {
    return 'dernier $time';
  }

  @override
  String get wardrive_showOnly => 'Seulement lui';

  @override
  String wardrive_showingOnly(String name) {
    return 'Seulement $name';
  }

  @override
  String get wardrive_clearFilter => 'Tout afficher';

  @override
  String get wardrive_repeaterStats => 'Statistiques des relais';

  @override
  String wardrive_statsLine(int squares, String best, String avg) {
    return '$squares carrés · meilleur $best dB · moy. $avg dB';
  }

  @override
  String wardrive_farthest(String km) {
    return 'le plus loin $km km';
  }

  @override
  String get wardrive_noRepeatersHeard =>
      'Aucun relais entendu pour l\'instant.';

  @override
  String get wardrive_squareNoRepeaters => 'Aucun relais n\'a répondu ici.';

  @override
  String get wardrive_noiseTitle => 'Bruit de fond';

  @override
  String get wardrive_noiseEmpty =>
      'Aucune mesure de bruit dans ce trajet. Activez Enregistrer le bruit de fond dans les réglages du wardrive.';

  @override
  String wardrive_noiseSummary(int low, int high, int avg) {
    return 'De $low à $high dBm, moyenne $avg dBm';
  }

  @override
  String get wardrive_noiseHint =>
      'Calme : environ −120 à −100 dBm. Au-delà de −90 dBm, la bande est chargée ou un appareil proche fait du bruit, et votre portée baisse. Les repères verts ont été entendus, les rouges non ; touchez-en un pour ses relais.';

  @override
  String get wardrive_export => 'Exporter ce trajet';

  @override
  String get wardrive_exportHint => 'Partage le trajet sous forme de fichier.';

  @override
  String get wardrive_formatGpx =>
      'Points et trace, pour la plupart des applis de cartes';

  @override
  String get wardrive_formatKml => 'Épingles colorées, pour Google Earth';

  @override
  String get wardrive_formatCsv => 'Une ligne par relais, pour les tableurs';

  @override
  String get wardrive_formatGeojson => 'Tout, et se réimporte dans cette appli';

  @override
  String get wardrive_exportFailed => 'Impossible d\'exporter le trajet.';

  @override
  String get wardrive_import => 'Importer un trajet';

  @override
  String get wardrive_importFailed =>
      'Ce fichier n\'est pas un trajet exporté depuis cette appli en GeoJSON.';

  @override
  String wardrive_imported(int pings) {
    return 'Trajet ajouté à l\'historique ($pings pings).';
  }

  @override
  String get wardrive_importDuplicate =>
      'Ce trajet est déjà dans votre historique.';

  @override
  String get wardriveGuide_title => 'Guide du wardriving';

  @override
  String get wardriveGuide_startTitle => 'Bien démarrer';

  @override
  String get wardriveGuide_startBody =>
      'Connectez votre radio, choisissez un mode et touchez Démarrer. Le premier ping part tout de suite, puis un par intervalle pendant que vous bougez.\n\nTouchez Pinger pour pinger sur place. Arrêter enregistre le trajet dans l\'historique, où vous pouvez le revoir, l\'exporter ou le supprimer.';

  @override
  String get wardriveGuide_modesTitle => 'Les modes';

  @override
  String get wardriveGuide_modesBody =>
      'Découverte demande aux relais à portée directe de répondre. C\'est sans saut : il n\'utilise du temps d\'antenne que là où vous êtes et mesure les deux sens.\n\nTrace pinge un relais choisi et mesure la liaison dans les deux sens. Idéal pour voir jusqu\'où porte un relais.\n\nCanal envoie un court message sur #wardriving. Les relais qui le transmettent montrent que vous atteignez le maillage, mais chaque ping inonde tout le maillage : utilisez un intervalle long.\n\nHybride alterne Découverte et Canal. Avec Enregistrer le trafic entendu, les paquets que votre radio entend déjà sont aussi cartographiés, sans temps d\'antenne.';

  @override
  String get wardriveGuide_coloursTitle => 'Ce que signifient les couleurs';

  @override
  String get wardriveGuide_coloursBody =>
      'La carte est découpée en carrés de 100 ou 300 m.\n\nVert : un relais vous a entendu et vous l\'avez entendu. Turquoise : un relais a transmis votre ping, mais un seul sens est connu. Bleu : seulement du trafic entendu seul. Rouge : vous avez pingé, personne n\'a répondu. Contour orange : pings ignorés car le carré était déjà couvert.\n\nTouchez un carré pour voir ses relais. Touchez Seulement lui, ou choisissez un relais dans les statistiques, pour ne voir que sa couverture, colorée selon le signal.';

  @override
  String get wardriveGuide_airtimeTitle => 'Bonnes manières sur les ondes';

  @override
  String get wardriveGuide_airtimeBody =>
      'Chaque ping utilise un temps d\'antenne partagé. Découverte et Trace sont sans saut : seuls les relais proches les entendent. Les pings de canal traversent tout le maillage.\n\nGardez la règle des 25 m et celle des carrés couverts : ensemble, elles évitent de pinger le même endroit encore et encore. Sur un maillage chargé, pingez toutes les 60 s ou moins souvent. L\'enregistrement passif est gratuit : il écoute seulement.';

  @override
  String get wardriveGuide_antennaTitle => 'Antennes et relais de voiture';

  @override
  String get wardriveGuide_antennaBody =>
      'Les résultats dépendent de votre antenne. Une antenne sur le toit entend bien plus qu\'une antenne dans l\'habitacle. Gardez le même montage pour comparer vos trajets.\n\nUn relais dans votre voiture répondrait à chaque ping et masquerait la vraie couverture. Choisissez-le comme Mon relais de voiture pour qu\'il soit toujours ignoré. Tout ce qui est entendu à −30 dBm ou plus est à côté de vous et est aussi ignoré.';

  @override
  String get wardriveGuide_screenOffTitle => 'Écran éteint et batterie';

  @override
  String get wardriveGuide_screenOffBody =>
      'Activez Continuer écran éteint pour verrouiller le téléphone pendant un trajet. Android affiche une notification et le GPS continue.\n\nCela consomme plus de batterie : branchez le téléphone sur les longs trajets.';

  @override
  String get wardriveGuide_shareTitle => 'Partager des trajets';

  @override
  String get wardriveGuide_shareBody =>
      'Exportez un trajet depuis le menu en GPX ou KML pour les applis de cartes, CSV pour les tableurs, ou GeoJSON. Seul GeoJSON garde tout et se réimporte, sur ce téléphone ou un autre.\n\nLes fichiers exportés contiennent vos positions et horaires. Ne les partagez qu\'avec des personnes de confiance.';

  @override
  String get sarneg_randomWord => 'Mot aléatoire';

  @override
  String get sarneg_wellKnownWord =>
      'Ce mot figure dans des guides publics : n’importe qui peut l’essayer. Un mot aléatoire est plus sûr.';

  @override
  String get sarneg_clipboardClears =>
      'Le presse-papiers est vidé dans 1 minute.';

  @override
  String get sarneg_autoClear => 'S’efface après 1 minute sans saisie.';

  @override
  String get sarneg_optionsTitle => 'Options';

  @override
  String get sarneg_exactClear => 'Effacer le texte copié à la minute';

  @override
  String get sarneg_exactClearOn =>
      'Activé. Le texte SARNEG copié est effacé au bout d’une minute.';

  @override
  String get sarneg_exactClearOff =>
      'Désactivé. Android peut l’effacer jusqu’à une minute en retard. Touchez pour autoriser les alarmes pour cette app.';

  @override
  String get sarneg_keepZone => 'Laisser la zone de grille en clair';

  @override
  String get sarneg_keepZoneHint =>
      '17S 4823 part sous la forme 17s KSAC. La zone est rarement secrète, et d’autres outils SARNEG la lisent ainsi.';

  @override
  String get sarneg_noMarker => 'Envoyer sans le repère [SARNEG]';

  @override
  String get sarneg_noMarkerHint =>
      'Les auditeurs ne voient pas que des chiffres sont cachés. Votre équipe doit activer « Décoder les messages sans repère ».';

  @override
  String get sarneg_readUnmarked => 'Décoder les messages sans repère';

  @override
  String get sarneg_readUnmarkedHint =>
      'Un message sans repère reçoit une ligne de décodage lorsque toutes ses majuscules appartiennent au mot du jour.';

  @override
  String get sarneg_wipeAfter => 'Supprimer tous les mots après une date';

  @override
  String get sarneg_wipeAfterOff =>
      'Désactivé. Les mots datés sont supprimés une fois leur jour passé.';

  @override
  String sarneg_wipeAfterSet(String day) {
    return 'Tous les mots sont supprimés après le $day.';
  }

  @override
  String get sarneg_remove => 'Retirer';

  @override
  String get sarneg_sardotTitle => 'Point de référence SARDOT';

  @override
  String get sarneg_sardotHint =>
      'Envoyez un cap et une distance depuis un point secret au lieu d’une position. Convenez du point en personne : il n’est jamais envoyé.';

  @override
  String get sarneg_sardotSet => 'Point de référence défini';

  @override
  String get sarneg_sardotNone => 'Aucun point de référence';

  @override
  String get sarneg_useMyPosition => 'Ma position';

  @override
  String get sarneg_typePoint => 'Saisir un point';

  @override
  String get sarneg_pointLabel => 'Latitude, longitude';

  @override
  String get sarneg_pointInvalid =>
      'Saisissez latitude, longitude, par exemple 41.33, -73.09';

  @override
  String get sarneg_addSardot => 'Ajouter SARDOT depuis ma position';

  @override
  String get sarneg_showOnMap => 'Afficher sur la carte';

  @override
  String get sarneg_mapTitle => 'Position décodée';

  @override
  String get sarneg_authTitle => 'Nombre et lettre du jour';

  @override
  String get sarneg_authHint =>
      'Défi et réponse : on vous donne un nombre, vous répondez celui qui complète jusqu’au nombre du jour. Gardé sur ce téléphone uniquement.';

  @override
  String get sarneg_numberOfDay => 'Nombre du jour (0 à 99)';

  @override
  String get sarneg_letterOfDay => 'Lettre du jour';

  @override
  String get sarneg_notSet => 'Non défini';

  @override
  String get sarneg_numberInvalid => 'Utilisez un nombre de 0 à 99';

  @override
  String get sarneg_letterInvalid => 'Utilisez une lettre de A à Z';

  @override
  String get sarneg_challenge => 'Nombre annoncé';

  @override
  String sarneg_reply(int number) {
    return 'Réponse : $number';
  }

  @override
  String get sarneg_noReply =>
      'Aucune réponse valable : ce nombre est plus grand que le nombre du jour.';

  @override
  String get sarneg_maybeUnmarked => 'Peut-être SARNEG · touchez pour décoder';

  @override
  String get sarneg_guideTitle => 'SARNEG ou vrai chiffrement ?';

  @override
  String get sarneg_guideBody =>
      'SARNEG remplace les chiffres par des lettres à l’aide d’un mot partagé. Quiconque entend quelques messages peut deviner le mot : il ne cache donc les nombres qu’à un auditeur occasionnel. Ce n’est pas du chiffrement.\n\nPour un vrai secret, utilisez un canal privé avec sa propre clé. La radio chiffre tout ce qui y passe, et seules les personnes ayant la clé peuvent le lire.\n\nSARNEG reste utile en plus : sur les canaux partagés ou publics, via les relais et les ponts, dans les journaux et les captures d’écran, et face à quelqu’un qui a la clé du canal mais pas le mot de code.';

  @override
  String channelConflict_banner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canaux de la radio diffèrent de l\'appli',
      one: '1 canal de la radio diffère de l\'appli',
    );
    return '$_temp0';
  }

  @override
  String get channelConflict_review => 'Vérifier';

  @override
  String get channelConflict_title => 'Différences de canaux';

  @override
  String get channelConflict_hint =>
      'La radio contient un nom ou une clé différents de ceux enregistrés par l\'appli dans ces emplacements. Quelqu\'un les a peut-être changés avec une autre appli, ou la copie de l\'appli est ancienne. Choisissez la version à garder pour chaque emplacement.';

  @override
  String get channelConflict_allResolved =>
      'Tous les emplacements correspondent maintenant.';

  @override
  String channelConflict_slot(int index) {
    return 'Emplacement $index';
  }

  @override
  String get channelConflict_onRadio => 'Sur la radio';

  @override
  String get channelConflict_inApp => 'Enregistré dans l\'appli';

  @override
  String get channelConflict_empty => 'Vide';

  @override
  String channelConflict_key(String fingerprint) {
    return 'clé $fingerprint';
  }

  @override
  String get channelConflict_nameDiffers => 'Nom différent';

  @override
  String get channelConflict_keyDiffers => 'Clé différente';

  @override
  String get channelConflict_keepRadio => 'Garder celle de la radio';

  @override
  String get channelConflict_useApp => 'Écrire celle de l\'appli';

  @override
  String channelConflict_keptRadio(int index) {
    return 'Version de la radio gardée pour l\'emplacement $index';
  }

  @override
  String channelConflict_usedApp(int index) {
    return 'Version de l\'appli écrite dans l\'emplacement $index';
  }

  @override
  String get history_window24h => '24 h';

  @override
  String get history_window7d => '7 jours';

  @override
  String get history_window30d => '30 jours';

  @override
  String get statusHistory_title => 'Historique d\'état';

  @override
  String get reportCard_title => 'Bilan';

  @override
  String get reportCard_hint =>
      'Établi uniquement à partir de vos vérifications d\'état, gardées sur ce téléphone. Rien d\'autre n\'est envoyé.';

  @override
  String get reportCard_empty =>
      'Aucune vérification enregistrée pour l\'instant. Chaque vérification d\'état complète ce bilan.';

  @override
  String get reportCard_checks => 'Vérifications';

  @override
  String get reportCard_restarts => 'Redémarrages vus';

  @override
  String get reportCard_longestUptime => 'Plus longue disponibilité';

  @override
  String get reportCard_battery => 'Batterie';

  @override
  String get reportCard_noise => 'Bruit de fond';

  @override
  String get reportCard_errors => 'Nouvelles erreurs';

  @override
  String get reportCard_neighbours => 'Voisins';

  @override
  String get reportCard_exportCsv => 'Exporter en CSV';

  @override
  String reportCard_checksValue(int count, int days) {
    return '$count sur $days jours';
  }

  @override
  String reportCard_batteryValue(String now, String low) {
    return '$now maintenant · minimum $low';
  }

  @override
  String reportCard_batteryTrend(String change) {
    return '$change par semaine';
  }

  @override
  String reportCard_noiseValue(String avg, String worst) {
    return 'moyenne $avg dBm · pire $worst dBm';
  }

  @override
  String reportCard_neighboursValue(int total, int fresh, int gone) {
    return '$total entendus · $fresh nouveaux cette semaine · $gone non entendus cette semaine';
  }

  @override
  String get statusHistory_battery => 'Batterie';

  @override
  String get statusHistory_rssi => 'RSSI';

  @override
  String get statusHistory_snr => 'SNR';

  @override
  String get statusHistory_noiseFloor => 'Bruit de fond';

  @override
  String get statusHistory_errors => 'Erreurs';

  @override
  String get statusHistory_uptime => 'Durée de fonctionnement';

  @override
  String get statusHistory_empty =>
      'Chaque vérification d\'état est enregistrée ici, pour voir l\'évolution de ce répéteur.';

  @override
  String statusHistory_noneInWindow(String metric) {
    return 'Aucune mesure de $metric sur cette période.';
  }

  @override
  String statusHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Graphique $metric, $count mesures, de $low à $high';
  }

  @override
  String statusHistory_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vérifications enregistrées',
      one: '1 vérification enregistrée',
      zero: 'Aucune vérification enregistrée',
    );
    return '$_temp0';
  }

  @override
  String get statusHistory_clear => 'Effacer l\'historique';

  @override
  String get statusHistory_clearTitle =>
      'Effacer l\'historique de ce répéteur ?';

  @override
  String get statusHistory_clearBody =>
      'Les vérifications d\'état et les mesures SNR des voisins de ce répéteur sont supprimées de ce téléphone.';

  @override
  String snrHistory_trendLabel(String name, int count) {
    return 'Tendance SNR de $name, $count mesures. Touchez pour le graphique.';
  }

  @override
  String snrHistory_title(String name) {
    return 'SNR de $name';
  }

  @override
  String get snrHistory_hint =>
      'La qualité de réception du voisin par ce répéteur à chaque demande, gardée sur ce téléphone.';

  @override
  String snrHistory_summary(int count, String low, String avg, String high) {
    return '$count mesures · min $low · moyenne $avg · max $high';
  }

  @override
  String get follow_menu => 'Suivre 15 min';

  @override
  String get follow_menuHint =>
      'Demande sa position toutes les quelques minutes et trace son parcours';

  @override
  String follow_title(String name) {
    return 'Suivi de $name';
  }

  @override
  String get follow_askNow => 'Demander la position maintenant';

  @override
  String follow_fromYou(String distance, String direction, int degrees) {
    return 'À $distance $direction ($degrees°) de vous';
  }

  @override
  String get follow_waiting => 'En attente d\'une position…';

  @override
  String get follow_noOwnPosition =>
      'Votre position est inconnue : distance et cap indisponibles.';

  @override
  String follow_timeLeftLabel(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Environ $minutes minutes restantes',
      one: 'Environ 1 minute restante',
    );
    return '$_temp0';
  }

  @override
  String follow_lastFix(String ago) {
    return 'dernière position $ago';
  }

  @override
  String follow_secondsAgo(int n) {
    return 'il y a $n s';
  }

  @override
  String follow_minutesAgo(int n) {
    return 'il y a $n min';
  }

  @override
  String follow_answers(int answered, int asked) {
    return '$answered/$asked demandes répondues';
  }

  @override
  String follow_points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String get follow_hint =>
      'S\'arrête seul après 15 minutes. Le contact doit autoriser la position dans sa télémétrie, sinon il ne bouge qu\'à ses annonces.';

  @override
  String get follow_stop => 'Arrêter';

  @override
  String get follow_stopped =>
      'Suivi arrêté. Relancez pour demander sa position 15 minutes de plus.';

  @override
  String get follow_start => 'Suivre 15 min';

  @override
  String get follow_you => 'Vous';

  @override
  String get sensorHistory_title => 'Historique du capteur';

  @override
  String get sensorHistory_menuHint =>
      'Graphiques de la dernière heure à la journée, et alertes';

  @override
  String get sensorHistory_readNow => 'Lire maintenant';

  @override
  String get sensorHistory_window1h => '1 h';

  @override
  String get sensorHistory_window6h => '6 h';

  @override
  String get sensorHistory_window24h => '24 h';

  @override
  String get sensorHistory_empty =>
      'Aucune mesure pour l\'instant. Touchez Lire maintenant ou activez les mises à jour en direct ou l\'actualisation auto dans Télémétrie ; chaque mesure est gardée ici une journée.';

  @override
  String sensorHistory_updated(String time) {
    return 'Mis à jour $time';
  }

  @override
  String get sensorHistory_noneInWindow => 'Aucune mesure sur cette période.';

  @override
  String sensorHistory_chartLabel(
    String metric,
    int count,
    String low,
    String high,
  ) {
    return 'Graphique $metric, $count mesures, de $low à $high';
  }

  @override
  String get sensorHistory_noAlert => 'Pas d\'alerte';

  @override
  String sensorHistory_alertWhenAbove(String value) {
    return 'Alerte au-dessus de $value';
  }

  @override
  String sensorHistory_alertWhenBelow(String value) {
    return 'Alerte en dessous de $value';
  }

  @override
  String get sensorHistory_setAlert => 'Alerte…';

  @override
  String get sensorHistory_alertDialogTitle => 'Alerte sur cette valeur';

  @override
  String get sensorHistory_alertDialogHint =>
      'Vous recevez une notification quand une nouvelle mesure franchit une limite. Laissez un champ vide pour ne pas l\'utiliser.';

  @override
  String get sensorHistory_above => 'Au-dessus de';

  @override
  String get sensorHistory_below => 'En dessous de';

  @override
  String get sensorHistory_belowMustBeLower =>
      'Doit être inférieur à la limite haute';

  @override
  String get sensorHistory_removeAlert => 'Supprimer';

  @override
  String get sensorHistory_alertTitle => 'Alerte capteur';

  @override
  String sensorHistory_alertAbove(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name : $what vaut $value, au-dessus de $limit';
  }

  @override
  String sensorHistory_alertBelow(
    String name,
    String what,
    String value,
    String limit,
  ) {
    return '$name : $what vaut $value, en dessous de $limit';
  }

  @override
  String get sensorHistory_unknownNode => 'Un capteur';

  @override
  String get coverageHex_notoryxTitle => 'Carte de couverture NOTORYX';

  @override
  String get coverageHex_notoryxShare =>
      'Partager avec la carte de couverture NOTORYX';

  @override
  String get coverageHex_notoryxShareHint =>
      'Une carte publique de la couverture MeshCore réelle. Rien n’est envoyé avant votre accord.';

  @override
  String get coverageHex_notoryxConsent =>
      'Votre téléphone envoie ce que la radio a entendu dans chaque hexagone (environ 0,9 km) : force du signal, nombre de paquets, répéteurs entendus directement et une tranche de 15 minutes. Il n’envoie jamais votre trace GPS ni votre position exacte. Il envoie aussi les annonces publiques des répéteurs (nom et position) pour que la carte puisse les nommer. Les envois sont signés avec une clé de couverture distincte de votre radio, vous pouvez donc les effacer plus tard.';

  @override
  String get coverageHex_notoryxAnonymousNote =>
      'Les envois anonymes ne peuvent pas être effacés ensuite.';

  @override
  String get coverageHex_mapperName => 'Nom de cartographe (facultatif)';

  @override
  String get coverageHex_mapperNameHint =>
      'Visible uniquement par les membres NOTORYX. Laissez vide pour rester sans nom.';

  @override
  String get coverageHex_shareAction => 'Partager';

  @override
  String get coverageHex_notNow => 'Pas maintenant';

  @override
  String get coverageHex_stopSharing => 'Arrêter le partage';

  @override
  String get coverageHex_eraseUploads => 'Effacer mes envois';

  @override
  String get coverageHex_eraseConfirm =>
      'Supprimer tout ce que ce téléphone a envoyé à la carte de couverture NOTORYX ? Action irréversible.';

  @override
  String coverageHex_erased(String count) {
    return '$count relevés effacés de la carte.';
  }

  @override
  String get coverageHex_eraseFailed =>
      'Effacement impossible. Vérifiez votre connexion et réessayez.';

  @override
  String get coverageHex_openMap => 'Ouvrir la carte de couverture';

  @override
  String get coverageHex_trimDrives =>
      'Masquer le début et la fin de chaque trajet';

  @override
  String get coverageHex_trimDrivesHint =>
      'Les 2 premiers et 2 derniers hexagones de chaque session restent sur ce téléphone, pour que les cartes ne montrent pas où vous habitez ou vous garez.';

  @override
  String get fleet_title => 'Flotte';

  @override
  String get fleet_toolSubtitle =>
      'État, tendances et réglages groupés de vos répéteurs';

  @override
  String get fleet_addRepeater => 'Ajouter un répéteur';

  @override
  String get fleet_agoNow => 'à l\'instant';

  @override
  String fleet_agoMinutes(int count) {
    return 'il y a $count min';
  }

  @override
  String fleet_agoHours(int count) {
    return 'il y a $count h';
  }

  @override
  String fleet_agoDays(int count) {
    return 'il y a $count j';
  }

  @override
  String get fleet_alreadyListed => 'Ce répéteur est déjà dans votre flotte.';

  @override
  String fleet_asking(String name) {
    return 'Interrogation de $name…';
  }

  @override
  String get fleet_badAddress =>
      'Saisissez une adresse comme 192.168.1.20 ou 192.168.1.20:8484.';

  @override
  String get fleet_badKey =>
      'Collez la clé publique complète de 64 caractères.';

  @override
  String get fleet_battery => 'Batterie';

  @override
  String get fleet_batteryTrend => 'Batterie (V)';

  @override
  String fleet_bulkApply(int count) {
    return 'Envoyer à $count répéteurs';
  }

  @override
  String get fleet_bulkBadValue =>
      'Cette valeur n\'est pas autorisée pour ce réglage.';

  @override
  String fleet_bulkChange(String current, String target) {
    return '$current → $target';
  }

  @override
  String fleet_bulkConfirmBody(String setting, String value, int count) {
    return 'Régler $setting sur $value sur $count répéteurs ? Chaque envoi passe par radio, à au moins 20 secondes d\'intervalle.';
  }

  @override
  String get fleet_bulkConfirmTitle => 'Modifier les répéteurs ?';

  @override
  String get fleet_bulkIntro =>
      'Choisissez un réglage et une valeur. Les valeurs actuelles sont lues d\'abord ; rien ne change avant votre confirmation.';

  @override
  String get fleet_bulkPreview => 'Ce qui changerait';

  @override
  String get fleet_bulkRead => 'Lire les valeurs actuelles';

  @override
  String get fleet_bulkRepeaters => 'Répéteurs';

  @override
  String fleet_bulkSame(String target) {
    return 'Déjà $target';
  }

  @override
  String get fleet_bulkSend => 'Envoyer';

  @override
  String get fleet_bulkSetting => 'Réglage';

  @override
  String get fleet_bulkTitle => 'Réglages groupés';

  @override
  String get fleet_bulkValue => 'Nouvelle valeur';

  @override
  String fleet_days(int count) {
    return '$count j';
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
      'Aucun répéteur pour l\'instant. Touchez + pour en ajouter un à vous.';

  @override
  String get fleet_errorLogin => 'Connexion refusée';

  @override
  String get fleet_errorNoContact => 'Absent des contacts de la radio';

  @override
  String get fleet_errorOther => 'Échec';

  @override
  String get fleet_errorTimeout => 'Pas de réponse';

  @override
  String get fleet_firmware => 'Firmware';

  @override
  String get fleet_heardRepeaters => 'Répéteurs entendus';

  @override
  String get fleet_lastHeard => 'Dernière écoute';

  @override
  String fleet_lastPollFailed(String reason, String when) {
    return 'Dernière interrogation : $reason, $when';
  }

  @override
  String get fleet_lastSnr => 'Dernier SNR';

  @override
  String get fleet_name => 'Nom';

  @override
  String get fleet_needsRadio => 'Connectez une radio pour interroger.';

  @override
  String get fleet_neighbours => 'Voisins';

  @override
  String get fleet_noHeard => 'Aucun répéteur entendu hors de votre flotte.';

  @override
  String get fleet_noHistory => 'Aucune mesure sur cette période.';

  @override
  String get fleet_noiseFloor => 'Bruit de fond';

  @override
  String get fleet_noiseTrend => 'Bruit de fond (dBm)';

  @override
  String get fleet_password => 'Mot de passe admin';

  @override
  String get fleet_passwordHint =>
      'Conservé dans le stockage sécurisé de ce téléphone. Il n\'est envoyé qu\'au répéteur, par radio.';

  @override
  String get fleet_passwordOptional => 'Mot de passe admin (facultatif)';

  @override
  String get fleet_passwordSaved => 'Mot de passe mis à jour';

  @override
  String get fleet_pasteKey => 'Ou collez une clé';

  @override
  String get fleet_pollAll => 'Tout interroger';

  @override
  String fleet_pollHint(int seconds) {
    return 'Un répéteur à la fois, à $seconds s d\'intervalle, pour économiser le temps d\'antenne.';
  }

  @override
  String get fleet_pollNow => 'Interroger maintenant';

  @override
  String fleet_progress(int done, int total) {
    return '$done sur $total';
  }

  @override
  String get fleet_publicKey => 'Clé publique';

  @override
  String get fleet_remove => 'Retirer de la flotte';

  @override
  String fleet_removeBody(String name) {
    return 'Retirer $name, son historique et son mot de passe de ce téléphone ?';
  }

  @override
  String get fleet_removeTitle => 'Retirer le répéteur ?';

  @override
  String get fleet_stationAddress => 'Adresse de la station';

  @override
  String get fleet_statusFirmwareBehind => 'Firmware en retard';

  @override
  String get fleet_statusHealthy => 'En forme';

  @override
  String get fleet_statusLowBattery => 'Batterie faible';

  @override
  String get fleet_statusQuiet => 'Silencieux';

  @override
  String get fleet_statusUnknown => 'Non interrogé';

  @override
  String get fleet_stop => 'Arrêter';

  @override
  String get fleet_sync => 'Synchroniser';

  @override
  String fleet_syncDone(int count) {
    return 'Synchronisé : $count nouvelles mesures.';
  }

  @override
  String get fleet_syncFailed => 'Impossible de joindre la station.';

  @override
  String get fleet_syncHint =>
      'Copie l\'historique d\'une station NOTORYX Ops de votre réseau. Lecture seule ; les mots de passe ne quittent jamais ce téléphone.';

  @override
  String get fleet_syncSignIn =>
      'La station demande une connexion. La synchronisation fonctionne avec les stations sans comptes.';

  @override
  String get fleet_syncStation => 'Synchroniser depuis une station';

  @override
  String get fleet_uptime => 'Durée de fonctionnement';

  @override
  String fleet_uptimeDays(int days, int hours) {
    return '$days j $hours h';
  }

  @override
  String fleet_uptimeHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get fleet_waiting => 'En attente…';

  @override
  String get contacts_fullWarning =>
      'La liste de contacts de cette radio est pleine : elle ne peut plus ajouter de nouveaux nœuds. Supprimez des contacts pour faire de la place.';

  @override
  String get analyzer_missedChat => 'Messages manqués via CoreScope';

  @override
  String get analyzer_missedChatHint =>
      'Affiche les messages de canal de votre zone que votre radio n\'a pas entendus, lus depuis cet analyseur. Seuls les canaux rejoints apparaissent. Rien de votre radio n\'est envoyé.';

  @override
  String get analyzer_area => 'Zone';

  @override
  String get analyzer_areaAll => 'Tout le serveur';

  @override
  String get analyzer_areaHint =>
      'Codes de région séparés par des virgules, par exemple ORD ou ORD,MDW. Laissez vide pour tout ce que ce serveur entend.';

  @override
  String get analyzer_areaInvalid =>
      'Utilisez des codes de 3 ou 4 lettres séparés par des virgules';

  @override
  String get analyzer_missedChatOffline =>
      'Impossible de joindre l\'analyseur pour le moment';

  @override
  String get channels_viaCoreScope => 'via CoreScope';

  @override
  String get channels_viaCoreScopeSemantics =>
      'Reçu via CoreScope, non entendu par votre radio';

  @override
  String get channelPath_sourceCoreScope => 'CoreScope';

  @override
  String get channelPath_viaCoreScopeNoRfPath =>
      'Ce message vient d\'un analyseur CoreScope. Votre radio ne l\'a pas entendu, il n\'y a donc pas de chemin radio depuis votre radio.';

  @override
  String get bookmarks_title => 'Favoris';

  @override
  String get bookmarks_add => 'Ajouter aux favoris';

  @override
  String get bookmarks_remove => 'Retirer des favoris';

  @override
  String get bookmarks_added => 'Ajouté aux favoris';

  @override
  String get bookmarks_removed => 'Retiré des favoris';

  @override
  String get bookmarks_share => 'Partager les favoris';

  @override
  String get bookmarks_filterAll => 'Tous';

  @override
  String get bookmarks_filterDirect => 'Directs';

  @override
  String get bookmarks_filterChannels => 'Canaux';

  @override
  String get bookmarks_empty => 'Aucun favori pour l\'instant';

  @override
  String get bookmarks_emptyHint =>
      'Appuyez longuement sur un message et choisissez « Ajouter aux favoris » pour le garder ici, même après avoir vidé la discussion.';

  @override
  String get manualTrace_menuItem => 'Traçage de chemin par hachages';

  @override
  String get manualTrace_inputLabel => 'Hachages des répéteurs';

  @override
  String manualTrace_helper(String example) {
    return 'Exemple : $example. Séparez par des virgules ou des espaces.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Sauts ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nœud inconnu';

  @override
  String get manualTrace_run => 'Lancer le traçage de chemin';

  @override
  String get manualTrace_notConnected =>
      'Connectez-vous à une radio pour lancer une trace';

  @override
  String get manualTrace_errorInvalidHex =>
      'Seuls les caractères hexadécimaux (0-9, A-F) sont autorisés';

  @override
  String get manualTrace_errorOddLength =>
      'Chaque hachage doit avoir un nombre pair de caractères hexadécimaux, correspondant à la taille du saut';

  @override
  String get manualTrace_errorMixedWidths =>
      'Tous les hachages doivent avoir la même longueur';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Les hachages doivent faire 1, 2 ou 3 octets (2, 4 ou 6 caractères hexadécimaux)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Le chemin est trop long (maximum $max octets)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Trop de sauts à tracer en une seule requête. Retirez des sauts ou choisissez « Tel que saisi ».';

  @override
  String get manualTrace_roundTrip => 'Aller-retour';

  @override
  String get manualTrace_asEntered => 'Tel que saisi';

  @override
  String get manualTrace_roundTripHint =>
      'La trace passe par ces sauts et revient par le même chemin.';

  @override
  String get manualTrace_asEnteredHint =>
      'La trace suit exactement ces sauts. Ajoutez vous-même les sauts du retour.';

  @override
  String get manualTrace_menuHint =>
      'Saisissez les hachages des relais et tracez ce chemin, sans GPS';

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Ce que voient les destinataires';

  @override
  String get imageSend_preparingPreview => 'Préparation de l\'aperçu…';

  @override
  String get imageSend_tryAnother => 'Essayer une autre version';

  @override
  String get imageSend_versionsHint =>
      'Chaque version est reconstruite un peu différemment. Choisissez celle qui ressemble le plus à votre photo.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquets',
      one: '1 paquet',
    );
    return '$_temp0';
  }

  @override
  String imageSend_echoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count relais ont transmis chaque partie',
      one: '1 relais a transmis chaque partie',
    );
    return '$_temp0';
  }

  @override
  String get tcpFound_title => 'SUR CE RÉSEAU';

  @override
  String get tcpFound_searching => 'Recherche de radios sur ce Wi-Fi…';

  @override
  String get tcpFound_failed => 'Impossible de rechercher sur ce réseau';

  @override
  String get tcpFound_hint =>
      'Les radios avec un firmware compagnon Wi-Fi qui s\'annoncent apparaissent ici. Sinon, saisissez l\'adresse ci-dessous.';

  @override
  String get tak_title => 'Partager avec TAK';

  @override
  String get tak_toolHint =>
      'Afficher les nœuds du maillage sur la carte d\'ATAK, iTAK ou WinTAK';

  @override
  String get tak_intro =>
      'Envoie toutes les 30 secondes les positions de cette radio et des nœuds entendus le dernier jour à une application TAK, pour qu\'ils apparaissent sur sa carte. Peut aussi afficher sur la carte de cette app ce que signale votre application TAK.';

  @override
  String get tak_enable => 'Envoyer à TAK';

  @override
  String get tak_off => 'Désactivé';

  @override
  String tak_lastSent(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points envoyés à $time',
      one: '1 point envoyé à $time',
    );
    return '$_temp0';
  }

  @override
  String tak_error(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String get tak_unsupported => 'Indisponible dans la version web';

  @override
  String get tak_target => 'ENVOYER À';

  @override
  String get tak_host => 'Adresse';

  @override
  String get tak_port => 'Port UDP';

  @override
  String get tak_targetHint =>
      '127.0.0.1 port 4242 correspond à ATAK sur ce téléphone. Pour un autre appareil, utilisez son adresse et son port d\'entrée UDP. Désactivez l\'envoi pour les modifier.';

  @override
  String get tak_badTarget => 'Saisissez une adresse et un port de 1 à 65535';

  @override
  String get tak_consentTitle => 'Envoyer les positions des nœuds ?';

  @override
  String tak_consentBody(String target) {
    return 'Les noms et positions de cette radio et des nœuds entendus seront envoyés, non chiffrés, à $target toutes les 30 secondes jusqu\'à désactivation. Envoyez-les uniquement à une application TAK de confiance.';
  }

  @override
  String get tak_consentAgree => 'Envoyer';

  @override
  String get chat_deliveredRouted => 'routé';

  @override
  String get chat_deliveredFlood => 'inondation';

  @override
  String get coords_showOnMap => 'Afficher sur la carte';

  @override
  String get coords_openInMapsApp => 'Ouvrir dans l\'app de cartes';

  @override
  String get contactsSettings_autoAddMaxHopsTitle =>
      'Ajouter automatiquement seulement les nœuds proches';

  @override
  String get contactsSettings_autoAddMaxHopsNoLimit => 'Aucune limite de sauts';

  @override
  String get contactsSettings_autoAddMaxHopsDirect =>
      'Directs uniquement (0 saut)';

  @override
  String contactsSettings_autoAddMaxHopsValue(int count) {
    return 'Jusqu\'à $count sauts';
  }

  @override
  String get chat_retryByFlood => 'essai par inondation';

  @override
  String get botCmd_signal =>
      'Répond avec le signal (SNR) de réception du message et le nombre de sauts.';

  @override
  String get botUi_allowLocation => 'Autoriser les réponses where et dist';

  @override
  String get botUi_locationHint =>
      'where envoie les coordonnées annoncées de la radio ; dist indique à l\'expéditeur à quelle distance et dans quelle direction il se trouve. Messages directs seulement, jamais dans les canaux. La position peut être ancienne. Désactivé par défaut.';

  @override
  String get appSettings_notificationPreview => 'Aperçu des messages';

  @override
  String get appSettings_notificationPreviewFull =>
      'Afficher l\'expéditeur et le message';

  @override
  String get appSettings_notificationPreviewLockScreen =>
      'Masquer sur l\'écran verrouillé';

  @override
  String get appSettings_notificationPreviewHidden =>
      'Masquer l\'expéditeur et le message';

  @override
  String get appSettings_notificationPreviewNote =>
      'Les alertes SOS, de pointage et d\'urgence s\'affichent toujours en entier. Sur iPhone et Mac, l\'écran verrouillé suit les réglages de notifications du système.';

  @override
  String get notification_hiddenTitle => 'Nouveau message';

  @override
  String get notification_hiddenBody => 'Ouvrez l\'app pour le lire.';

  @override
  String get update_check => 'Rechercher des mises à jour';

  @override
  String get update_checking => 'Vérification…';

  @override
  String get update_upToDate => 'Vous avez la dernière version.';

  @override
  String update_available(String version) {
    return 'La version $version est disponible.';
  }

  @override
  String get update_open => 'Ouvrir la page de téléchargement';

  @override
  String get update_failed =>
      'Vérification impossible. Réessayez une fois en ligne.';

  @override
  String get privacy_netUpdates =>
      'Mises à jour : quand vous touchez Rechercher des mises à jour, la liste des versions du dépôt de versions GitLab de cette app.';

  @override
  String get homeQuick_announce => 'Annoncer';

  @override
  String gettingStarted_title(int done) {
    return 'Premiers pas : $done sur 3';
  }

  @override
  String get gettingStarted_connect => 'Connectez votre radio';

  @override
  String get gettingStarted_channels => 'Rejoignez les canaux locaux';

  @override
  String get gettingStarted_test => 'Envoyez un message de test';

  @override
  String tools_showAll(int count) {
    return 'Afficher tous les outils ($count de plus)';
  }

  @override
  String get tools_showFewer => 'Afficher moins d\'outils';

  @override
  String get gettingStarted_teamCode =>
      'Vous avez un code de configuration d\'équipe ? Scannez-le';

  @override
  String get ant_keep => 'Garder cet emplacement pour comparer';

  @override
  String get ant_compareTitle => 'Emplacements comparés, le meilleur d\'abord';

  @override
  String get ant_compareClear => 'Effacer';

  @override
  String get ant_best => 'Meilleur';

  @override
  String ant_spotLine(String label, int percent, String km) {
    return 'Emplacement $label : utilisable sur $percent% de la zone, jusqu\'à $km km';
  }

  @override
  String get messages_noneUnread => 'Vous êtes à jour.';

  @override
  String pathTrace_nameHopTitle(String id) {
    return 'Nommer le répéteur $id';
  }

  @override
  String get pathTrace_nameHopHint =>
      'Cette appli n\'a pas entendu l\'annonce de ce répéteur et ne connaît que son ID court. Donnez-lui un nom que vous reconnaîtrez. Le nom reste sur cet appareil et ne sert que lorsque l\'ID ne correspond à aucun nœud connu.';

  @override
  String get pathTrace_nameHopLabel => 'Nom';

  @override
  String get pathTrace_nameHopClear => 'Retirer le nom';

  @override
  String get pathTrace_tapToName => 'Toucher pour nommer';

  @override
  String get messages_pin => 'Épingler';

  @override
  String get messages_unpin => 'Désépingler';

  @override
  String get messages_pinned => 'Épinglé';

  @override
  String get messages_markRead => 'Marquer comme lu';

  @override
  String messages_draft(String text) {
    return 'Brouillon : $text';
  }

  @override
  String get messages_inMessages => 'Dans les messages';

  @override
  String get gdfu_title => 'Mise à jour du firmware par radio';

  @override
  String get gdfu_toolSubtitle =>
      'Mettre à jour un relais via LoRa avec un proxy GDFU';

  @override
  String get gdfu_intro =>
      'Envoie un nouveau firmware à un relais nRF52840 par voie radio. Il vous faut un proxy GDFU (un Heltec V3 avec le firmware proxy GDFU) près du relais, et le relais doit avoir le bootloader GDFU pour la même bande.';

  @override
  String get gdfu_proxyTitle => 'Proxy';

  @override
  String get gdfu_findProxy => 'Rechercher le proxy';

  @override
  String get gdfu_searching => 'Recherche…';

  @override
  String get gdfu_proxyHint =>
      'Allumez le proxy et gardez-le à portée Bluetooth de ce téléphone.';

  @override
  String gdfu_proxyFirmware(String version) {
    return 'Firmware du proxy $version';
  }

  @override
  String get gdfu_band => 'Bande';

  @override
  String gdfu_txPower(int dbm) {
    return 'Puissance d\'émission : $dbm dBm';
  }

  @override
  String get gdfu_txPowerHint =>
      'Le relais utilise la même puissance pendant la mise à jour. Respectez les limites de votre bande et de votre licence.';

  @override
  String gdfu_settingFailed(String reason) {
    return 'Le proxy n\'a pas accepté la modification : $reason';
  }

  @override
  String get gdfu_firmwareTitle => 'Firmware';

  @override
  String get gdfu_chooseFile => 'Choisir un fichier de firmware (.zip)';

  @override
  String gdfu_packageApp(String size) {
    return 'Application, $size KB';
  }

  @override
  String gdfu_packageBootloader(String size) {
    return 'Bootloader, $size KB';
  }

  @override
  String gdfu_badFile(String reason) {
    return 'Ce fichier ne peut pas être envoyé : $reason';
  }

  @override
  String get gdfu_removesRadioDfu =>
      'Ce bootloader supprimerait les mises à jour par radio du relais, l\'app ne l\'enverra donc pas.';

  @override
  String get gdfu_repeatersTitle => 'Relais prêts pour une mise à jour';

  @override
  String get gdfu_bootloaderHint =>
      'Mettez le relais en mode mise à jour : connectez-vous-y et envoyez start ota depuis sa ligne de commande. Il apparaît ici en 10 secondes environ.';

  @override
  String get gdfu_noRepeaters =>
      'Aucun relais en mode mise à jour pour l\'instant.';

  @override
  String get gdfu_unknownBoard => 'Carte inconnue';

  @override
  String get gdfu_otherBand => 'sur une autre bande';

  @override
  String get gdfu_start => 'Lancer la mise à jour';

  @override
  String get gdfu_confirmTitle => 'Mettre à jour ce relais ?';

  @override
  String get gdfu_confirmBody =>
      'Gardez cet écran ouvert et le téléphone près du proxy jusqu\'à la fin. Cela peut prendre plusieurs minutes.';

  @override
  String get gdfu_phaseChecking => 'Vérification du proxy';

  @override
  String get gdfu_phaseSelecting => 'Contact avec le relais';

  @override
  String get gdfu_phaseStarting =>
      'Attente de l\'effacement de l\'ancien firmware du relais';

  @override
  String get gdfu_phaseSending => 'Envoi du firmware';

  @override
  String get gdfu_phaseFinishing => 'Finalisation';

  @override
  String get gdfu_phaseVerifying => 'Vérification du redémarrage du relais';

  @override
  String gdfu_progressBytes(String done, String total) {
    return '$done sur $total KB';
  }

  @override
  String get gdfu_keepOpen =>
      'Gardez cet écran ouvert jusqu\'à la fin de la mise à jour.';

  @override
  String get gdfu_success =>
      'Mise à jour terminée. Le relais a redémarré avec le nouveau firmware.';

  @override
  String gdfu_failed(String reason) {
    return 'Échec de la mise à jour : $reason';
  }

  @override
  String get gdfu_cancelled => 'Mise à jour annulée.';

  @override
  String get quietRadio_setting => 'Alerte de radio silencieuse';

  @override
  String get quietRadio_settingHint =>
      'Avertir quand la radio connectée n’entend rien pendant un moment';

  @override
  String quietRadio_minutes(int count) {
    return 'Après $count min';
  }

  @override
  String get quietRadio_title => 'Votre radio est devenue silencieuse';

  @override
  String quietRadio_body(int minutes) {
    return 'Rien entendu depuis $minutes min. Elle ne reçoit peut-être plus, ou le réseau est calme. Ouvrez l’appli pour vérifier.';
  }

  @override
  String get regionsCard_read => 'Lire les régions';

  @override
  String get regionsCard_hint =>
      'Le répéteur ignore les messages diffusés par inondation pour toute région désactivée.';

  @override
  String get regionsCard_unscoped => '* (sans région)';

  @override
  String get regionsCard_home => 'Région d’origine';

  @override
  String get regionsCard_apply => 'Appliquer';

  @override
  String get regionsCard_revert => 'Rétablir';

  @override
  String get regionsCard_outOfPlace =>
      'La liste était trop longue pour une seule réponse ; certaines régions ne sont pas à leur place.';

  @override
  String get regionsCard_incomplete =>
      'La liste du répéteur a été tronquée. Il manque peut-être des régions ici.';

  @override
  String get regionsCard_noReply => 'Pas de réponse du répéteur.';

  @override
  String get regionsCard_unsupported =>
      'Ce répéteur n’a pas renvoyé de liste de régions. Son firmware est peut-être trop ancien, ou vous n’êtes pas connecté en tant qu’administrateur.';

  @override
  String regionsCard_notChanged(String region) {
    return 'Impossible de confirmer le changement pour $region. Actualisez pour voir son état actuel.';
  }

  @override
  String get regionsCard_notSaved =>
      'Modifié, mais pas enregistré. Le changement sera perdu si le répéteur redémarre. Touchez Appliquer pour réessayer.';

  @override
  String get linkSilent_status => 'Connectée mais silencieuse';

  @override
  String linkSilent_body(String name, String time) {
    return '$name est toujours connectée, mais n\'a rien envoyé depuis $time et ne répond pas. Ce n\'est pas la même chose que déconnectée : la liaison est active, mais rien ne passe.';
  }

  @override
  String linkSilent_bodyNoTime(String name) {
    return '$name est toujours connectée, mais ne répond pas. Ce n\'est pas la même chose que déconnectée : la liaison est active, mais rien ne passe.';
  }

  @override
  String get linkSilent_reconnect => 'Reconnecter';

  @override
  String get linkSilent_setting => 'Contrôle de liaison silencieuse';

  @override
  String get linkSilent_settingHint =>
      'Quand une radio connectée n\'envoie rien à l\'app pendant cette durée, l\'app l\'interroge. Si elle ne répond pas, elle s\'affiche comme connectée mais silencieuse.';

  @override
  String get checkIn_labelNeedHelp => 'Besoin d\'aide';

  @override
  String get checkIn_labelPickMeUp => 'Venez me chercher';

  @override
  String get fieldOps_kindSweep => 'Appel général';

  @override
  String get sweep_title => 'Appel général : tout va bien ?';

  @override
  String get sweep_hint =>
      'Interroge tous les contacts de sortie en même temps, puis montre qui a répondu et qui n\'a pas répondu.';

  @override
  String get sweep_ask => 'Demander à tous';

  @override
  String get sweep_askAgain => 'Demander à ceux qui n\'ont pas répondu';

  @override
  String get sweep_clear => 'Effacer';

  @override
  String get sweep_confirmTitle => 'Demander à tous si tout va bien ?';

  @override
  String sweep_startedAt(String time) {
    return 'Demandé à $time';
  }

  @override
  String sweep_summary(int answered, int total) {
    return '$answered sur $total ont répondu';
  }

  @override
  String get sweep_noAnswer => 'Pas encore de réponse';

  @override
  String sweep_answeredAt(String status, String time) {
    return '$status à $time';
  }

  @override
  String get sweep_replied => 'A répondu';

  @override
  String sweep_requestTitle(String name) {
    return '$name demande : tout va bien ?';
  }

  @override
  String sweep_requestHint(String name) {
    return 'Votre réponse est envoyée uniquement à $name.';
  }

  @override
  String get sweep_dismiss => 'Pas maintenant';

  @override
  String notification_sweepNeedsHelp(String name, String status) {
    return '$name a répondu : $status';
  }

  @override
  String get appLock_pinTitle => 'PIN de déverrouillage';

  @override
  String get appLock_pinOn =>
      'Activé. L\'écran de verrouillage accepte aussi ce PIN.';

  @override
  String get appLock_pinOff =>
      'Désactivé. Ajoutez un PIN pour déverrouiller en le saisissant.';

  @override
  String get appLock_pinNeedsLock =>
      'Activez d\'abord le verrouillage de l\'app.';

  @override
  String get appLock_pinSet => 'Définir le PIN';

  @override
  String get appLock_pinChange => 'Modifier le PIN';

  @override
  String get appLock_pinField => 'PIN';

  @override
  String get appLock_pinRepeat => 'Répétez le PIN';

  @override
  String get appLock_pinRule => 'Utilisez 4 à 8 chiffres.';

  @override
  String get appLock_pinMismatch => 'Les deux PIN ne correspondent pas.';

  @override
  String get appLock_pinSameAsOther =>
      'Choisissez un PIN différent de votre autre PIN.';

  @override
  String get appLock_pinWrong => 'PIN incorrect.';

  @override
  String appLock_pinBlocked(int seconds) {
    return 'Trop de tentatives. Attendez $seconds secondes.';
  }

  @override
  String get appLock_pinUnlock => 'Déverrouiller avec le PIN';

  @override
  String get duress_title => 'PIN de contrainte';

  @override
  String get duress_off =>
      'Désactivé. Un second PIN qui ouvre l\'app et alerte discrètement votre équipe.';

  @override
  String get duress_on => 'Activé';

  @override
  String get duress_intro =>
      'Si quelqu\'un vous force à ouvrir l\'app, saisissez ce PIN à la place du vôtre. L\'app s\'ouvre comme d\'habitude et alerte votre équipe en arrière-plan. Rien à l\'écran ne le montre.';

  @override
  String get duress_set => 'Définir le PIN de contrainte';

  @override
  String get duress_change => 'Modifier le PIN de contrainte';

  @override
  String get duress_needsPin => 'Définissez d\'abord un PIN de déverrouillage.';

  @override
  String get duress_actionTitle => 'Ce qui est envoyé';

  @override
  String get duress_actionSos => 'SOS';

  @override
  String get duress_actionSosHint =>
      'Envoie votre SOS avec votre position à vos destinataires SOS et le répète. La bannière SOS reste masquée.';

  @override
  String get duress_actionMessage => 'Mon propre message';

  @override
  String get duress_actionMessageHint =>
      'Envoie une fois le texte ci-dessous à vos destinataires SOS.';

  @override
  String get duress_messageLabel => 'Message';

  @override
  String get duress_messageDefault =>
      'J\'ai besoin d\'aide. Ne répondez pas à ce message.';

  @override
  String duress_recipients(String names) {
    return 'Envoyé à : $names';
  }

  @override
  String get duress_noRecipients =>
      'Vous n\'avez pas encore de destinataires SOS. Choisissez d\'abord des contacts de sortie ou un canal SOS, sinon le PIN de contrainte n\'alerte personne.';

  @override
  String get duress_limits =>
      'Connaissez les limites. Il faut une radio connectée. Les réponses de votre équipe arrivent toujours comme des messages et des notifications ordinaires. Pour arrêter un SOS masqué, verrouillez l\'app et déverrouillez-la avec votre propre PIN. La bannière SOS s\'affiche alors et vous pouvez l\'arrêter comme d\'habitude.';

  @override
  String get tak_receiveSection => 'RECEVOIR DE TAK';

  @override
  String get tak_receiveEnable => 'Afficher les contacts TAK sur la carte';

  @override
  String tak_receiveListening(int port) {
    return 'Écoute sur le port UDP $port. Rien entendu pour l\'instant.';
  }

  @override
  String tak_receiveStatus(int count, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sur la carte, dernière réception à $time',
      one: '1 sur la carte, dernière réception à $time',
    );
    return '$_temp0';
  }

  @override
  String tak_receiveError(String error) {
    return 'Écoute impossible : $error';
  }

  @override
  String get tak_receivePort => 'Écouter sur le port UDP';

  @override
  String get tak_receiveHint =>
      'Dans votre application TAK, ajoutez une sortie qui envoie vers cet appareil sur ce port. Sur le même téléphone, utilisez 127.0.0.1. Toute personne sur le même réseau peut envoyer des marqueurs ici et ils ne sont pas vérifiés, alors n\'activez ceci que sur un réseau de confiance. Rien de ce qui est reçu n\'est envoyé sur le maillage. Désactivez la réception pour changer le port.';

  @override
  String get tak_badReceivePort => 'Saisissez un port entre 1024 et 65535';

  @override
  String get tak_markerKindContact => 'Contact TAK';

  @override
  String get tak_markerKindMarker => 'Marqueur TAK';

  @override
  String tak_markerHeard(String time) {
    return 'Signalé à $time';
  }

  @override
  String get tak_markerSource =>
      'Provient d\'une application TAK. Non vérifié.';

  @override
  String lookalike_title(String trusted) {
    return 'Le nom ressemble à $trusted';
  }

  @override
  String lookalike_body(String name, String trusted) {
    return '$name est une autre radio que $trusted, mais son nom est presque identique. N\'importe qui peut choisir n\'importe quel nom : vérifiez auprès du propriétaire avant de faire confiance.';
  }

  @override
  String sos_repeatsEnded(int sends) {
    return 'Envoyé $sends fois. Répétitions terminées ; pas encore de réponse.';
  }

  @override
  String sos_nextRepeatAt(int sends, String time) {
    return 'Envoyé $sends fois. Prochain à $time. Se répète jusqu’à ce que quelqu’un réponde ou que vous l’arrêtiez.';
  }

  @override
  String get safety_beaconSos => 'SOS';

  @override
  String get safety_beaconDrill =>
      'Exercice SOS. Simple entraînement, pas une urgence réelle.';

  @override
  String get safety_beaconAllClear => 'Fin d’alerte SOS';

  @override
  String safety_beaconPosition(String position) {
    return 'Position $position';
  }

  @override
  String get duress_limitsSignature =>
      'Sur un canal, un SOS caché part sans la signature que porte un SOS normal. Une personne qui vérifie les signatures pourrait les distinguer.';
}
