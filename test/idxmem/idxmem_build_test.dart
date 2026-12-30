// Measurement harness for #8521 (not part of any fix): full build of the
// library index of a real seforim.db with the app's own job and options.
// IDX_DB=<seforim.db> IDX_DIR=<empty dir> IDX_ECONOMY=0|1 flutter test test/idxmem
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:sqlite3/sqlite3.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';
import 'package:otzaria/migration/database/line_content_codec.dart';

String _mem() {
  final s = File('/proc/self/status').readAsLinesSync();
  String f(String k) =>
      s.firstWhere((l) => l.startsWith(k), orElse: () => '$k ?').replaceAll(RegExp(r'\s+'), ' ');
  return '${f('VmHWM')} ${f('VmRSS')} ${f('RssAnon')} ${f('RssFile')} ${f('Threads')}';
}

void main() {
  test('full library index build', () async {
    final dbPath = Platform.environment['IDX_DB']!;
    final dir = Platform.environment['IDX_DIR']!;
    final economy = Platform.environment['IDX_ECONOMY'] == '1';
    expect(await tryInitSearchEngine(), isTrue);
    final db = sqlite3.open(dbPath, mode: OpenMode.readOnly);
    final order = [for (final r in db.select('SELECT id FROM book ORDER BY id')) r['id'] as int];
    db.dispose();
    final sw = Stopwatch()..start();
    void log(String m) => stdout.writeln('IDXMEM t=${sw.elapsedMilliseconds} $m | ${_mem()}');
    log('start books=${order.length} economy=$economy');
    final needs = await prepareLibraryIndex(dbPath, dir, SeforimBackend.indexOptions, order);
    log('needs build=${needs.build} update=${needs.update}');
    final zstd = openZstdForTests()!;
    LineContentCodec.openLibrary = () => zstd;
    var lastLog = -100000;
    final left = LibraryIndexJob.runHere(
      dbPath: dbPath,
      dir: dir,
      options: SeforimBackend.indexOptions,
      order: order,
      onBook: (job, p) {
        job.economy = economy;
        if (sw.elapsedMilliseconds - lastLog > 10000) {
          lastLog = sw.elapsedMilliseconds;
          log('progress ${p.stage.name} ${p.done}/${p.total}');
        }
      },
    );
    log('left build=${left.build} update=${left.update}');
    log('done');
  }, timeout: Timeout.none);
}
