import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('uses the contact limit the radio reports, up to 510', () {
    final connector = MeshCoreConnector();
    expect(connector.maxContacts, 350);
    // Firmware sends MAX_CONTACTS / 2 in byte 2 of the device info reply.
    connector.handleFrameForTest([respCodeDeviceInfo, 10, 255, 40]);
    expect(connector.maxContacts, 510);
    expect(connector.maxContactsReported, isTrue);
  });

  test('a smaller table is reported as is', () {
    final connector = MeshCoreConnector();
    connector.handleFrameForTest([respCodeDeviceInfo, 10, 100, 8]);
    expect(connector.maxContacts, 200);
  });
}
