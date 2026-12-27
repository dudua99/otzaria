import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/migration/database/db_capabilities.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

void main() {
  test('plans', () {
    final path = Platform.environment['QA_DB']!;
    final db = sqlite3.sqlite3.open(path, mode: sqlite3.OpenMode.readOnly);
    final capabilities = DbCapabilities.probe(db);
    final out = StringBuffer();
    for (final anchorLinesOnly in [true, false]) {
      final statements = <String>[];
      db.trace = sqlite3.SqliteTraceCallback((event) {
        if (event is sqlite3.SqliteTraceStatement) statements.add(event.sql!);
        return 0;
      }, row: false, profile: false);
      final sw = Stopwatch()..start();
      final rows = runRangeRequestOnConnection('linksRange', {
        'dbPath': path,
        'title': 'בראשית',
        'exactBookId': 1,
        'categoryId': 2,
        'fileType': 'txt',
        'startLineIndex': anchorLinesOnly ? 2 : 0,
        'endLineIndex': anchorLinesOnly ? 62 : 215,
        'targetBookTitles': null,
        'anchorLinesOnly': anchorLinesOnly,
      }, (db: db, capabilities: capabilities)) as List;
      db.trace = null;
      out.writeln('### anchorLinesOnly=$anchorLinesOnly rows=${rows.length} ms=${sw.elapsedMilliseconds}');
      for (final sql in statements) {
        if (!sql.contains('link')) continue;
        final n = '?'.allMatches(sql).length;
        final plan = db.select('EXPLAIN QUERY PLAN $sql', List.filled(n, 0));
        out.writeln('--- ${sql.replaceAll(RegExp(r'\s+'), ' ').substring(0, 120)}');
        for (final r in plan) {
          out.writeln('${r['id']}\t${r['parent']}\t${r['detail']}');
        }
      }
    }
    db.close();
    File(Platform.environment['QA_OUT']!).writeAsStringSync(out.toString());
  }, timeout: Timeout.none);
}
