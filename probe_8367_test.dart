// Local probe for #8367 (never committed): runs the real library index job on
// a real seforim.db and logs its stages with timestamps.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart' show IndexBuildCancelled;
import 'package:otzaria_search/index_builder.dart' show IndexBuildStage;

import '../support/search_engine_test_init.dart';

void main() {
  test('probe 8367', () async {
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final db = Platform.environment['PROBE_DB']!;
    final dir = Platform.environment['PROBE_DIR']!;
    final mode = Platform.environment['PROBE_MODE'] ?? 'build';
    final cancelAfter = int.tryParse(
      Platform.environment['PROBE_CANCEL_MERGE_AFTER'] ?? '',
    );
    final cancelAtBook = int.tryParse(
      Platform.environment['PROBE_CANCEL_BOOK'] ?? '',
    );
    final idsOut = await Process.run('python3', [
      '-c',
      'import sqlite3;c=sqlite3.connect("file:$db?mode=ro",uri=True);'
          'print(",".join(str(r[0]) for r in c.execute("select id from book order by orderIndex, id")))',
    ]);
    final order = (idsOut.stdout as String)
        .trim()
        .split(',')
        .map(int.parse)
        .toList();
    void log(String s) =>
        stdout.writeln('PROBE ${DateTime.now().toUtc().toIso8601String()} $s');
    log('mode=$mode books=${order.length}');
    final needs = await prepareLibraryIndex(
      db,
      dir,
      SeforimBackend.indexOptions,
      order,
    );
    log('needs: $needs');
    if (mode == 'needs') return;
    if (mode == 'open') {
      // what the app's SeforimLibrary.open does to the folder: a normal handle
      final index = SeforimIndex.open(dir);
      log('opened; backgroundMergeRunning=${index.backgroundMergeRunning}');
      while (index.backgroundMergeRunning) {
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      index.waitBackgroundMerge();
      log('merge ended');
      index.closeAndWait();
      log('closed');
      return;
    }
    IndexBuildStage? stage;
    Timer? cancelTimer;
    late LibraryIndexJob job;
    job = LibraryIndexJob.start(
      dbPath: db,
      dir: dir,
      options: SeforimBackend.indexOptions,
      order: order,
      build: true,
      economy: Platform.environment['PROBE_ECONOMY'] == '1',
      onProgress: (p) {
        if (p.stage != stage) {
          stage = p.stage;
          log('STAGE ${p.stage} ${p.done}/${p.total}');
          if (p.stage == IndexBuildStage.merging && cancelAfter != null) {
            cancelTimer = Timer(Duration(seconds: cancelAfter), () {
              log('CANCEL during merge');
              job.cancel();
            });
          }
        }
        if (cancelAtBook != null && p.done == cancelAtBook) {
          log('CANCEL at book ${p.done}');
          job.cancel();
        }
        if (p.total > 0 && p.done % 500 == 0) log('book ${p.done}/${p.total}');
      },
      onCommitted: () => log('COMMITTED (all books written)'),
    );
    try {
      final left = await job.done;
      log('DONE left: $left');
    } on IndexBuildCancelled {
      log('CANCELLED');
    }
    cancelTimer?.cancel();
    final after = await prepareLibraryIndex(
      db,
      dir,
      SeforimBackend.indexOptions,
      order,
    );
    log('needs after: $after');
  }, timeout: Timeout.none);
}
