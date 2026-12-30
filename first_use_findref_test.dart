import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/cache/acronyms_cache.dart';
import 'package:otzaria/data/cache/books_cache.dart';
import 'package:otzaria/find_ref/repository/find_ref_db_isolate.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/find_ref/repository/db_reference_result.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import 'test_helpers/memory_cache_provider.dart';

/// Benchmark ידני של מסלול האיתור המלא (worker אמיתי) מול ספרייה אמיתית:
/// `OTZARIA_BENCH_DB=/path/to/seforim.db flutter test <this file>`.
/// מדפיס זמנים, מספר תוצאות וטביעת-אצבע שלהן — לא את תוכן הספרים.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['FU_DB'];

  test(
    'first-use find-ref',
    () async {
      await Settings.init(cacheProvider: MemoryCacheProvider());
      await Settings.setValue<String>(
        SettingsRepository.keyDbEffectivePath,
        dbPath!,
      );
      final db = sqlite3.sqlite3.open(dbPath, mode: sqlite3.OpenMode.readOnly);
      try {
        final books = db.select(
          'SELECT id, title, categoryId, orderIndex FROM book',
        );
        final categories = {
          for (final row in db.select(
            'SELECT id, parentId, title FROM category',
          ))
            row['id'] as int: (
              parentId: row['parentId'] as int?,
              title: row['title'] as String,
            ),
        };
        String pathOf(int categoryId) {
          final titles = <String>[];
          for (
            var c = categories[categoryId];
            c != null && titles.length < 20;
            c = c.parentId == null ? null : categories[c.parentId]
          ) {
            titles.insert(0, c.title);
          }
          return titles.join(', ');
        }

        final entries = <BookCacheEntry>[
          for (final row in books)
            BookCacheEntry(
              id: row['id'] as int,
              title: row['title'] as String,
              filePath: '',
              fileType: 'txt',
              categoryId: row['categoryId'] as int,
              orderIndex: (row['orderIndex'] as num).toDouble(),
            ),
        ];
        BooksCache.instance.setBooksForTesting(entries);
        final acronymsByBook = <int, List<String>>{};
        for (final row in db.select('SELECT bookId, term FROM book_acronym')) {
          acronymsByBook
              .putIfAbsent(row['bookId'] as int, () => [])
              .add(row['term'] as String);
        }
        AcronymsCache.instance.setAcronymsForTesting(acronymsByBook);
        ReferenceBooksCache.instance
          ..setFsPdfBooksForTesting(const [])
          ..seedForTesting(
            normalizedTitles: {
              for (final b in entries) b.id: normalizeForFindRefMatch(b.title),
            },
            categoryPaths: {
              for (final b in entries) b.id: pathOf(b.categoryId),
            },
          );
      } finally {
        db.close();
      }

      final mode = Platform.environment['FU_MODE'] ?? 'typeAtOnce';
      final sw = Stopwatch()..start();
      int lap() {
        final t = sw.elapsedMilliseconds;
        sw.reset();
        return t;
      }

      final worker = await FindRefDbIsolate.instance();
      debugPrint('FU spawn_worker_ms=${lap()}');
      final repo = buildFindRefRepository(respectHiddenLibrary: false);
      addTearDown(() {
        repo.dispose();
        worker.disposeForTesting();
        BooksCache.instance.clear();
        AcronymsCache.instance.clear();
        ReferenceBooksCache.instance.clear();
      });
      final data = await worker.getBookAcronymCache();
      AcronymsCache.instance.setAcronymsForTesting(
        data.acronymsByBookId,
        aliasRules: data.aliasRules,
        titlesByBookId: data.titlesByBookId,
      );
      debugPrint('FU acronym_cache_ms=${lap()}');
      // כמו main.dart בעלייה.
      await ReferenceBooksCache.instance.warmUp();
      debugPrint('FU reference_books_warm_ms=${lap()}');
      // פתיחת החלונית: חימום ברקע.
      final warm = Future.wait([
        repo.prewarmGlobalAltToc(),
        repo.prewarmDeathYears(),
      ]);
      if (mode == 'afterWarm') {
        await warm;
        debugPrint('FU panel_prewarm_ms=${lap()}');
      }
      for (final pre in (Platform.environment['FU_PRE'] ?? '').split(',')) {
        if (pre.isEmpty) continue;
        sw.reset();
        switch (pre) {
          case 'works':
            await worker.getBookCollectiveWorks();
          case 'base':
            await worker.getBookBaseTexts();
          case 'alt':
            await worker.getAltStructureBookIds();
          default:
            await repo.findRefs(pre);
        }
        debugPrint('FU pre "$pre" ms=${sw.elapsedMilliseconds}');
      }
      final queries = (Platform.environment['FU_Q'] ??
              'ברכות ב,שבת קיב,משנה ברורה סימן א,רמבם הלכות שבת פרק ג,ברכות ב')
          .split(',');
      for (final q in queries) {
        sw.reset();
        final res = await repo.findRefs(q);
        debugPrint('FU query "$q" ms=${sw.elapsedMilliseconds} n=${res.length}');
      }
      await warm;
    },
    skip: dbPath == null || dbPath.isEmpty,
    timeout: const Timeout(Duration(hours: 1)),
  );
}
