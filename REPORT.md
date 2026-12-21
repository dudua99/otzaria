DONE

# Real-app shots 7994 (one search hint "איתור כותרת" in every navigation-panel tab)

Env: fresh container, Ubuntu 24.04.5 native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, Rust (preinstalled rustup, toolchain 1.99.0 from rust-toolchain.toml), WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg.so.62 built from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, he_IL.UTF-8 locale, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew". Window 1400x900 at (0,0), DPR 1.0.
Library v41 (v41-20261126162443): DB parts + joined zst sha256 verified (9ab3a8f4…, ae0cd413…, f768b8f8…); search index parts + archive verified (7420c6d0…, bcaaf635…, 2f5dbbec…) and installed in ~/.local/share/otzaria/index.
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/toc-search-hint-ellipsis-7994 @ 475403dbb2879f13dde4d1b38d9c3b488362f8ce (135cbf4fb test + 475403dbb fix directly on the same dev, checked out as is, no cherry-pick). No app code changed.

Book: בראשית (library book with an alternative-headings structure "פרשות"), TextBookTab at line 0, navigation pane opened with the book's own ToggleLeftPane(true) event (the pane was closed by default), tabs chosen by tapping their labels. Shot 3: a commentators tab "מפרשים | בראשית" (CommentatorsTab(sourceTab: tab), what "פתח כרטיסיית מפרשים" adds), navigation pane opened by tapping its NavPanelToggleButton.

## Result (hint text of the visible search field, read from the widget tree — InputDecorator.decoration.hintText)
| shot | BEFORE (dev) | AFTER (475403dbb) |
|---|---|---|
| 1_nav_tab (ניווט) | "איתור כותרת" | "איתור כותרת" (pixel AE=0 vs BEFORE) |
| 2_headings_tab (כותרות, structure פרשות) | **"איתור כותרת..."** | **"איתור כותרת"** |
| 3_commentary_nav_tab (commentators tab, ניווט) | **"איתור כותרת..."** | **"איתור כותרת"** |

Pixel check: shots 2 and 3 differ from BEFORE in exactly 23 pixels, bounding box 14x3 at (1157,175) — the three dots at the end of the hint, nothing else on screen changed. Shot 1 is pixel-identical.
No 'אינדוקס' text in any shot of the final runs, nav labels Hebrew, 0 FLUTTER ERROR lines.
PDF commentators tab (4th place of the fix) not captured — not in the task's states.

Images (pinned, qa-shots/7994-real @ 5c18de2a780b0e5a46cb4cbce033758624bbc170):
- before_1_nav_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/before_1_nav_tab.png
- after_1_nav_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/after_1_nav_tab.png
- before_2_headings_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/before_2_headings_tab.png
- after_2_headings_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/after_2_headings_tab.png
- before_3_commentary_nav_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/before_3_commentary_nav_tab.png
- after_3_commentary_nav_tab: https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/after_3_commentary_nav_tab.png
- compare (crop 440x100+960+120 of the search field, x2, BEFORE above AFTER): https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/compare_1_nav_tab.png , https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/compare_2_headings_tab.png , https://raw.githubusercontent.com/dudua99/otzaria/5c18de2a780b0e5a46cb4cbce033758624bbc170/compare_3_commentary_nav_tab.png

## What did not go as planned
- First BEFORE run: no search index installed yet → the app started indexing and "אינדוקס ספרים" was on screen; and the commentators tab's navigation pane is closed by default (no hint visible in shot 3). Fixed by installing the v41 index (partial index dir removed first) and tapping the nav-pane toggle. Only the second BEFORE run and the single AFTER run are used.

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "בראשית": 1
book state=TextBookLoaded lines=1584 leftPane=false
after ToggleLeftPane(true): leftPane=true
tap tab "ניווט": in Tab=1 any=1
1_nav_tab: hints=["איתור כותרת" @(1029,148 282x48)]
1_nav_tab: selected-nav-tab-labels-present=[ניווט, כותרות, חיפוש]
1_nav_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_nav_tab window=1400x900
tap tab "כותרות": in Tab=1 any=1
2_headings_tab: hints=["איתור כותרת..." @(1029,148 282x48)]
2_headings_tab: selected-nav-tab-labels-present=[ניווט, כותרות, חיפוש, פרשות]
2_headings_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_headings_tab window=1400x900
tabs=[בראשית, מפרשים | בראשית] current=1
commentators screen=1 navToggle=1 hints=[]
after nav toggle tap: labels=[ניווט, חיפוש]
3_commentary_nav_tab: hints=["איתור כותרת..." @(1009,148 302x48)]
3_commentary_nav_tab: selected-nav-tab-labels-present=[ניווט, חיפוש]
3_commentary_nav_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 3_commentary_nav_tab window=1400x900
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "בראשית": 1
book state=TextBookLoaded lines=1584 leftPane=false
after ToggleLeftPane(true): leftPane=true
tap tab "ניווט": in Tab=1 any=1
1_nav_tab: hints=["איתור כותרת" @(1029,148 282x48)]
1_nav_tab: selected-nav-tab-labels-present=[ניווט, כותרות, חיפוש]
1_nav_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_nav_tab window=1400x900
tap tab "כותרות": in Tab=1 any=1
2_headings_tab: hints=["איתור כותרת" @(1029,148 282x48)]
2_headings_tab: selected-nav-tab-labels-present=[ניווט, כותרות, חיפוש, פרשות]
2_headings_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_headings_tab window=1400x900
tabs=[בראשית, מפרשים | בראשית] current=1
commentators screen=1 navToggle=1 hints=[]
after nav toggle tap: labels=[ניווט, חיפוש]
3_commentary_nav_tab: hints=["איתור כותרת" @(1009,148 302x48)]
3_commentary_nav_tab: selected-nav-tab-labels-present=[ניווט, חיפוש]
3_commentary_nav_tab: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 3_commentary_nav_tab window=1400x900
finished
```
## watch.log
```
19:32:54 watching /tmp/shots_before
19:33:46 captured 1_nav_tab wid=8388611 size=1400x900
19:33:53 captured 2_headings_tab wid=8388611 size=1400x900
19:34:07 captured 3_commentary_nav_tab wid=8388611 size=1400x900
19:34:07 finished
19:34:43 watching /tmp/shots_after
19:36:32 captured 1_nav_tab wid=8388611 size=1400x900
19:36:39 captured 2_headings_tab wid=8388611 size=1400x900
19:36:53 captured 3_commentary_nav_tab wid=8388611 size=1400x900
19:36:53 finished
```
## PNGs (qa-shots/7994-real @ 5c18de2a780b0e5a46cb4cbce033758624bbc170)
```
after_1_nav_tab.png 1400x900 186980B
after_2_headings_tab.png 1400x900 187536B
after_3_commentary_nav_tab.png 1400x900 54007B
before_1_nav_tab.png 1400x900 186980B
before_2_headings_tab.png 1400x900 187609B
before_3_commentary_nav_tab.png 1400x900 54085B
compare_1_nav_tab.png 880x400 17156B
compare_2_headings_tab.png 880x400 17626B
compare_3_commentary_nav_tab.png 880x400 15825B
```

## Harness (integration_test/shots_7994_test.dart, local only; flutter test integration_test/shots_7994_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after)
```dart
// Local-only helper for the #7994 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/commentators_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

/// רמזי שדות הקלט הנראים (InputDecorator), עם המיקום על המסך.
List<String> _hints(WidgetTester tester) {
  final out = <String>[];
  for (final e in find.byType(InputDecorator).evaluate()) {
    final w = e.widget as InputDecorator;
    final h = w.decoration.hintText;
    if (h == null || h.isEmpty) continue;
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final r = ro.localToGlobal(Offset.zero) & ro.size;
    if (r.width <= 0 || r.height <= 0) continue;
    out.add('"$h" @(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})');
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$name: hints=${_hints(tester)}');
  _note('$name: selected-nav-tab-labels-present=${['ניווט', 'כותרות', 'חיפוש', 'פרשות'].where(texts.contains).toList()}');
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<bool> _tapTabLabel(WidgetTester tester, String label) async {
  final f = find.descendant(of: find.byType(Tab), matching: find.text(label));
  final f2 = f.evaluate().isNotEmpty ? f : find.text(label);
  _note('tap tab "$label": in Tab=${f.evaluate().length} any=${find.text(label).evaluate().length}');
  if (f2.evaluate().isEmpty) return false;
  await tester.tap(f2.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
  return true;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('nav panel search hint (#7994)', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final appCtx = tester.element(find.byType(App));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'בראשית').toList();
    _note('books titled "בראשית": ${books.length}');
    final tab = TextBookTab(book: books.first, index: 0);
    appCtx.read<TabsBloc>().add(AddTab(tab));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 120; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    var st = tab.bloc.state;
    _note('book state=${st.runtimeType} lines=${st is TextBookLoaded ? st.content.length : null} '
        'leftPane=${st is TextBookLoaded ? st.showLeftPane : null}');
    if (st is TextBookLoaded && !st.showLeftPane) {
      tab.bloc.add(const ToggleLeftPane(true));
      await _pumpFor(tester, const Duration(seconds: 3));
      st = tab.bloc.state;
      _note('after ToggleLeftPane(true): leftPane=${st is TextBookLoaded ? st.showLeftPane : null}');
    }
    await _tapTabLabel(tester, 'ניווט');
    await _shot(tester, '1_nav_tab');
    await _tapTabLabel(tester, 'כותרות');
    await _pumpFor(tester, const Duration(seconds: 2));
    await _shot(tester, '2_headings_tab');

    final ctab = CommentatorsTab(sourceTab: tab);
    appCtx.read<TabsBloc>().add(AddTab(ctab, insertAdjacent: true));
    await _pumpFor(tester, const Duration(seconds: 8));
    _note('tabs=${appCtx.read<TabsBloc>().state.tabs.map((t) => t.title).toList()} '
        'current=${appCtx.read<TabsBloc>().state.currentTabIndex}');
    final toggle = find.descendant(
      of: find.byType(CommentatorsTabScreen),
      matching: find.byType(NavPanelToggleButton),
    );
    _note('commentators screen=${find.byType(CommentatorsTabScreen).evaluate().length} navToggle=${toggle.evaluate().length} hints=${_hints(tester)}');
    if (toggle.evaluate().isNotEmpty) {
      await tester.tap(toggle.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('after nav toggle tap: labels=${['ניווט', 'מפרשים', 'חיפוש'].where(_texts().contains).toList()}');
    }
    await _shot(tester, '3_commentary_nav_tab');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
