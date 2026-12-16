DONE

# 6155sh — real-app shots for READY 6155nt (issue #6155), 16.12 (worker 00-G)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores, 15 GB; Flutter 3.50.1; rustup toolchains stable + 1.99.0 (super_native_extensions pin); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF); Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset; font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library v43-20261212161059 (seforim-schema7.db, 2 parts), DB only, no search index. NOTE: earlier in this session this DB copy was used for a find-ref probe; 49 test rows added to book_acronym were deleted again and the one removed row restored before the shots (content identical to the release; file size differs by page allocation only).
BEFORE = upstream/dev 161265224c. AFTER = f0c44da14d + 690e62663b cherry-picked cleanly onto 161265224c (local branch shots-after @ bf6327d328, not pushed). PR branch fix/nav-pane-empty-toc-text-6155 @ 690e62663b unchanged.
Window 1920x1080, DPR 1. key-default-sidebar-open=true (UpdateDefaultSidebarOpen). Books opened with bookOpenCoordinatorOf(ctx, fromLibrary: true).openBook(book, 0, '') = the library-screen path. TOC-less book: 'מסכת עריות' (id 6868) is the ONLY book in v43 without tocEntry rows; with-TOC book: 'מסכת כותים' (id 1840, same category).

Not as planned: the first BEFORE run (fresh profile, no index) showed the 'אינדוקס ספרים' toast + 1 progress indicator; those shots were discarded. AFTER and the second BEFORE ran with indexing already off (persisted): indexingTexts=[] progressIndicators=0 in every pre-shot line.

## Pixel check (programmatic, images never viewed; PIL row y=700, flat colour segments >=40 px)
- before no_toc_light: [(0, 1543, 'fff8f4'), (1545, 1844, 'f3e6da'), (1846, 1919, 'f3e6da')]
- after no_toc_light: [(0, 1844, 'fff8f4'), (1846, 1919, 'f3e6da')]
- before with_toc_light: [(0, 1534, 'fff8f4'), (1545, 1844, 'f3e6da'), (1846, 1919, 'f3e6da')]
- after with_toc_light: [(0, 1534, 'fff8f4'), (1545, 1844, 'f3e6da'), (1846, 1919, 'f3e6da')]
- before no_toc_dark: [(0, 1544, '242424'), (1545, 1844, '2f2921'), (1846, 1919, '2f2921')]
- after no_toc_dark: [(0, 1844, '242424'), (1846, 1919, '2f2921')]
- compare -metric AE before/after no_toc_light: 516155 differing pixels
- compare -metric AE before/after with_toc_light: 0 differing pixels
- compare -metric AE before/after no_toc_dark: 514860 differing pixels

Reading: BEFORE no-TOC = a 300 px pane (x 1545-1844, pane colour f3e6da / dark 2f2921) next to the reading area; AFTER = reading area (fff8f4 / 242424) runs to x 1844. With TOC: identical images.

## PNGs (qa-shots/6155-real @ 2e749f5526e26b8c28326b91f44232948f86f2e4, all raw URLs return 200)
- after_no_toc_dark.png 1920x1080
- after_no_toc_light.png 1920x1080
- after_with_toc_light.png 1920x1080
- before_no_toc_dark.png 1920x1080
- before_no_toc_light.png 1920x1080
- before_with_toc_light.png 1920x1080
- side_by_side_no_toc_dark.png 1640x1080
- side_by_side_no_toc_light.png 1640x1080

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false platform=TargetPlatform.linux defaultSidebarOpen=true
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=true dark=false sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot no_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready no_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת כותים" id=1840 screen=Screen.reading tabs=1 lines=24 toc=1 showLeftPane=true dark=false sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot with_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready with_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=true dark=true sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot no_toc_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready no_toc_dark window=1920x1080 view=1920x1080 dpr=1.0
finished
```
watch.log:
```
12:48:17 watching /tmp/shots_before
12:49:05 captured no_toc_light wid=8388611 size=1920x1080
12:49:16 captured with_toc_light wid=8388611 size=1920x1080
12:49:27 captured no_toc_dark wid=8388611 size=1920x1080
12:49:29 finished
```

## [SHOTS] log AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false platform=TargetPlatform.linux defaultSidebarOpen=true
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=false dark=false sidePanes=[closed@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1845.0 B1075.0]
pre-shot no_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready no_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת כותים" id=1840 screen=Screen.reading tabs=1 lines=24 toc=1 showLeftPane=true dark=false sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot with_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready with_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=false dark=true sidePanes=[closed@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1845.0 B1075.0]
pre-shot no_toc_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready no_toc_dark window=1920x1080 view=1920x1080 dpr=1.0
finished
```
watch.log:
```
12:45:28 watching /tmp/shots_after
12:47:49 captured no_toc_light wid=8388611 size=1920x1080
12:48:00 captured with_toc_light wid=8388611 size=1920x1080
12:48:11 captured no_toc_dark wid=8388611 size=1920x1080
12:48:13 finished
```

## Discarded first BEFORE run (indexing toast)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false platform=TargetPlatform.linux defaultSidebarOpen=true
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=true dark=false sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot no_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready no_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת כותים" id=1840 screen=Screen.reading tabs=1 lines=24 toc=1 showLeftPane=true dark=false sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot with_toc_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready with_toc_light window=1920x1080 view=1920x1080 dpr=1.0
book "מסכת עריות" id=6868 screen=Screen.reading tabs=1 lines=24 toc=0 showLeftPane=true dark=true sidePanes=[open@L0.0 T96.0 R1845.0 B1080.0, closed@L0.0 T96.0 R1545.0 B1075.0]
pre-shot no_toc_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready no_toc_dark window=1920x1080 view=1920x1080 dpr=1.0
finished
```

## Test file (integration_test/shots_6155_test.dart, never committed)
```dart
// Local-only helper for the #6155 screenshots (never committed).
// Drives the real Otzaria Linux app: opens "חברותא על מנחות", hovers a real
// embedded-note marker with the mouse, scrolls the note popup and hovers its
// scrollbar thumb so it is visible; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_7500_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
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
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:window_manager/window_manager.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';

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


String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('nav pane empty TOC (#6155) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}');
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
    settings.add(const UpdateDefaultSidebarOpen(true));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} platform=$defaultTargetPlatform defaultSidebarOpen=${Settings.getValue<bool>(SettingsRepository.keyDefaultSidebarOpen)}');
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    TextBook bookNamed(String t) =>
        library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == t);

    Future<void> openAndShoot(String title, String shot, {required bool dark}) async {
      tabs.add(CloseAllTabs());
      settings.add(UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 3));
      final book = bookNamed(title);
      // אותו מסלול כמו לחיצה על ספר במסך הספרייה (library_browser.dart).
      bookOpenCoordinatorOf(ctx, fromLibrary: true).openBook(book, 0, '');
      await _waitUntil(tester, () =>
          tabs.state.tabs.whereType<TextBookTab>().any((t) => t.book.title == title && t.bloc.state is TextBookLoaded),
          timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 5));
      final tab = tabs.state.tabs.whereType<TextBookTab>().firstWhere((t) => t.book.title == title);
      final st = tab.bloc.state as TextBookLoaded;
      final panes = find.byType(AdaptiveSidePane).evaluate().toList();
      final paneInfo = [
        for (final e in panes)
          '${(e.widget as AdaptiveSidePane).isOpen ? 'open' : 'closed'}@${_r(tester.getRect(find.byWidget(e.widget)))}',
      ];
      _note('book "$title" id=${book.id} screen=${ctx.read<NavigationBloc>().state.currentScreen} tabs=${tabs.state.tabs.length} lines=${st.content.length} toc=${st.tableOfContents.length} showLeftPane=${st.showLeftPane} dark=${settings.state.isDarkMode} sidePanes=$paneInfo');
      await _shot(tester, shot);
    }

    _uiCheck('$_phase/startup');
    await openAndShoot('מסכת עריות', 'no_toc_light', dark: false);
    await openAndShoot('מסכת כותים', 'with_toc_light', dark: false);
    await openAndShoot('מסכת עריות', 'no_toc_dark', dark: true);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
