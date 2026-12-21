DONE

# Real-app shots 7846 (Tur commentaries keep following the anchor markers when the siman is selected)

Env: fresh container, Ubuntu 24.04 native (no chroot), 4 CPU, Flutter 3.50.1, Rust (preinstalled rustup), WPE runtime SDK 2.48.7 (sha-verified script) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 built from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, he_IL.UTF-8 locale, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Window 1600x1000 at (0,0), DPR 1.0. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/tur-markers-follow-selected-7846 @ ca2b8be5c4778ae5f65c7c31414f15ecfff13e8b (ef2070213 test + ca2b8be5c fix, directly on the same dev, checked out as is). No app code changed.

## Library — v43, NOT v41 (deviation from SHOTS.md, on purpose)
Library v41 (v41-20261126162443, DB + index sha-verified) has NO link_anchor rows for Tur (book 380) → בית יוסף (3900) / דרכי משה (3903): the anchor-marker feature (#7015) cannot show anything there. So seforim.db was replaced by release v43-20261212161059 (parts sha256 6c92da2a…49a / 4dc17b5c…b21, joined db.zst a571e895d435cb8e29564288c88c69598d298ea35c1955cafae29887c108b99a; schema_meta db_version 43). The search index stayed v41 (not used here; no indexing text on screen in any shot).
Siman: טור יורה דעה סימן רמו (הלכות תלמוד תורה) = line 1974, ONE paragraph of 9784 visible chars, 40 anchor markers to בית יוסף and 9 to דרכי משה (v43 link_anchor side 0). Columns via the tab's page-shape layout override (the object the page-shape settings panel writes): right = בית יוסף, left = דרכי משה, bottom off. Anchor markers on (bodyDisplayProfile.showAnchorMarkers=true).

## Steps (same in both phases)
1. Tab 'טור' opened at line 1974 in page-shape view; wait until 2 commentary columns are built.
2. A REAL click (tester.tapAt, real pointer events through the app) on the siman text → selectedIndex=1974. Shot 1 '1_selected_top'. (Guard: if a click lands on an inline link and opens a new tab, that tab is closed and another point is tried — not needed in the final runs: 'after tap: tabs=1 … sel=1974'.)
3. Mouse-WHEEL scrolling (PointerScrollEvent dy=100, 20 steps) on the main text until the sync line (1/3 of the view) is at ~50% of the selected siman. Shot 2 '2_scrolled_mid'.

## Result (widget tree; commentary positions are 0-based list indices — the 'loaded' line shows that the column index at 1/3 = marker target - 1)
| shot | BEFORE (dev) | AFTER (ca2b8be5c) |
|---|---|---|
| 1_selected_top (siman selected, sync line at ~5%) | בית יוסף at 1/3 = 20502 (siman start, target 20503), דרכי משה 6934 | בית יוסף at 1/3 = 20506 (marker 388→20507), דרכי משה 6934 |
| 2_scrolled_mid (sync line at 52.0% / 51.1% ≈ char 5092 / 5001; markers → בית יוסף 20545, דרכי משה 6941) | **בית יוסף 20502, דרכי משה 6934 — still at the start of the siman** | **בית יוסף 20545 (first visible 20541), דרכי משה 6940 — on the passage of the marker that was passed** |

selectedIndex stayed 1974 in all shots of both phases. No 'אינדוקס' text, Hebrew nav labels, 0 dialogs, 0 snackbars, 0 FLUTTER ERROR lines in both final runs.

Images (pinned):
- before_1_selected_top: https://raw.githubusercontent.com/dudua99/otzaria/bad7718fd6cdc031e8056662c1de06c5cb4e8b20/before_1_selected_top.png
- before_2_scrolled_mid: https://raw.githubusercontent.com/dudua99/otzaria/bad7718fd6cdc031e8056662c1de06c5cb4e8b20/before_2_scrolled_mid.png
- after_1_selected_top: https://raw.githubusercontent.com/dudua99/otzaria/bad7718fd6cdc031e8056662c1de06c5cb4e8b20/after_1_selected_top.png
- after_2_scrolled_mid: https://raw.githubusercontent.com/dudua99/otzaria/bad7718fd6cdc031e8056662c1de06c5cb4e8b20/after_2_scrolled_mid.png
- compare_2_scrolled_mid: https://raw.githubusercontent.com/dudua99/otzaria/bad7718fd6cdc031e8056662c1de06c5cb4e8b20/compare_2_scrolled_mid.png
(compare_2_scrolled_mid = before | after side by side, 50%.)

## What did not go as planned
- v41 has no Tur anchors → used the v43 DB (above).
- Native build: libgtk-3-dev was missing for super_native_extensions (atk-sys/gdk-sys); the first 'flutter build linux --debug' ended with 'File modified during build. Build must be rerun.' and passed on the rerun. The CMakeCache from prepare_native_build_dependencies.py had no CMAKE_INSTALL_PREFIX line here; the bundle landed in build/linux/x64/debug/bundle anyway.
- First v43 download was cut (connection reset); resumed with curl -C -.
- BEFORE run 1: the wheel events were sent without a pointer 'add' and did nothing. BEFORE run 2: the click hit an inline marker link and opened פרישה in a new tab. Fixed in the harness; only the 3rd BEFORE run and the single AFTER run are used. The initial position of line 1974 differs slightly between phases (leading edge 0.048 vs 0.092 — layout timing at open); the scrolled state is the same marker in both (5092 vs 5001 chars, both between markers 4910 and 5194).

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "טור": 1
book state=TextBookLoaded lines=7874 pageShape=true anchorMarkers=true columns=[דרכי משה, main, בית יוסף]
loaded: selectedIndex=null main first visible=1973; line 1974 edges=0.048..4.871 passed at 1/3=5.9% ≈ char 579 → expected (by markers) בית יוסף line 20507, דרכי משה line 6935; start of siman would be בית יוסף 20503, דרכי משה 6935
loaded: column "דרכי משה" first visible index=6860, at 1/3 index=6863
loaded: column "בית יוסף" first visible index=20505, at 1/3 index=20506
tap at Offset(762.5, 239.7)
after tap: tabs=1 cur=0 sel=1974 viewers=3
1_selected_top: commentary viewers=2 all viewers=3
1_selected_top: selectedIndex=1974 main first visible=1973; line 1974 edges=0.048..4.871 passed at 1/3=5.9% ≈ char 579 → expected (by markers) בית יוסף line 20507, דרכי משה line 6935; start of siman would be בית יוסף 20503, דרכי משה 6935
1_selected_top: column "דרכי משה" first visible index=6932, at 1/3 index=6934
1_selected_top: column "בית יוסף" first visible index=20500, at 1/3 index=20502
1_selected_top: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 1_selected_top window=1600x1000
wheel at Offset(762.5, 545.5) (main rect Rect.fromLTRB(280.4, 96.0, 1244.6, 995.0))
2_scrolled_mid: commentary viewers=2 all viewers=3
2_scrolled_mid: selectedIndex=1974 main first visible=1974; line 1974 edges=-2.177..2.646 passed at 1/3=52.0% ≈ char 5092 → expected (by markers) בית יוסף line 20545, דרכי משה line 6941; start of siman would be בית יוסף 20503, דרכי משה 6935
2_scrolled_mid: column "דרכי משה" first visible index=6932, at 1/3 index=6934
2_scrolled_mid: column "בית יוסף" first visible index=20500, at 1/3 index=20502
2_scrolled_mid: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 2_scrolled_mid window=1600x1000
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "טור": 1
book state=TextBookLoaded lines=7874 pageShape=true anchorMarkers=true columns=[דרכי משה, main, בית יוסף]
loaded: selectedIndex=null main first visible=1973; line 1974 edges=0.092..4.915 passed at 1/3=5.0% ≈ char 488 → expected (by markers) בית יוסף line 20507, דרכי משה line 6935; start of siman would be בית יוסף 20503, דרכי משה 6935
loaded: column "דרכי משה" first visible index=6860, at 1/3 index=6863
loaded: column "בית יוסף" first visible index=20505, at 1/3 index=20506
tap at Offset(762.5, 279.7)
after tap: tabs=1 cur=0 sel=1974 viewers=3
1_selected_top: commentary viewers=2 all viewers=3
1_selected_top: selectedIndex=1974 main first visible=1973; line 1974 edges=0.092..4.915 passed at 1/3=5.0% ≈ char 488 → expected (by markers) בית יוסף line 20507, דרכי משה line 6935; start of siman would be בית יוסף 20503, דרכי משה 6935
1_selected_top: column "דרכי משה" first visible index=6932, at 1/3 index=6934
1_selected_top: column "בית יוסף" first visible index=20505, at 1/3 index=20506
1_selected_top: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 1_selected_top window=1600x1000
wheel at Offset(762.5, 545.5) (main rect Rect.fromLTRB(280.4, 96.0, 1244.6, 995.0))
2_scrolled_mid: commentary viewers=2 all viewers=3
2_scrolled_mid: selectedIndex=1974 main first visible=1974; line 1974 edges=-2.132..2.691 passed at 1/3=51.1% ≈ char 5001 → expected (by markers) בית יוסף line 20545, דרכי משה line 6941; start of siman would be בית יוסף 20503, דרכי משה 6935
2_scrolled_mid: column "דרכי משה" first visible index=6939, at 1/3 index=6940
2_scrolled_mid: column "בית יוסף" first visible index=20541, at 1/3 index=20545
2_scrolled_mid: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 2_scrolled_mid window=1600x1000
finished
```
## watch.log
```
18:35:09 watching /tmp/shots_before
18:36:17 captured 1_selected_top wid=8388611 size=1600x1000
18:36:27 captured 2_scrolled_mid wid=8388611 size=1600x1000
18:36:29 finished
18:38:09 watching /tmp/shots_after
18:40:20 captured 1_selected_top wid=8388611 size=1600x1000
18:40:30 captured 2_scrolled_mid wid=8388611 size=1600x1000
18:40:32 finished
```
## PNGs (qa-shots/7846-real @ bad7718fd6cdc031e8056662c1de06c5cb4e8b20)
```
before_1_selected_top.png 1600x1000 511668B
before_2_scrolled_mid.png 1600x1000 521806B
after_1_selected_top.png 1600x1000 508270B
after_2_scrolled_mid.png 1600x1000 515510B
compare_2_scrolled_mid.png 1600x500 852098B
```
## Harness (integration_test/shots_7846_test.dart, local only; run: /tmp/sh/run_phase.sh <phase> = flutter test integration_test/shots_7846_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_<phase> --dart-define=PHASE=<phase>, with shot_watch.sh)
```dart
// Local-only helper for the #7846 screenshots (never committed).
import 'dart:io';

import 'package:flutter/gestures.dart';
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
import 'package:otzaria/tabs/models/tab_page_shape_layout.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
// טור יורה דעה סימן רמו (הלכות תלמוד תורה): פסקה אחת, 9784 תווים.
const _line = 1974;
const _charCount = 9784;
// סמני העוגן בשורה (v43): אופסט תו → שורת יעד (targetLineIndex במסד).
const _by = <int, int>{10: 20503, 213: 20505, 388: 20507, 703: 20509, 810: 20511, 873: 20513, 1515: 20515, 1636: 20517, 1714: 20519, 1829: 20521, 1966: 20523, 2029: 20525, 2166: 20527, 2462: 20529, 2642: 20531, 2961: 20533, 3042: 20535, 3218: 20537, 3312: 20539, 4362: 20541, 4837: 20543, 4910: 20545, 5194: 20547, 5659: 20549, 5747: 20551, 5901: 20553, 6274: 20555, 6387: 20557, 6630: 20559, 6775: 20561, 7474: 20563, 8396: 20565, 8701: 20567, 8773: 20569, 8830: 20571, 8881: 20573, 8958: 20575, 9219: 20577, 9316: 20579, 9530: 20581};
const _dm = <int, int>{257: 6935, 828: 6937, 1935: 6939, 1999: 6941, 5127: 6943, 7230: 6945, 7981: 6947, 8070: 6949, 9160: 6951};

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

Future<void> _waitUntil(WidgetTester tester, bool Function() ok, {Duration timeout = const Duration(minutes: 3)}) async {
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

int? _expected(Map<int, int> m, int offset) {
  int? t;
  for (final e in m.entries) {
    if (e.key <= offset) t = e.value;
  }
  return t;
}

void _logState(WidgetTester tester, TextBookTab tab, String name) {
  final st = tab.bloc.state;
  final sel = st is TextBookLoaded ? st.selectedIndex : null;
  final pos = tab.lines.positionsListener.itemPositions.value.toList()..sort((a, b) => a.index.compareTo(b.index));
  final firstVisible = pos.where((p) => p.itemTrailingEdge > 0).map((p) => p.index).firstOrNull;
  final p = pos.where((p) => p.index == _line).firstOrNull;
  String sync = 'line $_line not in view';
  if (p != null) {
    final passed = ((1 / 3 - p.itemLeadingEdge) / (p.itemTrailingEdge - p.itemLeadingEdge)).clamp(0.0, 1.0);
    final offset = (passed * _charCount).floor();
    sync = 'line $_line edges=${p.itemLeadingEdge.toStringAsFixed(3)}..${p.itemTrailingEdge.toStringAsFixed(3)} '
        'passed at 1/3=${(passed * 100).toStringAsFixed(1)}% ≈ char $offset → expected (by markers) בית יוסף line ${_expected(_by, offset)}, דרכי משה line ${_expected(_dm, offset)}; '
        'start of siman would be בית יוסף ${_by.values.first}, דרכי משה ${_dm.values.first}';
  }
  _note('$name: selectedIndex=$sel main first visible=$firstVisible; $sync');
  for (final v in tester.widgetList<SimpleTextViewer>(find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText))) {
    final cp = v.positionsListener?.itemPositions.value.toList() ?? [];
    cp.sort((a, b) => a.index.compareTo(b.index));
    final first = cp.where((p) => p.itemTrailingEdge > 0.001).map((p) => p.index).firstOrNull;
    final at = cp.where((p) => p.itemLeadingEdge <= 1 / 3 && p.itemTrailingEdge > 1 / 3).map((p) => p.index).firstOrNull;
    _note('$name: column "${v.bookTitle}" first visible index=$first, at 1/3 index=$at');
  }
}

Future<void> _shot(WidgetTester tester, TextBookTab tab, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  final cols = find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText);
  for (var i = 0; i < 75 && cols.evaluate().length < 2; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  _note('$name: commentary viewers=${cols.evaluate().length} all viewers=${find.byType(SimpleTextViewer).evaluate().length}');
  _logState(tester, tab, name);
  final texts = _texts().toSet().toList();
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()} '
      'dialogs=${find.byType(Dialog).evaluate().length} snackbars=${find.byType(SnackBar).evaluate().length}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('Tur commentaries follow markers in a selected siman (#7846)', timeout: Timeout.none, (tester) async {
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
    await windowManager.setSize(const Size(1600, 1000));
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
    final tur = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'טור').toList();
    _note('books titled "טור": ${tur.length}');
    final tab = TextBookTab(book: tur.first, index: _line, showPageShapeView: true);
    // אותו override שחלונית ההגדרות של צורת הדף כותבת: בית יוסף מימין, דרכי משה משמאל.
    tab.pageShapeLayout.setOverride(PageShapeTabLayout(
      commentators: const {'right': 'בית יוסף', 'left': 'דרכי משה'},
      visibility: const {'bottom': false, 'bottomRight': false},
    ));
    appCtx.read<TabsBloc>().add(AddTab(tab));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 120; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded &&
          find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText).evaluate().length >= 2) {
        break;
      }
    }
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tab.bloc.state;
    _note('book state=${st.runtimeType} lines=${st is TextBookLoaded ? st.content.length : null} '
        'pageShape=${st is TextBookLoaded ? st.showPageShapeView : null} '
        'anchorMarkers=${st is TextBookLoaded ? st.bodyDisplayProfile.showAnchorMarkers : null} '
        'columns=${tester.widgetList<SimpleTextViewer>(find.byType(SimpleTextViewer)).map((v) => '${v.isMainText ? 'main' : v.bookTitle}').toList()}');
    _logState(tester, tab, 'loaded');

    // לחיצה אמיתית על טקסט הסימן בטור הראשי — בוחרת אותו.
    final main = find.byWidgetPredicate((w) => w is SimpleTextViewer && w.isMainText);
    final r = tester.getRect(main);
    final p = tab.lines.positionsListener.itemPositions.value.where((p) => p.index == _line).firstOrNull;
    final edge = p == null ? 0.1 : p.itemLeadingEdge.clamp(0.0, 1.0);
    final tabsBefore = appCtx.read<TabsBloc>().state.tabs.length;
    for (final c in const [(0.5, 0.112), (0.35, 0.112), (0.65, 0.14), (0.45, 0.17), (0.6, 0.2)]) {
      final at = Offset(r.left + r.width * c.$1, r.top + r.height * (edge + c.$2));
      _note('tap at $at');
      await tester.tapAt(at);
      await _pumpFor(tester, const Duration(seconds: 2));
      final tabs = appCtx.read<TabsBloc>().state;
      final s2 = tab.bloc.state;
      _note('after tap: tabs=${tabs.tabs.length} cur=${tabs.currentTabIndex} sel=${s2 is TextBookLoaded ? s2.selectedIndex : null} '
          'viewers=${find.byType(SimpleTextViewer).evaluate().length}');
      if (tabs.tabs.length > tabsBefore) {
        _note('the click opened a link (new tab ${tabs.tabs.last.title}); closing it and trying another point');
        appCtx.read<TabsBloc>().add(RemoveTab(tabs.tabs.last));
        await _pumpFor(tester, const Duration(seconds: 3));
        continue;
      }
      if (s2 is TextBookLoaded && s2.selectedIndex == _line) break;
    }
    await _pumpFor(tester, const Duration(seconds: 2));
    await _shot(tester, tab, '1_selected_top');

    // גלילה בגלגלת העכבר בטקסט הראשי עד שקו הסנכרון (שליש) עובר באמצע הסימן.
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    final at = r.center;
    await tester.sendEventToBinding(mouse.addPointer(location: at));
    await tester.sendEventToBinding(mouse.hover(at));
    _note('wheel at $at (main rect $r)');
    for (var i = 0; i < 200; i++) {
      final q = tab.lines.positionsListener.itemPositions.value.where((p) => p.index == _line).firstOrNull;
      if (q != null && (1 / 3 - q.itemLeadingEdge) / (q.itemTrailingEdge - q.itemLeadingEdge) >= 0.5) {
        _note('wheel steps=$i');
        break;
      }
      await tester.sendEventToBinding(mouse.scroll(const Offset(0, 100)));
      if (i % 10 == 9) {
        final e = tab.lines.positionsListener.itemPositions.value.where((p) => p.index == _line).firstOrNull;
        _note('wheel step $i edges=${e?.itemLeadingEdge.toStringAsFixed(3)}..${e?.itemTrailingEdge.toStringAsFixed(3)}');
      }
      await _pumpFor(tester, const Duration(milliseconds: 150));
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    await _shot(tester, tab, '2_scrolled_mid');

    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
