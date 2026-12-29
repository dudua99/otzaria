// eng99 probe (scout, not for a PR): the real library v44 opened the way the
// app opens it, with the index of the new engine (otzaria_search) beside it.
import 'dart:io';

import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/search/book_facet.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:path/path.dart' as p;

import '../test_helpers/memory_cache_provider.dart';

final root = Platform.environment['ENG99_ROOT'] ?? '/root/eng99lib';

Future<Library> openRealLibrary() async {
  final folder = p.join(root, 'library');
  await Settings.init(cacheProvider: MemoryCacheProvider());
  AppPaths.debugOverrideDataRootPath(p.join(root, 'data'));
  for (final MapEntry(:key, :value) in {
    SettingsRepository.keyLibraryPath: folder,
    SettingsRepository.keyLibraryFolderName: '',
    SettingsRepository.keyDbEffectivePath: '',
    SettingsRepository.keyIndexPath: p.join(root, 'index'),
    SettingsRepository.keyDatabasesPath: p.join(root, 'databases'),
  }.entries) {
    await Settings.setValue<String>(key, value);
  }
  SearchRepository.debugEngine = null;
  LibraryProviderManager.instance.resetRuntimeState();
  await SqliteDataProvider.instance.initialize();
  final library = await LibraryProviderManager.instance.buildLibraryCatalog(
    {},
    folder,
  );
  DataRepository.instance.library = Future.value(library);
  IndexingRepository.invalidateBookOrder();
  return library;
}

String facetOfTitle(Library library, String title) {
  final book = library.getAllBooks().firstWhere((b) => b.title == title);
  return BookFacet.buildFacetPath(
    title: book.title,
    topics: book.topics,
    bookId: book.id,
    source: book.source,
    categoryPath: book.category?.path ?? book.categoryPath,
    fileType: book.fileType,
    filePath: book.filePath,
  );
}

Future<void> buildIndex() async {
  final sw = Stopwatch()..start();
  var last = 0;
  await SeforimBackend.instance.buildLibraryIndex(
    onProgress: (pr) {
      if (sw.elapsedMilliseconds - last > 30000) {
        last = sw.elapsedMilliseconds;
        stdout.writeln('progress ${sw.elapsed}: $pr');
      }
    },
    onSearchable: () => stdout.writeln('searchable at ${sw.elapsed}'),
  );
  stdout.writeln('index built in ${sw.elapsed}');
}
