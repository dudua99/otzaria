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
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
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

/// The behaviour of dev: the key is built for every book.
class _DevSelection extends HiddenLibrarySelection {
  const _DevSelection();
  @override
  bool isBookHidden(Book book) =>
      bookKeys.contains(PerBookSettings.bookKey(book));
}

class _Store extends HiddenLibraryStore {
  const _Store(this.selection);
  final HiddenLibrarySelection selection;
  @override
  HiddenLibrarySelection load() => selection;
}

int _median(List<int> v) => (List.of(v)..sort())[v.length ~/ 2];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final realDb = Platform.environment['OTZARIA_REAL_DB'];

  test(
    'startup index check on v44',
    () async {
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
      await Settings.setValue<String>(
        SettingsRepository.keyLibraryFolderName,
        '',
      );
      await Settings.setValue<String>(
        SettingsRepository.keyDbEffectivePath,
        '',
      );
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
      final dev = IndexingRepository(
        _Provider(keys),
        hiddenStore: const _Store(_DevSelection()),
      );
      final fix = IndexingRepository(
        _Provider(keys),
        hiddenStore: const _Store(HiddenLibrarySelection()),
      );
      // equality on the real library
      final a = IndexingRepository.booksForIndexing(
        all,
        includePdfBooks: true,
        hidden: const _DevSelection(),
        library: library,
      );
      final b = IndexingRepository.booksForIndexing(
        all,
        includePdfBooks: true,
        hidden: const HiddenLibrarySelection(),
        library: library,
      );
      expect(b, a);
      expect(await dev.hasUnindexedBooks(library), isFalse);
      expect(await fix.hasUnindexedBooks(library), isFalse);
      // warm up both
      for (var i = 0; i < 5; i++) {
        await dev.hasUnindexedBooks(library);
        await fix.hasUnindexedBooks(library);
      }
      final mode = Platform.environment['PROBE_WEAK'];
      Process? limiter;
      final hogs = <Process>[];
      if (mode == 'share') {
        // a slow core: the test shares core 0 with 2 busy loops (~1/3 each).
        await Process.run('taskset', ['-a', '-p', '-c', '0', '$pid']);
        for (var i = 0; i < 2; i++) {
          hogs.add(
            await Process.start('taskset', [
              '-c',
              '0',
              'bash',
              '-c',
              'while :; do :; done',
            ]),
          );
        }
        await Future<void>.delayed(const Duration(seconds: 1));
      } else if (mode == '1') {
        await Process.run('taskset', ['-a', '-p', '-c', '0', '$pid']);
        limiter = await Process.start('cpulimit', ['-p', '$pid', '-l', '40']);
        await Future<void>.delayed(const Duration(seconds: 2));
      }
      final checkDev = <int>[],
          checkFix = <int>[],
          bfiDev = <int>[],
          bfiFix = <int>[];
      for (var run = 0; run < 7; run++) {
        for (final (repo, out) in [(dev, checkDev), (fix, checkFix)]) {
          final s = Stopwatch()..start();
          await repo.requiresManualReindex(library);
          await repo.hasUnindexedBooks(library);
          out.add(s.elapsedMicroseconds);
        }
        for (final (sel, out) in [
          (const _DevSelection() as HiddenLibrarySelection, bfiDev),
          (const HiddenLibrarySelection(), bfiFix),
        ]) {
          final s = Stopwatch()..start();
          IndexingRepository.booksForIndexing(
            all,
            includePdfBooks: true,
            hidden: sel,
            library: library,
          );
          out.add(s.elapsedMicroseconds);
        }
      }
      limiter?.kill();
      for (final h in hogs) {
        h.kill();
      }
      // ignore: avoid_print
      print(
        'PROFILE ${mode ?? 'normal'} books ${all.length}\n'
        'check dev median ${_median(checkDev)} us $checkDev\n'
        'check fix median ${_median(checkFix)} us $checkFix\n'
        'booksForIndexing dev median ${_median(bfiDev)} us $bfiDev\n'
        'booksForIndexing fix median ${_median(bfiFix)} us $bfiFix\n'
        'searchTab map: see separate row',
      );
    },
    skip: realDb == null,
    timeout: const Timeout(Duration(minutes: 10)),
  );
}
