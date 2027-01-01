// cnttwo0101: a local measurement only, never in a PR.
// The request is built from a default SearchState exactly as SearchBloc
// builds it for a new search; the time until the first results and until the
// count is final is taken from searchTextsStreamWithCounts.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_query_builder.dart';
import 'package:otzaria/search/search_repository.dart';

import '../support/search_engine_test_init.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('cnt probe', () async {
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final env = Platform.environment;
    final out = File(env['CNT_OUT']!).openWrite(mode: FileMode.append);
    void note(String s) {
      // ignore: avoid_print
      print('[CNT] $s');
      out.writeln(s);
    }

    final engine = await SearchEngine.newInstance(path: env['CNT_INDEX']!);
    await RustSearchEngineOperations.prepareCancellation(engine);
    final ops = RustSearchEngineOperations(engine);
    final repository = SearchRepository(engineProvider: () async => ops);
    note('engine open');
    const state = SearchState();
    note(
      'defaults facets=${state.currentFacets} limit=${state.numResults} '
      'distance=${state.distance} scope=${state.proximityScope} '
      'mode=${state.configuration.searchMode} order=${state.sortBy} '
      'grouping=${state.configuration.resultGrouping} '
      'wordMatch=${state.wordMatchMode}/${state.wordMatchCount}',
    );
    final queries = env['CNT_QUERIES']!.split('|');
    final rounds = int.parse(env['CNT_ROUNDS'] ?? '2');
    for (final query in queries) {
      for (var round = 1; round <= rounds; round++) {
        final request = SearchEngineRequest(
          query: SearchQueryBuilder.engineQuery(query),
          facets: List.unmodifiable(state.currentFacets),
          limit: state.numResults,
          distance: state.distance,
          negativeQuery: SearchQueryBuilder.sanitizeQuery(''),
          negativeDistance: state.distance,
          scope: state.proximityScope,
          negativeScope: state.proximityScope,
          searchMode: state.configuration.searchMode,
          order: state.sortBy,
          grouping: state.configuration.resultGrouping.engineGrouping,
          wordMatchMode: state.wordMatchMode,
          wordMatchCount: state.wordMatchCount,
          anyOrder: state.configuration.appliesAnyOrder(
            customSpacing: const {},
            query: query,
          ),
          cancelRequestId: LexicalSearchRequestIds.next(),
        );
        final sw = Stopwatch()..start();
        int? firstCountMs;
        int? firstResultsMs;
        int? finalCountMs;
        int? total;
        var progress = 0;
        var shown = 0;
        final limit = Duration(
          seconds: int.parse(env['CNT_LIMIT_S'] ?? '180'),
        );
        var timedOut = false;
        await for (final u in repository
            .searchTextsStreamWithCounts(request, chunkSize: 50)
            .timeout(limit, onTimeout: (sink) {
              timedOut = true;
              sink.close();
            })) {
          if (u.totalCount != null) {
            firstCountMs ??= sw.elapsedMilliseconds;
            total = u.totalCount;
            if (u is SearchCountProgress) {
              progress++;
            } else {
              finalCountMs ??= sw.elapsedMilliseconds;
            }
          }
          if (u.results.isNotEmpty) {
            firstResultsMs ??= sw.elapsedMilliseconds;
            shown += u.results.length;
          }
        }
        note(
          'query="$query" round=$round firstCountMs=$firstCountMs '
          'firstResultsMs=$firstResultsMs finalCountMs=$finalCountMs '
          'streamEndMs=${sw.elapsedMilliseconds} total=$total '
          'progressEvents=$progress shown=$shown timedOut=$timedOut',
        );
        if (timedOut) {
          await ops.cancelLexicalSearch(request.cancelRequestId!);
        }
      }
    }
    await out.flush();
    await out.close();
  }, timeout: Timeout.none);
}
