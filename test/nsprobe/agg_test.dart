// load-newsearch probe: UI-isolate cost of the facet aggregation per search.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/search/utils/facet_helper.dart';

import '../support/search_engine_test_init.dart';
import 'real_library.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('aggregation cost', () async {
    final lib = await openRealLibrary();
    final ops = await SearchRepository.engineOperations();
    var sw = Stopwatch()..start();
    final map = SearchBloc.bookForIndexedFilePathMap(lib);
    stdout.writeln('ROW map build ${sw.elapsedMicroseconds}us (${map.length})');
    for (final q in ['משה רבינו', 'ויאמר', 'שבת', 'אמר רבי']) {
      final r = SearchEngineRequest(query: q, facets: const ['/'], limit: 50,
          searchMode: SearchMode.exact);
      final byBook = await ops.countByBookExact(r);
      final times = <int>[];
      var n = 0;
      for (var i = 0; i < 9; i++) {
        sw = Stopwatch()..start();
        n = FacetHelper.buildFacetCountsFromBookCounts(byBook, map).length;
        times.add(sw.elapsedMicroseconds);
      }
      times.sort();
      stdout.writeln('ROW agg "$q" books=${byBook.length} facets=$n median=${times[4]}us all=$times');
    }
  }, timeout: const Timeout(Duration(minutes: 20)));
}
