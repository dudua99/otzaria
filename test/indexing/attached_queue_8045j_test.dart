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

class _MemoryTextRepository extends IndexingRepository {
  _MemoryTextRepository(super.provider)
    : super(hiddenStore: const _EmptyHiddenStore());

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

  test('#8045: requests queued during a run do not write the same books again', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final directory = await Directory.systemTemp.createTemp('att8045j_');
    final engine = await SearchEngine.newInstance(path: directory.path);
    final provider = _NativeIndex(engine)..activeIndexPath = directory.path;
    final previousIndex = TantivyDataProvider.instance;
    TantivyDataProvider.instance = provider;
    addTearDown(() async {
      TantivyDataProvider.instance = previousIndex;
      engine.dispose();
      await directory.delete(recursive: true);
    });
    final repo = _MemoryTextRepository(provider);
    final library = _library(50);
    final books = library.getIndexableBooks();
    final bloc = IndexingBloc(repo, reportFailures: (_, _) {});
    addTearDown(bloc.close);
    // A: the attach — all 50 new books.
    bloc.add(RunIndexing(library, books: books));
    await bloc.stream.firstWhere((s) => s is IndexingInProgress);
    // While A runs: a second refresh reports the same books as new (B), and
    // the attached file as changed -> check of all its books (C).
    bloc.add(RunIndexing(library, books: books));
    bloc.add(RunIndexing(library, check: IndexCheckScope.books(books)));
    final end = DateTime.now().add(const Duration(minutes: 2));
    while (repo.runs.length < 3 && DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    for (final r in repo.runs) {
      print('[8045j] $r');
    }
    final multi = repo.loads.values.where((n) => n > 1).length;
    print(
      '[8045j] text loads: ${repo.loads.length} books, read more than once: $multi',
    );
    expect(repo.runs, hasLength(3));
    expect(repo.loads.length, 50);
  }, skip: nativeAvailable ? false : searchEngineSkipReason);
}
