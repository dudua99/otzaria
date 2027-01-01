// Local-only probe for speed93 (never part of a PR): real app, library v44,
// real engine. For each query: count ticks, total element builds, time.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

const _out = String.fromEnvironment('OUT', defaultValue: '/tmp/w/out');

void _note(String s) {
  // ignore: avoid_print
  print('[S93] $s');
  File('$_out/s93.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('speed93 probe', timeout: Timeout.none, (tester) async {
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await _pumpFor(tester, const Duration(seconds: 20));
    final ctx = tester.element(find.byType(App));
    var builds = 0;
    debugOnRebuildDirtyWidget = (e, b) => builds++;
    for (final query in const ['שלום', 'אברהם', 'תורה']) {
      for (final round in [1, 2]) {
        final tab = SearchingTab('חיפוש: $query', query);
        ctx.read<TabsBloc>().add(AddTab(tab));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.search));
        await _pumpFor(tester, const Duration(seconds: 2));
        var ticks = 0;
        var tickBuilds = 0;
        var states = 0;
        SearchState? prev;
        var lastBuilds = 0;
        final sw = Stopwatch()..start();
        int? firstResultsMs;
        int? countDoneMs;
        int? loadDoneMs;
        int? facetsDoneMs;
        var facetsPendingSeen = false;
        final sub = tab.searchBloc.stream.listen((s) {
          states++;
          final p = prev;
          if (p != null &&
              s.isCounting &&
              p.totalResults != s.totalResults &&
              identical(p.results, s.results)) {
            ticks++;
          }
          if (firstResultsMs == null && s.results.isNotEmpty) firstResultsMs = sw.elapsedMilliseconds;
          if (countDoneMs == null && p != null && p.isCounting && !s.isCounting) countDoneMs = sw.elapsedMilliseconds;
          if (s.facetCountsPending) facetsPendingSeen = true;
          if (loadDoneMs == null && p != null && p.isLoading && !s.isLoading) loadDoneMs = sw.elapsedMilliseconds;
          if (facetsDoneMs == null && p != null && p.facetCountsPending && !s.facetCountsPending) facetsDoneMs = sw.elapsedMilliseconds;
          prev = s;
        });
        builds = 0;
        tab.searchBloc.add(UpdateSearchQuery(query));
        var idle = 0;
        var wasTick = 0;
        while (sw.elapsed < const Duration(seconds: 60)) {
          final before = builds;
          final ticksBefore = ticks;
          await tester.pump(const Duration(milliseconds: 16));
          if (ticks != ticksBefore) tickBuilds += builds - before;
          final st = tab.searchBloc.state;
          idle = (!st.isLoading && !st.isCounting && !st.facetCountsPending) ? idle + 1 : 0;
          if (idle > 60) break;
        }
        await sub.cancel();
        final st = tab.searchBloc.state;
        _note('query="$query" round=$round totalMs=${sw.elapsedMilliseconds} firstResultsMs=$firstResultsMs countDoneMs=$countDoneMs loadDoneMs=$loadDoneMs facetsPendingSeen=$facetsPendingSeen facetsDoneMs=$facetsDoneMs lastState=${st.isLoading}/${st.isCounting}/${st.facetCountsPending} total=${st.totalResults} shown=${st.results.length} states=$states countTicks=$ticks buildsAll=$builds buildsInTickFrames=$tickBuilds');
        ctx.read<TabsBloc>().add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }
    debugOnRebuildDirtyWidget = null;
    _note('DONE');
  });
}
