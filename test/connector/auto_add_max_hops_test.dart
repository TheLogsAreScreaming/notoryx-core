import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('hop limit wire value', () {
    test('no limit is 0 and N hops is N + 1', () {
      expect(autoAddMaxHopsToWire(null), 0);
      expect(autoAddMaxHopsToWire(0), 1);
      expect(autoAddMaxHopsToWire(3), 4);
      expect(autoAddMaxHopsToWire(99), 64);
    });

    test('round trips', () {
      expect(autoAddMaxHopsFromWire(0), isNull);
      for (final hops in [0, 1, 5, 32, 63]) {
        expect(autoAddMaxHopsFromWire(autoAddMaxHopsToWire(hops)), hops);
      }
    });
  });

  group('set frame', () {
    Iterable<int> frame({int? wire}) => buildSetAutoAddConfigFrame(
      autoAddChat: true,
      autoAddRepeater: false,
      autoAddRoomServer: false,
      autoAddSensor: false,
      overwriteOldest: false,
      maxHopsWire: wire,
    );

    test('leaves the hop byte off so old callers keep the stored limit', () {
      expect(frame(), [cmdSetAutoAddConfig, autoAddChatFlag]);
    });

    test('appends the hop byte when given', () {
      expect(frame(wire: 4), [cmdSetAutoAddConfig, autoAddChatFlag, 4]);
    });
  });

  group('config reply', () {
    test('reads the hop byte from newer firmware', () {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest([respCodeAutoAddConfig, autoAddChatFlag, 3]);
      expect(connector.autoAddUsers, isTrue);
      expect(connector.autoAddMaxHopsWire, 3);
    });

    test('reports no hop support for older firmware', () {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest([respCodeAutoAddConfig, autoAddChatFlag]);
      expect(connector.autoAddMaxHopsWire, isNull);
    });
  });
}
