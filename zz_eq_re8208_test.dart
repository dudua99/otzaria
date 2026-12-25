import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/db_read_worker.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/data_providers/book_database_resolver.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/utils/text/ref_helper.dart';
import 'package:sqlite3/sqlite3.dart' as s3;
import '../test_helpers/memory_cache_provider.dart';

// QA scratch, never committed: line ref from DB breadcrumb vs the heading tree, all books.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('eq', (tester) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    const dbPath = '/home/user/realdb/seforim.db';
    final outFile = File(Platform.environment['EQ_OUT']!);
    void log(String m) => outFile.writeAsStringSync('$m\n', mode: FileMode.append, flush: true);
    await tester.runAsync(() async {
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/home/user/realdb');
      await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
      await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, dbPath);
      log('init start');
      await SqliteDataProvider.instance.initialize();
      log('init done');
      final ro = s3.sqlite3.open(dbPath, mode: s3.OpenMode.readOnly);
      final books = ro.select('SELECT b.id, b.title, b.categoryId, b.totalLines FROM book b ORDER BY b.id');
      var lines = 0, diffs = 0, booksDone = 0, skipped = 0, fallback = 0;
      for (final b in books) {
        final id = b['id'] as int, title = b['title'] as String;
        final total = (b['totalLines'] as int?) ?? 0;
        if (total == 0) continue;
        if (booksDone < 3) log('book $id');
        final resolved = await BookDatabaseResolver.resolveBook(
          title: title, categoryId: b['categoryId'] as int, officialOnly: true);
        if (resolved == null || resolved.book.id != id || resolved.book.isFileBacked) { skipped++; continue; }
        final toc = await readBookTocTree(resolved);
        final heads = ro.select('SELECT l.lineIndex FROM tocEntry t JOIN line l ON l.id = t.lineId WHERE t.bookId = ?', [id])
            .map((r) => r['lineIndex'] as int).toSet();
        final idx = <int>{};
        final step = total <= 400 ? 1 : total ~/ 200;
        for (var i = 0; i < total; i += step) { idx.add(i); }
        for (final h in heads) { for (final d in [-1, 0, 1]) { if (h + d >= 0 && h + d < total) idx.add(h + d); } }
        idx.add(total - 1);
        final list = idx.toList()..sort();
        final refs = <Object?>[];
        for (var c = 0; c < list.length; c += 32) {
          refs.addAll(await Future.wait(list.skip(c).take(32).map((i) => DbReadWorker.batched('breadcrumb', {'dbPath': dbPath, 'bookId': id, 'lineIndex': i}))));
        }
        for (var k = 0; k < list.length; k++) {
          final i = list[k];
          final tree = refFromTocList(i, toc);
          final db = refs[k];
          lines++;
          if (db is! String) { fallback++; continue; } // new code falls back to the tree = identical
          if (db != tree) {
            diffs++;
            if (diffs < 400) log('DIFF\t$id\t$title\t$i\tdb=$db\ttree=$tree');
          }
        }
        booksDone++;
        if (booksDone % 250 == 0) log('progress $booksDone books $lines lines $diffs diffs');
      }
      log('TOTAL books=$booksDone skipped=$skipped lines=$lines fallback=$fallback diffs=$diffs');
      ro.close();
    });
    
  }, timeout: const Timeout(Duration(hours: 2)));
}
