// idxtime0101: a local measurement only, never in a PR.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';

void main() {
  test('readtime', () {
    final db = Platform.environment['IDX_DB']!;
    final order = File(Platform.environment['IDX_ORDER']!)
        .readAsLinesSync()
        .where((l) => l.trim().isNotEmpty)
        .map(int.parse)
        .toList();
    final sw = Stopwatch()..start();
    final src = LibraryIndexSource(db, order);
    var lines = 0, chars = 0;
    final hashes = src.bookContentHashes()!;
    final tHash = sw.elapsedMilliseconds;
    for (final id in hashes.keys) {
      for (final line in src.bookLines(id)) {
        lines++;
        chars += line.text.length;
      }
    }
    src.close();
    stdout.writeln('READ books=${hashes.length} lines=$lines chars=$chars hashesMs=$tHash totalMs=${sw.elapsedMilliseconds}');
  }, timeout: Timeout.none);
}
