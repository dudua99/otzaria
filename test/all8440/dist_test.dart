// all8440 measurement harness (not for a PR): hits per (book, query) over the
// whole library with the in-book simple search's own cleaning and pattern
// (cleanLineForSearch + buildLiteralPattern, whole word OFF = the default).
// A8440_DB=<seforim.db> A8440_SHARD=i A8440_SHARDS=n A8440_OUT=<tsv>
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sq;
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import 'package:otzaria/search/utils/literal_search_pattern.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';
import 'queries.dart';

void main() {
  test('distribution', () async {
    final env = Platform.environment;
    final shard = int.parse(env['A8440_SHARD'] ?? '0');
    final shards = int.parse(env['A8440_SHARDS'] ?? '1');
    expect(await tryInitSearchEngine(), isTrue);
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final patterns = <(String, String, RegExp, String)>[];
    for (final (kind, q) in kQueries) {
      final p = buildLiteralPattern(q, wholeWord: false)!;
      // a key every match must contain: the longest word without nikud
      final key = (q.split(' ')..sort((a, b) => b.length - a.length)).first;
      patterns.add((kind, q, p.regExp, key));
    }
    final db = sq.sqlite3.open(env['A8440_DB']!, mode: sq.OpenMode.readOnly);
    final codec = LineContentCodec.of(db);
    final books = [
      for (final r in db.select('SELECT id, totalLines FROM book ORDER BY id'))
        if ((r['id'] as int) % shards == shard) (r['id'] as int, r['totalLines'] as int),
    ];
    final stmt = db.prepare(
      'SELECT lc.content FROM line l JOIN line_content lc ON lc.id = l.id '
      'WHERE l.bookId = ? ORDER BY l.lineIndex',
    );
    final out = File(env['A8440_OUT']!).openWrite();
    final sw = Stopwatch()..start();
    var n = 0;
    for (final (id, total) in books) {
      final lines = [
        for (final r in stmt.select([id])) cleanLineForSearch(codec.text(r.columnAt(0)) ?? ''),
      ];
      final counts = List<int>.filled(patterns.length, 0);
      final lineHits = List<int>.filled(patterns.length, 0);
      for (final line in lines) {
        for (var q = 0; q < patterns.length; q++) {
          if (!line.contains(patterns[q].$4)) continue;
          final c = patterns[q].$3.allMatches(line).length;
          counts[q] += c;
          if (c > 0) lineHits[q]++;
        }
      }
      for (var q = 0; q < patterns.length; q++) {
        if (counts[q] > 0) out.writeln('$id\t${lines.length}\t${patterns[q].$1}\t${patterns[q].$2}\t${counts[q]}\t${lineHits[q]}');
      }
      out.writeln('$id\t${lines.length}\t-\t-\t0\t0');
      if (++n % 200 == 0) stdout.writeln('A8440 shard $shard $n/${books.length} ${sw.elapsed}');
    }
    await out.close();
    stmt.close();
    db.close();
    stdout.writeln('A8440 done shard $shard ${sw.elapsed}');
  }, timeout: Timeout.none);
}
