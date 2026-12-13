import 'dart:typed_data';

import 'package:gdfu_client/gdfu_client.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  // 3001 bytes: not a multiple of 192 or 4, so the last chunk is padded.
  final image = List<int>.generate(3001, (i) => (i * 7) & 0xff);
  final package = FirmwarePackage.parse(appPackage(image: image));

  Future<DiscoveredTarget> firstTarget(GdfuProxy proxy) async =>
      (await proxy.readTargets()).single;

  DfuSession session(FakeProxy fake, DiscoveredTarget target) => DfuSession(
        proxy: GdfuProxy(fake),
        target: target,
        package: package,
        timeouts: fastTimeouts,
      );

  test('happy path sends init, padded image and the right commands', () async {
    final fake = FakeProxy();
    final target = await firstTarget(GdfuProxy(fake));
    final s = session(fake, target);
    final phases = <DfuPhase>[];
    s.progress.listen((p) => phases.add(p.phase));

    await s.run();

    expect(fake.violations, isEmpty);
    final padded = [...image, 0xff, 0xff, 0xff];
    expect(fake.received.takeBytes(), [...package.initPacket, ...padded]);

    final ops = fake.commands.map((c) => c[0]).toList();
    expect(ops, [
      GdfuCommand.abort,
      GdfuCommand.selectTarget,
      GdfuCommand.startDfu,
      GdfuCommand.finishDfu,
    ]);
    expect(fake.commands[1], encodeSelectTarget(target.targetId));
    expect(fake.commands[2].sublist(1), encodeStartPacket(appSize: 3001));
    expect(fake.commands[3], [GdfuCommand.finishDfu]);

    expect(phases.first, DfuPhase.checking);
    expect(
        phases,
        containsAllInOrder([
          DfuPhase.selecting,
          DfuPhase.starting,
          DfuPhase.init,
          DfuPhase.streaming,
          DfuPhase.finishing,
          DfuPhase.verifying,
          DfuPhase.success,
        ]));
  });

  test('profile mismatch fails before touching the target', () async {
    final fake = FakeProxy(profileId: 1);
    final target = await firstTarget(GdfuProxy(fake));
    await expectLater(
        session(fake, target).run(),
        throwsA(isA<GdfuException>()
            .having((e) => e.message, 'message', contains('profile'))));
    expect(fake.commands.where((c) => c[0] == GdfuCommand.startDfu), isEmpty);
  });

  test('a target that stopped beaconing fails fast', () async {
    final fake = FakeProxy();
    final target = await firstTarget(GdfuProxy(fake));
    fake.targetLive = false;
    await expectLater(
        session(fake, target).run(),
        throwsA(isA<GdfuException>().having(
            (e) => e.message, 'message', contains('no longer beaconing'))));
  });

  test('rejected START with code 2 is reported as a busy session', () async {
    final fake = FakeProxy(fault: FakeFault.startRejected);
    final target = await firstTarget(GdfuProxy(fake));
    await expectLater(session(fake, target).run(),
        throwsA(isA<GdfuException>().having((e) => e.errorCode, 'code', 14)));
  });

  test('target error mid-stream fails and aborts', () async {
    final fake = FakeProxy(fault: FakeFault.targetErrorMidStream);
    final target = await firstTarget(GdfuProxy(fake));
    final s = session(fake, target);
    DfuProgress? last;
    s.progress.listen((p) => last = p);
    await expectLater(s.run(),
        throwsA(isA<GdfuException>().having((e) => e.errorCode, 'code', 11)));
    expect(fake.commands.last[0], GdfuCommand.abort);
    expect(last?.phase, DfuPhase.failed);
  });

  test('image that falls back to the bootloader is a failure', () async {
    final fake = FakeProxy(fault: FakeFault.bootFallback);
    final target = await firstTarget(GdfuProxy(fake));
    await expectLater(
        session(fake, target).run(),
        throwsA(isA<GdfuException>()
            .having((e) => e.message, 'message', contains('did not start'))));
  });

  test('cancel aborts and throws DfuCancelledException', () async {
    final fake = FakeProxy();
    final target = await firstTarget(GdfuProxy(fake));
    final s = session(fake, target);
    s.progress.listen((p) {
      if (p.phase == DfuPhase.streaming && p.confirmedBytes > 0) s.cancel();
    });
    await expectLater(s.run(), throwsA(isA<DfuCancelledException>()));
    expect(fake.commands.last[0], GdfuCommand.abort);
  });

  test('bootloader without GDFU marker is refused up front', () async {
    final fake = FakeProxy();
    final target = await firstTarget(GdfuProxy(fake));
    final bl = FirmwarePackage(
      kind: PackageKind.bootloader,
      initPacket: Uint8List(4),
      image: Uint8List(64),
      crc16: 0,
      deviceType: 82,
      deviceRevision: 52840,
      applicationVersion: 0,
      bootloaderSize: 64,
    );
    final s = DfuSession(
        proxy: GdfuProxy(fake),
        target: target,
        package: bl,
        timeouts: fastTimeouts);
    await expectLater(s.run(), throwsA(isA<GdfuException>()));
    expect(fake.commands, isEmpty);
  });

  test('proxy profile and TX power writes are read back', () async {
    final fake = FakeProxy();
    final proxy = GdfuProxy(fake);
    // The fake ignores writes to RADIO_CONFIG, so asking for 433 MHz while
    // it stays on 915 must be reported.
    await expectLater(
        proxy.setProfile(GdfuProfile.mhz433), throwsA(isA<GdfuException>()));
  });
}
