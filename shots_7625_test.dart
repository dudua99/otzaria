// Local-only helper for the #7625 real-app screenshots (never committed).
// Run: flutter test integration_test/shots_7625_test.dart -d linux \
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
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_defaults.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _target = String.fromEnvironment('TARGET', defaultValue: 'הלכה');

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
  String what = '',
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout $what');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts(RegExp re) => [
  for (final e in find.byType(Text).evaluate())
    if (re.hasMatch((e.widget as Text).data ?? '')) (e.widget as Text).data!,
];

void _screenFacts(String tag) {
  final he = {
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  _note(
    '$tag navRail he=$he indexingTexts=${_texts(RegExp('אינדוקס'))} '
    'progress=${find.byType(CircularProgressIndicator).evaluate().length + find.byType(LinearProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

void _stateFacts(String tag, SearchState s) {
  final cards = find.byType(EngineResultCard).evaluate().toList();
  final shown = [
    for (final e in cards.take(4))
      '#${(e.widget as EngineResultCard).rank} ${(e.widget as EngineResultCard).result.title} | ${(e.widget as EngineResultCard).result.reference}',
  ];
  _note(
    '$tag query="${s.searchQuery}" sort=${s.sortBy} grouping=${s.configuration.resultGrouping} '
    'facets=${s.currentFacets} results=${s.results.length} total=${s.totalResults} '
    'loading=${s.isLoading} earlierButton=${_texts(RegExp('טען תוצאות קודמות'))} '
    'moreButton=${_texts(RegExp('טען תוצאות נוספות'))} cardsBuilt=${cards.length} firstCards=$shown',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _screenFacts('pre-shot ${_phase}_$name');
  _note('ready ${_phase}_$name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
    what: 'capture $name',
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('category click in the results tree (#7625)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    _note('phase=$_phase paths lib=$libPath index=$idxPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await windowManager.setSize(const Size(1440, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }

    // The new engine builds its own index of the library on first start.
    final indexing = ctx.read<IndexingBloc>();
    final t0 = DateTime.now();
    var lastLog = t0;
    var sawProgress = false;
    while (true) {
      final st = indexing.state;
      if (st is IndexingInProgress) sawProgress = true;
      final idle = st is IndexingComplete ||
          ((st is IndexingInitial || st is IndexingStopped) &&
              DateTime.now().difference(t0) > const Duration(seconds: 30));
      if (idle) break;
      if (DateTime.now().difference(lastLog) > const Duration(minutes: 1)) {
        lastLog = DateTime.now();
        _note(
          'indexing ${st.runtimeType} ${st.booksProcessed}/${st.totalBooks} '
          'finalizing=${st is IndexingInProgress && st.isFinalizing} '
          't=${DateTime.now().difference(t0).inSeconds}s',
        );
      }
      if (DateTime.now().difference(t0) > const Duration(minutes: 60)) {
        _note('ABORT: indexing did not finish in 60 min');
        exit(4);
      }
      await tester.pump(const Duration(milliseconds: 500));
    }
    _note(
      'index ready: ${indexing.state.runtimeType} sawProgress=$sawProgress '
      'after ${DateTime.now().difference(t0).inSeconds}s',
    );
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);

    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final tab = SearchingTab(
      'חיפוש: אמר',
      'אמר',
      initialConfiguration: SearchDefaults.withResultPreferences().copyWith(
        sortBy: ResultsOrder.generation,
        resultGrouping: ResultGroupingMode.none,
      ),
    );
    tab.isLeftPaneOpen.value = true;
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.search));
    final bloc = tab.searchBloc;
    await _waitUntil(
      tester,
      () =>
          bloc.state.results.isNotEmpty &&
          !bloc.state.isLoading &&
          bloc.state.facetCounts.isNotEmpty &&
          find.byType(NavTreeTile).evaluate().isNotEmpty,
      timeout: const Duration(minutes: 5),
      what: 'results',
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    _stateFacts('initial', bloc.state);

    final tiles = find.descendant(
      of: find.byType(SearchNavigationTree),
      matching: find.byType(NavTreeTile),
    );
    final top = [
      for (final e in tiles.evaluate())
        if ((e.widget as NavTreeTile).level == 0)
          '${(e.widget as NavTreeTile).title}',
    ];
    _note('tree top-level tiles: $top');
    final rootFacets = {
      for (final f in bloc.state.facetCounts.entries)
        if (f.key.split('/').length == 2) f.key: f.value,
    };
    _note('top-level facet counts: $rootFacets');
    await _shot(tester, '0_initial');

    final target = find.descendant(
      of: find.byType(SearchNavigationTree),
      matching: find.byWidgetPredicate(
        (w) => w is NavTreeTile && w.level == 0 && w.title == _target,
      ),
    );
    if (target.evaluate().isEmpty) {
      _note('ABORT: no top-level tile "$_target"');
      exit(5);
    }
    final countBefore = bloc.state.facetCounts['/$_target'];
    _note('click "$_target" (count=$countBefore)');
    await tester.tap(target.first);
    await _pumpFor(tester, const Duration(seconds: 1));
    await _waitUntil(
      tester,
      () => !bloc.state.isLoading,
      timeout: const Duration(minutes: 2),
      what: 'after click',
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _stateFacts('after click', bloc.state);
    final top2 = [
      for (final e in tiles.evaluate())
        if ((e.widget as NavTreeTile).level == 0)
          '${(e.widget as NavTreeTile).title}${(e.widget as NavTreeTile).isSelected ? "*" : ""}',
    ];
    _note('tree top-level tiles after click (*=selected): $top2');
    await _shot(tester, '1_click_category');

    var earlier = find.textContaining('טען תוצאות קודמות');
    final firstCard = find.byType(EngineResultCard);
    if (earlier.evaluate().isEmpty && firstCard.evaluate().isNotEmpty) {
      final ys = [
        for (final e in firstCard.evaluate())
          tester.getTopLeft(find.byWidget(e.widget)).dy.round(),
      ];
      _note('card tops after click (y): ${ys.take(4).toList()}');
      // scroll the results up a little: is the button just above the window?
      await tester.drag(firstCard.first, const Offset(0, 220));
      await _pumpFor(tester, const Duration(seconds: 2));
      earlier = find.textContaining('טען תוצאות קודמות');
      _stateFacts('after scrolling up 220px', bloc.state);
      if (earlier.evaluate().isNotEmpty) {
        _note(
          'earlier button top y=${tester.getTopLeft(earlier.first).dy.round()}',
        );
        await _shot(tester, '1b_scrolled_up');
      }
    }
    if (earlier.evaluate().isNotEmpty) {
      // the window above: scroll to the top so the button is visible, tap it
      final scrollable = find.descendant(
        of: find.byType(TantivySearchResults),
        matching: find.byType(Scrollable),
      );
      if (scrollable.evaluate().isNotEmpty) {
        final pos = tester.state<ScrollableState>(scrollable.first).position;
        _note('results scroll offset=${pos.pixels.toStringAsFixed(1)}');
      }
      await tester.ensureVisible(earlier.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(earlier.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      await _waitUntil(
        tester,
        () => !bloc.state.isLoading,
        timeout: const Duration(minutes: 2),
        what: 'load earlier',
      );
      await _pumpFor(tester, const Duration(seconds: 4));
      _stateFacts('after load earlier', bloc.state);
      await _shot(tester, '2_load_earlier');
    } else {
      _note('no "טען תוצאות קודמות" button in this phase');
    }

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
