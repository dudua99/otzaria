// Local measurement only (never committed): the real isolate job on the real library,
// counting what reaches the owner's isolate.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';

import '../support/search_engine_test_init.dart';

void main() {
  test('job probe', () async {
    expect(await tryInitSearchEngine(), isTrue);
    final db = Platform.environment['PROBE_DB']!;
    final dir = Directory.systemTemp.createTempSync('jobprobe').path;
    await prepareLibraryIndex(db, dir, SeforimBackend.indexOptions, const []);
    var progress = 0, all = 0, written = 0;
    final ui = Stopwatch();
    final sw = Stopwatch()..start();
    await LibraryIndexJob.start(
      dbPath: db,
      dir: dir,
      options: SeforimBackend.indexOptions,
      order: const [],
      build: true,
      onProgress: (p) {
        all++;
        if (p.total > 0) progress++;
      },
      onBooksWritten: () => written++,
    ).done;
    // ignore: avoid_print
    print('JOB build ${sw.elapsedMilliseconds} ms; book progress messages $progress; all progress $all; commits $written');
    File(Platform.environment['PROBE_OUT']!).writeAsStringSync('build_ms\t${sw.elapsedMilliseconds}\nbook_progress\t$progress\nall_progress\t$all\ncommits\t$written\n');
    Directory(dir).deleteSync(recursive: true);
    ui.stop();
  }, timeout: Timeout.none);
}
