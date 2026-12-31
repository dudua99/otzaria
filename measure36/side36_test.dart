// LOCAL MEASUREMENT ONLY (speed36), never committed.
// Split view, a text book with 3 commentators at the side: wheel 200 lines down,
// back up to the start, down again. Counts DB reads, link windows, bloc states
// and builds of commentary items per phase.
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
import 'package:window_manager/window_manager.dart';

const _book = String.fromEnvironment('BOOK', defaultValue: 'בראשית');
const _runs = int.fromEnvironment('RUNS', defaultValue: 3);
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
      tab = TextBookTab(book: book, index: 0, commentators: chosen, splitedView: true);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _waitUntil(tester, () {
        final s = tab.bloc.state;
        return s is TextBookLoaded && !s.linksLoading && !s.awaitingInitialLinks;
      });
      await _pumpFor(tester, const Duration(seconds: 4));
      st = tab.bloc.state as TextBookLoaded;
      _note('run=$run split=${st.showSplitView} active=${st.activeCommentators} links=${st.links.length} visible=${st.visibleIndices.length}');
      final reader = find.byType(CombinedView);
      final r = tester.getRect(reader.first);
      final at = Offset(r.center.dx, r.top + r.height * 0.4);
      _note('reader rect ${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()} count=${reader.evaluate().length}');
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      tester.binding.handlePointerEvent(pointer.hover(at));
      final start = st.visibleIndices.isEmpty ? 0 : st.visibleIndices.first;
      int first() {
        final s = tab.bloc.state;
        return s is TextBookLoaded && s.visibleIndices.isNotEmpty ? s.visibleIndices.first : 0;
      }
      Future<void> phase(String name, double dy, bool Function() done) async {
        var states = 0, linkWindows = 0;
        var last = tab.bloc.state;
        final sub = tab.bloc.stream.listen((n) {
          states++;
          if (n is TextBookLoaded && last is TextBookLoaded && !identical(n.linksByLine, (last as TextBookLoaded).linksByLine)) linkWindows++;
          last = n;
        });
        perfCounts.clear();
        final sw = Stopwatch()..start();
        var steps = 0;
        while (!done() && steps < 400) {
          tester.binding.handlePointerEvent(pointer.scroll(Offset(0, dy)));
          steps++;
          await tester.pump(const Duration(milliseconds: 16));
          await Future<void>.delayed(const Duration(milliseconds: 16));
        }
        await _pumpFor(tester, const Duration(milliseconds: 2500));
        await sub.cancel();
        final s = tab.bloc.state as TextBookLoaded;
        _note('run=$run phase=$name steps=$steps ms=${sw.elapsedMilliseconds} first=${first()} links=${s.links.length} '
            'states=$states linkWindows=$linkWindows counts=${Map.fromEntries(perfCounts.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))}');
      }
      await phase('down1', 120, () => first() >= start + 200);
      await phase('up', -120, () => first() <= start);
      await phase('down2', 120, () => first() >= start + 200);
      await phase('up2', -120, () => first() <= start);
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    exit(0);
  });
}
