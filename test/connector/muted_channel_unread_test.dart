import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

Channel _channel(int i, String tag, int unread) => Channel(
  index: i,
  name: '#$tag',
  psk: Channel.derivePskFromHashtag(tag),
  unreadCount: unread,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MeshCoreConnector radio;
  late AppSettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    settings = AppSettingsService();
    await settings.loadSettings();
    radio = MeshCoreConnector()
      ..debugUseChannelStore('ab' * 32, settings)
      ..debugSetChannels([
        _channel(0, 'public', 7),
        _channel(1, 'local', 3),
        Channel(index: 2, name: '', psk: Channel.derivePskFromHashtag('x'))
          ..unreadCount = 2,
      ]);
    await radio.loadUnreadState();
  });
  tearDown(() => radio.dispose());

  test('every channel counts while nothing is muted', () {
    expect(radio.getTotalChannelsUnreadCount(), 12);
    expect(radio.getTotalUnreadCount(), 12);
  });

  test('a muted channel no longer adds to the unread totals', () async {
    await settings.muteChannel('#public');
    expect(radio.getTotalChannelsUnreadCount(), 5);
    expect(radio.getTotalUnreadCount(), 5);
    // Its own count is kept, for its row.
    expect(radio.getUnreadCountForChannelIndex(0), 7);

    await settings.unmuteChannel('#public');
    expect(radio.getTotalChannelsUnreadCount(), 12);
  });

  test('an unnamed channel muted by its shown name is muted', () async {
    await settings.muteChannel('Channel 2');
    expect(
      radio.isChannelMuted(radio.channels.firstWhere((c) => c.index == 2)),
      isTrue,
    );
    expect(radio.getTotalChannelsUnreadCount(), 10);
  });

  test('muting tells listening screens to rebuild', () async {
    // The connector batches change notices over a short window, so let the
    // setup's notice go out and wait past the window after each change.
    Future<void> settle() =>
        Future<void>.delayed(const Duration(milliseconds: 150));
    await settle();
    var rebuilds = 0;
    radio.addListener(() => rebuilds++);
    await settings.muteChannel('#local');
    await settle();
    expect(rebuilds, 1);
    // A settings change that isn't about muting doesn't.
    await settings.setSeasonalHolidays(false);
    await settle();
    expect(rebuilds, 1);
  });
}
