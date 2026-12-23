DONE

# Real-app shots for 7372w (#7372 missing link) — Linux

- BEFORE = 87fd20538 (stage C head; same reader menu as dev/#8079) · AFTER = 010e6f36f (lib identical to final D head 275d299c0; only test formatting differs)
- Native Ubuntu 24.04 build, Flutter 3.50.1, WPE SDK 2.48.7 (+ lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5) as in notes/linuxshots/SHOTS.md; Xvfb 1920x1080 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset
- Library: SeforimLibrary v44-20261218123905 DB + index (seforim-schema7.db.zst.part-000/001, otzaria-library-index.tar.zst.part-000/001)
- Selection made with a real mouse drag over the first verse of בראשית; menu opened with a real secondary-button click (worked here, unlike 7976c).
- Harness adapted from prbody/7976c-shots (local only, below). Test ends with exit(0) → flutter test reports EXIT 79 (expected).

## PNGs (qa-shots/7372w-real 7b62b614a)
```
after_7372_after_dialog.png 1920x1080 246398B
after_7372_after_dialog_target.png 1920x1080 244028B
after_7372_after_menu.png 1920x1080 236258B
before_7372_before_menu.png 1920x1080 238268B
```

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false offlineMode=true dark=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
book "בראשית" id=1 lines=1584 official=true
verse RichTexts=1
verse rect=L167 T336 R1678 B374
menu opened via mouse right-click (secondary button); labels=[דווח על שגיאה:0, דווח על טעות בספר:1, על טעות בספר:0, קישור חסר כאן:0, על יעד הקישור:0]
search labels (show the selection)=[חפש "א) בראשית ..." בספר זה]
pre-shot 7372_before_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
ready 7372_before_menu window=1920x1080 view=1920x1080 dpr=1.0
finished
```
watch.log:
```
13:18:17 watching /tmp/shots_before
13:20:22 captured 7372_before_menu wid=8388611 size=1920x1080
13:20:22 finished
```

## [SHOTS] log — AFTER (final run)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false offlineMode=true dark=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
book "בראשית" id=1 lines=1584 official=true
verse RichTexts=1
verse rect=L167 T336 R1678 B374
menu opened via mouse right-click (secondary button); labels=[דווח על שגיאה:1, דווח על טעות בספר:0, על טעות בספר:0, קישור חסר כאן:0, על יעד הקישור:0]
search labels (show the selection)=[חפש "א) בראשית ..." בספר זה]
after submenu labels=[דווח על שגיאה:1, דווח על טעות בספר:0, על טעות בספר:1, קישור חסר כאן:1, על יעד הקישור:0]
pre-shot 7372_after_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
ready 7372_after_menu window=1920x1080 view=1920x1080 dpr=1.0
after/dialog dialogTexts=[, דיווח על קישור חסר, בראשית, , הדיווח יישלח לצוות אוצריא לבדיקה, גם בספר שהטקסט שלו מספריא.…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקום הקישור החסר, בראשית, פרק א, הטקסט שסומן, א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱ, לאן הקישור צריך להוביל (רשות), ציינו ספר, פרק או סימן ופסקה, או קישור לקטע המדויק, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
after/dialog dialog=1 choiceControl=0 selected=null targetField=1 texts=[מקום הקישור החסר:1, הטקסט שסומן:1, לאן הקישור צריך להוביל (רשות):1, זה לא קישור:0] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=true]
pre-shot 7372_after_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7372_after_dialog window=1920x1080 view=1920x1080 dpr=1.0
after/dialog_target dialogTexts=[, דיווח על קישור חסר, בראשית, , הדיווח יישלח לצוות אוצריא לבדיקה, גם בספר שהטקסט שלו מספריא.…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקום הקישור החסר, בראשית, פרק א, הטקסט שסומן, א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱ, לאן הקישור צריך להוביל (רשות), ציינו ספר, פרק או סימן ופסקה, או קישור לקטע המדויק, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
after/dialog_target dialog=1 choiceControl=0 selected=null targetField=1 texts=[מקום הקישור החסר:1, הטקסט שסומן:1, לאן הקישור צריך להוביל (רשות):1, זה לא קישור:0] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=true]
pre-shot 7372_after_dialog_target navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7372_after_dialog_target window=1920x1080 view=1920x1080 dpr=1.0
finished
```
```
13:24:52 watching /tmp/shots_after
13:25:59 captured 7372_after_menu wid=8388611 size=1920x1080
13:26:08 captured 7372_after_dialog wid=8388611 size=1920x1080
13:26:13 captured 7372_after_dialog_target wid=8388611 size=1920x1080
13:26:14 finished
```

## Test file (local only, integration_test/shots_7372_test.dart)
```dart
// Local-only helper for the #7372 screenshots (never committed).
// Drives the real Otzaria Linux app: open בראשית with רש"י, right-click a
// commentary entry -> "דווח על שגיאה" -> "על יעד הקישור" -> link target report
// dialog. shot_watch.sh captures the window.
// Run: flutter test integration_test/shots_7976_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:window_manager/window_manager.dart';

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

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label, {bool allowDialog = false}) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(TabbedReportDialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks reportDialogs=$dialogs',
  );
  return heOk &&
      !enAny &&
      busy.isEmpty &&
      prog == 0 &&
      snacks == 0 &&
      (allowDialog ? dialogs == 1 : dialogs == 0);
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  bool allowDialog = false,
}) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name', allowDialog: allowDialog);
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)', allowDialog: allowDialog);
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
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

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

/// State of the open report dialog, read from the widget tree.
void _dialogState(String label) {
  final dialog = find.byType(TabbedReportDialog);
  final seg = find.byKey(const ValueKey('link-problem-choice'));
  final field = find.byKey(const ValueKey('link-proposed-target-field'));
  final buttons = [
    for (final e in find
        .descendant(of: dialog, matching: find.byType(ActionButton))
        .evaluate())
      '"${(e.widget as ActionButton).text}" enabled=${(e.widget as ActionButton).onPressed != null}',
  ];
  String? selected;
  final segEls = seg.evaluate();
  if (segEls.isNotEmpty) {
    final w = segEls.first.widget;
    if (w is AppSegmentedControl) {
      final cur = w.currentValue;
      for (final o in w.options) {
        if (o.value == cur) selected = o.label;
      }
    }
  }
  final texts = <String>[
    for (final t in const [
      'מקום הקישור החסר',
      'הטקסט שסומן',
      'לאן הקישור צריך להוביל (רשות)',
      'זה לא קישור',
    ])
      '$t:${find.descendant(of: dialog, matching: find.text(t)).evaluate().length}',
  ];
  final dialogTexts = [
    for (final e in find
        .descendant(of: dialog, matching: find.byType(RichText))
        .evaluate())
      (e.widget as RichText).text.toPlainText().replaceAll('\n', ' ').trim(),
  ].where((t) => t.isNotEmpty).map((t) => t.length > 60 ? '${t.substring(0, 60)}…' : t).toList();
  _note('$label dialogTexts=$dialogTexts');
  _note(
    '$label dialog=${dialog.evaluate().length} choiceControl=${segEls.length} '
    'selected=$selected targetField=${field.evaluate().length} '
    'texts=$texts buttons=$buttons',
  );
}


List<String> _menuLabels() => [
  for (final t in const [
    'דווח על שגיאה',
    'דווח על טעות בספר',
    'על טעות בספר',
    'קישור חסר כאן',
    'על יעד הקישור',
  ])
    '$t:${find.text(t, findRichText: true).evaluate().length}',
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('missing link report (#7372) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await Settings.setValue<String>(SettingsRepository.keyErrorReportSenderEmail, 'qa@example.com');
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    settings.add(const UpdateOfflineMode(true));
    await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
      'offlineMode=${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)} dark=${settings.state.isDarkMode}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setPosition(Offset.zero);
    await windowManager.setSize(const Size(1920, 1080));
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'בראשית').firstOrNull;
    if (book == null) _abort('book בראשית not found', 4);
    final tab = TextBookTab(book: book, index: 0, commentators: const [], splitedView: false, showPageShapeView: false);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(seconds: 120));
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state as TextBookLoaded;
    _note('book "${st.book.title}" id=${st.book.id} lines=${st.content.length} official=${st.book.isOfficialLibraryBook}');

    // ---- select a few words of the first verse with a real mouse drag
    String strip(String t) => t.replaceAll(RegExp('[\u0591-\u05C7]'), '');
    final verse = find.byWidgetPredicate(
      (w) => w is RichText && strip(w.text.toPlainText()).contains('בראשית ברא'),
    );
    _note('verse RichTexts=${verse.evaluate().length}');
    if (verse.evaluate().isEmpty) _abort('verse not on screen', 6);
    final box = verse.first.evaluate().first.renderObject! as RenderBox;
    final r = box.localToGlobal(Offset.zero) & box.size;
    _note('verse rect=L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}');
    final y = r.top + 18;
    final from = Offset(r.right - 4, y);
    final to = Offset(r.right - 170, y);
    final g = await tester.startGesture(from, kind: PointerDeviceKind.mouse, buttons: kPrimaryMouseButton);
    for (var i = 1; i <= 12; i++) {
      await g.moveTo(Offset.lerp(from, to, i / 12)!);
      await tester.pump(const Duration(milliseconds: 30));
    }
    await g.up();
    await _pumpFor(tester, const Duration(seconds: 1));
    final at = Offset(r.right - 90, y);

    // ---- open the reader context menu (right-click, else the region's own open path)
    bool menuOpen() => find.text('הוסף סימניה לקטע זה', findRichText: true).evaluate().isNotEmpty;
    await tester.tapAt(at, buttons: kSecondaryMouseButton, kind: PointerDeviceKind.mouse);
    await _waitUntil(tester, menuOpen, timeout: const Duration(seconds: 8), throwOnTimeout: false);
    var menuVia = 'mouse right-click (secondary button)';
    if (!menuOpen()) {
      final regions = find.ancestor(of: verse.first, matching: find.byType(AppContextMenuRegion));
      _note('right-click did not open the menu; regions above verse=${regions.evaluate().length}; openMenuAt(mouse)');
      if (regions.evaluate().isNotEmpty) {
        tester.state<AppContextMenuRegionState>(regions.first).openMenuAt(at, kind: PointerDeviceKind.mouse);
        await _waitUntil(tester, menuOpen, timeout: const Duration(seconds: 8), throwOnTimeout: false);
        menuVia = 'AppContextMenuRegionState.openMenuAt (the region\'s own open path)';
      }
    }
    if (!menuOpen()) _abort('reader context menu did not open', 7);
    _note('menu opened via $menuVia; labels=${_menuLabels()}');
    final selected = [
      for (final e in find.byType(RichText).evaluate())
        if ((e.widget as RichText).text.toPlainText().contains('חפש') ) (e.widget as RichText).text.toPlainText().replaceAll('\n', ' '),
    ];
    _note('search labels (show the selection)=$selected');

    if (_phase == 'before') {
      await _shot(tester, '7372_before_menu');
    } else {
      final row = find.text('דווח על שגיאה', findRichText: true);
      if (row.evaluate().isEmpty) _abort('no "דווח על שגיאה" row', 8);
      await tester.tap(row.last);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('after submenu labels=${_menuLabels()}');
      await _shot(tester, '7372_after_menu');
      final missing = find.text('קישור חסר כאן', findRichText: true);
      if (missing.evaluate().isEmpty) _abort('no "קישור חסר כאן"', 8);
      await tester.tap(missing.last);
      await _waitUntil(tester, () => find.byType(TabbedReportDialog).evaluate().isNotEmpty,
          timeout: const Duration(seconds: 30), throwOnTimeout: false);
      if (find.byType(TabbedReportDialog).evaluate().isEmpty) _abort('dialog did not open', 9);
      await _pumpFor(tester, const Duration(seconds: 3));
      _dialogState('after/dialog');
      await _shot(tester, '7372_after_dialog', allowDialog: true);
      await tester.enterText(find.byKey(const ValueKey('link-proposed-target-field')), 'בבלי, שבת קיט ע״ב');
      await _pumpFor(tester, const Duration(seconds: 1));
      _dialogState('after/dialog_target');
      await _shot(tester, '7372_after_dialog_target', allowDialog: true);
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
```
