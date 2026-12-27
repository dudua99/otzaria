import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_repository.dart';

import '../support/search_engine_test_init.dart';
import 'real_library.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('7777 in-book search in משכנות יעקב', () async {
    final lib = await openRealLibrary();
    await buildIndex();
    final facet = facetOfTitle(lib, 'משכנות יעקב');
    final ops = await SearchRepository.engineOperations();
    for (final q in ['יעקב', 'משכנות יעקב', 'שבת']) {
      final times = <int>[];
      var total = 0;
      for (var i = 0; i < 5; i++) {
        final sw = Stopwatch()..start();
        final p = await const SearchEngineGateway().searchAndCount(
          ops,
          SearchEngineRequest(query: q, facets: [facet], limit: 200, searchMode: SearchMode.exact, distance: 0),
        );
        times.add(sw.elapsedMilliseconds);
        total = p.totalCount;
      }
      times.sort();
      stdout.writeln('ROW\t7777 in-book exact "$q" ($facet)\ttotal=$total\tms=${times.join('/')}\tmedian=${times[2]}');
    }
  }, timeout: const Timeout(Duration(minutes: 20)));
}
