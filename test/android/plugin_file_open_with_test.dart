import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/external_uri_router.dart';
import 'package:xml/xml.dart';

/// "פתח באמצעות" לקובץ `.otzplugin` באנדרואיד (issue #8231). פתיחת קובץ
/// מגיעה ל-Activity ולא ל-Dart, ולכן אי אפשר לכסות אותה בבדיקת widget.
/// הבדיקה נועלת את החוזה: המניפסט מציע את האפליקציה לקובצי תוסף, וה-Activity
/// מעתיקה את הקובץ ומעבירה אותו למסלול ההתקנה המקומי הקיים.
void main() {
  const androidNs = 'http://schemas.android.com/apk/res/android';
  final manifest = XmlDocument.parse(
    File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
  );
  final activity = File(
    'android/app/src/main/kotlin/org/otzaria/otzaria/MainActivity.kt',
  ).readAsStringSync();

  String? attr(XmlElement element, String name) =>
      element.getAttribute(name, namespace: androidNs);

  Iterable<XmlElement> viewFilters() => manifest
      .findAllElements('activity')
      .where((a) => attr(a, 'name') == '.MainActivity')
      .expand((a) => a.findElements('intent-filter'))
      .where(
        (f) => f
            .findElements('action')
            .any((a) => attr(a, 'name') == 'android.intent.action.VIEW'),
      );

  test('MainActivity מוצעת לפתיחת קובץ תוסף מקובץ ומ-content://', () {
    final fileFilters = viewFilters().where((f) {
      final data = f.findElements('data').toList();
      return data.any((d) => attr(d, 'scheme') == 'content') &&
          data.any(
            (d) => attr(d, 'mimeType') == 'application/x-otzaria-plugin',
          );
    }).toList();
    expect(fileFilters, isNotEmpty);
    expect(
      fileFilters.first.findElements('category').map((c) => attr(c, 'name')),
      contains('android.intent.category.DEFAULT'),
    );
  });

  test('ה-Activity מעבירה קובץ תוסף שנפתח למסלול install-local', () {
    expect(activity, contains('IncomingPluginFile'));
    expect(activity, contains('ContentResolver.SCHEME_CONTENT'));
  });

  test('הקישור שה-Activity בונה מנותב להתקנה מקומית עם הנתיב המדויק', () {
    // הקידוד של java.net.URLEncoder: רווח הופך ל-'+', וכל השאר ב-%XX.
    const path =
        '/data/user/0/org.otzaria/cache/opened_plugins/1/תוסף שלי (2).otzplugin';
    final encoded = Uri.encodeQueryComponent(path);
    final action = ExternalUriRouter.parseUri(
      Uri.parse('otzaria://plugin/install-local?path=$encoded'),
    );
    expect(action, isA<InstallLocalPluginAction>());
    expect((action! as InstallLocalPluginAction).archivePath, path);
  });
}
