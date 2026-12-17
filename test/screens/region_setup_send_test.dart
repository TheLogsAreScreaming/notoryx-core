import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/screens/region_setup_screen.dart';
import 'package:provider/provider.dart';

final _repeater = Contact(
  publicKey: Uint8List.fromList(List.generate(32, (i) => i + 3)),
  name: 'Ridge',
  type: advTypeRepeater,
  pathLength: 1,
  path: Uint8List.fromList([0x11]),
  lastSeen: DateTime.utc(2026),
);

/// Answers every command with OK, as a text message from the repeater.
class _Radio extends MeshCoreConnector {
  final _frames = StreamController<Uint8List>.broadcast();
  final commands = <String>[];

  @override
  bool get isConnected => true;

  @override
  Stream<Uint8List> get receivedFrames => _frames.stream;

  @override
  Future<PathSelection> preparePathForContactSend(Contact contact) async =>
      const PathSelection(pathBytes: [0x11], hopCount: 1, useFlood: false);

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    // [cmd][txt type][attempt][timestamp x4][key prefix x6][text\0]
    final text = utf8.decode(data.sublist(13, data.length - 1));
    commands.add(text.substring(3));
    _frames.add(
      Uint8List.fromList([
        respCodeContactMsgRecvV3,
        ...[0, 0, 0],
        ..._repeater.publicKey.sublist(0, 6),
        0xFF,
        txtTypeCliData,
        ...[0, 0, 0, 0],
        ...utf8.encode('${text.substring(0, 3)}OK'),
      ]),
    );
  }
}

void main() {
  testWidgets('sends every command and reads the replies', (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final radio = _Radio();
    await tester.pumpWidget(
      ChangeNotifierProvider<MeshCoreConnector>.value(
        value: radio,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: RegionSetupScreen(
            repeater: _repeater,
            loadTrees: () async =>
                File('assets/region_trees.json').readAsStringSync(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('region-leaf-us')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ct · Connecticut').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('region-send')));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(minutes: 5));
    await tester.pump();

    expect(radio.commands, [
      'region put usa',
      'region put us-ne usa',
      'region put ct us-ne',
      'region default ct',
      'region save',
    ]);
    expect(find.text('No reply. Stopped here.'), findsNothing);
  });
}
