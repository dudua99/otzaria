// LOCAL harness for btn-comm (never committed to the PR branch).
// OTZARIA_BENCH_DB=/path/seforim.db [BENCH_LABEL=weak] flutter test test/zz_local/btn_comm_group_bench_test.dart
//
// The commentary panel groups the links of the shown lines with
// CommentaryService.groupConsecutiveLinksAsync on every line change. Above 80
// links it hops to a new isolate (Isolate.run). This measures, on real panel
// inputs from library v44, the UI-thread time of: (a) the grouping itself,
// (b) the isolate path (spawn + copy of every Link there and of every group
// back), and checks that both give the same groups.
import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/services/commentary_service.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

double median(List<double> xs) {
  final s = [...xs]..sort();
  return s[s.length ~/ 2];
}

double pct(List<double> xs, double p) {
  final s = [...xs]..sort();
  return s[min(s.length - 1, (s.length * p).floor())];
}

/// The longest stretch the UI isolate did not run a 1 ms periodic timer
/// while [body] ran: what a frame would have waited.
Future<(double totalMs, double blockMs)> measure(
  Future<void> Function() body,
) async {
  var last = Stopwatch()..start();
  var worst = 0.0;
  final t = Timer.periodic(const Duration(milliseconds: 1), (_) {
    final gap = last.elapsedMicroseconds / 1000;
    if (gap > worst) worst = gap;
    last = Stopwatch()..start();
  });
  final sw = Stopwatch()..start();
  // The synchronous part also blocks.
  await body();
  sw.stop();
  final gap = last.elapsedMicroseconds / 1000;
  if (gap > worst) worst = gap;
  t.cancel();
  return (sw.elapsedMicroseconds / 1000, worst);
}

String sig(List<LinkGroup> groups) => [
  for (final g in groups)
    '${g.bookTitle}:${g.links.map((l) => '${l.index1}/${l.index2}/${l.heRef}').join(',')}',
].join('|');

void main() {
  final dbPath = Platform.environment['OTZARIA_BENCH_DB'];
  final label = Platform.environment['BENCH_LABEL'] ?? 'normal';

  test('btn-comm grouping of the panel links, real library', () async {
    final db = sqlite3.sqlite3.open(dbPath!, mode: sqlite3.OpenMode.readOnly);
    const dep = '(1,2,3,6,10,11,20,21,24)';
    final types = {
      for (final r in db.select('select id, name from connection_type'))
        r['id'] as int: r['name'] as String,
    };
    final rnd = Random(24);
    final cases = <(String, int, List<Link>)>[];
    // Base books whose panel the user scrolls; window = 8 shown lines, all
    // commentators shown (the input of groupConsecutiveLinksAsync is the
    // panel's links of the shown lines, sorted as getLinksforIndexs does:
    // by line order of the DB).
    for (final title in [
      'בראשית',
      'שמות',
      'ברכות',
      'שבת',
      'שולחן ערוך, אורח חיים',
      'משנה ברורה',
    ]) {
      final book = db.select(
        'select id, totalLines from book where title = ?',
        [title],
      );
      if (book.isEmpty) continue;
      final id = book.first['id'] as int;
      final n = book.first['totalLines'] as int;
      for (var k = 0; k < 40; k++) {
        final first = rnd.nextInt(max(1, n - 8));
        final rows = db.select(
          'select sl.lineIndex src, k.targetLineIndex tli, tb.title t, '
          'tb.id tid, tb.categoryId cid, tl.heRef href, k.connectionTypeId ct '
          'from link k join line sl on sl.id = k.sourceLineId '
          'join book tb on tb.id = k.targetBookId '
          'join line tl on tl.id = k.targetLineId '
          'where k.sourceBookId = ? and k.connectionTypeId in $dep '
          'and sl.lineIndex between ? and ? '
          'order by sl.lineIndex, k.targetBookOrderIndex, k.targetLineIndex',
          [id, first, first + 7],
        );
        final links = [
          for (final r in rows)
            Link(
              heRef: (r['href'] as String?) ?? '',
              index1: (r['src'] as int) + 1,
              path2: r['t'] as String,
              index2: (r['tli'] as int) + 1,
              connectionType: types[r['ct'] as int]!,
              targetBookId: r['tid'] as int,
              targetCategoryId: r['cid'] as int,
              targetFileType: 'txt',
            ),
        ];
        cases.add((title, first, links));
      }
    }
    db.dispose();

    final counts = cases.map((c) => c.$3.length.toDouble()).toList();
    stdout.writeln(
      '[$label] ${cases.length} cases, links per case median ${median(counts)} '
      'p90 ${pct(counts, .9)} max ${counts.reduce(max)}; '
      '>80: ${cases.where((c) => c.$3.length > 80).length}',
    );

    // Warm up both paths.
    for (final c in cases.take(10)) {
      CommentaryService.groupConsecutiveLinks(c.$3);
      await Isolate.run(() => CommentaryService.groupConsecutiveLinks(c.$3));
    }

    var differ = 0;
    final syncTotal = <double>[], syncBlock = <double>[];
    final isoTotal = <double>[], isoBlock = <double>[];
    final big = cases.where((c) => c.$3.length > 80).toList();
    for (final c in big) {
      final links = c.$3;
      List<LinkGroup> a = const [], b = const [];
      final st = <double>[], sb = <double>[], it = <double>[], ib = <double>[];
      for (var rep = 0; rep < 5; rep++) {
        final (t1, b1) = await measure(() async {
          a = CommentaryService.groupConsecutiveLinks(links);
        });
        st.add(t1);
        sb.add(b1);
        final (t2, b2) = await measure(() async {
          b = await Isolate.run(
            () => CommentaryService.groupConsecutiveLinks(links),
          );
        });
        it.add(t2);
        ib.add(b2);
      }
      if (sig(a) != sig(b)) differ++;
      syncTotal.add(median(st));
      syncBlock.add(median(sb));
      isoTotal.add(median(it));
      isoBlock.add(median(ib));
    }
    stdout.writeln(
      '[$label] cases over 80 links: ${big.length}, groups differ: $differ',
    );
    stdout.writeln(
      '[$label] sync    total median ${median(syncTotal).toStringAsFixed(2)} '
      'p90 ${pct(syncTotal, .9).toStringAsFixed(2)} ms | longest UI block '
      'median ${median(syncBlock).toStringAsFixed(2)} p90 ${pct(syncBlock, .9).toStringAsFixed(2)} ms',
    );
    stdout.writeln(
      '[$label] isolate total median ${median(isoTotal).toStringAsFixed(2)} '
      'p90 ${pct(isoTotal, .9).toStringAsFixed(2)} ms | longest UI block '
      'median ${median(isoBlock).toStringAsFixed(2)} p90 ${pct(isoBlock, .9).toStringAsFixed(2)} ms',
    );
    // Process CPU of 50 groupings each way (includes the helper isolate).
    double cpuMs() {
      final stat = File('/proc/self/stat').readAsStringSync();
      final f = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
      return (int.parse(f[11]) + int.parse(f[12])) * 10.0;
    }

    final c0 = cpuMs();
    for (var i = 0; i < 3; i++) {
      for (final c in big) {
        CommentaryService.groupConsecutiveLinks(c.$3);
      }
    }
    final c1 = cpuMs();
    for (var i = 0; i < 3; i++) {
      for (final c in big) {
        await Isolate.run(() => CommentaryService.groupConsecutiveLinks(c.$3));
      }
    }
    final c2 = cpuMs();
    stdout.writeln(
      '[$label] CPU for ${3 * big.length} groupings: sync ${(c1 - c0).toStringAsFixed(0)} ms, '
      'isolate ${(c2 - c1).toStringAsFixed(0)} ms',
    );
  }, timeout: const Timeout(Duration(minutes: 20)));
}
