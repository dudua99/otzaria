// Otzaria's side of the shared-index check (dev/otzaria-shared-index/check.py):
// an index Kitvei HaKodesh built in Otzaria's format must be accepted by
// Otzaria as is, and search as Otzaria's own build.
//   accept <seforim.db> <index>   needsBuild is false for Otzaria's options, and
//       buildOrUpdateIndex (what Otzaria runs at start) indexes no line; prints
//       its progress, then "accepted"
//   ensure <seforim.db> <index>   runs buildOrUpdateIndex, printing each
//       progress report (the two-process check's Otzaria)
//   ensure-held <seforim.db> <index> <signals>   takes the folder's update lock,
//       writes `locked`, waits for `go`, then runs Otzaria's per-book update
//       (updateChangedBooks, waiting for its background merge) under that hold
//       and prints its report (the per-book check's Otzaria holding the lock)
//   build <seforim.db> <index> <max books>   a full build of the first books
//   compare <seforim.db> <index A> <index B> <query>...   every query, with no
//       distance and with distance 3, returns the same hits (line ids in order,
//       snippet windows and marks) on both indexes; prints the hit counts
// Exit code 1 on a failed check.
import 'dart:io';

import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db_sqlite.dart';

import '../test/support/fts_terms.dart';

const options = IndexOptions(positions: true, keepMarks: true, textParts: true);

Never fail(String why) {
  stderr.writeln('FAILED: $why');
  exit(1);
}

Future<void> main(List<String> args) async {
  final native = Platform.environment['SEFORIM_SEARCH_NATIVE'];
  SeforimNative.load(native == null || native.isEmpty ? null : native);
  final mode = args[0], db = args[1];
  switch (mode) {
    case 'accept':
      final index = args[2];
      if (SeforimIndexBuilder.needsBuild(index, options: options)) fail('needsBuild is true for $index');
      final progress = await SeforimLibrary.buildOrUpdateIndex(SeforimDb.opener(db), index, options: options,
              nativePath: native)
          .toList();
      for (final p in progress) {
        stdout.writeln('progress: $p');
      }
      if (progress.any((p) => p.stage == IndexBuildStage.indexing && p.total > 0)) fail('Otzaria rebuilt $index');
      if (progress.last.stage != IndexBuildStage.done) fail('no done report');
      stdout.writeln('accepted');
    case 'ensure':
      await for (final p in SeforimLibrary.buildOrUpdateIndex(SeforimDb.opener(db), args[2],
          options: options, nativePath: native)) {
        stdout.writeln('progress: $p');
      }
      stdout.writeln('ensured');
    case 'ensure-held':
      final index = args[2], signals = args[3];
      final source = SeforimDb.opener(db)();
      final hold = UpdateLock.take(index, owner: 'Otzaria');
      try {
        File('$signals/locked').writeAsStringSync('1');
        final deadline = DateTime.now().add(const Duration(minutes: 3));
        while (!File('$signals/go').existsSync() && DateTime.now().isBefore(deadline)) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        final i = SeforimIndex.open(index);
        try {
          final r = updateChangedBooks(i, source);
          if (!r.applicable) fail('$r');
          if (r.mergeStarted) i.waitBackgroundMerge();
          stdout.writeln('progress: done $r');
        } finally {
          i.close();
        }
      } finally {
        source.close();
        hold.release();
      }
      stdout.writeln('ensured');
    case 'build':
      final source = SeforimDb.opener(db)();
      try {
        buildIndexFromDb(source, args[2], options: options, maxBooks: int.parse(args[3]));
      } finally {
        source.close();
      }
      stdout.writeln('built');
    case 'compare':
      final a = await SeforimLibrary.open(args[2], source: SeforimDb.opener(db)(), opener: SeforimDb.opener(db), closeSource: true, nativePath: native);
      final b = await SeforimLibrary.open(args[3], source: SeforimDb.opener(db)(), opener: SeforimDb.opener(db), closeSource: true, nativePath: native);
      try {
        for (final q in args.skip(4)) {
          for (final distance in [null, 3]) {
            Future<List<String>> run(SeforimLibrary lib) async => [
                  await for (final h in _allRows(lib, SearchOptions(terms: ftsTerms(q), maxWordDistance: distance)))
                    '${h.lineId}|${h.snippet?.start}-${h.snippet?.end}|'
                        '${h.snippet?.marks.map((m) => '${m.start}+${m.length}').join(',')}'
                ];
            final ha = await run(a), hb = await run(b);
            if (ha.length != hb.length || [for (var i = 0; i < ha.length; i++) ha[i] == hb[i]].contains(false)) {
              fail('"$q" distance $distance: ${ha.length} hits vs ${hb.length}\n${ha.take(5)}\n${hb.take(5)}');
            }
            stdout.writeln('"$q" distance $distance: ${ha.length} hits, equal');
          }
        }
      } finally {
        await a.close();
        await b.close();
      }
    default:
      fail('unknown mode $mode');
  }
}

/// Every row of [options], read a thousand at a time.
Stream<SearchHit> _allRows(SeforimLibrary lib, SearchOptions options) async* {
  final list = await lib.search(options).last;
  for (var at = 0; at < list.length; at += 1000) {
    yield* Stream.fromIterable(await lib.rows(list, at, 1000));
  }
}
