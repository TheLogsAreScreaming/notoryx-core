import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/services/notification_service.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));

  test(
    'previews show everything by default and the choice survives a save',
    () {
      expect(AppSettings().notificationPreview, NotificationPreview.full);
      for (final choice in NotificationPreview.values) {
        final saved = AppSettings().copyWith(notificationPreview: choice);
        expect(
          AppSettings.fromJson(saved.toJson()).notificationPreview,
          choice,
        );
      }
    },
  );

  test('an unknown stored value falls back to full previews', () {
    final json = AppSettings().toJson()..['notification_preview'] = 'bogus';
    expect(
      AppSettings.fromJson(json).notificationPreview,
      NotificationPreview.full,
    );
    json.remove('notification_preview');
    expect(
      AppSettings.fromJson(json).notificationPreview,
      NotificationPreview.full,
    );
  });

  test('hidden previews never carry the sender or the text', () {
    final c = NotificationService.contentFor(
      NotificationPreview.hidden,
      title: 'Alice',
      body: 'meet at the north gate',
      l10n: en,
    );
    expect(c.title, 'New message');
    expect(c.body, 'Open the app to read it.');
    expect('${c.title} ${c.body}', isNot(contains('Alice')));
    expect('${c.title} ${c.body}', isNot(contains('north gate')));
  });

  test('full and lock screen previews keep the message as it is', () {
    for (final p in [
      NotificationPreview.full,
      NotificationPreview.lockScreen,
    ]) {
      final c = NotificationService.contentFor(
        p,
        title: 'Alice',
        body: 'hi',
        l10n: en,
      );
      expect((c.title, c.body), ('Alice', 'hi'));
    }
  });

  test('only the lock screen choice keeps alerts off the lock screen', () {
    expect(
      NotificationService.visibilityFor(NotificationPreview.lockScreen),
      NotificationVisibility.secret,
    );
    expect(NotificationService.visibilityFor(NotificationPreview.full), isNull);
    expect(
      NotificationService.visibilityFor(NotificationPreview.hidden),
      isNull,
    );
  });
}
