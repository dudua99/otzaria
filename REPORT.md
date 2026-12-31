DONE

# Real-app screenshots for #8633 (tab title in the fixed page shape), Linux

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
Native Ubuntu 24.04, WPE runtime SDK 2.48.7 (sha ca7e706c... verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib
Xvfb :99 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; window 1600x1000, DPR 1.0, light theme
```

## Library
SeforimLibrary pre-release v45-20261229144852 (seforim-schema8.db.zst.part-000/001), no search index (the first start indexes: allowed). Deleted at the end.

## Code
- BEFORE = upstream/dev 7c7efc06c
- AFTER = fix/daf-title-introductions-8633 @ fef5a18e1 (26611f32f test, 9a8949eb7 + fef5a18e1 fix) on the same dev

## PNGs (qa-shots/8633-real @ cf154d3e3)
```
after_introduction.png 1600x1000 395971B
after_verse_page.png 1600x1000 330968B
before_introduction.png 1600x1000 396198B
before_verse_page.png 1600x1000 331182B
introduction_before_after.png 3208x1000 447499B
introduction_title_crop_before_after.png 1400x208 5327B
verse_page_before_after.png 3208x1000 374620B
verse_page_title_crop_before_after.png 1400x208 5194B
compare AE: verse_page 1206 (diff box 149x15+688+64 = the tab title), introduction 1280 (151x15+687+64)
```
*_before_after.png = before | 8px grey | after. *_title_crop_before_after.png = crop 700x50+430+48 x2, before above after.

## [SHOTS] log, before
```
[SHOTS] phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
[SHOTS] before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book id=1 path=תנ״ך, תורה
[SHOTS] fixed page availability supports=true id=1
[SHOTS] loaded fixed=true columns=false
[SHOTS] fixed page ok=true pages=[בראשית, פרק א · כ] lastFixedPage=TalmudDafRef(כ) currentTitle="פרק א · כ" visible=[2, 3]
[SHOTS] pre-shot verse_page navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] state verse_page tabTitleTexts=[בראשית,]
[SHOTS] ready verse_page window=1600x1000 view=1600x1000 dpr=1.0
[SHOTS] previous page buttons=1
[SHOTS] after previous #1: lastFixedPage=TalmudDafRef(כ) currentTitle="פרק א · כ" pages=[בראשית יט]
[SHOTS] after previous #2: lastFixedPage=TalmudDafRef(כ) currentTitle="פרק א · כ" pages=[בראשית יח]
[SHOTS] after previous #3: lastFixedPage=TalmudDafRef(יז) currentTitle="פרק א · יז" pages=[בראשית, פרק א · יז]
[SHOTS] after previous #4: lastFixedPage=TalmudDafRef(יז) currentTitle="פרק א · יז" pages=[בראשית טז]
[SHOTS] pre-shot introduction navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] state introduction tabTitleTexts=[בראשית,]
[SHOTS] ready introduction window=1600x1000 view=1600x1000 dpr=1.0
[SHOTS] finished
```
## [SHOTS] log, after
```
[SHOTS] phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
[SHOTS] after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book id=1 path=תנ״ך, תורה
[SHOTS] fixed page availability supports=true id=1
[SHOTS] loaded fixed=true columns=false
[SHOTS] fixed page ok=true pages=[בראשית, פרק א · כ] lastFixedPage=TalmudDafRef(כ) currentTitle="בראשית, א, א–ב" visible=[2, 3]
[SHOTS] pre-shot verse_page navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] state verse_page tabTitleTexts=[בראשית,]
[SHOTS] ready verse_page window=1600x1000 view=1600x1000 dpr=1.0
[SHOTS] previous page buttons=1
[SHOTS] after previous #1: lastFixedPage=TalmudDafRef(כ) currentTitle="בראשית, א, א" pages=[בראשית יט]
[SHOTS] after previous #2: lastFixedPage=TalmudDafRef(כ) currentTitle="בראשית, א, א" pages=[בראשית יח]
[SHOTS] after previous #3: lastFixedPage=TalmudDafRef(יז) currentTitle="בראשית, א, א" pages=[בראשית, פרק א · יז]
[SHOTS] after previous #4: lastFixedPage=TalmudDafRef(יז) currentTitle="הקדמות" pages=[בראשית טז]
[SHOTS] pre-shot introduction navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] state introduction tabTitleTexts=[בראשית,]
[SHOTS] ready introduction window=1600x1000 view=1600x1000 dpr=1.0
[SHOTS] finished
```
## watch.log
```
18:33:49 watching /tmp/claude-0/s/shots_before
18:34:36 captured verse_page wid=8388611 size=1600x1000
18:34:52 captured introduction wid=8388611 size=1600x1000
18:34:54 finished
18:37:23 watching /tmp/claude-0/s/shots_after
18:39:08 captured verse_page wid=8388611 size=1600x1000
18:39:24 captured introduction wid=8388611 size=1600x1000
18:39:26 finished
```

## Not as planned
- The first BEFORE run aborted: the harness waited for the indexing toast of the first start to go away. The check was relaxed (SHOTS.md: the toast is acceptable) and BEFORE ran again; only the second BEFORE run is used. AFTER ran once.
- The BEFORE run showed a real second defect: on the introduction page טז the title stays 'פרק א · יז' (the page has no line of the book, so no title was sent). This led to fix commit fef5a18e1.

## Test file used (local only)
```dart
// Local-only helper for the #8633 screenshots (never committed).
// Real Otzaria Linux app: Genesis 1 (Mikraot Gedolot) in the fixed page shape, a personal
// note on verse 1:29 (over two lines), mouse outside / on the note.
// Run: flutter test integration_test/shots_8605_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_changes.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tzurat_hadaf/repository/fixed_page_preferences.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_availability.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _noteText = 'הערה לדוגמה: מכאן שלאדם הראשון לא הותר לאכול בשר.';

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

List<String> _texts(bool Function(String) test) => [
  for (final e in find.byType(RichText).evaluate())
    if (test((e.widget as RichText).text.toPlainText()))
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
  final busy = _texts((t) => t.contains('אינדוקס'));
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog snackbars=$snacks dialogs=$dialogs',
  );
  // The first start indexes the library (no index downloaded): the toast is allowed.
  return heOk && !enAny && snacks == 0 && dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name, {Duration settle = const Duration(seconds: 2)}) async {
  await _pumpFor(tester, settle);
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 2));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 3));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  _note('state $name tabTitleTexts=${_texts((t) => t.contains('בראשית,') && t.length < 80)}');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('daf title (#8633) $_phase', timeout: Timeout.none, (tester) async {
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
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    _uiCheck('$_phase/startup');
    await windowManager.setSize(const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'בראשית').toList();
    final book = books.firstWhere((b) => b.categoryPath?.contains('תורה') ?? false, orElse: () => books.first);
    _note('book id=${book.id} path=${book.categoryPath}');

    await FixedPagePreferences.save(book, true);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    // line index 3 = בראשית א, ב (the reporter's second screenshot: "at verse 2").
    final tab = TextBookTab(
      book: book,
      index: 3,
      commentators: const [],
      splitedView: false,
      showFixedPageView: true,
    );
    await TalmudDafAvailability.ensureLoaded();
    _note('fixed page availability supports=${TalmudDafAvailability.supports(book)} id=${book.id}');
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 3));
    var st = tab.bloc.state as TextBookLoaded;
    _note('loaded fixed=${st.showFixedPageView} columns=${st.showPageShapeView}');
    final ok = await _waitUntil(
      tester,
      () => find.byType(DafSelectablePage).evaluate().isNotEmpty && tab.currentTitle.value.isNotEmpty,
      timeout: const Duration(minutes: 4),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    String pagesNow() => '${[for (final e in find.byType(DafSelectablePage).evaluate()) (e.widget as DafSelectablePage).semanticsLabel]}';
    _note('fixed page ok=$ok pages=${pagesNow()} lastFixedPage=${tab.lastFixedPage} currentTitle="${tab.currentTitle.value}" visible=${st.visibleIndices}');
    if (!ok) _abort('fixed page did not appear', 7);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(5, 990));
    await _shot(tester, 'verse_page');

    final prev = find.byTooltip('העמוד הקודם');
    _note('previous page buttons=${prev.evaluate().length}');
    for (var i = 0; i < 4 && prev.evaluate().isNotEmpty; i++) {
      await tester.tap(prev.first);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('after previous #${i + 1}: lastFixedPage=${tab.lastFixedPage} currentTitle="${tab.currentTitle.value}" pages=${pagesNow()}');
    }
    await mouse.moveTo(const Offset(5, 990));
    await _shot(tester, 'introduction');

    await mouse.removePointer();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
