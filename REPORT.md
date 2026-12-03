DONE

# Real-app screenshots for issue #6675 — companion pairs אורים/תומים and כרתי/פלתי — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_6675_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, Hebrew locale), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. Books were opened through the library path: `bookOpenCoordinatorOf(context, fromLibrary: true).openBook(book, line, "", explicitIndex: true)` → `OpenOrFocusTab` → `TabsBloc._onAddTab` → `withCompanionPane`.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   26G   44G  38% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (2 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (15 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 → release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2 (lunar main), libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (lunar universe), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
clang/clang++ alternatives → clang-14; CC/CXX/CFLAGS/CXXFLAGS/JAVA_HOME/WPE_SDK/PKG_CONFIG_PATH/LD_LIBRARY_PATH/LIBRARY_PATH as in CI 'Build (Linux)'; RUST_BACKTRACE/RUST_LIB_BACKTRACE unset
CMakeCache: appended CMAKE_INSTALL_PREFIX=<repo>/build/linux/x64/debug/bundle before the first build
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
```

## Code
- BEFORE = upstream/dev `a61eb1476ee590945a666833d0538f5ca71300cf` (worktree /home/user/base, detached)
- AFTER = local branch `shots-after-6675` `f17a5b725dec0b08029dc308ba07338ecd10f8f8` = upstream/dev + clean cherry-picks (no conflicts) of e5e8a0caa (test) → 4fd463e66, f08085930 (fix) → f17a5b725 (never pushed)
- Same Flutter 3.50.1, same library, window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical). Light theme, DEBUG banner off, tour skipped.

## Library
- SeforimLibrary `v41-20261126162443`, DB pre-extracted and sha-verified at `/root/.local/share/otzaria/books/seforim.db`; library_loaded.marker touched. No search index (not needed).
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in all runs.
- Positions chosen from the DB (link table, connectionTypeId=1): SA חושן משפט (385) line 275 = לד,ב → אורים (3835) line 570 "לד, ב" and תומים (3836) line 220 "לד, א". SA יורה דעה (383) line 286 = לה,ב → כרתי (3858) line 525 "לה, א" and פלתי (3823) line 199 "לה, א". The primary was opened at that line; the companion line was reached by the app's CompanionBookSync (it opens at index 0).

## What was captured
| file | phase | state (from the widget log) |
|---|---|---|
| before_urim.png | BEFORE | 1 tab, TextBookTab (not Combined), "אורים ותומים, אורים" alone, full width (pane L0–R1205), line 570, heading "סימן לד"; no companion button (no BarButton "תומים") |
| after_urim_tumim.png | AFTER | 1 tab, CombinedTab splitRatio 0.667: right pane "אורים ותומים, אורים" (L412–R1201) line 570, heading "סימן לד"; left pane "אורים ותומים, תומים" (L4–R398) synced to line 220 (לד, א), heading "סימן לד"; toolbar BarButton label "תומים" selected=true, tooltip "הסתר את אורים ותומים, תומים" |
| after_kreti_pleti.png | AFTER | 1 tab, CombinedTab splitRatio 0.667: right "כרתי על שולחן ערוך יורה דעה" line 525, heading "סימן לה"; left "פלתי על שולחן ערוך יורה דעה" synced to line 199 (לה, א), heading "סימן לה"; BarButton label "פלתי" selected=true, tooltip "הסתר את פלתי על שולחן ערוך יורה דעה" |

Before every final shot: nav rail Hebrew [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות], indexingTexts=0, progressIndicators=0, snackbars=0, dialogs=0.

## PNGs (branch qa-shots/6675-real, commit 905f67ae7c44423525053181c433807eea56fde8, at root)
```
after_kreti_pleti.png 1280x800 264040B
after_urim_tumim.png 1280x800 275478B
before_urim.png 1280x800 249675B
```

## [SHOTS] log — BEFORE (final run)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off showCompanionBookByDefault=null
books 8270
exact "אורים ותומים, אורים" matches: [אורים ותומים, אורים official=true [הלכה, שולחן ערוך, מפרשים, אורים ותומים]]
before/urim opened "אורים ותומים, אורים" at line 570: tabs=1 tabTypes=[TextBookTab] isCombinedTab=false
before/urim primary book="אורים ותומים, אורים" official=true state=TextBookLoaded tab.index=570 topLine=570 heading(currentTitle)="סימן לד" topLineText="(ב) פסול מדרבנן ה"ה בועלי ארוסה בלי כתובה פי' בלא ברכה דכלה בלי ברכה א" paneRect=L0 T40 R1205 B800
before/urim companion: none (book opened alone)
before/urim companionTitleOf(primary)="null" openCompanionPane=null
before/urim companion toggle BarButtons=[] Text("תומים") on screen=0
before/urim indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot urim indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready urim window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (before):
```
19:36:17 watching /tmp/shots_before
19:37:00 captured urim wid=8388611 size=1280x800
19:37:00 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off showCompanionBookByDefault=null
books 8270
exact "אורים ותומים, אורים" matches: [אורים ותומים, אורים official=true [הלכה, שולחן ערוך, מפרשים, אורים ותומים]]
after/urim opened "אורים ותומים, אורים" at line 570: tabs=1 tabTypes=[CombinedTab] isCombinedTab=true splitRatio=0.667 right="אורים ותומים, אורים" left="אורים ותומים, תומים"
after/urim primary book="אורים ותומים, אורים" official=true state=TextBookLoaded tab.index=570 topLine=570 heading(currentTitle)="סימן לד" topLineText="(ב) פסול מדרבנן ה"ה בועלי ארוסה בלי כתובה פי' בלא ברכה דכלה בלי ברכה א" paneRect=L412 T44 R1201 B796
after/urim companion book="אורים ותומים, תומים" official=true state=TextBookLoaded tab.index=220 topLine=220 heading(currentTitle)="סימן לד" topLineText="(א) ואצ"ל אם חייבים עליה מיתת ב"ד כו' נראה כל לאוי' שניתן לאזהרת מיתת " paneRect=L4 T44 R398 B796
after/urim companionTitleOf(primary)="אורים ותומים, תומים" openCompanionPane=אורים ותומים, תומים
after/urim companion toggle BarButtons=[label="תומים" tooltip="הסתר את אורים ותומים, תומים" selected=true rect=L707 T56 R805 B88] Text("תומים") on screen=1
after/urim indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot urim indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready urim window=1280x800 view=1280x800 dpr=1.0
exact "כרתי על שולחן ערוך יורה דעה" matches: [כרתי על שולחן ערוך יורה דעה official=true [הלכה, שולחן ערוך, מפרשים, כרתי]]
after/kreti opened "כרתי על שולחן ערוך יורה דעה" at line 525: tabs=1 tabTypes=[CombinedTab] isCombinedTab=true splitRatio=0.667 right="כרתי על שולחן ערוך יורה דעה" left="פלתי על שולחן ערוך יורה דעה"
after/kreti primary book="כרתי על שולחן ערוך יורה דעה" official=true state=TextBookLoaded tab.index=525 topLine=525 heading(currentTitle)="סימן לה" topLineText="(א) או מהשמאל ואם יש בשמאל א' וארבעה בימין ג"כ טריפה דגם זה בכלל חליף " paneRect=L412 T44 R1201 B796
after/kreti companion book="פלתי על שולחן ערוך יורה דעה" official=true state=TextBookLoaded tab.index=199 topLine=199 heading(currentTitle)="סימן לה" topLineText="(א) כל זה מיקרי חליף וטריפה האחרונים ובראשם מהרש"ל חולק להכשירן כי אין" paneRect=L4 T44 R398 B796
after/kreti companionTitleOf(primary)="פלתי על שולחן ערוך יורה דעה" openCompanionPane=פלתי על שולחן ערוך יורה דעה
after/kreti companion toggle BarButtons=[label="פלתי" tooltip="הסתר את פלתי על שולחן ערוך יורה דעה" selected=true rect=L707 T56 R798 B88] Text("פלתי") on screen=1
after/kreti indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot kreti indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready kreti window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (after):
```
19:33:56 watching /tmp/shots_after
19:35:51 captured urim wid=8388611 size=1280x800
19:36:04 captured kreti wid=8388611 size=1280x800
19:36:04 finished
```

## What did not go as planned
1. libjpeg-turbo: the codeload archive URL (github.com/…/archive/refs/tags/2.1.5.tar.gz) is 403; the release asset `releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz` works.
2. `flutter build linux --debug` ended with "File modified during build" (test file was added during the build); `flutter test -d linux` rebuilt fine.
3. The first BEFORE run (very first launch on this machine) showed the welcome tour (skipped by the test) and the "אינדוקס" toast with a progress indicator (indexingTexts=2, progressIndicators=1) because there is no search index. BEFORE was therefore re-run after AFTER (same code a61eb1476, git checkout back); that final run had tour visible 0, indexingTexts=0, progressIndicators=0, and its PNG/log are the ones published. AFTER ran once (clean).
4. `BLoC error in IndexingBloc: Bad state: Cannot add new events after calling close` printed at test teardown (after the shots); no FLUTTER ERROR lines in any run.

## פסקה לשרשור ה-PR
צילומי מסך מהאפליקציה האמיתית בלינוקס (ספרייה v41, ממשק בעברית, חלון 1280x800). הספרים נפתחו במסלול הפתיחה מהספרייה, במקום שיש בו פירוש בשני הספרים.
לפני התיקון (dev), "אורים ותומים, אורים" בסימן לד נפתח לבדו ברוחב מלא, ואין בסרגל כפתור לספר המלווה:
![לפני](https://github.com/dudua99/otzaria/raw/905f67ae7c44423525053181c433807eea56fde8/before_urim.png)
אחרי התיקון, אותו ספר נפתח בכרטיסייה מפוצלת: "אורים" בשני שלישים, ו"תומים" בשליש לצידו. "תומים" עבר לבד לסימן לד (ס"ק א), לפי אותה שורה בשולחן ערוך חושן משפט. בסרגל מופיע הכפתור "תומים" במצב פעיל:
![אורים ותומים](https://github.com/dudua99/otzaria/raw/905f67ae7c44423525053181c433807eea56fde8/after_urim_tumim.png)
כך גם "כרתי על שולחן ערוך יורה דעה" בסימן לה: "פלתי" נפתח לצידו בסימן לה (ס"ק א), והכפתור בסרגל הוא "פלתי":
![כרתי ופלתי](https://github.com/dudua99/otzaria/raw/905f67ae7c44423525053181c433807eea56fde8/after_kreti_pleti.png)

## Test file used (local only, integration_test/shots_6675_test.dart)
```dart
// Local-only helper for the #6675 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6675_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/companion/companion_books.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

String _strip(String s) => s
    .replaceAll(RegExp(r'<[^>]*>'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String _paneInfo(String label, TextBookTab t) {
  final st = t.blocState;
  final top = t.lines.position.value?.topLine;
  var snippet = '-';
  String? heading;
  if (st is TextBookLoaded) {
    heading = st.currentTitle;
    final i = top ?? t.index;
    if (i >= 0 && i < st.content.length) {
      final s = _strip(st.content[i]);
      snippet = s.length > 70 ? s.substring(0, 70) : s;
    }
  }
  Rect? rect;
  for (final e in find.byType(TextBookViewerBloc).evaluate()) {
    if (identical((e.widget as TextBookViewerBloc).tab, t)) rect = _rectOf(e);
  }
  return '$label book="${t.book.title}" official=${t.book.source.isOfficial} '
      'state=${st.runtimeType} tab.index=${t.index} topLine=$top '
      'heading(currentTitle)="$heading" topLineText="$snippet" '
      'paneRect=${rect == null ? '-' : _r(rect)}';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('companion pairs (#6675) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    var nav = _navLabels();
    _note('language code=${settings.state.settingsLanguageCode} '
        'locale=${Platform.localeName} LANG=${Platform.environment['LANG']} nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
        'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
        'indexUpdateMode=${IndexUpdateMode.readStored()} '
        'showCompanionBookByDefault=${Settings.getValue<bool>('key-show-companion-book')}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('books ${library.getAllBooks().length}');
    TextBook pick(String title) {
      final m = books.where((b) => b.title == title).toList();
      _note('exact "$title" matches: ${[for (final b in m) '${b.title} official=${b.source.isOfficial} [${b.categoryPath}]']}');
      return m.firstWhere((b) => b.source.isOfficial, orElse: () => m.first);
    }

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      final view = tester.view;
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note(
        'ready $name window=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
      );
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    Future<void> openAndLog(
      String label,
      String title,
      int line,
      String companionTitle,
      String companionLabel,
    ) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final book = pick(title);
      // The library's path: BookOpenCoordinator(fromLibrary) -> OpenOrFocusTab -> AddTab.
      final c = tester.element(find.byType(NavRailColumn).first);
      bookOpenCoordinatorOf(c, fromLibrary: true)
          .openBook(book, line, '', explicitIndex: true);
      await _waitUntil(tester, () => tabs.state.tabs.isNotEmpty,
          timeout: const Duration(seconds: 30));
      final tab = tabs.state.tabs.first;
      final panes = <TextBookTab>[
        if (tab is CombinedTab) ...[
          if (tab.rightTab is TextBookTab) tab.rightTab as TextBookTab,
          if (tab.leftTab is TextBookTab) tab.leftTab as TextBookTab,
        ] else if (tab is TextBookTab)
          tab,
      ];
      await _waitUntil(
        tester,
        () => panes.every((p) => p.blocState is TextBookLoaded),
        timeout: const Duration(minutes: 2),
      );
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('$label opened "$title" at line $line: tabs=${tabs.state.tabs.length} '
          'tabTypes=${[for (final t in tabs.state.tabs) t.runtimeType]} '
          'isCombinedTab=${tab is CombinedTab}'
          '${tab is CombinedTab ? ' splitRatio=${tab.splitRatio.toStringAsFixed(3)} right="${tab.rightTab.title}" left="${tab.leftTab.title}"' : ''}');
      final primary = panes.first;
      _note(_paneInfo('$label primary', primary));
      if (panes.length > 1) {
        _note(_paneInfo('$label companion', panes[1]));
      } else {
        _note('$label companion: none (book opened alone)');
      }
      _note('$label companionTitleOf(primary)="${companionTitleOf(primary.book)}" '
          'openCompanionPane=${openCompanionPane(tabs.state.tabs, primary)?.book.title}');
      final buttons = [
        for (final e in find.byType(BarButton).evaluate())
          if ((e.widget as BarButton).label == companionLabel ||
              (e.widget as BarButton).tooltip.contains(companionTitle))
            'label="${(e.widget as BarButton).label}" tooltip="${(e.widget as BarButton).tooltip}" '
                'selected=${(e.widget as BarButton).selected} rect=${_rectOf(e) == null ? '-' : _r(_rectOf(e)!)}',
      ];
      _note('$label companion toggle BarButtons=$buttons '
          'Text("$companionLabel") on screen=${find.text(companionLabel).evaluate().where((e) => _rectOf(e) != null).length}');
      _note('$label ${_noise()}');
    }

    await openAndLog('$_phase/urim', 'אורים ותומים, אורים', 570,
        'אורים ותומים, תומים', 'תומים');
    await shot('urim');

    if (_phase == 'after') {
      await openAndLog('after/kreti', 'כרתי על שולחן ערוך יורה דעה', 525,
          'פלתי על שולחן ערוך יורה דעה', 'פלתי');
      await shot('kreti');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
