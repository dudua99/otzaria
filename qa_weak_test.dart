// QA size-growth (99-U1): copy time of writeCompactLibraryCopy and reader latency during it.
// SG_SRC = swollen library (read only), SG_OUT = log file, SG_GO = file to wait for (cgroup move).
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/database_compaction.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

void main() {
  test('weak copy', () async {
    final env = Platform.environment;
    final src = env['SG_SRC']!;
    final out = File(env['SG_OUT']!);
    void say(String s) => out.writeAsStringSync('${DateTime.now().toUtc().toIso8601String()} $s\n', mode: FileMode.append);
    say('pid $pid waiting for ${env['SG_GO']}');
    while (!File(env['SG_GO']!).existsSync()) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    final db = sqlite3.sqlite3.open(src, mode: sqlite3.OpenMode.readOnly);
    final rnd = Random(7);
    final books = db.select('select bookId from line group by bookId order by count(*) desc limit 200').map((r) => r.values.first as int).toList()..shuffle(rnd);
    final work = <(int, int)>[];
    for (final b in books.take(40)) {
      final n = (db.select('select max(lineIndex) m from line where bookId=?', [b]).first['m'] as int?) ?? 0;
      work.add((b, rnd.nextInt(max(1, n - 60))));
    }
    final toc = db.prepare('select te.id, te.parentId, te.level, te.lineId, tt.text from tocEntry te join tocText tt on tt.id = te.textId where te.bookId = ? order by te.id');
    final page = db.prepare('select l.id, lc.content from line l left join line_content lc on lc.id = l.id where l.bookId = ? and l.lineIndex between ? and ? order by l.lineIndex');
    var i = 0;
    /// one "open a book" = toc + a page + commentary of the page.
    int openBook() {
      final (b, s) = work[i++ % work.length];
      final sw = Stopwatch()..start();
      toc.select([b]);
      final ids = page.select([b, s, s + 50]).map((r) => r['id'] as int).toList();
      if (ids.isNotEmpty) {
        final q = List.filled(ids.length, '?').join(',');
        db.select('select * from link where sourceLineId in ($q) order by sourceLineId, targetBookOrderIndex, targetLineIndex', ids);
      }
      return sw.elapsedMicroseconds;
    }
    String stats(List<int> v) {
      if (v.isEmpty) return 'n=0';
      final s = [...v]..sort();
      int q(double p) => s[min(s.length - 1, (p * s.length).floor())];
      return 'n=${s.length} p50=${(q(.5) / 1000).toStringAsFixed(1)}ms p95=${(q(.95) / 1000).toStringAsFixed(1)}ms max=${(s.last / 1000).toStringAsFixed(1)}ms';
    }
    String hwm() => File('/proc/self/status').readAsLinesSync().where((l) => l.startsWith('VmHWM') || l.startsWith('VmRSS')).join(' ');
    // baseline: the same reads for 30 s with nothing else running.
    final base = <int>[];
    final bsw = Stopwatch()..start();
    while (bsw.elapsed.inSeconds < 30) {
      base.add(openBook());
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    say('baseline ${stats(base)} ${hwm()}');
    final dst = '$src.new';
    if (File(dst).existsSync()) File(dst).deleteSync();
    final during = <int>[];
    var done = false;
    final csw = Stopwatch()..start();
    final copy = writeCompactLibraryCopy(src, dst).whenComplete(() => done = true);
    var maxRss = 0;
    while (!done) {
      during.add(openBook());
      final rss = int.parse(File('/proc/self/status').readAsLinesSync().firstWhere((l) => l.startsWith('VmRSS')).replaceAll(RegExp(r'[^0-9]'), ''));
      maxRss = max(maxRss, rss);
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    await copy;
    say('copy ${csw.elapsedMilliseconds} ms ${File(src).lengthSync()} -> ${File(dst).lengthSync()}; during ${stats(during)}; max VmRSS during $maxRss kB; ${hwm()}');
    db.close();
    File(dst).deleteSync();
  }, timeout: const Timeout(Duration(hours: 2)));
}
