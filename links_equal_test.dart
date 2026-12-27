import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';

String _h(List<Map<String, dynamic>> rows) {
  final lines = rows.map((r) {
    final keys = r.keys.toList()..sort();
    return jsonEncode({for (final k in keys) k: r[k]});
  }).toList()..sort();
  return sha1.convert(utf8.encode(lines.join('\n'))).toString().substring(0, 12);
}

void main() {
  final db = Platform.environment['REAL_DB']!;
  test('equal', () {
    final out = StringBuffer();
    for (final c in File(Platform.environment['CASES_FILE']!).readAsLinesSync()) {
      final p = c.split(':');
      if (p.length < 7) continue;
      List<Map<String, dynamic>> run(int s, int e, bool anch) =>
          DatabaseLibraryProvider.loadBookLinksRowsInRangeForTesting(
            dbPath: db, official: true, title: p[0],
            categoryId: int.parse(p[1]), fileType: 'txt',
            exactBookId: int.parse(p[2]),
            startLineIndex: s, endLineIndex: e, anchorLinesOnly: anch);
      final a = run(int.parse(p[3]), int.parse(p[4]), true);
      final l = run(int.parse(p[5]), int.parse(p[6]), false);
      out.writeln('$c|${a.length}|${_h(a)}|${l.length}|${_h(l)}');
    }
    File(Platform.environment['OUT']!).writeAsStringSync(out.toString());
  }, timeout: Timeout.none);
}
