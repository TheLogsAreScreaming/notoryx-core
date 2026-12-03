import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/bastion_about_screen.dart';
import 'package:meshcore_open/services/update_check_service.dart';

AppVersion v(String s) => AppVersion.tryParse(s)!;

Map<String, Object?> release(String tag, {bool upcoming = false}) => {
  'tag_name': tag,
  'upcoming_release': upcoming,
  '_links': {
    'self': 'https://gitlab.com/notoryx1/notoryx-core-releases/-/releases/$tag',
  },
};

UpdateCheckService serving(Object body, {int status = 200}) =>
    UpdateCheckService(
      client: MockClient((req) async {
        expect(req.url.host, 'gitlab.com');
        return http.Response(jsonEncode(body), status);
      }),
    );

void main() {
  group('AppVersion', () {
    test('reads tags and app versions, ignoring the build number', () {
      expect(v('v10.1.0-rc.36').toString(), '10.1.0-rc.36');
      expect(v('10.1.0-rc.36+137').toString(), '10.1.0-rc.36');
      expect(v('10.1.0').rc, isNull);
      expect(AppVersion.tryParse('nightly'), isNull);
      expect(AppVersion.tryParse('10.1'), isNull);
    });

    test('orders release candidates numerically, and a release after them', () {
      expect(v('10.1.0-rc.10') > v('10.1.0-rc.9'), isTrue);
      expect(v('10.1.0') > v('10.1.0-rc.99'), isTrue);
      expect(v('10.1.1-rc.1') > v('10.1.0'), isTrue);
      expect(v('10.2.0-rc.1') > v('10.1.9'), isTrue);
      expect(v('10.1.0-rc.36').compareTo(v('10.1.0-rc.36')), 0);
    });
  });

  group('check', () {
    test('finds a newer release even when the list is not in order', () async {
      final r = await serving([
        release('v10.1.0-rc.35'),
        release('v10.1.0-rc.37'),
        release('v10.1.0-rc.36'),
      ]).check('10.1.0-rc.36');
      expect(r, isA<UpdateAvailable>());
      r as UpdateAvailable;
      expect(r.version.toString(), '10.1.0-rc.37');
      expect(r.pageUrl.path, endsWith('/releases/v10.1.0-rc.37'));
    });

    test(
      'is up to date on the newest, and ignores upcoming or odd tags',
      () async {
        final r = await serving([
          release('v10.1.0-rc.36'),
          release('v10.1.0-rc.40', upcoming: true),
          release('test-build'),
        ]).check('10.1.0-rc.36');
        expect(r, isA<UpToDate>());
      },
    );

    test('reports a failure instead of guessing', () async {
      expect(
        await serving({'message': 'down'}, status: 503).check('10.1.0'),
        isA<UpdateCheckFailed>(),
      );
      expect(await serving([]).check('10.1.0'), isA<UpdateCheckFailed>());
      expect(
        await serving([release('v10.1.0')]).check('dev'),
        isA<UpdateCheckFailed>(),
      );
    });
  });

  testWidgets('the About panel checks only when tapped', (tester) async {
    var requests = 0;
    final service = UpdateCheckService(
      client: MockClient((_) async {
        requests++;
        return http.Response(jsonEncode([release('v10.1.0-rc.37')]), 200);
      }),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: UpdateCheckPanel(
            service: service,
            installedVersion: '10.1.0-rc.36',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(requests, 0);
    expect(find.text('Check for updates'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('update-check')));
    await tester.pumpAndSettle();

    expect(requests, 1);
    expect(find.text('Version 10.1.0-rc.37 is available.'), findsOneWidget);
    expect(find.byKey(const ValueKey('update-open-page')), findsOneWidget);
  });
}
