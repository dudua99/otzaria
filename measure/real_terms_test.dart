import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/models/search_match_policy.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/seforim/app_seforim_db.dart';
import 'package:otzaria/search/seforim/app_sql_connection.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/search/seforim/seforim_highlight_prime.dart';
import 'package:otzaria/search/seforim/seforim_search_engine_operations.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria_search/otzaria_text.dart' as se;
import 'package:otzaria_search/seforim_db.dart';
import 'package:otzaria_search/otzaria_search.dart' as se2;

import '../helpers/memory_settings_cache.dart';
import '../support/search_engine_test_init.dart';

const dbPath = '/root/lib41/sample.db';
const idx = '/root/idx41';
const queries = [
  'אמר רבי יוחנן משום רבי שמעון',
  'ואם תאמר למה לא כתב כן',
  'מצות עשה שהזמן גרמא נשים פטורות',
  'כל ישראל יש להם חלק לעולם',
];

void main() async {
  final ready = await tryInitSearchEngine();
  test('real fuzzy terms', () async {
    expect(ready, isTrue);
    await Settings.init(cacheProvider: MemorySettingsCache());
    if (!Platform.environment.containsKey('SKIP_BUILD')) {
      final sw = Stopwatch()..start();
      var last = 0;
      await for (final p in SeforimLibrary.buildOrUpdateIndex(
        appSeforimOpener(dbPath),
        idx,
        options: SeforimBackend.indexOptions,
      )) {
        if (sw.elapsedMilliseconds - last > 30000) {
          last = sw.elapsedMilliseconds;
          print('build $p');
        }
      }
      print('BUILD DONE ${sw.elapsed}');
    }
    final library = await SeforimLibrary.open(
      idx,
      source: AppSeforimDb(dbPath, openAppSeforimConnection),
      opener: appSeforimOpener(dbPath),
      closeSource: true,
    );
    final engine = SeforimSearchEngineOperations(library, BookCatalog({}), 'test');
    se2.SearchOptions opts(SearchEngineRequest q) => engine.options(q)..books = null;
    for (final (qi, query) in queries.indexed) {
      final r = SearchEngineRequest(
        query: query,
        facets: const ['/'],
        limit: 100,
        order: ResultsOrder.catalogue,
        searchMode: SearchMode.fuzzy,
        distance: 2,
      );
      final tokens = se.fuzzyIndexHighlightTokens(query)!;
      final per = <List<String>>[];
      for (final t in tokens) {
        final session = await library.worker.searchStreaming(
          opts(r.copyWith(query: t, searchOptions: const {}, alternativeWords: const {}, customSpacing: const {})),
        );
        try {
          per.add([for (final g in await session.groupTerms()) ...g]);
        } finally {
          await session.close();
        }
      }
      File('/root/terms_$qi.json').writeAsStringSync(jsonEncode({'query': query, 'terms': per}));
      final distinct = [for (final p in per) {for (final t in p) t.replaceAll(RegExp('[\u0591-\u05C7]'), '')}.length];
      print('Q$qi plain-distinct=$distinct');
      final sw = Stopwatch()..start();
      se.generateIndexFuzzyHighlightPattern(query: query, perTokenTerms: per);
      final sync = sw.elapsedMilliseconds;
      // the whole prime path as the app runs it, with the longest main-isolate stall
      var maxGap = 0;
      var prev = DateTime.now();
      final timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
        final now = DateTime.now();
        final g = now.difference(prev).inMilliseconds;
        if (g > maxGap) maxGap = g;
        prev = now;
      });
      final sw2 = Stopwatch()..start();
      await SeforimHighlightPrime.pattern(r, SearchQuerySemantics.regular, options: opts, worker: library.worker);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      timer.cancel();
      print('Q$qi "$query" counts=${[for (final p in per) p.length]} '
          'generateIndexFuzzyHighlightPattern=${sync}ms '
          'pattern(total)=${sw2.elapsedMilliseconds}ms longestMainStall=${maxGap}ms');
    }
    await library.close();
  }, timeout: Timeout.none);
}
