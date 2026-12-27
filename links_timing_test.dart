import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sqlite3;
import 'package:otzaria/migration/database/db_capabilities.dart';

// Times the 'linksRange' worker request on one persistent read-only connection.
void main() {
  final path = Platform.environment['REAL_DB']!;
  test('timing', () {
    final out = StringBuffer();
    final cases = File(Platform.environment['TCASES']!).readAsLinesSync();
    final cold = Platform.environment['COLD'] == '1';
    final reps = int.parse(Platform.environment['REPS'] ?? '5');
    for (var rep = 0; rep < reps; rep++) {
      for (final c in cases) {
        final p = c.split(':');
        for (final anch in [true, false]) {
          if (cold) {
            Process.runSync('sh', ['-c', 'sync; echo 3 > /proc/sys/vm/drop_caches']);
          }
          final db = sqlite3.sqlite3.open('file:$path?mode=ro', uri: true);
          final caps = DbCapabilities.probe(db);
          db.select('SELECT id FROM book WHERE id = ?', [int.parse(p[2])]);
          final sw = Stopwatch()..start();
          final rows = runRangeRequestOnConnection('linksRange', {
            'dbPath': path,
            'title': p[0],
            'categoryId': int.parse(p[1]),
            'fileType': 'txt',
            'exactBookId': int.parse(p[2]),
            'startLineIndex': int.parse(anch ? p[3] : p[5]),
            'endLineIndex': int.parse(anch ? p[4] : p[6]),
            'targetBookTitles': p.length > 7 ? p[7].split('|') : null,
            'anchorLinesOnly': anch,
          }, (db: db, capabilities: caps)) as List;
          out.writeln('${p[0]}\t${anch ? 'anchors' : 'window'}\t$rep\t${sw.elapsedMicroseconds / 1000}\t${rows.length}');
          db.close();
        }
      }
    }
    File(Platform.environment['OUT']!).writeAsStringSync(out.toString());
  }, timeout: Timeout.none);
}
