// מדידה ל-#8585 (לא לקומיט ב-PR): עצירת ה-UI isolate בפתיחת user_books.db
// עם lineRefIndexVersion ישן ו-1,000,000 שורות.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/models/book.dart';
import 'package:otzaria/migration/models/category.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/settings_exports.dart';
import 'package:sqlite3/sqlite3.dart';

import '../test_helpers/memory_cache_provider.dart';

const _books = int.fromEnvironment('BOOKS', defaultValue: 50);
const _linesPerBook = int.fromEnvironment('LINES', defaultValue: 20000);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('backfill stall on UI isolate', () async {
    final tempDir = await Directory.systemTemp.createTemp('otzaria-bf-');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await UserBooksDatabaseHolder.instance.close();
    AppPaths.debugOverrideDataRootPath(tempDir.path);
    final dbPath = await UserBooksDatabaseHolder.resolveDbPath();
    final legacy = MyDatabase.withPath(dbPath);
    final seed = SeforimRepository(legacy);
    await seed.ensureInitialized();
    final categoryId = await seed.insertCategory(const Category(title: 'אישי'));
    final sourceId = await seed.insertSource('personal', -1);
    final ids = <int>[];
    for (var b = 0; b < _books; b++) {
      ids.add(await seed.insertBook(Book(
        categoryId: categoryId,
        sourceId: sourceId,
        title: 'ספר אישי $b',
        fileType: 'txt',
      )));
    }
    legacy.close();
    final raw = sqlite3.open(dbPath);
    raw.execute('BEGIN');
    final st = raw.prepare(
      'INSERT INTO line (bookId, lineIndex, content, heRef) VALUES (?,?,?,?)',
    );
    for (final id in ids) {
      for (var i = 0; i < _linesPerBook; i++) {
        st.execute([id, i, 'שורה $i של הספר', 'ספר אישי, פרק ${i ~/ 50}, ${i % 50}']);
      }
    }
    st.close();
    raw.execute('DELETE FROM line_ref');
    raw.execute("DELETE FROM db_meta WHERE key = 'line_ref_index_version'");
    raw.execute('COMMIT');
    final n = raw.select('SELECT count(*) c FROM line').first['c'];
    raw.close();

    var maxGapUs = 0;
    var running = true;
    final probe = () async {
      final sw = Stopwatch()..start();
      while (running) {
        await Future<void>.delayed(Duration.zero);
        final gap = sw.elapsedMicroseconds;
        if (gap > maxGapUs) maxGapUs = gap;
        sw.reset();
      }
    }();
    final total = Stopwatch()..start();
    final repo = await UserBooksDatabaseHolder.instance.repository;
    total.stop();
    running = false;
    await probe;
    final db = await repo.database.database;
    final refs = db.select('SELECT count(*) c FROM line_ref').first['c'];
    final ver = db.select(
      "SELECT value FROM db_meta WHERE key = 'line_ref_index_version'",
    );
    // ignore: avoid_print
    print('MEASURE lines=$n line_ref=$refs version=${ver.firstOrNull?['value']} '
        'open+backfill=${total.elapsedMilliseconds}ms '
        'maxUiGap=${(maxGapUs / 1000).toStringAsFixed(1)}ms');
    await UserBooksDatabaseHolder.instance.close();
    AppPaths.debugOverrideDataRootPath(null);
    await tempDir.delete(recursive: true);
  }, timeout: const Timeout(Duration(minutes: 30)));
}
