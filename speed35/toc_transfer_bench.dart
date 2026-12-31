import 'dart:async';
import 'dart:isolate';
import 'package:sqlite3/sqlite3.dart';

class E {
  E(this.id, this.bookId, this.parentId, this.textId, this.text, this.level, this.lineId, this.lineIndex, this.isLastChild, this.hasChildren);
  final int id; final int bookId; final int? parentId; final int? textId; final String text; final int level; final int? lineId; final int? lineIndex; final bool isLastChild; final bool hasChildren;
  factory E.fromMap(Map<String, dynamic> m) => E(m['id'] as int, m['bookId'] as int, m['parentId'] as int?, m['textId'] as int?, m['text'] as String, m['level'] as int, m['lineId'] as int?, m['lineIndex'] as int?, (m['isLastChild'] as int? ?? 0) == 1, (m['hasChildren'] as int? ?? 0) == 1);
}
const sql = '''SELECT t.*, tt.text, COALESCE(l.lineIndex, t.lineId) as lineIndex
FROM tocEntry t JOIN tocText tt ON t.textId = tt.id LEFT JOIN line l ON t.lineId = l.id
WHERE t.bookId = ? ORDER BY COALESCE(l.lineIndex, t.lineId) ASC, CASE WHEN t.id < 0 THEN -t.id ELSE t.id END ASC''';
const path = '/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db';

Future<void> main(List<String> a) async {
  final bookId = int.parse(a[0]);
  // worker isolate that holds the db like FindRefDbIsolate
  final rp = ReceivePort();
  await Isolate.spawn(_worker, rp.sendPort);
  final it = StreamIterator(rp);
  await it.moveNext();
  final send = it.current as SendPort;
  for (var rep = 0; rep < 4; rep++) {
    for (final mode in ['objects', 'columns']) {
      final sw = Stopwatch()..start();
      send.send([mode, bookId]);
      await it.moveNext();
      final msg = it.current as List;
      final recvUs = sw.elapsedMicroseconds;
      print('$mode rep=$rep worker: sql=${msg[0]} map=${msg[1]} | main total=$recvUs us; n=${mode == 'objects' ? (msg[2] as List).length : (msg[2] as List)[0].length}');
    }
  }
  Isolate.current.kill();
}

void _worker(SendPort out) {
  final db = sqlite3.open(path, mode: OpenMode.readOnly);
  final rp = ReceivePort();
  out.send(rp.sendPort);
  rp.listen((m) {
    final mode = (m as List)[0] as String; final bookId = m[1] as int;
    final sw = Stopwatch()..start();
    final rows = db.select(sql, [bookId]);
    final maps = [for (final r in rows) Map<String, dynamic>.of(r)];
    final sqlUs = sw.elapsedMicroseconds;
    Object payload;
    if (mode == 'objects') {
      payload = [for (final mm in maps) E.fromMap(mm)];
    } else {
      final ids = <int>[], parents = <int?>[], levels = <int>[], lines = <int?>[]; final texts = <String>[];
      for (final mm in maps) { ids.add(mm['id'] as int); parents.add(mm['parentId'] as int?); levels.add(mm['level'] as int); lines.add(mm['lineIndex'] as int?); texts.add(mm['text'] as String); }
      payload = [ids, parents, levels, lines, texts];
    }
    final mapUs = sw.elapsedMicroseconds - sqlUs;
    out.send([sqlUs, mapUs, payload]);
  });
}
