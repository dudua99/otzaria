DONE

a11y31s real-app captures for fix/search-siblings-expanded-a11y31 @ 37de6f392. BEFORE = upstream/dev aa70ad07f (the branch sits on it). Ubuntu 24.04.5 native, x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0; clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (6.2 ABI). Debug build, Xvfb :99 1920x1080 + openbox, window 1280x860, DPR 1, light theme, LANG=he_IL.UTF-8.
Library: SeforimLibrary v44-20261218123905 DB (parts 896855774120… / dfbd9a0eb8be…). No prebuilt index: index_a11y_test.dart (= index_6351_test.dart of prbody/eng6351s-fix) ran StartIndexing to IndexingComplete, 8372 books, ~16 min (10:21-10:37Z) on the first build.
Query 'ויאמר משה', result grouping sameSection (the harness sends UpdateResultGrouping; the default is persisted, so the second BEFORE run and AFTER started grouped).
Captures: qa-shots/a11y31-real @ 0d564828d605e5b594b0cab24a26706a45a57ec7. Pixel diff bbox before/after: collapsed (747,393)-(759,708) AE=104, expanded (747,391)-(759,793) AE=120 (only the chevron column).

## [SHOTS] log BEFORE (final run)
```
phase=before paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
current tab SearchingTab query=רבי יוחנן
grouping before=ResultGroupingMode.sameSection
search "רבי יוחנן" grouping=ResultGroupingMode.sameSection total=36463 groups=23892 results=100 mergedIdx=[10, 12, 25, 26, 34, 45, 46, 48, 50, 51, 52, 53]
open search: panel=SidePanel.search dialogs=1 textFields=4 mainWindows=1
current tab SearchingTab query=ויאמר משה
grouping before=ResultGroupingMode.sameSection
search "ויאמר משה" grouping=ResultGroupingMode.sameSection total=3815 groups=3010 results=100 mergedIdx=[1, 2, 3, 4, 5, 9, 10, 14, 16, 17, 18, 19]
badge semantics collapsed: label="נמצאו 4 תוצאות בטווח זה" button=false hasExpandedState=false expanded=false tap=true
pre-shot collapsed nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=null
  merged sections on screen: 4
    section mergedCount=4 siblings=3 at=741,376 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 4 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,530 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,684 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=3 siblings=2 at=741,876 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 3 תוצאות בטווח זה] (rows=1)
ready collapsed window=1280x860
badge semantics expanded: label="נמצאו 4 תוצאות בטווח זה" button=false hasExpandedState=false expanded=false tap=true
pre-shot expanded nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=null
  merged sections on screen: 4
    section mergedCount=4 siblings=3 at=741,376 icons=[layer_24, chevron_up_16] rotationTurns=[] texts=[נמצאו 4 תוצאות בטווח זה, שמות — שמות, פרק ג, שמות — שמות, פרק ג, שמות — שמות, פרק ג] (rows=4)
    section mergedCount=2 siblings=1 at=742,615 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,769 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=3 siblings=2 at=741,961 icons=[layer_24, chevron_down_16] rotationTurns=[] texts=[נמצאו 3 תוצאות בטווח זה] (rows=1)
ready expanded window=1280x860
finished
```
## [SHOTS] log AFTER
```
phase=after paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
current tab SearchingTab query=רבי יוחנן
grouping before=ResultGroupingMode.sameSection
search "רבי יוחנן" grouping=ResultGroupingMode.sameSection total=36463 groups=23892 results=100 mergedIdx=[10, 12, 25, 26, 34, 45, 46, 48, 50, 51, 52, 53]
open search: panel=SidePanel.search dialogs=1 textFields=4 mainWindows=1
current tab SearchingTab query=ויאמר משה
grouping before=ResultGroupingMode.sameSection
search "ויאמר משה" grouping=ResultGroupingMode.sameSection total=3815 groups=3010 results=100 mergedIdx=[1, 2, 3, 4, 5, 9, 10, 14, 16, 17, 18, 19]
badge semantics collapsed: label="נמצאו 4 תוצאות בטווח זה" button=true hasExpandedState=true expanded=false tap=true
pre-shot collapsed nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=null
  merged sections on screen: 4
    section mergedCount=4 siblings=3 at=741,376 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 4 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,530 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,684 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=3 siblings=2 at=741,876 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 3 תוצאות בטווח זה] (rows=1)
ready collapsed window=1280x860
badge semantics expanded: label="נמצאו 4 תוצאות בטווח זה" button=true hasExpandedState=true expanded=true tap=true
pre-shot expanded nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=null
  merged sections on screen: 4
    section mergedCount=4 siblings=3 at=741,376 icons=[layer_24, chevron_down_24] rotationTurns=[0.5] texts=[נמצאו 4 תוצאות בטווח זה, שמות — שמות, פרק ג, שמות — שמות, פרק ג, שמות — שמות, פרק ג] (rows=4)
    section mergedCount=2 siblings=1 at=742,615 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=2 siblings=1 at=742,769 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 2 תוצאות בטווח זה] (rows=1)
    section mergedCount=3 siblings=2 at=741,961 icons=[layer_24, chevron_down_24] rotationTurns=[0.0] texts=[נמצאו 3 תוצאות בטווח זה] (rows=1)
ready expanded window=1280x860
finished
```
## watch.log
```
10:48:42 watching /tmp/shots_before
10:49:57 captured collapsed wid=8388611 size=1280x860
10:50:03 captured expanded wid=8388611 size=1280x860
10:50:05 finished
10:50:50 watching /tmp/shots_after
10:52:49 captured collapsed wid=8388611 size=1280x860
10:52:54 captured expanded wid=8388611 size=1280x860
10:52:57 finished
```
## index run
```
2026-12-31T10:21:39.581510Z state at start IndexingInProgress 181/8372
2026-12-31T10:22:09.836731Z IndexingInProgress 437/8372 finalizing=false scanning=false
...
2026-12-31T10:37:17.793379Z IndexingInProgress 8313/8372 finalizing=false scanning=false
2026-12-31T10:37:40.098672Z END IndexingComplete null/null 
```
## Harness integration_test/shots_a11y31_test.dart (local only)
```dart
// Local-only helper for the a11y31 screenshots (never committed).
// Run: flutter test integration_test/shots_6351_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _query = String.fromEnvironment('QUERY', defaultValue: 'רבי יוחנן');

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


String _clip(String s, [int n = 60]) => s.length > n ? s.substring(0, n) : s;

void _state(String name) {
  final nav = <String, int>{
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  final indexing = <String>{
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  };
  _note(
    'pre-shot $name nav=$nav indexing=$indexing '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'panel=${SidePanelsController.current.panel}',
  );
  _sections();
}

final _sectionFinder = find.byWidgetPredicate(
  (w) => w.runtimeType.toString().startsWith('MergedSiblingsSection'),
);

String _iconName(int cp) {
  if (cp == FluentIcons.chevron_down_16_regular.codePoint) return 'chevron_down_16';
  if (cp == FluentIcons.chevron_up_16_regular.codePoint) return 'chevron_up_16';
  if (cp == FluentIcons.chevron_down_24_regular.codePoint) return 'chevron_down_24';
  if (cp == FluentIcons.layer_24_regular.codePoint) return 'layer_24';
  return 'U+${cp.toRadixString(16)}';
}

void _sections() {
  final secs = _sectionFinder.evaluate().toList();
  _note('  merged sections on screen: ${secs.length}');
  for (final e in secs.take(4)) {
    final w = e.widget as dynamic;
    final box = e.renderObject as RenderBox?;
    final at = box != null && box.hasSize ? box.localToGlobal(Offset.zero) : null;
    final icons = [
      for (final i in find.descendant(of: find.byWidget(e.widget), matching: find.byType(Icon)).evaluate())
        _iconName(((i.widget as Icon).icon)!.codePoint),
    ];
    final rots = [
      for (final r in find.descendant(of: find.byWidget(e.widget), matching: find.byType(AnimatedRotation)).evaluate())
        (r.widget as AnimatedRotation).turns,
    ];
    final texts = [
      for (final t in find.descendant(of: find.byWidget(e.widget), matching: find.byType(Text)).evaluate())
        _clip((t.widget as Text).data ?? '', 50),
    ];
    _note('    section mergedCount=${w.mergedCount} siblings=${(w.siblings as List).length} at=${at?.dx.round()},${at?.dy.round()} icons=$icons rotationTurns=$rots texts=${texts.take(4).toList()} (rows=${texts.length})');
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

SidePanelsController _panels(WidgetTester tester) =>
    SidePanelsController.of(tester.element(find.byType(MainWindowScreen)));

Future<void> _openAdvanced(WidgetTester tester, String query) async {
  _panels(tester).close();
  await _pumpFor(tester, const Duration(seconds: 1));
  _panels(tester).openSearch(
    const SearchPanelRequest(initialSearchMode: SearchMode.advanced),
  );
  await _pumpFor(tester, const Duration(seconds: 2));
  _note('open search: panel=${_panels(tester).panel} '
      'dialogs=${find.byType(SearchDialog).evaluate().length} '
      'textFields=${find.byType(TextField).evaluate().length} '
      'mainWindows=${find.byType(MainWindowScreen).evaluate().length}');
  await _waitUntil(
    tester,
    () => find.descendant(of: find.byType(SearchDialog), matching: find.byType(TextField)).evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
  );
  final field = find.descendant(of: find.byType(SearchDialog), matching: find.byType(TextField)).first;
  await tester.enterText(field, query);
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('merged siblings chevron (a11y31) $_phase', timeout: Timeout.none, (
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
    _note('phase=$_phase paths lib=$libPath index=${await AppPaths.getIndexPath()}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 860));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    final sem = tester.ensureSemantics();


    for (final q in [_query, 'ויאמר משה', 'אמר רבא', 'בית שמאי']) {
      await _openAdvanced(tester, q);
      final submit = find.byKey(const ValueKey('search-dialog-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await _pumpFor(tester, const Duration(seconds: 10));
      final cur = tabs.state.currentTab;
      _note('current tab ${cur.runtimeType} ${cur is SearchingTab ? 'query=${cur.queryController.text}' : ''}');
      if (cur is! SearchingTab) throw StateError('no search tab');

      await _waitUntil(tester, () => !cur.searchBloc.state.isLoading && cur.searchBloc.state.results.isNotEmpty, timeout: const Duration(minutes: 2));
      _note('grouping before=${cur.searchBloc.state.configuration.resultGrouping}');
      if (cur.searchBloc.state.configuration.resultGrouping != ResultGroupingMode.sameSection) {
        final oldResults = cur.searchBloc.state.results;
        cur.searchBloc.add(UpdateResultGrouping(ResultGroupingMode.sameSection));
        await _waitUntil(tester, () => !identical(cur.searchBloc.state.results, oldResults) && !cur.searchBloc.state.isLoading && cur.searchBloc.state.results.isNotEmpty, timeout: const Duration(minutes: 2));
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      final st = cur.searchBloc.state;
      final mergedIdx = [for (var i = 0; i < st.results.length; i++) if (st.results[i].mergedCount > 1) i];
      _note('search "$q" grouping=${st.configuration.resultGrouping} total=${st.totalResults} groups=${st.totalGroups} results=${st.results.length} mergedIdx=${mergedIdx.take(12).toList()}');
      if (mergedIdx.isNotEmpty && mergedIdx.first < 3) break;
    }
    await _waitUntil(tester, () => _sectionFinder.evaluate().isNotEmpty, timeout: const Duration(seconds: 30));
    final first = _sectionFinder.first;
    final badge = find.descendant(of: first, matching: find.byType(InkWell)).first;
    String semOf() {
      final n = tester.getSemantics(badge);
      final d = n.getSemanticsData();
      return 'label="${d.label}" button=${d.hasFlag(SemanticsFlag.isButton)} '
          'hasExpandedState=${d.hasFlag(SemanticsFlag.hasExpandedState)} '
          'expanded=${d.hasFlag(SemanticsFlag.isExpanded)} tap=${d.hasAction(SemanticsAction.tap)}';
    }
    _note('badge semantics collapsed: ${semOf()}');
    await _shot(tester, 'collapsed');
    await tester.tap(badge);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('badge semantics expanded: ${semOf()}');
    await _shot(tester, 'expanded');
    sem.dispose();

    SidePanelsController.current.close();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
