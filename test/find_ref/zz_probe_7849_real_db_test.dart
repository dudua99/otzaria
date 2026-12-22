import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/cache/acronyms_cache.dart';
import 'package:otzaria/data/cache/books_cache.dart';
import 'package:otzaria/find_ref/repository/alt_toc_flat_entry.dart';
import 'package:otzaria/find_ref/repository/find_ref_db_isolate.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../test_helpers/memory_cache_provider.dart';

/// Benchmark ידני של מסלול האיתור המלא (worker אמיתי) מול ספרייה אמיתית:
/// `OTZARIA_BENCH_DB=/path/to/seforim.db flutter test <this file>`.
/// מדפיס זמנים, מספר תוצאות וטביעת-אצבע שלהן — לא את תוכן הספרים.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['OTZARIA_BENCH_DB'];

  test(
    'זמני איתור רב-מילי על ספרייה אמיתית',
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

      final repo = buildFindRefRepository(respectHiddenLibrary: false);
      final worker = await FindRefDbIsolate.instance();
      addTearDown(() {
        repo.dispose();
        worker.disposeForTesting();
        BooksCache.instance.clear();
        AcronymsCache.instance.clear();
        ReferenceBooksCache.instance.clear();
      });
      await worker.prewarmAltTocFlat();

      final titles = {for (final e in BooksCache.instance.books) e.id: e.title};
      for (final query in const [
        'ראש נדה ט ו',
        'הראש נדה ט ו',
        'רא"ש נדה ט ו',
        'רא״ש נדה ט ו',
        'פסקי הראש נדה ט ו',
        'ראש נדה',
        'הראש נדה',
        'ראש שבת ט ו',
      ]) {
        final res = await repo.findRefs(query);
        debugPrint('PROBE q="$query" n=${res.length}');
        for (final (i, r) in res.take(15).indexed) {
          debugPrint(
            'PROBE   #$i book=${r.bookId} ${titles[r.bookId]} | ${r.reference}',
          );
        }
      }
    },
    skip: dbPath == null || dbPath.isEmpty,
    timeout: const Timeout.factor(10),
  );
}

/// FNV-1a יציב בין הרצות (בניגוד ל-[Object.hash]) — להשוואת תוצאות בלי להדפיסן.
