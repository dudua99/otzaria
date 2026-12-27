// load-newsearch probe (not for a PR): what the app runs per user action of a
// search tab, over the real v44 library and index.
import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';

import '../support/search_engine_test_init.dart';
import 'counting_ops.dart';
import 'real_library.dart';

final events = <String, int>{};
var transitions = 0;
var treeBuilds = 0;

class _Obs extends BlocObserver {
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    final n = event.runtimeType.toString();
    events[n] = (events[n] ?? 0) + 1;
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    transitions++;
    final p = transition.currentState as SearchState;
    final c = transition.nextState as SearchState;
    // the facet tree's buildWhen (full_text_facet_filtering.dart:306)
    if (p.facetCounts != c.facetCounts ||
        p.currentFacets != c.currentFacets ||
        p.isCounting != c.isCounting ||
        p.facetCountsPending != c.facetCountsPending ||
        !identical(p.executedQuery, c.executedQuery) ||
        (p.isLoading && p.results.isEmpty) !=
            (c.isLoading && c.results.isEmpty)) {
      treeBuilds++;
    }
  }
}

final out = StringBuffer();
void row(String s) {
  out.writeln(s);
  stdout.writeln('ROW\t$s');
}

void reset() {
  resetCalls();
  events.clear();
  transitions = 0;
  treeBuilds = 0;
}

void report(String action, int ms) {
  final c = calls.entries.map((e) => '${e.key}=${e.value}').join(',');
  final ev = events.entries.map((e) => '${e.key}=${e.value}').join(',');
  row('$action\t${ms}ms\tengine[$c]\tevents[$ev]\tstates=$transitions\ttree=$treeBuilds');
  for (final e in callers.entries) {
    for (final c in e.value.entries) {
      row('  caller ${e.key} x${c.value}: ${c.key}');
    }
  }
}

Future<int> settle(SearchBloc bloc) async {
  final sw = Stopwatch()..start();
  await Future<void>.delayed(const Duration(milliseconds: 20));
  bool done(SearchState s) =>
      !s.isLoading && !s.isCounting && !s.facetCountsPending;
  if (!done(bloc.state)) {
    await bloc.stream.firstWhere(done).timeout(const Duration(seconds: 60));
  }
  // late background work (facet recount, publish)
  await Future<void>.delayed(const Duration(milliseconds: 300));
  return sw.elapsedMilliseconds - 300;
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('load-newsearch scenario', () async {
    await openRealLibrary();
    await buildIndex();
    final real = await SeforimBackend.instance.operations();
    final ops = CountingOps(real);
    SearchRepository.debugEngine = () async => ops;
    Bloc.observer = _Obs();
    final queries = (Platform.environment['NS_QUERIES'] ?? 'משה רבינו,ויאמר')
        .split(',');
    for (final q in queries) {
      for (var round = 0; round < 2; round++) {
        reset();
        var sw = Stopwatch()..start();
        final bloc = SearchBloc(
          repository: SearchRepository(engineProvider: () async => ops),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        report('[$q r$round] open tab', sw.elapsedMilliseconds);

        reset();
        sw = Stopwatch()..start();
        bloc.add(UpdateSearchQuery(q));
        var ms = await settle(bloc);
        report(
          '[$q r$round] submit total=${bloc.state.totalResults} '
          'shown=${bloc.state.results.length} facets=${bloc.state.facetCounts.length}',
          ms,
        );

        for (var i = 0; i < 3; i++) {
          reset();
          sw = Stopwatch()..start();
          bloc.add(LoadMoreResults());
          ms = await settle(bloc);
          report(
            '[$q r$round] load more #$i shown=${bloc.state.results.length}',
            ms,
          );
        }

        final top = bloc.state.facetCounts.entries
            .where((e) => e.key.split('/').length == 2 && e.key != '/')
            .toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        if (top.isNotEmpty) {
          reset();
          sw = Stopwatch()..start();
          bloc.add(SetFacet(top.first.key));
          ms = await settle(bloc);
          report(
            '[$q r$round] filter ${top.first.key} total=${bloc.state.totalResults}',
            ms,
          );
          reset();
          sw = Stopwatch()..start();
          bloc.add(SetFacet('/'));
          ms = await settle(bloc);
          report('[$q r$round] filter back to / total=${bloc.state.totalResults}', ms);
        }

        reset();
        sw = Stopwatch()..start();
        bloc.add(UpdateSortOrder(ResultsOrder.relevance));
        ms = await settle(bloc);
        report('[$q r$round] order relevance', ms);
        reset();
        bloc.add(UpdateSortOrder(ResultsOrder.catalogue));
        ms = await settle(bloc);
        report('[$q r$round] order catalogue', ms);

        // open a result: the view resolves the book of each shown result
        reset();
        sw = Stopwatch()..start();
        final first = bloc.state.results.first;
        await bloc.resolveBookForIndexedPath(
          first.filePath,
          indexedTitle: first.title,
        );
        report('[$q r$round] resolve first result', sw.elapsedMilliseconds);

        reset();
        sw = Stopwatch()..start();
        await bloc.close();
        await Future<void>.delayed(const Duration(milliseconds: 100));
        report('[$q r$round] close tab', sw.elapsedMilliseconds);
      }
    }
    File(Platform.environment['NS_OUT'] ?? '/root/ns_scenario.tsv')
        .writeAsStringSync(out.toString());
  }, timeout: const Timeout(Duration(hours: 1)));
}
