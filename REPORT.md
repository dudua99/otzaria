DONE

# 7699 — real shots: page-shape category choice (או"ח → אבן העזר)

Environment: Ubuntu 24.04 native, Flutter 3.50.1, rustup 1.99.0, WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (2.1.5, WITH_SIMD=OFF) per SHOTS.md; Xvfb :99 1920x1080x24, openbox, LANG=he_IL.UTF-8. Library v41-20261126162443 DB only. BEFORE = upstream/dev 796a8aa69, AFTER = fix/page-shape-unavailable-commentators-7699 708de3ab6. Window 1920x1080 DPR 1. PNGs on qa-shots/7699-real @ 22785648c.

## compare
```
oc_light AE=26
oc_dark AE=21
eh_light AE=333617
eh_dark AE=333327
```
## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
oc categories="null" eh categories="null" saveTo="הלכה, שולחן ערוך"
saved for category: {left: מגן אברהם, right: null, bottom: משנה ברורה, bottomRight: ביאור הלכה}
light dark=false
oc book "שולחן ערוך, אורח חיים" heCategories="הלכה, שולחן ערוך" pageShape=true available=30 hasMagenAvraham=true
oc columns viewers=[מגן אברהם, משנה ברורה, ביאור הלכה] labels=[מגן אברהם, משנה ברורה, ביאור הלכה] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 1, משנה ברורה: 1, ביאור הלכה: 1, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
before/oc/light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_light window=1920x1080 view=1920x1080 dpr=1.0
eh book "שולחן ערוך, אבן העזר" heCategories="הלכה, שולחן ערוך" pageShape=true available=12 hasMagenAvraham=false
eh columns viewers=[] labels=[] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 0, משנה ברורה: 0, ביאור הלכה: 0, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
before/eh/light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot eh_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready eh_light window=1920x1080 view=1920x1080 dpr=1.0
dark dark=true
oc book "שולחן ערוך, אורח חיים" heCategories="הלכה, שולחן ערוך" pageShape=true available=30 hasMagenAvraham=true
oc columns viewers=[מגן אברהם, משנה ברורה, ביאור הלכה] labels=[מגן אברהם, משנה ברורה, ביאור הלכה] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 1, משנה ברורה: 1, ביאור הלכה: 1, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
before/oc/dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_dark window=1920x1080 view=1920x1080 dpr=1.0
eh book "שולחן ערוך, אבן העזר" heCategories="הלכה, שולחן ערוך" pageShape=true available=12 hasMagenAvraham=false
eh columns viewers=[] labels=[] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 0, משנה ברורה: 0, ביאור הלכה: 0, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
before/eh/dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot eh_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready eh_dark window=1920x1080 view=1920x1080 dpr=1.0
finished
```
## watch.log before
```
23:37:42 watching /tmp/shots_before
23:38:57 captured oc_light wid=12582915 size=1920x1080
23:39:15 captured eh_light wid=12582915 size=1920x1080
23:39:37 captured oc_dark wid=12582915 size=1920x1080
23:39:55 captured eh_dark wid=12582915 size=1920x1080
23:39:56 finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
oc categories="null" eh categories="null" saveTo="הלכה, שולחן ערוך"
saved for category: {left: מגן אברהם, right: null, bottom: משנה ברורה, bottomRight: ביאור הלכה}
light dark=false
oc book "שולחן ערוך, אורח חיים" heCategories="הלכה, שולחן ערוך" pageShape=true available=30 hasMagenAvraham=true
oc columns viewers=[מגן אברהם, משנה ברורה, ביאור הלכה] labels=[מגן אברהם, משנה ברורה, ביאור הלכה] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 1, משנה ברורה: 1, ביאור הלכה: 1, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
after/oc/light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_light window=1920x1080 view=1920x1080 dpr=1.0
eh book "שולחן ערוך, אבן העזר" heCategories="הלכה, שולחן ערוך" pageShape=true available=12 hasMagenAvraham=false
eh columns viewers=[חלקת מחוקק, באר הגולה על שולחן ערוך אבן העזר] labels=[חלקת מחוקק, באר הגולה על שולחן ערוך אבן העזר] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 0, משנה ברורה: 0, ביאור הלכה: 0, חלקת מחוקק: 1, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 1, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
after/eh/light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot eh_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready eh_light window=1920x1080 view=1920x1080 dpr=1.0
dark dark=true
oc book "שולחן ערוך, אורח חיים" heCategories="הלכה, שולחן ערוך" pageShape=true available=30 hasMagenAvraham=true
oc columns viewers=[מגן אברהם, משנה ברורה, ביאור הלכה] labels=[מגן אברהם, משנה ברורה, ביאור הלכה] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 1, משנה ברורה: 1, ביאור הלכה: 1, חלקת מחוקק: 0, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 0, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
after/oc/dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_dark window=1920x1080 view=1920x1080 dpr=1.0
eh book "שולחן ערוך, אבן העזר" heCategories="הלכה, שולחן ערוך" pageShape=true available=12 hasMagenAvraham=false
eh columns viewers=[חלקת מחוקק, באר הגולה על שולחן ערוך אבן העזר] labels=[חלקת מחוקק, באר הגולה על שולחן ערוך אבן העזר] chooseButtons=0 loading=0 mainViewers=1 names={מגן אברהם: 0, משנה ברורה: 0, ביאור הלכה: 0, חלקת מחוקק: 1, בית שמואל: 0, באר הגולה על שולחן ערוך אבן העזר: 1, טורי זהב על שולחן ערוך אורח חיים: 0, באר הגולה על שולחן ערוך אורח חיים: 0}
after/eh/dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot eh_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready eh_dark window=1920x1080 view=1920x1080 dpr=1.0
finished
```
## watch.log after
```
23:40:01 watching /tmp/shots_after
23:43:02 captured oc_light wid=12582915 size=1920x1080
23:43:21 captured eh_light wid=12582915 size=1920x1080
23:43:41 captured oc_dark wid=12582915 size=1920x1080
23:43:59 captured eh_dark wid=12582915 size=1920x1080
23:44:01 finished
```
## Test file (integration_test/shots_7699_test.dart, never committed)
```dart
// Local-only helper for the #7699 screenshots (never committed).
// Saves a page-shape category choice from שולחן ערוך אורח חיים (מגן אברהם,
// משנה ברורה, ביאור הלכה), shows או"ח with it, then opens אבן העזר in page
// shape; shot_watch.sh captures both in light and dark.
// Run: flutter test integration_test/shots_7699_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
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
    await tester.pump(const Duration(milliseconds: 50));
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
    await tester.pump(const Duration(milliseconds: 100));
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

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 &&
      dialogs == 0;
}

/// The shot is taken while the pointer stays where it is (on the thumb).
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 600));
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


List<String> _columnTitles() => [
  for (final e in find.byType(SimpleTextViewer).evaluate())
    if (!(e.widget as SimpleTextViewer).isMainText)
      (e.widget as SimpleTextViewer).bookTitle ?? '?',
];

List<String> _rotatedLabels() => [
  for (final e in find.byType(RotatedBox).evaluate())
    for (final t in find
        .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
        .evaluate())
      (t.widget as Text).data ?? '',
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape category choice (#7699) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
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
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    TextBook bookOf(String title) => library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == title);
    final oc = bookOf('שולחן ערוך, אורח חיים');
    final eh = bookOf('שולחן ערוך, אבן העזר');
    const category = 'הלכה, שולחן ערוך';
    _note('oc categories="${oc.heCategories}" eh categories="${eh.heCategories}" saveTo="$category"');
    // The reporter's choice in או"ח, saved for the whole category.
    await PageShapeSettingsManager.saveConfiguration(
      oc.title,
      const {
        'left': 'מגן אברהם',
        'right': null,
        'bottom': 'משנה ברורה',
        'bottomRight': 'ביאור הלכה',
      },
      saveToCategory: category,
      columnVisibility: const {
        'left': true,
        'right': false,
        'bottom': true,
        'bottomRight': true,
      },
    );
    _note('saved for category: ${PageShapeSettingsManager.loadConfiguration(oc.title, heCategories: category)}');

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(960, 5));
    await _pumpFor(tester, const Duration(milliseconds: 600));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$theme dark=${settings.state.isDarkMode}');
      for (final (name, book) in [('oc', oc), ('eh', eh)]) {
        tabs.add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 1));
        final tab = TextBookTab(
          book: book,
          index: 20,
          splitedView: false,
          showPageShapeView: true,
        );
        tabs.add(AddTab(tab));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
        await _waitUntil(
          tester,
          () =>
              tab.bloc.state is TextBookLoaded &&
              (tab.bloc.state as TextBookLoaded).commentatorsLoaded,
          timeout: const Duration(minutes: 2),
        );
        await _pumpFor(tester, const Duration(seconds: 12));
        final closeIndexing = find.byTooltip('סגור את החלונית: האינדקס ימשיך לפעול');
        if (closeIndexing.evaluate().isNotEmpty) {
          await tester.tap(closeIndexing.first);
          await _pumpFor(tester, const Duration(seconds: 1));
        }
        final st = tab.bloc.state as TextBookLoaded;
        _note(
          '$name book "${st.book.title}" heCategories="${st.book.heCategories}" pageShape=${st.showPageShapeView} available=${st.availableCommentators.length} '
          'hasMagenAvraham=${st.availableCommentators.contains('מגן אברהם')}',
        );
        _note('$name columns viewers=${_columnTitles()} labels=${_rotatedLabels()} '
            'chooseButtons=${find.text('בחר מפרש').evaluate().length} '
            'loading=${find.byType(CircularProgressIndicator).evaluate().length} '
            'mainViewers=${find.byWidgetPredicate((w) => w is SimpleTextViewer && w.isMainText).evaluate().length} '
            'names=${{for (final t in const ['מגן אברהם', 'משנה ברורה', 'ביאור הלכה', 'חלקת מחוקק', 'בית שמואל', 'באר הגולה על שולחן ערוך אבן העזר', 'טורי זהב על שולחן ערוך אורח חיים', 'באר הגולה על שולחן ערוך אורח חיים']) t: find.text(t).evaluate().length}}');
        _uiCheck('$_phase/$name/$theme');
        await _shot(tester, '${name}_$theme');
      }
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
