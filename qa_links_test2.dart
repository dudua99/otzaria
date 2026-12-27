import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/text_book/utils/link_processing.dart';

String _row(Map<String, dynamic> r) {
  final keys = r.keys.toList()..sort();
  return jsonEncode({for (final k in keys) k: r[k]});
}

String _h(Iterable<String> xs) =>
    sha1.convert(utf8.encode(xs.join('\n'))).toString().substring(0, 12);

void main() {
  final db = Platform.environment['QA_DB']!;
  final reps = int.parse(Platform.environment['QA_REPS'] ?? '1');
  test('qa links', () {
    final out = StringBuffer();
    for (final c in File(Platform.environment['QA_CASES']!).readAsLinesSync()) {
      final p = c.split('\t');
      if (p.length < 8) continue;
      for (final official in [true, false]) {
        List<Map<String, dynamic>> run(int s, int e, bool anch) =>
            DatabaseLibraryProvider.loadBookLinksRowsInRangeForTesting(
              dbPath: db,
              official: official,
              title: p[0],
              categoryId: int.parse(p[1]),
              fileType: 'txt',
              exactBookId: int.parse(p[2]),
              startLineIndex: s,
              endLineIndex: e,
              anchorLinesOnly: anch,
            );
        final ta = <int>[], tw = <int>[];
        late List<Map<String, dynamic>> a, w;
        for (var i = 0; i < reps; i++) {
          final sw = Stopwatch()..start();
          a = run(int.parse(p[3]), int.parse(p[4]), true);
          ta.add(sw.elapsedMicroseconds);
          sw.reset();
          w = run(int.parse(p[5]), int.parse(p[6]), false);
          tw.add(sw.elapsedMicroseconds);
        }
        ta.sort();
        tw.sort();
        final ar = a.map(_row).toList(), wr = w.map(_row).toList();
        final dump = Platform.environment['QA_DUMP'];
        if (dump != null && official) {
          File('$dump.${p[2]}.${p[5]}').writeAsStringSync(wr.join('\n'));
        }
        final merged = mergeLinksByIdentity(const [], qaLinksFromRows(w));
        final mk = merged.map(linkIdentityKey).toList();
        out.writeln([
          merged.length, _h(mk),
          p[2], p[7], p[5], official ? 'O' : 'N',
          a.length, _h(ar), _h(ar.toList()..sort()),
          w.length, _h(wr), _h(wr.toList()..sort()),
          ta[ta.length ~/ 2], tw[tw.length ~/ 2],
        ].join('\t'));
      }
    }
    File(Platform.environment['QA_OUT']!).writeAsStringSync(out.toString());
  }, timeout: Timeout.none);
}
