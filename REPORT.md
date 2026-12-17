DONE

# 7673a — real-app shots: plugin permission hibernation (#7673 parts 1+4)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores, 15 GiB; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07) (+ toolchain 1.99.0 for super_native_extensions); WPE 2.48.7 SDK (release-URL fallback, sha256 ca7e706c…) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); clang-14; Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (window 1280x800, view 2560x1600, dpr 2.0); light theme; RUST_BACKTRACE unset; font NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library: SeforimLibrary v41-20261126162443 (DB + search index, all sha256 verified).

BEFORE = e0293da15 (upstream/dev). AFTER = 6fec0962d (wip/fix-7673a head on e0293da15). The test below lived only in local worktrees (never committed to the fix branch).

Seeding: two local plugins (org.example.hib-a 'מילון לדוגמה', org.example.hib-b 'לוח עזר לדוגמה') saved via PluginRegistryRepository.savePluginWithPermissions with app.run_on_startup, reader.toolbar, library.books.read all GRANTED (both phases). AFTER only: plugin_hibernation_meta.last_active_day = yesterday, rows a idle 29 / b idle 59 (level 0), then the real LoadPlugins → a crosses 30, b crosses 60.

## PNGs (qa-shots/7673-real @ 37333e023)
```
after_1_notice.png 2560x1600
after_2_combined_dialog.png 2560x1600
after_3_manager_a.png 2560x1600
after_4_manager_b.png 2560x1600
before_3_manager_a.png 2560x1600
before_4_manager_b.png 2560x1600
before_left_after_right_3_manager_a.png 5120x1600
before_left_after_right_4_manager_b.png 5120x1600
```
- after_1_notice: the single combined snack (2 plugins) with 'פרטים'
- after_2_combined_dialog: 'תוספים שאינם בשימוש' — a: 30 days, run-at-startup revoked, [הסר את שאר ההרשאות][הסר התקנה]; b: 60 days, all revoked, recommend uninstall, [הסר התקנה]; [השאר כך]
- before/after_3_manager_a: permissions dialog of a (before: no card; after: scrolled to the new card, state 'ההפעלה בעליית התוכנה הוקפאה')
- before/after_4_manager_b: same for b (after: 'כל ההרשאות הוקפאו', 0/3 switches)
- before_left_after_right_*: side-by-side (+append)

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
seeded grants a={app.run_on_startup: true, library.books.read: true, reader.toolbar: true} b={app.run_on_startup: true, library.books.read: true, reader.toolbar: true}
grants after LoadPlugins a={app.run_on_startup: true, library.books.read: true, reader.toolbar: true} b={app.run_on_startup: true, library.books.read: true, reader.toolbar: true}
3_manager_a card "שימוש והקפאת הרשאות" count=0
3_manager_a permission switches=[true, true, true]
3_manager_a dialog texts=[, ניהול הרשאות: מילון לדוגמה, , מילון לדוגמה, תוסף לדוגמה לצילום הקפאת ההרשאות, , פעיל, v1.0.0, , 3 מתוך 3 הרשאות מופעלות, הרשאות מבוקשות, אפשר או חסום הרשאות ספציפיות כפי שנדרש במניפסט, , טעינה אוטומטית ברקע, תוסף מדור קודם: ייטען מיד כשאוצריא נפתחת וימשיך לפעול ברקע כל עוד היא פתוחה, גם כשלא פתחת אותו, , פקדים בשורת העיון, התוסף יכול להוסיף כפתורים ותפריטים לשורת הכלים שבמסך העיון בספר, , רשימת ספרים, התוסף יכול לחפש בספרייה ולראות את רשימת הספרים: שמות, מחברים וקטגוריות. הוא אינו קורא את הטקסט של הספרים]
pre-shot 3_manager_a navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=1
ready 3_manager_a window=1280x800 view=2560x1600 dpr=2.0
4_manager_b card "שימוש והקפאת הרשאות" count=0
4_manager_b permission switches=[true, true, true]
4_manager_b dialog texts=[, ניהול הרשאות: לוח עזר לדוגמה, , לוח עזר לדוגמה, תוסף לדוגמה לצילום הקפאת ההרשאות, , פעיל, v1.0.0, , 3 מתוך 3 הרשאות מופעלות, הרשאות מבוקשות, אפשר או חסום הרשאות ספציפיות כפי שנדרש במניפסט, , טעינה אוטומטית ברקע, תוסף מדור קודם: ייטען מיד כשאוצריא נפתחת וימשיך לפעול ברקע כל עוד היא פתוחה, גם כשלא פתחת אותו, , פקדים בשורת העיון, התוסף יכול להוסיף כפתורים ותפריטים לשורת הכלים שבמסך העיון בספר, , רשימת ספרים, התוסף יכול לחפש בספרייה ולראות את רשימת הספרים: שמות, מחברים וקטגוריות. הוא אינו קורא את הטקסט של הספרים]
pre-shot 4_manager_b navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=1
ready 4_manager_b window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
13:03:51 watching /home/user/sw/s_before
13:09:43 captured 3_manager_a wid=8388611 size=2560x1600
13:09:52 captured 4_manager_b wid=8388611 size=2560x1600
13:09:54 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
seeded grants a={app.run_on_startup: true, library.books.read: true, reader.toolbar: true} b={app.run_on_startup: true, library.books.read: true, reader.toolbar: true}
hibernation rows before LoadPlugins=[org.example.hib-a:29:0, org.example.hib-b:59:0] meta=[2026-12-16]
grants after LoadPlugins a={app.run_on_startup: false, library.books.read: true, reader.toolbar: true} b={app.run_on_startup: false, library.books.read: false, reader.toolbar: false}
notice texts=[ההרשאות של 2 תוספים הוקפאו כי לא השתמשת בהם זמן רב: מילון לדוגמה, לוח עזר לדוגמה.]
notice action "פרטים" count=1
hibernation rows after LoadPlugins=[org.example.hib-a:30:1:["app.run_on_startup"], org.example.hib-b:60:2:["app.run_on_startup","library.books.read","reader.toolbar"]]
pre-shot 1_notice navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=0
ready 1_notice window=1280x800 view=2560x1600 dpr=2.0
combined dialog texts=[, תוספים שאינם בשימוש, , ההרשאות של התוספים האלה הוקפאו כי לא השתמשת בהם זמן רב. ההגדרות והנתונים שלהם נשמרו, ואפשר לשחזר את ההרשאות במנהל התוספים., , מילון לדוגמה, לא היה בשימוש 30 ימים: ההפעלה בעליית התוכנה בוטלה., הסר את שאר ההרשאות, הסר התקנה, , לוח עזר לדוגמה, לא היה בשימוש 60 ימים: כל ההרשאות בוטלו. מומלץ להסיר את התוסף., הסר התקנה, השאר כך]
pre-shot 2_combined_dialog navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=1
ready 2_combined_dialog window=1280x800 view=2560x1600 dpr=2.0
dialogs after "השאר כך"=0
3_manager_a card "שימוש והקפאת הרשאות" count=1
3_manager_a card texts=[שימוש והקפאת הרשאות, תוסף שלא השתמשת בו 30 ימים שבהם אוצריא פתוחה מאבד את ההפעלה בעליית התוכנה, ואחרי 60 ימים את כל ההרשאות. ההגדרות והנתונים שלו נשמרים., , שימוש אחרון, 6.11.2026 · 30 ימי שימוש באוצריא מאז, , מצב ההרשאות, ההפעלה בעליית התוכנה הוקפאה (30 ימים ללא שימוש), , שחזר הרשאות, מחזיר את ההרשאות שהוקפאו, באישורך. ההגדרות והנתונים של התוסף נשמרו., , החרג מהקפאת הרשאות, ההרשאות של התוסף לא יוקפאו גם כשאינו בשימוש]
3_manager_a exclusion switch values=[false]
3_manager_a permission switches=[false, true, true]
3_manager_a dialog texts=[, ניהול הרשאות: מילון לדוגמה, , מילון לדוגמה, תוסף לדוגמה לצילום הקפאת ההרשאות, , פעיל, v1.0.0, , 2 מתוך 3 הרשאות מופעלות, הרשאות מבוקשות, אפשר או חסום הרשאות ספציפיות כפי שנדרש במניפסט, , טעינה אוטומטית ברקע, תוסף מדור קודם: ייטען מיד כשאוצריא נפתחת וימשיך לפעול ברקע כל עוד היא פתוחה, גם כשלא פתחת אותו, , פקדים בשורת העיון, התוסף יכול להוסיף כפתורים ותפריטים לשורת הכלים שבמסך העיון בספר, , רשימת ספרים, התוסף יכול לחפש בספרייה ולראות את רשימת הספרים: שמות, מחברים וקטגוריות. הוא אינו קורא את הטקסט של הספרים, שימוש והקפאת הרשאות, תוסף שלא השתמשת בו 30 ימים שבהם אוצריא פתוחה מאבד את ההפעלה בעליית התוכנה, ואחרי 60 ימים את כל ההרשאות. ההגדרות והנתונים שלו נשמרים., , שימוש אחרון, 6.11.2026 · 30 ימי שימוש באוצריא מאז, , מצב ההרשאות, ההפעלה בעליית התוכנה הוקפאה (30 ימים ללא שימוש), , שחזר הרשאות, מחזיר את ההרשאות שהוקפאו, באישורך. ההגדרות והנתונים של התוסף נשמרו., , החרג מהקפאת הרשאות, ההרשאות של התוסף לא יוקפאו גם כשאינו בשימוש]
pre-shot 3_manager_a navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=1
ready 3_manager_a window=1280x800 view=2560x1600 dpr=2.0
4_manager_b card "שימוש והקפאת הרשאות" count=1
4_manager_b card texts=[שימוש והקפאת הרשאות, תוסף שלא השתמשת בו 30 ימים שבהם אוצריא פתוחה מאבד את ההפעלה בעליית התוכנה, ואחרי 60 ימים את כל ההרשאות. ההגדרות והנתונים שלו נשמרים., , שימוש אחרון, 25.9.2026 · 60 ימי שימוש באוצריא מאז, , מצב ההרשאות, כל ההרשאות הוקפאו (60 ימים ללא שימוש), , שחזר הרשאות, מחזיר את ההרשאות שהוקפאו, באישורך. ההגדרות והנתונים של התוסף נשמרו., , החרג מהקפאת הרשאות, ההרשאות של התוסף לא יוקפאו גם כשאינו בשימוש]
4_manager_b exclusion switch values=[false]
4_manager_b permission switches=[false, false, false]
4_manager_b dialog texts=[, ניהול הרשאות: לוח עזר לדוגמה, , לוח עזר לדוגמה, תוסף לדוגמה לצילום הקפאת ההרשאות, , פעיל, v1.0.0, , 0 מתוך 3 הרשאות מופעלות, הרשאות מבוקשות, אפשר או חסום הרשאות ספציפיות כפי שנדרש במניפסט, , טעינה אוטומטית ברקע, תוסף מדור קודם: ייטען מיד כשאוצריא נפתחת וימשיך לפעול ברקע כל עוד היא פתוחה, גם כשלא פתחת אותו, , פקדים בשורת העיון, התוסף יכול להוסיף כפתורים ותפריטים לשורת הכלים שבמסך העיון בספר, , רשימת ספרים, התוסף יכול לחפש בספרייה ולראות את רשימת הספרים: שמות, מחברים וקטגוריות. הוא אינו קורא את הטקסט של הספרים, שימוש והקפאת הרשאות, תוסף שלא השתמשת בו 30 ימים שבהם אוצריא פתוחה מאבד את ההפעלה בעליית התוכנה, ואחרי 60 ימים את כל ההרשאות. ההגדרות והנתונים שלו נשמרים., , שימוש אחרון, 25.9.2026 · 60 ימי שימוש באוצריא מאז, , מצב ההרשאות, כל ההרשאות הוקפאו (60 ימים ללא שימוש), , שחזר הרשאות, מחזיר את ההרשאות שהוקפאו, באישורך. ההגדרות והנתונים של התוסף נשמרו., , החרג מהקפאת הרשאות, ההרשאות של התוסף לא יוקפאו גם כשאינו בשימוש]
pre-shot 4_manager_b navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] progressIndicators=0 dialogs=1
ready 4_manager_b window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
13:13:56 watching /home/user/sw/s_after
13:19:18 captured 1_notice wid=8388611 size=2560x1600
13:19:28 captured 2_combined_dialog wid=8388611 size=2560x1600
13:19:39 captured 3_manager_a wid=8388611 size=2560x1600
13:19:50 captured 4_manager_b wid=8388611 size=2560x1600
13:19:52 finished
```

## Not as planned
- prepare_native_build_dependencies.py did not write CMAKE_INSTALL_PREFIX into the pre-created CMakeCache here; appended CMAKE_INSTALL_PREFIX:PATH=<worktree>/build/linux/x64/debug/bundle manually before the first build.
- AFTER commit moved during the run (857580c33 → c3f421ba4 → 6fec0962d per coordinator); only 6fec0962d was built and run.
- flutter test reports 'did not complete'/EXIT 79 because the test ends with exit(0) after finished.txt (same as the template); all shots captured, 0 FLUTTER ERROR lines in both phases.

## Test file (integration_test/shots_7673_test.dart, AFTER version; BEFORE = same with the AFTER-ONLY blocks and the plugin_hibernation import removed)
```dart
// Local-only helper for the #7673a screenshots (never committed).
// Run: flutter test integration_test/shots_7673_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';
// AFTER-ONLY-IMPORT
import 'package:otzaria/plugins/services/plugin_hibernation.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _texts(Finder scope) => [
  for (final e in find
      .descendant(of: scope, matching: find.byType(RichText))
      .evaluate())
    (e.widget as RichText).text.toPlainText().trim(),
].where((t) => t.isNotEmpty).toList();

List<String> _allTexts() => [
  for (final e in find.byType(RichText).evaluate())
    (e.widget as RichText).text.toPlainText().trim(),
].where((t) => t.isNotEmpty).toList();

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = _allTexts().where((t) => t.contains('אינדוקס')).toList();
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en indexingTexts=$busy '
    'progressIndicators=$prog dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

const _perms = [
  'app.run_on_startup',
  'reader.toolbar',
  'library.books.read',
];

InstalledPlugin _plugin(String id, String name, String dir) {
  final now = DateTime.now().toUtc();
  return InstalledPlugin(
    pluginId: id,
    name: name,
    version: '1.0.0',
    installPath: dir,
    entrypointPath: 'index.html',
    enabled: true,
    pinned: true,
    manifest: PluginManifest.fromJson({
      'schemaVersion': 1,
      'id': id,
      'name': name,
      'version': '1.0.0',
      'description': 'תוסף לדוגמה לצילום הקפאת ההרשאות',
      'entrypoint': 'index.html',
      'permissions': _perms,
      'contributes': {
        'toolTab': {'title': name},
      },
    }),
    installedAt: now,
    updatedAt: now,
  );
}

Future<Map<String, bool>> _grants(String id) async {
  final db = await PluginSystemDatabase.instance.database;
  return {
    for (final r in db.select(
      'SELECT permission, granted FROM plugin_permission_grant '
      'WHERE plugin_id = ? ORDER BY permission',
      [id],
    ))
      r['permission'] as String: r['granted'] == 1,
  };
}

Future<void> _openManager(
  WidgetTester tester,
  InstalledPlugin plugin,
  String name,
) async {
  final nav = AppWindowKeys.current.navigator.currentContext!;
  // ignore: unawaited_futures
  showPluginSettingsDialog(nav, plugin);
  await _waitUntil(
    tester,
    () => find.textContaining('ניהול הרשאות').evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
  );
  await _pumpFor(tester, const Duration(seconds: 2));
  final card = find.text('שימוש והקפאת הרשאות');
  _note('$name card "שימוש והקפאת הרשאות" count=${card.evaluate().length}');
  if (card.evaluate().isNotEmpty) {
    await Scrollable.ensureVisible(
      card.evaluate().first,
      alignment: 0.0,
      duration: Duration.zero,
    );
    await _pumpFor(tester, const Duration(seconds: 1));
    final cardWidget = find.ancestor(
      of: card.first,
      matching: find.byType(SettingsCard),
    );
    _note('$name card texts=${_texts(cardWidget.first)}');
    final sw = find.descendant(
      of: cardWidget.first,
      matching: find.byType(Switch),
    );
    _note(
      '$name exclusion switch values=${sw.evaluate().map((e) => (e.widget as Switch).value).toList()}',
    );
  }
  final perms = find.text('הרשאות מבוקשות');
  if (perms.evaluate().isNotEmpty) {
    final permCard = find.ancestor(
      of: perms.first,
      matching: find.byType(SettingsCard),
    );
    final sw = find.descendant(
      of: permCard.first,
      matching: find.byType(Switch),
    );
    _note(
      '$name permission switches=${sw.evaluate().map((e) => (e.widget as Switch).value).toList()}',
    );
  }
  _note('$name dialog texts=${_texts(find.byType(Dialog).first)}');
}

Future<void> _closeDialog(WidgetTester tester) async {
  for (var i = 0; i < 2; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 500));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin hibernation (#7673a) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeDialog(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // --- seed two local plugins (the same in both phases) ---
    final bloc = tester
        .element(find.byType(Navigator).first)
        .read<PluginSystemBloc>();
    final repo = PluginRegistryRepository();
    final root = '${Platform.environment['HOME']}/shots7673_plugins';
    final a = _plugin('org.example.hib-a', 'מילון לדוגמה', '$root/a');
    final b = _plugin('org.example.hib-b', 'לוח עזר לדוגמה', '$root/b');
    for (final p in [a, b]) {
      Directory(p.installPath).createSync(recursive: true);
      File('${p.installPath}/index.html').writeAsStringSync(
        '<!doctype html><html dir="rtl"><body>${p.name}</body></html>',
      );
      File('${p.installPath}/manifest.json').writeAsStringSync(
        '{"schemaVersion":1,"id":"${p.pluginId}","name":"${p.name}",'
        '"version":"1.0.0","entrypoint":"index.html"}',
      );
      await repo.deletePlugin(p.pluginId);
      await repo.savePluginWithPermissions(p, {
        for (final perm in _perms) perm: true,
      });
    }
    _note('seeded grants a=${await _grants(a.pluginId)} b=${await _grants(b.pluginId)}');

    // AFTER-ONLY-BEGIN
    {
      final db = await PluginSystemDatabase.instance.database;
      final now = DateTime.now();
      db.execute(
        'INSERT OR REPLACE INTO plugin_hibernation_meta (key, value) '
        "VALUES ('last_active_day', ?)",
        [PluginHibernationStore.dayKey(now.subtract(const Duration(days: 1)))],
      );
      for (final (id, idle, usedDaysAgo) in [
        (a.pluginId, 29, 41),
        (b.pluginId, 59, 83),
      ]) {
        db.execute(
          'INSERT OR REPLACE INTO plugin_hibernation (plugin_id, last_used_at, '
          'idle_active_days, level, excluded, revoked_permissions) '
          "VALUES (?, ?, ?, 0, 0, '[]')",
          [
            id,
            now.subtract(Duration(days: usedDaysAgo)).toUtc().toIso8601String(),
            idle,
          ],
        );
      }
      _note(
        'hibernation rows before LoadPlugins=${db.select('SELECT plugin_id, idle_active_days, level FROM plugin_hibernation').map((r) => '${r['plugin_id']}:${r['idle_active_days']}:${r['level']}').toList()} meta=${db.select('SELECT value FROM plugin_hibernation_meta').map((r) => r['value']).toList()}',
      );
    }
    // AFTER-ONLY-END

    bloc.add(LoadPlugins());
    await _waitUntil(
      tester,
      () =>
          bloc.state is PluginSystemLoaded &&
          (bloc.state as PluginSystemLoaded).plugins.any(
            (p) => p.pluginId == b.pluginId,
          ),
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('grants after LoadPlugins a=${await _grants(a.pluginId)} b=${await _grants(b.pluginId)}');

    // AFTER-ONLY-BEGIN
    {
      final notice = find.textContaining('הוקפאו כי לא השתמשת');
      await _waitUntil(
        tester,
        () => notice.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
      _note('notice texts=${[for (final e in notice.evaluate()) (e.widget is Text ? (e.widget as Text).data : (e.widget as RichText).text.toPlainText())]}');
      _note('notice action "פרטים" count=${find.text('פרטים').evaluate().length}');
      final db = await PluginSystemDatabase.instance.database;
      _note(
        'hibernation rows after LoadPlugins=${db.select('SELECT plugin_id, idle_active_days, level, revoked_permissions FROM plugin_hibernation').map((r) => '${r['plugin_id']}:${r['idle_active_days']}:${r['level']}:${r['revoked_permissions']}').toList()}',
      );
      await _shot(tester, '1_notice');
      await tester.tap(find.text('פרטים').first);
      await _waitUntil(
        tester,
        () => find.text('תוספים שאינם בשימוש').evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('combined dialog texts=${_texts(find.byType(Dialog).first)}');
      await _shot(tester, '2_combined_dialog');
      await tester.tap(find.text('השאר כך').first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('dialogs after "השאר כך"=${find.byType(Dialog).evaluate().length}');
    }
    // AFTER-ONLY-END

    final loaded = (bloc.state as PluginSystemLoaded).plugins;
    await _openManager(
      tester,
      loaded.firstWhere((p) => p.pluginId == a.pluginId),
      '3_manager_a',
    );
    await _shot(tester, '3_manager_a');
    await _closeDialog(tester);
    await _openManager(
      tester,
      loaded.firstWhere((p) => p.pluginId == b.pluginId),
      '4_manager_b',
    );
    await _shot(tester, '4_manager_b');
    await _closeDialog(tester);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    exit(0);
  });
}
```
