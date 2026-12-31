// מדידה ל-#8585 (לא לקומיט ב-PR): עצירת ה-UI isolate ב-ReferenceBooksCache.warmUp
// עם 8,372 כותרות v44 + 7,000 ספרים אישיים.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/cache/acronyms_cache.dart';
import 'package:otzaria/data/cache/books_cache.dart';
import 'package:otzaria/data/data_providers/file_system_library_provider.dart';
import 'package:otzaria/find_ref/book_name_match.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';

const _dir = String.fromEnvironment('DIR', defaultValue: '/tmp/m8585');
const _personal = int.fromEnvironment('PERSONAL', defaultValue: 7000);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('warmUp stall', () async {
    final cacheDb = MyDatabase.withPath(':memory:');
    final cacheRepo = SeforimRepository(cacheDb);
    await cacheRepo.ensureInitialized();
    ReferenceBooksCache.instance.clear();
    FileSystemLibraryProvider.instance.resetForTesting();
    BooksCache.instance.clear();
    AcronymsCache.instance.clear();
    final books = <BookCacheEntry>[];
    for (final line in File('$_dir/titles.tsv').readAsLinesSync()) {
      final p = line.split('\t');
      books.add(BookCacheEntry(
        id: int.parse(p[0]),
        title: p[1],
        filePath: '',
        fileType: 'txt',
        categoryId: 2,
        orderIndex: double.tryParse(p[2]) ?? 999,
      ));
    }
    final real = books.length;
    for (var i = 0; i < _personal; i++) {
      final base = books[(i * 7919) % real].title;
      books.add(BookCacheEntry(
        id: 1000000 + i,
        title: i.isEven
            ? '$base - העתקה אישית ${i ~/ 2}'
            : 'סיכומי השיעורים בהלכות ${books[(i * 131) % real].title} חלק $i',
        filePath: '/home/user/personal/$i.txt',
        fileType: 'txt',
        categoryId: 3,
        orderIndex: 999,
      ));
    }
    final acr = <int, List<String>>{};
    for (final line in File('$_dir/acr.tsv').readAsLinesSync()) {
      final p = line.split('\t');
      (acr[int.parse(p[0])] ??= []).add(p[1]);
    }
    BooksCache.instance.setBooksForTesting(books);
    AcronymsCache.instance.setAcronymsForTesting(acr);
    final cache = ReferenceBooksCache.instance;
    cache.categoriesProviderOverride = () async => const [];
    cache.pdfOutlineCacheRepositoryOverride = cacheRepo;
    cache.pdfFileMetadataProviderOverride = null;

    // מה ש-0.9.98 עשה בבלוק אחד: installTitles מחשב bookNameMatchForm לכל כותרת.
    final titles = {
      for (final b in books) b.id: normalizeForFindRefMatch(b.title),
    };
    final sync = Stopwatch()..start();
    final forms = {for (final e in titles.entries) e.key: bookNameMatchForm(e.value)};
    sync.stop();
    final syncAll = Stopwatch()..start();
    BookTitleIndex(books: books, normalizedTitles: titles);
    syncAll.stop();

    final gaps = <int>[];
    var running = true;
    final probe = () async {
      final sw = Stopwatch()..start();
      while (running) {
        await Future<void>.delayed(Duration.zero);
        gaps.add(sw.elapsedMicroseconds);
        sw.reset();
      }
    }();
    final total = Stopwatch()..start();
    await cache.warmUp();
    total.stop();
    running = false;
    await probe;
    final first = Stopwatch()..start();
    final hits = cache.search('שולחן ערוך אורח חיים');
    first.stop();
    final second = Stopwatch()..start();
    cache.search('משנה ברורה');
    second.stop();
    gaps.sort();

    final over50 = gaps.where((g) => g > 50000).length;
    // ignore: avoid_print
    print('MEASURE books=${books.length} (real $real + personal $_personal) '
        'acronymBooks=${acr.length} loaded=${cache.isLoaded} '
        'warmUp=${total.elapsedMilliseconds}ms '
        'maxUiGap=${(gaps.last / 1000).toStringAsFixed(1)}ms '
        'p99=${(gaps[(gaps.length * 0.99).floor()] / 1000).toStringAsFixed(1)}ms '
        'gaps>50ms=$over50 ticks=${gaps.length} | '
        'matchForm(all, one block, as 0.9.98 installTitles)=${(sync.elapsedMicroseconds / 1000).toStringAsFixed(1)}ms '
        'full BookTitleIndex sync=${syncAll.elapsedMilliseconds}ms '
        'firstSearch=${first.elapsedMilliseconds}ms secondSearch=${second.elapsedMilliseconds}ms hits=${hits.length} forms=${forms.length}');
    cache.clear();
    cache.categoriesProviderOverride = null;
    cache.pdfOutlineCacheRepositoryOverride = null;
    cacheDb.close();
  }, timeout: const Timeout(Duration(minutes: 20)));
}
