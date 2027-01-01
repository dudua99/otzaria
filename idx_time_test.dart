// idxtime0101: a local measurement only, never in a PR.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria_search/seforim_db.dart' show IndexBuildStage;

import '../support/search_engine_test_init.dart';

void main() {
  test('idxtime', () async {
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final db = Platform.environment['IDX_DB']!;
    final dir = Platform.environment['IDX_DIR']!;
    final economy = Platform.environment['IDX_ECON'] == '1';
    final limit = int.tryParse(Platform.environment['IDX_LIMIT'] ?? '') ?? 0;
    final out = File(Platform.environment['IDX_OUT']!);
    var order = File(Platform.environment['IDX_ORDER']!)
        .readAsLinesSync()
        .where((l) => l.trim().isNotEmpty)
        .map(int.parse)
        .toList();
    if (limit > 0) order = order.take(limit).toList();
    Directory(dir).createSync(recursive: true);
    final sink = out.openWrite();
    final sw = Stopwatch()..start();
    void log(String s) {
      sink.writeln('${sw.elapsedMilliseconds}\t$s');
    }

    log('start economy=$economy books=${order.length} cpus=${Platform.numberOfProcessors}');
    await prepareLibraryIndex(db, dir, SeforimBackend.indexOptions, order);
    log('prepared');
    var lastStage = '';
    var lastDone = -1;
    await LibraryIndexJob.start(
      dbPath: db,
      dir: dir,
      options: SeforimBackend.indexOptions,
      order: order,
      build: true,
      economy: economy,
      onProgress: (p) {
        final stage = p.stage.name;
        if (stage != lastStage || p.done - lastDone >= 250 ||
            p.done + 1 >= p.total) {
          log('progress\t$stage\t${p.done}\t${p.total}');
          lastStage = stage;
          lastDone = p.done;
        }
        if (p.stage == IndexBuildStage.merging) lastStage = stage;
      },
      onBooksWritten: () => log('booksWritten'),
      onCommitted: () => log('committed'),
    ).done;
    log('done');
    await sink.flush();
    await sink.close();
  }, timeout: Timeout.none);
}
