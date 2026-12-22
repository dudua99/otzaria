import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/book_facet.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';

/// probe for #7948 — not for commit.
Future<void> main() async {
  final ready = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory temp;
  late SearchEngine engine;
  var ordinal = 0;

  String topicsOf(TextBook b) => BookFacet.buildFacetPath(
    title: b.title,
    topics: b.topics,
    bookId: b.id,
    source: b.source,
    categoryPath: b.categoryPath,
  );

  Future<void> index(TextBook b, List<String> lines, {String? topics}) async {
    for (var i = 0; i < lines.length; i++) {
      await engine.addDocument(
        ordinal: ordinal++,
        title: b.title,
        reference: '${b.title} $i',
        topics: topics ?? topicsOf(b),
        text: lines[i],
        segment: BigInt.from(i),
        isPdf: false,
        filePath: BookIdentity.indexedFilePath(b),
      );
    }
  }

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  Future<void> waitIdle(SearchBloc bloc) async {
    for (var i = 0; i < 500; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      final s = bloc.state;
      if (!s.isLoading && !s.isCounting && !s.facetCountsPending) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        return;
      }
    }
  }

  Future<void> scenario(
    String name, {
    required Future<void> Function() build,
    required Library library,
    String query = 'מילה',
    ResultGroupingMode grouping = ResultGroupingMode.none,
    SearchMode mode = SearchMode.exact,
    String facet = '/מדרש',
  }) async {
    temp = await Directory.systemTemp.createTemp('p7948-');
    engine = await SearchEngine.newInstance(path: temp.path);
    ordinal = 0;
    await build();
    await engine.commit();
    final provider = TantivyDataProvider.forTesting(Future.value(engine));
    TantivyDataProvider.instance = provider;
    await RustSearchEngineOperations.prepareCancellation(engine);
    DataRepository.instance.library = Future.value(library);
    final bloc = SearchBloc(
      initialConfiguration: SearchConfiguration(
        searchMode: mode,
        resultGrouping: grouping,
        currentFacets: const ['/'],
        searchScopeFacets: const ['/'],
      ),
    );
    bloc.add(UpdateSearchQuery(query));
    await waitIdle(bloc);
    final before = Map.of(bloc.state.facetCounts);
    final totalBefore = bloc.state.totalResults;
    bloc.add(SetFacet(facet));
    await waitIdle(bloc);
    final after = Map.of(bloc.state.facetCounts);
    // ignore: avoid_print
    print(
      '[$name] tree $facet before=${before[facet]} after=${after[facet]} '
      '| total before=$totalBefore groups=${bloc.state.totalGroups} '
      'after total=${bloc.state.totalResults} results=${bloc.state.results.length} '
      'truncated=${bloc.state.resultsTruncated}',
    );
    await bloc.close();
    engine.dispose();
    await temp.delete(recursive: true);
  }

  test('probe', skip: !ready, () async {
    final m1 = TextBook(id: 1, title: 'מדרש רבה', categoryPath: 'מדרש');
    final m2 = TextBook(id: 3, title: 'ילקוט', categoryPath: 'מדרש');
    final h = TextBook(id: 2, title: 'שולחן', categoryPath: 'הלכה');
    Library lib(List<Book> books) =>
        Library(categories: const [])..books.addAll(books);

    // A: baseline
    await scenario(
      'A baseline',
      library: lib([m1, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(h, List.filled(5, 'מילה בהלכה'));
      },
    );
    // B: grouping identical text, 30 identical lines in midrash
    await scenario(
      'B grouping identical',
      grouping: ResultGroupingMode.values.last,
      library: lib([m1, h]),
      build: () async {
        await index(m1, List.filled(30, 'מילה אחת'));
        await index(h, List.filled(5, 'מילה בהלכה'));
      },
    );
    // C: index topics stale — m2 indexed under מדרש, library now has it in הלכה
    final m2moved = TextBook(id: 3, title: 'ילקוט', categoryPath: 'הלכה');
    await scenario(
      'C stale topics',
      library: lib([m1, m2moved, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(m2, List.filled(29, 'מילה בילקוט'));
        await index(h, List.filled(5, 'מילה בהלכה'));
      },
    );
    await scenario(
      'C2 stale topics, >numResults',
      library: lib([m1, m2moved, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(m2, List.filled(29, 'מילה בילקוט'));
        await index(h, List.filled(120, 'מילה בהלכה'));
      },
    );
    await scenario(
      'D2 unmapped, >numResults',
      library: lib([m1, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(m2, List.filled(29, 'מילה בילקוט'));
        await index(h, List.filled(120, 'מילה בהלכה'));
      },
    );
    // D: book in index but not in library
    await scenario(
      'D unmapped book',
      library: lib([m1, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(m2, List.filled(29, 'מילה בילקוט'));
        await index(h, List.filled(5, 'מילה בהלכה'));
      },
    );
    // E: advanced single word prefix-ish
    await scenario(
      'E advanced',
      mode: SearchMode.advanced,
      library: lib([m1, m2, h]),
      build: () async {
        await index(m1, ['מילה אחת']);
        await index(m2, List.filled(29, 'ומילה בילקוט'));
        await index(h, List.filled(5, 'מילה בהלכה'));
      },
    );
  });
}
