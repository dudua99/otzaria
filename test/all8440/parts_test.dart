// all8440 measurement harness (not for a PR): where the time of the simple
// in-book search goes (scan in the worker, transfer, decode on the UI isolate)
// at --dart-define=INBOOK_LIMIT, outside the widget test's fake clock.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sq;
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';

const kLimit = int.fromEnvironment('INBOOK_LIMIT', defaultValue: 1000);

void main() {
  test('parts', () async {
    expect(await tryInitSearchEngine(), isTrue);
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final env = Platform.environment;
    final db = sq.sqlite3.open('${env['A8440_LIBDIR']}/seforim.db', mode: sq.OpenMode.readOnly);
    final codec = LineContentCodec.of(db);
    final probes = <String>[];
    final prev = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {
      if (m != null && m.startsWith('A8440T')) probes.add(m.substring(7));
    };
    final out = File(env['A8440_OUT']!);
    for (final (id, title) in [(3900, 'בית יוסף'), (382, 'שולחן ערוך, אורח חיים'), (103, 'ברכות')]) {
      final lines = [
        for (final r in db.select(
          'SELECT lc.content FROM line l JOIN line_content lc ON lc.id = l.id '
          'WHERE l.bookId = ? ORDER BY l.lineIndex', [id]))
          codec.text(r.columnAt(0)) ?? '',
      ];
      for (final q in ['שבת', 'כתב', 'לא']) {
        for (final run in ['cold', 'warm']) {
          probes.clear();
          final sw = Stopwatch()..start();
          final res = await searchInContent(
            content: run == 'cold' ? List.of(lines) : lines,
            query: q,
            wholeWord: false,
            anchorLine: lines.length ~/ 2,
          );
          final total = sw.elapsedMicroseconds / 1000;
          final chars = res.fold<int>(0, (a, r) => a + r.snippet.length + r.address.length);
          out.writeAsStringSync(mode: FileMode.append,
              '$kLimit\t$title\t$q\t$run\t${res.length}\t${total.toStringAsFixed(1)}\t$chars\t${probes.join(' ; ')}\n');
        }
      }
    }
    debugPrint = prev;
    db.close();
  }, timeout: Timeout.none);
}
