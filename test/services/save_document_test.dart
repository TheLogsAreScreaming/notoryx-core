import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/save_document.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SaveDocument', () {
    final calls = <MethodCall>[];
    Object? reply = true;

    setUp(() {
      calls.clear();
      reply = true;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SaveDocument.channel, (call) async {
            calls.add(call);
            if (reply is PlatformException) throw reply! as PlatformException;
            return reply;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SaveDocument.channel, null);
    });

    test('only Android has the save dialog', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(SaveDocument.supported, isTrue);
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(SaveDocument.supported, isFalse);
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(SaveDocument.supported, isFalse);
      debugDefaultTargetPlatformOverride = null;
    });

    test('sends the file path and the suggested name', () async {
      final saved = await SaveDocument.save(
        path: '/cache/bastion-backup-1.json',
        name: 'bastion-backup-2026-12-17.json',
      );
      expect(saved, isTrue);
      expect(calls.single.method, 'save');
      expect(calls.single.arguments, {
        'path': '/cache/bastion-backup-1.json',
        'name': 'bastion-backup-2026-12-17.json',
      });
    });

    test('closing the dialog is not a save', () async {
      reply = false;
      expect(await SaveDocument.save(path: '/a', name: 'b'), isFalse);
      reply = null;
      expect(await SaveDocument.save(path: '/a', name: 'b'), isFalse);
    });

    test('a failed copy throws', () async {
      reply = PlatformException(code: 'save_failed');
      expect(
        SaveDocument.save(path: '/a', name: 'b'),
        throwsA(isA<PlatformException>()),
      );
    });
  });

  group('clearOldBackupFiles', () {
    late Directory dir;

    setUp(() => dir = Directory.systemTemp.createTempSync('bk-test'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('removes earlier backup files and nothing else', () async {
      File('${dir.path}/bastion-backup-1.json').writeAsStringSync('a');
      File('${dir.path}/bastion-backup-2.json').writeAsStringSync('b');
      File('${dir.path}/track.gpx').writeAsStringSync('c');
      File('${dir.path}/bastion-backup-notes.txt').writeAsStringSync('d');
      Directory('${dir.path}/bastion-backup-dir.json').createSync();

      expect(await clearOldBackupFiles(dir), 2);
      final left = dir.listSync().map(
        (e) => e.uri.pathSegments.where((s) => s.isNotEmpty).last,
      );
      expect(
        left,
        unorderedEquals([
          'track.gpx',
          'bastion-backup-notes.txt',
          'bastion-backup-dir.json',
        ]),
      );
    });

    test('a missing folder is fine', () async {
      expect(await clearOldBackupFiles(Directory('${dir.path}/none')), 0);
    });
  });
}
