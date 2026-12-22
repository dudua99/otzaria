// 7783c local: index 3,400 books of an attached DB (db:unoff:<id>, text read from the DB).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/library_line_source.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

Future<void> main() async {
  final ready = await tryInitSearchEngine();
  test('index attached', () async {
    if (!ready) fail('engine');
    expect(await LibraryLineSource.ensureHostSqlite(), isTrue);
    await configureAttachedLineSource(
        slug: 'unoff', dbPath: '/opt/dl/attached-unoff.db', immutable: true);
    final limit = int.tryParse(Platform.environment['LIMIT7783'] ?? '') ?? 1 << 30;
    final books = (jsonDecode(File('/opt/dl/att_books.json').readAsStringSync())
            as List)
        .cast<Map<String, dynamic>>()
        .take(limit)
        .toList();
    final engine = await SearchEngine.newInstance(path: Platform.environment['OUT7783'] ?? '/opt/dl/idxatt');
    await engine.openIndexWriter();
    final sw = Stopwatch()..start();
    var ok = 0;
    final statuses = <String, int>{};
    for (var i = 0; i < books.length; i += 100) {
      final batch = books.skip(i).take(100).toList();
      final res = await engine.addLibraryBooks(
        books: [
          for (final (j, b) in batch.indexed)
            LibraryBookInput(
              source: LibraryBookSource.attached,
              attachedSlug: 'unoff',
              bookId: b['id'] as int,
              dbTitle: b['title'] as String,
              title: '${b['title']} (לא רשמי)',
              topics: '/מאגר לא רשמי/קטגוריה ${(i + j) % 40}/${b['title']}',
              filePath: 'db:unoff:${b['id']}',
              textStorage: TextStorage.libraryDb,
            ),
        ],
        cancel: IndexingCancellationToken(),
      );
      for (final r in res) {
        final k = r.toString().split('(').first;
        statuses[k] = (statuses[k] ?? 0) + 1;
      }
      ok += res.length;
      if (Platform.environment['EVERY7783'] != null) await engine.commit();
      // ignore: avoid_print
      print('BATCH $i ok=$ok t=${sw.elapsed.inSeconds}s');
    }
    await engine.commit();
    // ignore: avoid_print
    print('DONE books=$ok t=${sw.elapsed.inSeconds}s statuses=$statuses');
    engine.dispose();
  }, timeout: const Timeout(Duration(minutes: 120)));
}
