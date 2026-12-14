DONE

# 7269q — real-app shots

Environment: Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (2.1.5, SIMD off), Xvfb :99 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset, DPR 1, window 1280x800, library v41-20261126162443 seforim.db (part sha256 verified), no index.
BEFORE = upstream/dev aa2dcb38d; AFTER = fix/toc-search-expand-7269 cfcc8584d (directly on aa2dcb38d).
PNGs: qa-shots/7269-real 80d9e07d1 — before_/after_/compare_ {tree_collapsed, search_daf_mem, search_cleared}; 1280x800, compare 2560x800 (before|after).
Not as planned: first BEFORE run used 'ברכות' — v41 TOC is flat dapim (no chapters), so the bug cannot show; switched to 'חברותא על שבת' (chapter → daf). That first run also showed the indexing toast; the final runs did not.

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
saved toc level=1 autoExpand=true
collapsed TocViewer=1 rows(12): [פרק ראשון - יציאות השבת [closed], פרק שני - במה מדליקין [closed], פרק שלישי - כירה [closed], פרק רביעי - במה טומנין [closed], פרק חמישי - במה בהמה [closed], פרק שישי - במה אשה [closed], פרק שביעי - כלל גדול [closed], פרק שמיני - המוציא יין [closed], פרק תשיעי - אמר רבי עקיבא [closed], פרק עשירי - המצניע [closed], פרק אחד עשרה - הזורק [closed], פרק שנים עשרה - הבונה [closed]]
collapsed indexing texts: []
ready tree_collapsed window=1280x800
toc text fields=1
search TocViewer=1 rows(2): [פרק שלישי - כירה [closed], פרק רביעי - במה טומנין [closed]]
search indexing texts: []
ready search_daf_mem window=1280x800
cleared TocViewer=1 rows(12): [פרק ראשון - יציאות השבת [closed], פרק שני - במה מדליקין [closed], פרק שלישי - כירה [closed], פרק רביעי - במה טומנין [closed], פרק חמישי - במה בהמה [closed], פרק שישי - במה אשה [closed], פרק שביעי - כלל גדול [closed], פרק שמיני - המוציא יין [closed], פרק תשיעי - אמר רבי עקיבא [closed], פרק עשירי - המצניע [closed], פרק אחד עשרה - הזורק [closed], פרק שנים עשרה - הבונה [closed]]
cleared indexing texts: []
ready search_cleared window=1280x800
finished
08:18:33 watching /tmp/shots_before
08:19:21 captured tree_collapsed wid=8388611 size=1280x800
08:19:28 captured search_daf_mem wid=8388611 size=1280x800
08:19:35 captured search_cleared wid=8388611 size=1280x800
08:19:36 finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
saved toc level=1 autoExpand=true
collapsed TocViewer=1 rows(12): [פרק ראשון - יציאות השבת [closed], פרק שני - במה מדליקין [closed], פרק שלישי - כירה [closed], פרק רביעי - במה טומנין [closed], פרק חמישי - במה בהמה [closed], פרק שישי - במה אשה [closed], פרק שביעי - כלל גדול [closed], פרק שמיני - המוציא יין [closed], פרק תשיעי - אמר רבי עקיבא [closed], פרק עשירי - המצניע [closed], פרק אחד עשרה - הזורק [closed], פרק שנים עשרה - הבונה [closed]]
collapsed indexing texts: []
ready tree_collapsed window=1280x800
toc text fields=1
search TocViewer=1 rows(13): [פרק שלישי - כירה [open], פרק שלישי - כירה, דף מ., פרק שלישי - כירה, דף מ:, פרק שלישי - כירה, דף מא., פרק שלישי - כירה, דף מא:, פרק שלישי - כירה, דף מב., פרק שלישי - כירה, דף מב:, פרק שלישי - כירה, דף מג., פרק שלישי - כירה, דף מג:, פרק שלישי - כירה, דף מד., פרק שלישי - כירה, דף מד:, פרק שלישי - כירה, דף מה., פרק שלישי - כירה, דף מה:]
search indexing texts: []
ready search_daf_mem window=1280x800
cleared TocViewer=1 rows(12): [פרק ראשון - יציאות השבת [closed], פרק שני - במה מדליקין [closed], פרק שלישי - כירה [closed], פרק רביעי - במה טומנין [closed], פרק חמישי - במה בהמה [closed], פרק שישי - במה אשה [closed], פרק שביעי - כלל גדול [closed], פרק שמיני - המוציא יין [closed], פרק תשיעי - אמר רבי עקיבא [closed], פרק עשירי - המצניע [closed], פרק אחד עשרה - הזורק [closed], פרק שנים עשרה - הבונה [closed]]
cleared indexing texts: []
ready search_cleared window=1280x800
finished
08:19:43 watching /tmp/shots_after
08:21:23 captured tree_collapsed wid=8388611 size=1280x800
08:21:29 captured search_daf_mem wid=8388611 size=1280x800
08:21:36 captured search_cleared wid=8388611 size=1280x800
08:21:38 finished
```
## Test file (local only)
```dart
// Local-only helper for the #7269 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/toc_expansion_settings.dart';
import 'package:otzaria/text_book/view/toc_navigator_screen.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_panel_search.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void _logTree(WidgetTester tester, String phase) {
  final rows = [
    for (final t in tester.widgetList<NavTreeTile>(find.descendant(
      of: find.byType(TocViewer),
      matching: find.byType(NavTreeTile),
    )))
      '${t.title}${t.hasChildren ? (t.isExpanded ? ' [open]' : ' [closed]') : ''}',
  ];
  _note('$phase TocViewer=${find.byType(TocViewer).evaluate().length} rows(${rows.length}): ${rows.take(40).toList()}');
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$phase indexing texts: $busy');
}

Finder _tocField() => find.descendant(
      of: find.byType(TocViewer),
      matching: find.byType(TextField),
    );

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('toc search expansion (#7269)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // "כווץ הכל" בתפריט ההרחבה של העץ — נשמר לכל הספרים (#3236).
    await TocExpansionSettings.saveLevel(1);
    _note('saved toc level=1 autoExpand=${TocExpansionSettings.autoExpand.value}');

    tabs.add(AddTab(TextBookTab(
      book: TextBook(title: 'חברותא על שבת'),
      index: 0,
      openLeftPane: true,
    )));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => find.byType(TocViewer).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 6));
    _logTree(tester, 'collapsed');
    await _shot(tester, 'tree_collapsed');

    if (_tocField().evaluate().isEmpty) {
      final toggle = find.descendant(
        of: find.byType(NavPanelSearchToggle),
        matching: find.byType(IconButton),
      );
      _note('search toggle buttons=${toggle.evaluate().length}');
      if (toggle.evaluate().isNotEmpty) await tester.tap(toggle.first);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('toc text fields=${_tocField().evaluate().length}');
    await tester.enterText(_tocField().first, 'דף מ');
    await _pumpFor(tester, const Duration(seconds: 3));
    _logTree(tester, 'search');
    await _shot(tester, 'search_daf_mem');

    await tester.enterText(_tocField().first, '');
    await _pumpFor(tester, const Duration(seconds: 3));
    _logTree(tester, 'cleared');
    await _shot(tester, 'search_cleared');

    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
