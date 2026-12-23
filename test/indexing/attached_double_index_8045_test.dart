import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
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
  loadTextBookSource(TextBook book) async => (
    bytes: null,
    text: 'שלום ${book.title}\nעולם',
    libraryDbBookId: null,
    userBooksDbBookId: null,
    attachedDbBookId: null,
    dataUriLines: null,
  );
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

  test('attached db reported changed after indexing', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final directory = await Directory.systemTemp.createTemp('att8045_');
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
    final before = Library(categories: []);
    final after = _library(50);

    Future<LibraryState> refresh(
      Library a,
      Library b,
      Set<String> slugs,
      int id,
    ) async {
      final files = _Files(b);
      final previousFiles = FileSystemData.instance;
      FileSystemData.instance = files;
      addTearDown(() => FileSystemData.instance = previousFiles);
      final repository = DataRepository(fileSystemData: files);
      repository.library = Future.value(a);
      await repository.library;
      final bloc = LibraryBloc(
        hiddenStore: const _EmptyHiddenStore(),
        repository: repository,
      );
      addTearDown(bloc.close);
      final done = bloc.stream.firstWhere(
        (s) => s.completedRefreshRequestIds?.contains(id) ?? false,
      );
      bloc.add(RefreshLibrary(requestIds: {id}, changedAttachedSlugs: slugs));
      return done;
    }

    RunIndexing? planFor(LibraryState state) {
      final plan = buildRefreshIndexingPlan(
        library: state.library!,
        newBooks: state.newBooksToIndex ?? const [],
        changedBooks: state.changedBooksToIndex ?? const [],
        checkBooks: state.booksToCheckForIndex ?? const [],
        indexWholeLibrary: false,
        reconcile: false,
        indexUpdateMode: IndexUpdateMode.all,
      );
      return plan.isEmpty ? null : plan.single as RunIndexing;
    }

    final attach = await refresh(before, after, const {}, 1);
    final a = planFor(attach)!;
    print(
      'A plan: books=${a.books?.length} changed=${a.changedBooks.length} check=${a.check.books.length}',
    );
    final ra = await repo.runIndexing(
      after,
      books: a.books,
      changedBooks: a.changedBooks,
      check: a.check,
      onProgress: (_, _) {},
    );
    print(
      'A: processed=${ra.processedBooks}/${ra.totalBooks} indexed=${ra.indexedBooks}',
    );

    final again = await refresh(after, _library(50), const {'mine'}, 2);
    final b = planFor(again);
    print(
      'B plan: books=${b?.books?.length} changed=${b?.changedBooks.length} check=${b?.check.books.length}',
    );
    if (b != null) {
      final rb = await repo.runIndexing(
        _library(50),
        books: b.books,
        changedBooks: b.changedBooks,
        check: b.check,
        onProgress: (_, _) {},
      );
      print(
        'B: processed=${rb.processedBooks}/${rb.totalBooks} indexed=${rb.indexedBooks}',
      );
    }
  }, skip: nativeAvailable ? false : searchEngineSkipReason);
}
