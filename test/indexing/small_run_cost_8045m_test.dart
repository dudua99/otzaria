// ניסוי #8045m: עלות קבועה של ריצת אינדוקס קטנה (4 ספרים) באינדקס גדול,
// עם המנוע האמיתי. לא מיועד ל-PR.
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/indexing/models/index_check_scope.dart';
import 'package:otzaria/indexing/models/indexing_run_result.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../helpers/memory_settings_cache.dart';
import '../support/search_engine_test_init.dart';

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
  Future<bool> reopenIndex({bool force = false}) async => true;
}

final _words = [
  for (final w in 'בראשית ברא אלהים את השמים ואת הארץ והארץ היתה תהו ובהו וחשך על פני תהום ורוח מרחפת המים ויאמר יהי אור ויהי וירא כי טוב ויבדל בין ובין החשך ויקרא לאור יום ולחשך קרא לילה ערב בקר אחד רקיע בתוך'
      .split(' '))
    w,
];

class _Repo extends IndexingRepository {
  _Repo(super.provider) : super(hiddenStore: const _EmptyHiddenStore());
  int lines = 200;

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
    final r = Random(book.id);
    final b = StringBuffer();
    for (var l = 0; l < lines; l++) {
      for (var w = 0; w < 30; w++) {
        b
          ..write(_words[r.nextInt(_words.length)])
          ..write(r.nextInt(500))
          ..write(' ');
      }
      b.write('\n');
    }
    return (
      bytes: null,
      text: b.toString(),
      libraryDbBookId: null,
      userBooksDbBookId: null,
      attachedDbBookId: null,
      dataUriLines: null,
    );
  }
}

Library _library(int count) {
  final library = Library(categories: []);
  for (var c = 0; c < (count / 100).ceil(); c++) {
    final category = Category(
      title: 'קטגוריה $c',
      description: '',
      shortDescription: '',
      order: c,
      subCategories: [],
      books: [],
      parent: library,
    );
    library.subCategories.add(category);
    for (var i = c * 100 + 1; i <= min(count, c * 100 + 100); i++) {
      category.books.add(TextBook(id: i, title: 'ספר $i', category: category));
    }
  }
  return library;
}

String _stages(IndexingRunResult r) => [
  for (final e in (r.diagnostics?.stageTimes ?? const {}).entries)
    '${e.key.toString().split('.').last}=${e.value.inMilliseconds}',
].join(' ');

Future<int> _dirSize(Directory d) async {
  var s = 0;
  await for (final f in d.list(recursive: true)) {
    if (f is File) s += await f.length();
  }
  return s;
}

Future<void> main() async {
  final nativeAvailable = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();
  final sizes = (Platform.environment['SIZES'] ?? '500,2000')
      .split(',')
      .map(int.parse);

  for (final n in sizes) {
    test('#8045m small run after $n books', () async {
      await Settings.init(cacheProvider: MemorySettingsCache());
      final directory = await Directory.systemTemp.createTemp('m8045_');
      final engine = await SearchEngine.newInstance(path: directory.path);
      final provider = _NativeIndex(engine)..activeIndexPath = directory.path;
      final previous = TantivyDataProvider.instance;
      var reopened = false;
      TantivyDataProvider.instance = provider;
      addTearDown(() async {
        TantivyDataProvider.instance = previous;
        if (!reopened) engine.dispose();
        await directory.delete(recursive: true);
      });
      final repo = _Repo(provider);
      final big = _library(n);
      var w = Stopwatch()..start();
      final first = await repo.runIndexing(big, onProgress: (_, _) {});
      print(
        '[8045m] n=$n build: ${w.elapsedMilliseconds}ms indexed=${first.indexedBooks} '
        'index=${(await _dirSize(directory)) >> 20}MB ${_stages(first)}',
      );
      // 4 ספרים חדשים: ריצה על כל הספרייה (books=null) — כמו ריצת הפעלה.
      var lib = _library(n + 4);
      w = Stopwatch()..start();
      var r = await repo.runIndexing(lib, onProgress: (_, _) {});
      print(
        '[8045m] n=$n +4 wholeLibrary: ${w.elapsedMilliseconds}ms '
        'processed=${r.processedBooks} ${_stages(r)}',
      );
      // עוד 4: ריצה על הספרים החדשים בלבד (books=[4]) — כמו רענון ספרייה.
      lib = _library(n + 8);
      final added = lib.getIndexableBooks().where((b) => b.id! > n + 4).toList();
      w = Stopwatch()..start();
      r = await repo.runIndexing(lib, books: added, onProgress: (_, _) {});
      print(
        '[8045m] n=$n +4 books-only: ${w.elapsedMilliseconds}ms '
        'processed=${r.processedBooks} ${_stages(r)}',
      );
      // בדיקה מלאה (reconcile) + 4 חדשים: כמו רענון אחרי עדכון מסד.
      lib = _library(n + 12);
      w = Stopwatch()..start();
      r = await repo.runIndexing(
        lib,
        check: IndexCheckScope.library,
        onProgress: (_, _) {},
      );
      print(
        '[8045m] n=$n +4 check=library: ${w.elapsedMilliseconds}ms '
        'processed=${r.processedBooks} ${_stages(r)}',
      );
      // ספר ענק אחד (20,000 שורות).
      lib = _library(n + 13);
      repo.lines = 20000;
      w = Stopwatch()..start();
      r = await repo.runIndexing(
        lib,
        books: [lib.getIndexableBooks().firstWhere((b) => b.id == n + 13)],
        onProgress: (_, _) {},
      );
      print(
        '[8045m] n=$n +1 huge(20000 lines): ${w.elapsedMilliseconds}ms ${_stages(r)}',
      );
      // פתיחת המנוע מחדש על האינדקס הגדול + קריאת רשימת הספרים המאונדקסים.
      engine.dispose();
      reopened = true;
      w = Stopwatch()..start();
      final again = await SearchEngine.newInstance(path: directory.path);
      final open = w.elapsedMilliseconds;
      final paths = await again.getIndexedFilePaths();
      print(
        '[8045m] n=$n reopen: open=${open}ms getIndexedFilePaths=${w.elapsedMilliseconds - open}ms (${paths.length})',
      );
      again.dispose();
    }, timeout: const Timeout(Duration(minutes: 60)),
        skip: nativeAvailable ? false : searchEngineSkipReason);
  }
}
