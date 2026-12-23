import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';

import 'dart:async';

import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/indexing/models/index_check_scope.dart';
import 'package:otzaria/indexing/models/indexing_run_result.dart';
import 'package:otzaria/indexing/models/pdf_indexing_progress.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/utils/refresh_indexing_plan.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_probe.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_registry.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/search/library_line_source.dart';
import 'package:path/path.dart' as p;

import '../helpers/seforim_fixture_db.dart';

import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../helpers/memory_settings_cache.dart';
import '../support/search_engine_test_init.dart';

class _Files extends Fake implements FileSystemData {
  _Files(this.next);
  Library next;
  @override
  String libraryPath = '.';
  @override
  Future<Library> getLibrary({bool sharePendingReaderMetadata = false}) async =>
      next;
}

class _EmptyHiddenStore extends HiddenLibraryStore {
  const _EmptyHiddenStore();
  @override
  HiddenLibrarySelection load() => const HiddenLibrarySelection();
}

class _NativeIndex extends Fake implements TantivyDataProvider {
  _NativeIndex(this.value);
  final SearchEngine value;
  @override
  final Set<String> indexedFilePaths = {};
  @override
  final ValueNotifier<bool> isIndexing = ValueNotifier(false);
  @override
  String? activeIndexPath;
  @override
  bool isEconomyIndexing = false;
  @override
  Future<void> setEconomyIndexing(bool enabled) async {
    await value.setEconomyIndexing(enabled: enabled);
    isEconomyIndexing = enabled;
  }

  @override
  Future<bool> indexedBooksReady() async => true;
  @override
  bool get requiresManualReindex => false;
  @override
  bool get isTempFallback => false;
  @override
  Future<SearchEngine> get engine async => value;
  @override
  Future<bool> reopenIndex({bool force = false}) async {
    indexedFilePaths
      ..clear()
      ..addAll(await value.getIndexedFilePaths());
    return true;
  }
}

class _RealRepository extends _MemoryTextRepository {
  _RealRepository(super.provider);
  @override
  Future<
    ({
      Uint8List? bytes,
      String? text,
      int? libraryDbBookId,
      int? userBooksDbBookId,
      int? attachedDbBookId,
      Uint32List? dataUriLines,
    })
  >
  loadTextBookSource(TextBook book) {
    loads[book.title] = (loads[book.title] ?? 0) + 1;
    return realLoad(book);
  }
}

class _MemoryTextRepository extends IndexingRepository {
  _MemoryTextRepository(super.provider)
    : super(hiddenStore: const _EmptyHiddenStore());

  Future<
    ({
      Uint8List? bytes,
      String? text,
      int? libraryDbBookId,
      int? userBooksDbBookId,
      int? attachedDbBookId,
      Uint32List? dataUriLines,
    })
  >
  realLoad(TextBook book) => super.loadTextBookSource(book);

  @override
  Future<
    ({
      Uint8List? bytes,
      String? text,
      int? libraryDbBookId,
      int? userBooksDbBookId,
      int? attachedDbBookId,
      Uint32List? dataUriLines,
    })
  >
  loadTextBookSource(TextBook book) async {
    loads[book.title] = (loads[book.title] ?? 0) + 1;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    return (
      bytes: null,
      text: 'שלום ${book.title}\nעולם',
      libraryDbBookId: null,
      userBooksDbBookId: null,
      attachedDbBookId: null,
      dataUriLines: null,
    );
  }

  final loads = <String, int>{};
  final runs = <String>[];

  @override
  Future<IndexingRunResult> runIndexing(
    Library library, {
    List<Book>? books,
    List<Book> changedBooks = const [],
    IndexCheckScope check = IndexCheckScope.none,
    bool includePdfBooks = true,
    void Function(int processed, int total)? onScanProgress,
    void Function(int total)? onWorkListReady,
    void Function(PdfIndexingProgress? progress)? onPdfProgress,
    void Function()? onActualIndexingStarted,
    required void Function(int processed, int total) onProgress,
    void Function()? onFinalizing,
  }) async {
    final r = await super.runIndexing(
      library,
      books: books,
      changedBooks: changedBooks,
      check: check,
      includePdfBooks: includePdfBooks,
      onScanProgress: onScanProgress,
      onWorkListReady: onWorkListReady,
      onPdfProgress: onPdfProgress,
      onActualIndexingStarted: onActualIndexingStarted,
      onProgress: onProgress,
      onFinalizing: onFinalizing,
    );
    runs.add(
      'request books=${books?.length} changed=${changedBooks.length} '
      'check=${check.books.length} -> processed=${r.processedBooks}/${r.totalBooks} '
      'indexed=${r.indexedBooks} completed=${r.completed}',
    );
    return r;
  }
}

Library _library(int count) {
  final library = Library(categories: []);
  final category = Category(
    title: 'מצורף',
    description: '',
    shortDescription: '',
    order: 0,
    subCategories: [],
    books: [],
    parent: library,
  );
  library.subCategories.add(category);
  for (var i = 1; i <= count; i++) {
    category.books.add(
      TextBook(
        id: i,
        title: 'ספר $i',
        category: category,
        source: BookSource.attached('mine'),
      ),
    );
  }
  return library;
}

Future<void> main() async {
  final nativeAvailable = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    '#8045: real attached DB through the engine batch path',
    () async {
      await Settings.init(cacheProvider: MemorySettingsCache());
      expect(await LibraryLineSource.ensureHostSqlite(), isTrue);
      final tmp = await Directory.systemTemp.createTemp('att8045r_');
      final dbDir = Directory(p.join(tmp.path, 'src'))..createSync();
      final created = SeforimFixtureDb.create(
        dbDir,
        SeforimFixtureVariant.full,
      );
      final dbPath = p.join(dbDir.path, 'mine.db');
      File(created).renameSync(dbPath);
      final registry = AttachedLibraryRegistry(idleTimeout: null);
      final previousRegistry = AttachedLibraryRegistry.instance;
      AttachedLibraryRegistry.instance = registry;
      final attached = await AttachedLibrariesRepository(
        registry: registry,
        probe: (path) async => AttachedLibraryProbe.probeSync(path),
        copyDirectory: () async => p.join(tmp.path, 'copies'),
      ).importFile(dbPath, mode: AttachedLibraryMode.link);
      expect(attached.isOk, isTrue, reason: '${attached.problem}');
      final slug = attached.library!.slug;
      await registry.enableEngineSources();
      print(
        '[8045j] slug=$slug engineConfigured=${registry.isEngineSourceConfigured(slug)} hostApi=${LibraryLineSource.hostApiReady}',
      );

      final indexDir = Directory(p.join(tmp.path, 'index'))..createSync();
      var engine = await SearchEngine.newInstance(path: indexDir.path);
      var provider = _NativeIndex(engine)..activeIndexPath = indexDir.path;
      final previousIndex = TantivyDataProvider.instance;
      TantivyDataProvider.instance = provider;
      addTearDown(() async {
        TantivyDataProvider.instance = previousIndex;
        AttachedLibraryRegistry.instance = previousRegistry;
        await registry.closeAll();
      });

      Library build() {
        final library = Library(categories: []);
        final category = Category(
          title: 'תורה',
          description: '',
          shortDescription: '',
          order: 0,
          subCategories: [],
          books: [],
          parent: library,
        );
        library.subCategories.add(category);
        for (final (id, title) in [
          (SeforimFixtureIds.bereshitId, SeforimFixtureIds.bereshitTitle),
          (SeforimFixtureIds.rashiId, SeforimFixtureIds.rashiTitle),
        ]) {
          category.books.add(
            TextBook(
              id: id,
              title: title,
              category: category,
              categoryId: SeforimFixtureIds.torahCategoryId,
              source: BookSource.attached(slug),
            ),
          );
        }
        return library;
      }

      Future<List<String>> session(
        String label,
        List<RunIndexing> Function(Library) queued,
      ) async {
        final repo = _RealRepository(provider);
        final library = build();
        final books = library.getIndexableBooks();
        final bloc = IndexingBloc(repo, reportFailures: (_, _) {});
        final events = queued(library);
        bloc.add(RunIndexing(library, books: books));
        for (final e in events) {
          bloc.add(e);
        }
        final end = DateTime.now().add(const Duration(minutes: 2));
        while (repo.runs.length < 1 + events.length &&
            DateTime.now().isBefore(end)) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        await bloc.close();
        for (final r in repo.runs) {
          print('[8045j] $label: $r');
        }
        print('[8045j] $label: text loads ${repo.loads}');
        final stamps = await engine.getBookStamps();
        for (final s in stamps) {
          print(
            '[8045j] $label: stamp ${s.filePath} text=${s.textHash} meta=${s.metadataHash} source=${s.sourceHash}',
          );
        }
        return repo.runs;
      }

      // Session 1: attach -> A (both books), B the same books queued, C check
      // (what an attached file whose size/mtime changed produces).
      final first = await session('session1', (library) {
        final books = library.getIndexableBooks();
        return [
          RunIndexing(library, books: books),
          RunIndexing(library, check: IndexCheckScope.books(books)),
        ];
      });
      // Restart: a new engine on the same index directory.
      engine.dispose();
      engine = await SearchEngine.newInstance(path: indexDir.path);
      provider = _NativeIndex(engine)..activeIndexPath = indexDir.path;
      TantivyDataProvider.instance = provider;
      await provider.reopenIndex();
      print(
        '[8045j] after restart indexedFilePaths=${provider.indexedFilePaths}',
      );
      final second = await session(
        'session2',
        (library) => [
          RunIndexing(
            library,
            check: IndexCheckScope.books(library.getIndexableBooks()),
          ),
        ],
      );
      engine.dispose();
      expect(first, hasLength(3));
      expect(second, hasLength(2));
    },
    skip: nativeAvailable ? false : searchEngineSkipReason,
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
