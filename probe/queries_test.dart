// eng99: the report queries on real v44 through the app's search path
// (SearchEngineGateway over SeforimBackend, the operations the bloc uses).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_repository.dart';

import '../support/search_engine_test_init.dart';
import 'real_library.dart';

final out = StringBuffer();
void row(String s) {
  out.writeln(s);
  stdout.writeln('ROW\t$s');
}

SearchEngineRequest req(
  String q, {
  SearchMode mode = SearchMode.exact,
  int distance = 0,
  List<String> facets = const ['/'],
  Map<int, List<String>> alts = const {},
  int limit = 50,
}) => SearchEngineRequest(
  query: q,
  facets: facets,
  limit: limit,
  searchMode: mode,
  distance: distance,
  alternativeWords: alts,
);

Future<(int, int)> timedCount(SearchEngineRequest r) async {
  final ops = await SearchRepository.engineOperations();
  final sw = Stopwatch()..start();
  final n = await const SearchEngineGateway().count(ops, r);
  return (n, sw.elapsedMilliseconds);
}

Future<(int, int, int)> timedPage(SearchEngineRequest r) async {
  final ops = await SearchRepository.engineOperations();
  final sw = Stopwatch()..start();
  final p = await const SearchEngineGateway().searchAndCount(ops, r);
  return (p.totalCount, p.results.length, sw.elapsedMilliseconds);
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('eng99 queries', () async {
    await openRealLibrary();
    await buildIndex(); // nothing to do when the index is complete
    final ops = await SearchRepository.engineOperations();
    const g = SearchEngineGateway();

    // warm-up
    await timedCount(req('שלום'));

    // #6351: alternative of several words
    for (final (label, r) in [
      ('6351 exact י"א', req('י"א')),
      ('6351 exact "אחד עשר"', req('אחד עשר')),
      ('6351 advanced י"א', req('י"א', mode: SearchMode.advanced)),
      ('6351 advanced י"א + alt [אחד עשר]', req('י"א', mode: SearchMode.advanced, alts: {0: ['אחד עשר']})),
      ('6351 advanced י"א + alt [יא]', req('י"א', mode: SearchMode.advanced, alts: {0: ['יא']})),
      ('6351 advanced אחד עשר (2 words, adjacent)', req('אחד עשר', mode: SearchMode.advanced)),
      ('6351 advanced פרק י"א', req('פרק י"א', mode: SearchMode.advanced)),
      ('6351 advanced פרק אחד עשר', req('פרק אחד עשר', mode: SearchMode.advanced)),
      ('6351 advanced פרק י"א + alt[1]=[אחד עשר]', req('פרק י"א', mode: SearchMode.advanced, alts: {1: ['אחד עשר']})),
      ('6351 exact י"א + alt [אחד עשר]', req('י"א', alts: {0: ['אחד עשר']})),
    ]) {
      try {
        final (n, ms) = await timedCount(r);
        row('$label\tcount=$n\t${ms}ms');
      } catch (e) {
        row('$label\tERROR $e');
      }
    }

    // #8188: fuzzy mode still served by the new engine
    for (final q in ['בראשית ברא', 'שבת']) {
      try {
        final (n, len, ms) = await timedPage(req(q, mode: SearchMode.fuzzy, distance: 1));
        row('8188 fuzzy "$q"\ttotal=$n page=$len\t${ms}ms');
      } catch (e) {
        row('8188 fuzzy "$q"\tERROR $e');
      }
    }

    // #7783 / #7777: speed of common searches (3 runs each, first page+count and count)
    final speed = <(String, SearchEngineRequest)>[
      ('exact משה', req('משה')),
      ('exact משה רבינו', req('משה רבינו')),
      ('exact ויאמר', req('ויאמר')),
      ('advanced משה רבינו d=5', req('משה רבינו', mode: SearchMode.advanced, distance: 5)),
      ('advanced כל ישראל יש להם d=3', req('כל ישראל יש להם', mode: SearchMode.advanced, distance: 3)),
      ('advanced שבת + alt [שבתות]', req('שבת', mode: SearchMode.advanced, alts: {0: ['שבתות']})),
      ('fuzzy משה רבינו d=1', req('משה רבינו', mode: SearchMode.fuzzy, distance: 1)),
    ];
    for (final (label, r) in speed) {
      final times = <int>[];
      var total = 0;
      for (var i = 0; i < 3; i++) {
        final (n, _, ms) = await timedPage(r);
        total = n;
        times.add(ms);
      }
      times.sort();
      row('7783 page+count $label\ttotal=$total\tms=${times.join('/')}\tmedian=${times[1]}');
    }

    // #7948 part 2 (lexical side): a category's count in the unfiltered tree
    // equals the total of the same search filtered to it
    for (final q in ['ויאמר', 'משה רבינו']) {
      final r = req(q);
      final roots = await g.getFacetCounts(ops, r, facetPrefix: '/');
      final top = roots.take(6).toList();
      for (final f in top) {
        final filtered = await g.count(ops, req(q, facets: [f.path]));
        row('7948 "$q" ${f.path}\ttree=${f.count}\tfiltered=$filtered\t${f.count.toInt() == filtered ? 'EQUAL' : 'DIFF'}');
      }
    }

    File('$root/eng99_results.tsv').writeAsStringSync(out.toString());
  }, timeout: const Timeout(Duration(hours: 1)));
}
