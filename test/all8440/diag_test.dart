// all8440 measurement harness (not for a PR): cost of the in-book result list
// at the limit given by --dart-define=INBOOK_LIMIT, on the real library v44
// and the real engine, through the real TextBookSearchView.
// A8440_LIBDIR=<dir with seforim.db> A8440_INDEX=<index root> A8440_OUT=<tsv>
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sq;
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';
import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
final _books = <(int, String)>[(103, 'ברכות')];
Future<void> main() async {
  final env = Platform.environment;
  final engineReady = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();
  final contents = <int, List<String>>{};
  final catalog = <int, TextBook>{};
  setUpAll(() async {
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final libDir = env['A8440_LIBDIR']!;
    AppPaths.configureDataRootPathForProcess(
      (await Directory.systemTemp.createTemp('a8440')).path,
    );
    await Settings.init(cacheProvider: MemoryCacheProvider());
    for (final e in {
      SettingsRepository.keyLibraryPath: libDir,
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyIndexPath: env['A8440_INDEX']!,
      SettingsRepository.keyDatabasesPath:
          (await Directory.systemTemp.createTemp('a8440db')).path,
      SettingsRepository.keyDbEffectivePath: '',
    }.entries) {
      await Settings.setValue<String>(e.key, e.value);
    }
    final db = sq.sqlite3.open(
      '$libDir/seforim.db',
      mode: sq.OpenMode.readOnly,
    );
    final shelf = Category(
      title: 'מדף',
      description: '',
      shortDescription: '',
      order: 1,
      subCategories: [],
      books: [],
      parent: null,
    );
    final library = Library(categories: [shelf]);
    shelf.parent = library;
    for (final r in db.select(
      'SELECT id, title, id AS orderIndex FROM book ORDER BY id',
    )) {
      final b = TextBook(
        id: r['id'] as int,
        title: r['title'] as String,
        order: r['orderIndex'] as int,
        category: shelf,
      );
      shelf.books.add(b);
      catalog[b.id!] = b;
    }
    DataRepository.instance.library = Future.value(library);
    await DataRepository.instance.library;
    final codec = LineContentCodec.of(db);
    for (final (id, _) in _books) {
      contents[id] = [
        for (final r in db.select(
          'SELECT lc.content FROM line l JOIN line_content lc ON lc.id = l.id '
          'WHERE l.bookId = ? ORDER BY l.lineIndex',
          [id],
        ))
          codec.text(r.columnAt(0)) ?? '',
      ];
    }
    db.close();
    // warm the engine once so that opening it is not counted
    await (await SearchRepository.engineOperations()).toString();
  });

  test('diag', () async {
    final book = catalog[103]!;
    final key = BookIdentity.indexedFilePath(book);
    print('A8440D key=$key');
    final order = [for (final b in catalog.values) b.id!]..sort();
    final needs = await prepareLibraryIndex('${env['A8440_LIBDIR']}/seforim.db', '${env['A8440_INDEX']}/library', SeforimBackend.indexOptions, order);
    print('A8440D needs build=${needs.build} update=${needs.update} stale=${needs.staleBooks.length}');
    final ops = await SeforimBackend.instance.operations();
    final ex = await ops.searchAndCountExact(const SearchEngineRequest(query: 'שבת', facets: ['/'], limit: 3, order: ResultsOrder.catalogue, searchMode: SearchMode.exact, distance: 0));
    print('A8440D exact total=${ex.totalCount} ${ex.results.map((r) => '${r.title}|${r.filePath}').toList()}');
    final ex2 = await ops.searchAndCountExact(const SearchEngineRequest(query: 'שבת', facets: [], limit: 3, order: ResultsOrder.catalogue, searchMode: SearchMode.exact, distance: 0));
    print('A8440D exact nofacet total=${ex2.totalCount}');
    for (final f in [const <String>['/'], const <String>[]]) {
      for (final m in [SearchMode.exact, SearchMode.advanced]) {
        final x = await const SearchRepository().searchTextsAndCount(SearchEngineRequest(query: 'שבת', facets: f, limit: 3, order: ResultsOrder.catalogue, searchMode: m, distance: 0, lineRanges: [BookLineRange(filePath: key, start: 0)]));
        print('A8440D ranged facets=$f mode=$m total=${x.totalCount} n=${x.results.length}');
        final y = await const SearchRepository().searchTextsAndCount(SearchEngineRequest(query: 'שבת', facets: f, limit: 3, order: ResultsOrder.catalogue, searchMode: m, distance: 0));
        print('A8440D unranged facets=$f mode=$m total=${y.totalCount}');
      }
    }
    final ex3 = await ops.searchAndCountExact(const SearchEngineRequest(query: 'שבת', facets: ['/'], limit: 3, order: ResultsOrder.catalogue, searchMode: SearchMode.exact, distance: 0));
    print('A8440D exact again total=${ex3.totalCount}');
    final ex4 = await ops.searchAndCountExact(SearchEngineRequest(query: 'שבת', facets: const ['/'], limit: 3, order: ResultsOrder.catalogue, searchMode: SearchMode.exact, distance: 0, lineRanges: [BookLineRange(filePath: key, start: 0)]));
    print('A8440D exact ranged total=${ex4.totalCount} ${ex4.results.map((r) => '${r.title}|${r.segment}').toList()}');
    final all = await const SearchRepository().searchTextsAndCount(SearchEngineRequest(query: 'שבת', facets: const ['/'], limit: 3, order: ResultsOrder.catalogue));
    print('A8440D all total=${all.totalCount} first=${all.results.map((r) => '${r.title}|${r.filePath}|${r.segment}').toList()}');
    for (final opts in [const <String, Map<String, bool>>{}, {'שבת_0': const {'קידומות דקדוקיות': true}}]) {
      final settings = InBookSearchSettings(searchOptions: opts);
      for (final mode in [SearchMode.exact, SearchMode.advanced]) {
        final st = InBookSearchSettings(searchOptions: opts, searchMode: mode);
        final req = inBookSearchRequest(query: 'שבת', limit: 5, settings: st, bookRange: BookLineRange(filePath: key, start: 0));
        print('A8440D req facets=${req.facets} ranges=${req.lineRanges} scope=${req.scope} wm=${req.wordMatchMode} opts=${req.searchOptions} mode=${req.searchMode}');
        final d = await searchBookWithEngine(_DirectRepository(), query: 'שבת', limit: 5, settings: st, bookRange: BookLineRange(filePath: key, start: 0));
        print('A8440D direct mode=$mode opts=$opts n=${d.length}');
      }
      final r = await searchBookWithEngine(const SearchRepository(), query: 'שבת', limit: 5, settings: settings, bookRange: BookLineRange(filePath: key, start: 0));
      print('A8440D opts=$opts n=${r.length} ${r.take(2).map((x) => '${x.title}|${x.filePath}|${x.segment}').toList()}');
    }
  }, skip: !engineReady);
}

class _DirectRepository extends SearchRepository {
  @override
  Future<List<SearchResult>> searchTexts(SearchEngineRequest r) async {
    final e = await SearchRepository.engineOperations();
    return switch (r.searchMode) {
      SearchMode.exact => e.searchExact(r),
      SearchMode.advanced => e.searchAdvanced(r),
      SearchMode.fuzzy => e.searchFuzzy(r),
    };
  }

  @override
  Future<SearchPageResult> searchTextsAndCount(SearchEngineRequest r) async {
    final e = await SearchRepository.engineOperations();
    return switch (r.searchMode) {
      SearchMode.exact => e.searchAndCountExact(r),
      SearchMode.advanced => e.searchAndCountAdvanced(r),
      SearchMode.fuzzy => e.searchAndCountFuzzy(r),
    };
  }
}

