// inbook8440b probe (not for a PR): the in-book search request of the text
// book's panel on the REAL library v44 with the REAL index, through the app's
// own catalogue, SearchRepository and gateway.
// LIB=<dir with seforim.db> IDX=<index root> flutter test test/inbook8440b/real_library_test.dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/search/book_facet.dart';
import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:path/path.dart' as p;

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';
import '../test_helpers/memory_cache_provider.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ready = await tryInitSearchEngine();
  final env = Platform.environment;
  late Library library;
  const repository = SearchRepository();

  setUpAll(() async {
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final root = await Directory.systemTemp.createTemp('inbook8440b');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(p.join(root.path, 'data'));
    for (final MapEntry(:key, :value) in {
      SettingsRepository.keyLibraryPath: env['LIB']!,
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyDbEffectivePath: '',
      SettingsRepository.keyIndexPath: env['IDX']!,
      SettingsRepository.keyDatabasesPath: p.join(root.path, 'databases'),
    }.entries) {
      await Settings.setValue<String>(key, value);
    }
    SearchRepository.debugEngine = null;
    LibraryProviderManager.instance.resetRuntimeState();
    await SqliteDataProvider.instance.initialize();
    library = await LibraryProviderManager.instance.buildLibraryCatalog(
      {},
      env['LIB']!,
    );
    DataRepository.instance.library = Future.value(library);
    IndexingRepository.invalidateBookOrder();
    final sw = Stopwatch()..start();
    await SeforimBackend.instance.buildLibraryIndex();
    // ignore: avoid_print
    print('REAL buildLibraryIndex ${sw.elapsedMilliseconds}ms '
        'books=${library.getAllBooks().length}');
  });

  final settingsByName = <String, InBookSearchSettings>{
    'exact': const InBookSearchSettings(),
    'exact + grammatical prefixes': const InBookSearchSettings(
      searchOptions: {
        'שבת_0': {'קידומות דקדוקיות': true},
      },
    ),
    'exact + prefixes': const InBookSearchSettings(
      searchOptions: {
        'שבת_0': {'קידומות': true},
      },
    ),
    'advanced + grammatical prefixes': const InBookSearchSettings(
      searchMode: SearchMode.advanced,
      searchOptions: {
        'שבת_0': {'קידומות דקדוקיות': true},
      },
    ),
  };

  for (final (bookId, title) in const [(103, 'ברכות'), (3900, 'בית יוסף')]) {
    for (final MapEntry(key: name, value: settings) in settingsByName.entries) {
      test('$title: $name', () async {
        final book = library.getAllBooks().firstWhere(
          (b) => b.id == bookId && b.title == title,
        );
        final key = BookIdentity.indexedFilePath(book);
        final facet = BookFacet.buildFacetPath(
          title: book.title,
          topics: book.topics,
          bookId: book.id,
          source: book.source,
          categoryPath: book.category?.path ?? book.categoryPath,
          fileType: book.fileType,
          filePath: book.filePath,
        );
        // 1. what the panel sends (text_book_search_screen.dart)
        final panel = await searchBookWithEngine(
          repository,
          query: 'שבת',
          limit: 1001,
          bookRange: BookLineRange(filePath: key, start: 0),
          settings: settings,
          cancelRequestId: 1,
        );
        // 2. the same request with the root facet, as the all8440 harness did
        final rooted = await repository.searchTexts(
          inBookSearchRequest(
            query: 'שבת',
            limit: 1001,
            bookRange: BookLineRange(filePath: key, start: 0),
            settings: settings,
          ).copyWith(facets: const ['/']),
        );
        // 3. the legacy facet of the book, no range
        final byFacet = await searchBookWithEngine(
          repository,
          query: 'שבת',
          limit: 1001,
          bookPath: facet,
          settings: settings,
        );
        final ofBook = panel.where((r) => r.title.trim() == title).length;
        // ignore: avoid_print
        print(
          'REAL $title | $name | key=$key | panel=${panel.length} '
          '(this book $ofBook) | rootFacet=${rooted.length} | '
          'bookFacet=${byFacet.length} | other books in panel='
          '${panel.where((r) => r.filePath != key).length}',
        );
        expect(panel, isNotEmpty);
        expect(panel.length, rooted.length);
      });
    }
  }
}
