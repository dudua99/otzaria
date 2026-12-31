// Local measurement only (never committed): where the library build spends its time.
import 'dart:io';
import 'dart:typed_data';
import 'package:otzaria/search/seforim/app_sql_connection.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';

import 'package:otzaria/migration/database/line_content_codec.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';

final db = Platform.environment['PROBE_DB']!;
final limitBooks = int.parse(Platform.environment['PROBE_BOOKS'] ?? '100000');
final out = Platform.environment['PROBE_OUT'] ?? '/root/work/probe.tsv';


final selSw = Stopwatch(), decSw = Stopwatch();
var decBytes = 0, decFrames = 0;
class TimingConn implements SeforimSqlConnection {
  TimingConn(this.inner);
  final SeforimSqlConnection inner;
  @override
  List<List<Object?>> select(String sql, [List<Object?> params = const []]) {
    selSw.start();
    try { return inner.select(sql, params); } finally { selSw.stop(); }
  }
  @override
  void execute(String sql) => inner.execute(sql);
  @override
  Uint8List decodeFrame(Uint8List frame) {
    decSw.start();
    try { final b = inner.decodeFrame(frame); decBytes += b.length; decFrames++; return b; } finally { decSw.stop(); }
  }
  @override
  void close() => inner.close();
}

void main() {
  test('probe', () async {
    expect(await tryInitSearchEngine(), isTrue);
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final rows = <String>[];
    void rec(String what, int ms, [Object extra = '']) {
      rows.add('$what\t$ms\t$extra');
      // ignore: avoid_print
      print('PROBE $what $ms ms $extra');
    }

    final sw = Stopwatch()..start();
    final src = LibraryIndexSource(db, const []);
    final hashes = src.bookContentHashes();
    rec('bookContentHashes', sw.elapsedMilliseconds, hashes.length);
    sw.reset();
    final keys = src.lineIdKeys;
    rec('lineTable (count+lineIdKeys)', sw.elapsedMilliseconds, keys.length);
    sw.reset();
    final order = src.ownBookOrder();
    rec('ownBookOrder', sw.elapsedMilliseconds, order.length);
    final books = order.take(limitBooks).toList();
    src
      ..checkNoteIds()
      ..leanScan(true);
    sw.reset();
    var lines = 0;
    for (final b in books) {
      for (final _ in src.bookLines(b)) {
        lines++;
      }
    }
    rec('read bookLines (sql+decode)', sw.elapsedMilliseconds, lines);
    sw.reset();
    var docs = 0, chars = 0;
    for (final b in books) {
      for (final d in bookLineDocuments(src, b, 0, textParts: true, onSkip: (_) {})) {
        docs++;
        chars += d.text.length;
      }
    }
    rec('bookLineDocuments (read+notes+layout)', sw.elapsedMilliseconds, '$docs docs $chars chars');
    src.close();
    final t = SeforimSqlDb(db, (path) => TimingConn(openAppSeforimConnection(path)))
      ..checkNoteIds()
      ..leanScan(true);
    sw.reset();
    var l2 = 0;
    for (final b in books) {
      for (final _ in t.bookLines(b)) {
        l2++;
      }
    }
    final total = sw.elapsedMilliseconds;
    rec('timed read: total', total, l2);
    rec('timed read: sql select (step rows)', selSw.elapsedMilliseconds);
    rec('timed read: zstd decodeFrame (app codec)', decSw.elapsedMilliseconds, '$decFrames frames $decBytes bytes');
    t.close();

    if (Platform.environment['PROBE_BUILD'] == '0') {
      File(out).writeAsStringSync('${rows.join('\n')}\n');
      return;
    }
    final dir = Directory.systemTemp.createTempSync('probe_idx').path;
    sw.reset();
    final n0 = await prepareLibraryIndex(db, dir, SeforimBackend.indexOptions, const []);
    rec('prepareLibraryIndex (empty)', sw.elapsedMilliseconds, n0);
    var seen = 0;
    var firstBook = -1;
    final stamps = <int>[];
    sw.reset();
    try {
      LibraryIndexJob.runHere(
        dbPath: db,
        dir: dir,
        options: SeforimBackend.indexOptions,
        order: const [],
        onBook: (job, p) {
          if (firstBook < 0) firstBook = sw.elapsedMilliseconds;
          stamps.add(sw.elapsedMilliseconds);
          if (++seen > limitBooks) job.cancel();
        },
      );
    } on IndexBuildCancelled {
      // the limit
    }
    rec('build job: until first book', firstBook);
    rec('build job: total', sw.elapsedMilliseconds, '$seen books');
    final perSec = <int, int>{};
    for (final t in stamps) {
      perSec[t ~/ 1000] = (perSec[t ~/ 1000] ?? 0) + 1;
    }
    final counts = perSec.values.toList()..sort();
    rec('progress events', stamps.length, 'seconds with events ${counts.length}; median/s ${counts[counts.length ~/ 2]}; p90/s ${counts[counts.length * 9 ~/ 10]}; max/s ${counts.last}');
    var per100 = 0, last = -1000;
    for (final t in stamps) {
      if (t - last >= 100) { per100++; last = t; }
    }
    rec('progress events if at most one per 100 ms', per100);
    final index = SeforimIndex.openReadOnly(dir);
    final info = index.info();
    for (var i = 0; i < 3; i++) {
      sw.reset();
      final n = await openLibraryIndexNeeds(db, info, SeforimBackend.indexOptions, const []);
      rec('openLibraryIndexNeeds (per commit on UI side) #$i', sw.elapsedMilliseconds, '$n');
    }
    index.close();
    File(out).writeAsStringSync('${rows.join('\n')}\n');
  }, timeout: Timeout.none);
}
