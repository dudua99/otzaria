import 'package:otzaria/book_aliases/book_aliases.dart';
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

import '../test_helpers/memory_cache_provider.dart';
import 'package:otzaria/core/perf_t.dart';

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
        aliasRules: Platform.environment["FV_NORULES"] == "1" ? BookAliasRules.empty : real.aliasRules,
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
      PerfT.clear();
      final out = StringBuffer();
      for (var i = 0; i < queries.length; i++) {
        final query = queries[i];
        List<DbReferenceResult> res = const [];
        final reps = int.parse(Platform.environment['FV_REP'] ?? '1');
        final times = <int>[];
        final sw = Stopwatch();
        var failed = false;
        for (var rep = 0; rep < reps; rep++) {
          sw
            ..reset()
            ..start();
          try {
            res = await repo.findRefs(query);
          } catch (e) {
            out.writeln('$i\t$query\t-1\tERROR\t$e\t\t');
            failed = true;
            break;
          }
          times.add(sw.elapsedMicroseconds);
        }
        if (failed) continue;
        times.sort();
        if (res.isEmpty) out.writeln('$i\t$query\t0\t(none)\t\t\t');
        for (var k = 0; k < res.length && k < int.parse(Platform.environment['FV_TOP'] ?? '8'); k++) {
          final r = res[k];
          out.writeln(
            '$i\t$query\t${k + 1}\t${r.title}\t${r.reference}\t${r.bookId}\t${r.segment}\t${r.isPartialTocMatch}',
          );
        }
        out.writeln('$i\t$query\tN\t${res.length}\t${times[times.length ~/ 2]}\t${times.first}\t');
        if (i % 100 == 0) debugPrint('fv $i/${queries.length}');
      }
      File(Platform.environment['FV_OUT']!).writeAsStringSync(out.toString());
      File('${Platform.environment['FV_OUT']!}.perf').writeAsStringSync(PerfT.dump());
    },
    skip: dbPath == null || dbPath.isEmpty,
    timeout: const Timeout(Duration(hours: 3)),
  );
}
