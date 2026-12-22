DONE

# Real-app shots 7855 (TOC heading rows follow compact density)

Env: Ubuntu 24.04 native (no chroot), 4 CPU, Flutter 3.50.1, Rust (preinstalled rustup), WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 (old-releases pool/universe for avif/dav1d) + libjpeg.so.62 from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, openjdk-17, he_IL.UTF-8, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Window 1600x1000 at (0,0), DPR 1.0. Font: NotoSansHebrew-Regular.ttf.
Library v41-20261126162443: DB parts + joined zst sha-verified (f768b8f8…54ec), search index parts + archive sha-verified (2f5dbbec…b467).
BEFORE = upstream/dev f4a5074dc78cfa604caf20700db7bf02680f2625. AFTER = the branch commits 689024750 (test) + d6da43fda (fix) cherry-picked onto the same dev in a separate local worktree (8118460e5, 93d69a452; never pushed). No app code changed by the harness.

Book: 'דור המלקטים - מידות' (the reporter's book, 141 TOC entries, 19 with children, 3 levels), opened at line 0 with the navigation pane (openLeftPane). Settings: compactMenuMode=false → shot 1_regular; UpdateCompactMenuMode(true) → shot 2_compact (then reset to null).

## Result (heights from the widget tree)
| shot | BEFORE | AFTER |
|---|---|---|
| 1_regular | rows with children 48, leaf rows 42 (17 rows on screen) | identical: 48 / 42 (17 rows); image diff 24 px |
| 2_compact | **unchanged: 48 / 42** (18 rows) | **all heading rows 40** (19 rows); image diff vs BEFORE 24640 px |

No 'אינדוקס' text, Hebrew nav labels, 0 dialogs, 0 snackbars, 0 FLUTTER ERROR lines in both runs. (A first BEFORE run without the search index showed the indexing toast; index installed, BEFORE re-run; only the re-run is used.)

Images (pinned):
- before_1_regular: https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/before_1_regular.png
- before_2_compact: https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/before_2_compact.png
- after_1_regular: https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/after_1_regular.png
- after_2_compact: https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/after_2_compact.png
- compare_2_compact: https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/compare_2_compact.png
(compare_2_compact = before | after side by side, 50%.)

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "דור המלקטים - מידות": 1
book state=TextBookLoaded tiles=17
1_regular: density compact=false compactMenuMode=false NavTreeTile rows on screen=17
1_regular: row "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים" level=1 children=true top=254.0 height=48.0
1_regular: row "א] מקורות" level=2 children=false top=303.0 height=42.0
1_regular: row "ב] הגדר" level=2 children=false top=346.0 height=42.0
1_regular: row "ג] ציורים" level=2 children=false top=389.0 height=42.0
1_regular: row "ד] עמיתך" level=2 children=false top=432.0 height=42.0
1_regular: row "ה] מדרש" level=2 children=false top=475.0 height=42.0
1_regular: row "ו] גר" level=2 children=false top=518.0 height=42.0
1_regular: row "ז] אשתו" level=2 children=false top=561.0 height=42.0
1_regular: row "ח] אלמנה, יתום" level=2 children=false top=604.0 height=42.0
1_regular: row "ט] אונאה במקח וממכר" level=2 children=false top=647.0 height=42.0
1_regular: row "י] שלא לכנות שם רע לחבירו" level=2 children=false top=690.0 height=42.0
1_regular: row "יא] תשובה" level=2 children=false top=733.0 height=42.0
1_regular: row "בצדק תשפט עמיתך" level=1 children=true top=776.0 height=48.0
1_regular: row "סימן רכ"ח סעיף ו' - סעיף כ' – גניבת דעת" level=1 children=true top=825.0 height=48.0
1_regular: distinct row heights={48.0, 42.0}
1_regular: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 1_regular window=1600x1000
2_compact: density compact=true compactMenuMode=true NavTreeTile rows on screen=18
2_compact: row "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים" level=1 children=true top=222.0 height=48.0
2_compact: row "א] מקורות" level=2 children=false top=271.0 height=42.0
2_compact: row "ב] הגדר" level=2 children=false top=314.0 height=42.0
2_compact: row "ג] ציורים" level=2 children=false top=357.0 height=42.0
2_compact: row "ד] עמיתך" level=2 children=false top=400.0 height=42.0
2_compact: row "ה] מדרש" level=2 children=false top=443.0 height=42.0
2_compact: row "ו] גר" level=2 children=false top=486.0 height=42.0
2_compact: row "ז] אשתו" level=2 children=false top=529.0 height=42.0
2_compact: row "ח] אלמנה, יתום" level=2 children=false top=572.0 height=42.0
2_compact: row "ט] אונאה במקח וממכר" level=2 children=false top=615.0 height=42.0
2_compact: row "י] שלא לכנות שם רע לחבירו" level=2 children=false top=658.0 height=42.0
2_compact: row "יא] תשובה" level=2 children=false top=701.0 height=42.0
2_compact: row "בצדק תשפט עמיתך" level=1 children=true top=744.0 height=48.0
2_compact: row "סימן רכ"ח סעיף ו' - סעיף כ' – גניבת דעת" level=1 children=true top=793.0 height=48.0
2_compact: distinct row heights={48.0, 42.0}
2_compact: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 2_compact window=1600x1000
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "דור המלקטים - מידות": 1
book state=TextBookLoaded tiles=17
1_regular: density compact=false compactMenuMode=false NavTreeTile rows on screen=17
1_regular: row "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים" level=1 children=true top=254.0 height=48.0
1_regular: row "א] מקורות" level=2 children=false top=303.0 height=42.0
1_regular: row "ב] הגדר" level=2 children=false top=346.0 height=42.0
1_regular: row "ג] ציורים" level=2 children=false top=389.0 height=42.0
1_regular: row "ד] עמיתך" level=2 children=false top=432.0 height=42.0
1_regular: row "ה] מדרש" level=2 children=false top=475.0 height=42.0
1_regular: row "ו] גר" level=2 children=false top=518.0 height=42.0
1_regular: row "ז] אשתו" level=2 children=false top=561.0 height=42.0
1_regular: row "ח] אלמנה, יתום" level=2 children=false top=604.0 height=42.0
1_regular: row "ט] אונאה במקח וממכר" level=2 children=false top=647.0 height=42.0
1_regular: row "י] שלא לכנות שם רע לחבירו" level=2 children=false top=690.0 height=42.0
1_regular: row "יא] תשובה" level=2 children=false top=733.0 height=42.0
1_regular: row "בצדק תשפט עמיתך" level=1 children=true top=776.0 height=48.0
1_regular: row "סימן רכ"ח סעיף ו' - סעיף כ' – גניבת דעת" level=1 children=true top=825.0 height=48.0
1_regular: distinct row heights={48.0, 42.0}
1_regular: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 1_regular window=1600x1000
2_compact: density compact=true compactMenuMode=true NavTreeTile rows on screen=19
2_compact: row "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים" level=1 children=true top=222.0 height=40.0
2_compact: row "א] מקורות" level=2 children=false top=263.0 height=40.0
2_compact: row "ב] הגדר" level=2 children=false top=304.0 height=40.0
2_compact: row "ג] ציורים" level=2 children=false top=345.0 height=40.0
2_compact: row "ד] עמיתך" level=2 children=false top=386.0 height=40.0
2_compact: row "ה] מדרש" level=2 children=false top=427.0 height=40.0
2_compact: row "ו] גר" level=2 children=false top=468.0 height=40.0
2_compact: row "ז] אשתו" level=2 children=false top=509.0 height=40.0
2_compact: row "ח] אלמנה, יתום" level=2 children=false top=550.0 height=40.0
2_compact: row "ט] אונאה במקח וממכר" level=2 children=false top=591.0 height=40.0
2_compact: row "י] שלא לכנות שם רע לחבירו" level=2 children=false top=632.0 height=40.0
2_compact: row "יא] תשובה" level=2 children=false top=673.0 height=40.0
2_compact: row "בצדק תשפט עמיתך" level=1 children=true top=714.0 height=40.0
2_compact: row "סימן רכ"ח סעיף ו' - סעיף כ' – גניבת דעת" level=1 children=true top=755.0 height=40.0
2_compact: distinct row heights={40.0}
2_compact: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dialogs=0 snackbars=0
ready 2_compact window=1600x1000
finished
```
## watch.log
```
09:23:22 watching /tmp/shots_before
09:23:57 captured 1_regular wid=8388611 size=1600x1000
09:24:02 captured 2_compact wid=8388611 size=1600x1000
09:24:04 finished
09:24:08 watching /tmp/shots_after
09:25:56 captured 1_regular wid=8388611 size=1600x1000
09:26:01 captured 2_compact wid=8388611 size=1600x1000
09:26:02 finished
```
## PNGs
```
after_1_regular.png 1600x1000 154401BB
after_2_compact.png 1600x1000 158067BB
before_1_regular.png 1600x1000 154421BB
before_2_compact.png 1600x1000 156804BB
compare_2_compact.png 1600x500 160983BB
```
## Harness (integration_test/shots_7855_test.dart, local only; run with /root/shots/run_phase.sh <phase>)
```dart
// Local-only helper for the #7855 screenshots (never committed).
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/theme/app_density.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _title = 'דור המלקטים - מידות';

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

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  final tiles = find.byType(NavTreeTile);
  final ctx = tester.element(find.byType(App));
  _note('$name: density compact=${AppDensity.of(tester.element(tiles.first)).isCompact} '
      'compactMenuMode=${ctx.read<SettingsBloc>().state.compactMenuMode} '
      'NavTreeTile rows on screen=${tiles.evaluate().length}');
  var i = 0;
  final heights = <double>{};
  for (final e in tiles.evaluate()) {
    final w = e.widget as NavTreeTile;
    final r = tester.getRect(find.byWidget(w));
    heights.add(r.height);
    if (i++ < 14) {
      _note('$name: row "${w.title}" level=${w.level} children=${w.hasChildren} '
          'top=${r.top.toStringAsFixed(1)} height=${r.height.toStringAsFixed(1)}');
    }
  }
  _note('$name: distinct row heights=$heights');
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

  testWidgets('TOC heading rows in compact density (#7855)', timeout: Timeout.none, (tester) async {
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
    appCtx.read<SettingsBloc>().add(const UpdateCompactMenuMode(false));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == _title).toList();
    _note('books titled "$_title": ${books.length}');
    final tab = TextBookTab(book: books.first, index: 0, openLeftPane: true);
    appCtx.read<TabsBloc>().add(AddTab(tab));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 120; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded && find.byType(NavTreeTile).evaluate().length >= 5) break;
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('book state=${tab.bloc.state.runtimeType} tiles=${find.byType(NavTreeTile).evaluate().length}');
    await _shot(tester, '1_regular');

    appCtx.read<SettingsBloc>().add(const UpdateCompactMenuMode(true));
    await _pumpFor(tester, const Duration(seconds: 3));
    await _shot(tester, '2_compact');

    appCtx.read<SettingsBloc>().add(const UpdateCompactMenuMode(null));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
