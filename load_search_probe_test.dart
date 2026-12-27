// PROBE ONLY (load-search) — never committed. Measures the startup index check
// on the real library v44: OTZARIA_REAL_DB=<seforim.db> flutter test this file.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:path/path.dart' as p;

import '../test_helpers/memory_cache_provider.dart';

class _Provider implements TantivyDataProvider {
  _Provider(this.indexedFilePaths);
  @override
  final Set<String> indexedFilePaths;
  @override
  Future<bool> indexedBooksReady() async => true;
  @override
  String? activeIndexPath;
  @override
  bool get requiresManualReindex => false;
  @override
  Future<SearchEngine> get engine async => _Engine();
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Engine implements SearchEngine {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('$invocation');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final realDb = Platform.environment['OTZARIA_REAL_DB'];

  test('startup index check on v44', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('ls_probe');
    final libraryPath = p.join(tmp.path, 'library');
    Directory(libraryPath).createSync();
    AppPaths.debugOverrideDataRootPath(p.join(tmp.path, 'data_root'));
    await UserBooksDatabaseHolder.instance.close();
    await Settings.setValue<String>(
      SettingsRepository.keyLibraryPath,
      libraryPath,
    );
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    Link(
      p.join(libraryPath, DatabaseConstants.databaseFileName),
    ).createSync(realDb!);
    final provider = DatabaseLibraryProvider.instance;
    await provider.initialize();
    final sw = Stopwatch()..start();
    final library = await provider.buildLibraryCatalog({}, libraryPath);
    // ignore: avoid_print
    print('catalog ${sw.elapsedMilliseconds} ms');
    final all = library.getIndexableBooks();
    final keys = all
        .where(IndexingRepository.isIndexableBook)
        .map(BookIdentity.indexedFilePath)
        .toSet();
    final repo = IndexingRepository(_Provider(keys));
    final times = <int>[];
    for (var i = 0; i < 12; i++) {
      final s = Stopwatch()..start();
      final r1 = await repo.requiresManualReindex(library);
      final r2 = await repo.hasUnindexedBooks(library);
      times.add(s.elapsedMicroseconds);
      expect(r1, isFalse);
      expect(r2, isFalse);
    }
    final parts = <String, int>{};
    void time(String name, void Function() f) {
      final s = Stopwatch()..start();
      for (var i = 0; i < 10; i++) {
        f();
      }
      parts[name] = s.elapsedMicroseconds ~/ 10;
    }

    time('getIndexableBooks', library.getIndexableBooks);
    time('hidden.load', () => repo.hiddenStore.load());
    time(
      'booksForIndexing',
      () => IndexingRepository.booksForIndexing(
        all,
        includePdfBooks: true,
        hidden: repo.hiddenStore.load(),
        library: library,
      ),
    );
    time('isBookIndexed x all', () => all.every(repo.isBookIndexed));
    time('isIndexableBook x all', () => all.every(IndexingRepository.isIndexableBook));
    time(
      'searchTab filePath map',
      () => SearchBloc.bookForIndexedFilePathMap(library),
    );
    // ignore: avoid_print
    print(
      'books ${all.length} indexable ${keys.length}\n'
      'check(us) first=${times.first} all=$times\n'
      'parts(us) $parts',
    );
  }, skip: realDb == null, timeout: const Timeout(Duration(minutes: 10)));
}
