// LOCAL MEASUREMENT ONLY (speed36), never committed.
// Split view, a text book with 3 commentators at the side: wheel 200 lines down,
// back up to the start, down again. Counts DB reads, link windows, bloc states
// and builds of commentary items per phase.
import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/perf_counters_local.dart';
import 'package:otzaria/services/target_line_links_service.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tzurat_hadaf/repository/fixed_page_preferences.dart';
import 'package:window_manager/window_manager.dart';

const _book = String.fromEnvironment('BOOK', defaultValue: 'בראשית');
const _runs = int.fromEnvironment('RUNS', defaultValue: 3);
const _startAt = int.fromEnvironment('START', defaultValue: 300);

void _note(String s) {
  // ignore: avoid_print
  print('[SIDE36] $s');
}

Future<void> _pumpFor(WidgetTester t, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await t.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _waitUntil(WidgetTester t, bool Function() ok, {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await t.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('side commentary scroll', timeout: Timeout.none, (tester) async {
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('lib=${await AppPaths.getLibraryPath()}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    try { ctx.read<IndexingBloc>().add(CancelIndexing()); } catch (_) {}
    await windowManager.setSize(const Size(1600, 1000));
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == _book);
    await FixedPagePreferences.save(book, false);
    for (var run = 1; run <= _runs; run++) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      var tab = TextBookTab(book: book, index: 0, commentators: const [], splitedView: true);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 3));
      var st = tab.bloc.state as TextBookLoaded;
      final avail = st.availableCommentators;
      final want = ['רש"י על $_book', 'רמב"ן על $_book', 'אבן עזרא על $_book'];
      final chosen = [for (final w in want) if (avail.contains(w)) w];
      for (final a in avail) {
        if (chosen.length >= 3) break;
        if (!chosen.contains(a)) chosen.add(a);
      }
      if (run == 1) _note('available=${avail.length} chosen=$chosen');
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      perfCounts.clear();
      tab = TextBookTab(book: book, index: 0, commentators: chosen, splitedView: true, openCommentaryPane: true);
      tabs.add(AddTab(tab));
      await _pumpFor(tester, const Duration(milliseconds: 500));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _waitUntil(tester, () {
        final s = tab.bloc.state;
        return s is TextBookLoaded && !s.linksLoading && !s.awaitingInitialLinks;
      });
      await _pumpFor(tester, const Duration(seconds: 4));
      st = tab.bloc.state as TextBookLoaded;
      _note('run=$run split=${st.showSplitView} active=${st.activeCommentators} links=${st.links.length} visible=${st.visibleIndices.length}');
      final reader = find.byType(CombinedView);
      final names = <String, int>{};
      for (final e in find.byWidgetPredicate((w) => true).evaluate()) {
        final n = e.widget.runtimeType.toString();
        if (n.contains('View') || n.contains('Screen') || n.contains('Reader') || n.contains('Split')) names[n] = (names[n] ?? 0) + 1;
      }
      _note('screen=${ctx.read<NavigationBloc>().state.currentScreen} tabs=${tabs.state.tabs.length} current=${identical(tabs.state.currentTab, tab)} widgets=$names');
      await _waitUntil(tester, () => reader.evaluate().isNotEmpty, timeout: const Duration(seconds: 30));
      final r = tester.getRect(reader.first);
      final at = Offset(r.center.dx, r.top + r.height * 0.4);
      _note('pane: items=${perfCounts['build.commentaryItem']}');
      _note('reader rect ${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()} count=${reader.evaluate().length}');
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      tester.binding.handlePointerEvent(pointer.hover(at));
      final start = st.visibleIndices.isEmpty ? 0 : st.visibleIndices.first;
      int first() {
        final s = tab.bloc.state;
        return s is TextBookLoaded && s.visibleIndices.isNotEmpty ? s.visibleIndices.first : 0;
      }
      Future<void> phase(String name, int from, int to) async {
        var states = 0, linkWindows = 0, loadingMs = 0;
        var last = tab.bloc.state;
        final loadingSw = Stopwatch();
        final sub = tab.bloc.stream.listen((n) {
          states++;
          if (n is TextBookLoaded && last is TextBookLoaded && !identical(n.linksByLine, (last as TextBookLoaded).linksByLine)) linkWindows++;
          if (n is TextBookLoaded) {
            if (n.linksLoading && !loadingSw.isRunning) loadingSw.start();
            if (!n.linksLoading && loadingSw.isRunning) loadingSw.stop();
          }
          last = n;
        });
        perfCounts.clear();
        final sw = Stopwatch()..start();
        var steps = 0;
        final dir = to > from ? 2 : -2;
        for (var line = from + dir; dir > 0 ? line <= to : line >= to; line += dir) {
          unawaited(tab.lines.scrollToLine(line, duration: const Duration(milliseconds: 60), rememberPosition: false));
          steps++;
          await _pumpFor(tester, const Duration(milliseconds: 90));
        }
        await _pumpFor(tester, const Duration(milliseconds: 2500));
        await sub.cancel();
        loadingSw.stop();
        loadingMs = loadingSw.elapsedMilliseconds;
        final s = tab.bloc.state as TextBookLoaded;
        _note('run=$run phase=$name steps=$steps ms=${sw.elapsedMilliseconds} first=${first()} links=${s.links.length} '
            'states=$states linkWindows=$linkWindows loadingMs=$loadingMs tllSize=${TargetLineLinksService.instance.perfCacheSize} counts=${Map.fromEntries(perfCounts.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))}');
      }
      final base = start + _startAt;
      unawaited(tab.lines.scrollToLine(base, duration: Duration.zero, rememberPosition: false));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('run=$run at start first=${first()} openCounts=$perfCounts');
      await phase('down1', base, base + 200);
      await phase('up', base + 200, base);
      await phase('down2', base, base + 200);
      await phase('up2', base + 200, base);
      await phase('down500', base, base + 500);
      await phase('up500', base + 500, base);
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    exit(0);
  });
}
