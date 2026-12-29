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
import 'package:otzaria/find_ref/repository/reference_books_cache.dart' as rbc show debugAbNoMask;
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../test_helpers/memory_cache_provider.dart';

/// Benchmark ידני של מסלול האיתור המלא (worker אמיתי) מול ספרייה אמיתית:
/// `OTZARIA_BENCH_DB=/path/to/seforim.db flutter test <this file>`.
/// מדפיס זמנים, מספר תוצאות וטביעת-אצבע שלהן — לא את תוכן הספרים.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['FV_DB'];

  test(
    'findref-verify harness',
    () async {
      await Settings.init(cacheProvider: MemoryCacheProvider());
      await Settings.setValue<String>(
        SettingsRepository.keyDbEffectivePath,
        dbPath!,
      );
      var acronymsRaw = <int, List<String>>{};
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
        acronymsRaw = acronymsByBook;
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
      // כינויים כמו באפליקציה: כללי הכינויים והכותרות מה-worker האמיתי.
      final real = await worker.getBookAcronymCache();
      AcronymsCache.instance.setAcronymsForTesting(
        acronymsRaw,
        aliasRules: real.aliasRules,
        titlesByBookId: real.titlesByBookId,
      );
      addTearDown(() {
        repo.dispose();
        worker.disposeForTesting();
        BooksCache.instance.clear();
        AcronymsCache.instance.clear();
        ReferenceBooksCache.instance.clear();
      });
      await worker.prewarmAltTocFlat();

      final queries = File(Platform.environment['FV_Q']!)
          .readAsLinesSync()
          .where((l) => l.trim().isNotEmpty)
          .toList();
      final cache = ReferenceBooksCache.instance;
      for (final q in queries) { await repo.findRefs(q); }
      final reps = int.parse(Platform.environment['FV_REP'] ?? '5');
      final out = StringBuffer();
      final sw = Stopwatch();
      for (var i = 0; i < queries.length; i++) {
        final q = queries[i];
        final t = {false: <int>[], true: <int>[]};
        String? fpA, fpB;
        for (var rep = 0; rep < reps; rep++) {
          for (final off in rep.isEven ? [false, true] : [true, false]) {
            rbc.debugAbNoMask = off;
            sw..reset()..start();
            final hits = await repo.findRefs(q);
            t[off]!.add(sw.elapsedMicroseconds);
            final fp = hits.map((h) => '${h.bookId}:${h.reference}:${h.segment}').join(',');
            if (off) { fpA = fp; } else { fpB = fp; }
          }
        }
        rbc.debugAbNoMask = false;
        t[false]!.sort(); t[true]!.sort();
        out.writeln('$i\t$q\t${t[true]![reps ~/ 2]}\t${t[false]![reps ~/ 2]}\t${fpA == fpB}');
      }
      File(Platform.environment['FV_OUT']!).writeAsStringSync(out.toString());
    },
    skip: dbPath == null || dbPath.isEmpty,
    timeout: const Timeout(Duration(hours: 3)),
  );
}
