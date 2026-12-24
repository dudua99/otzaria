// LOCAL harness, never committed. Drives the in-book search worker runtime on
// real book text (dumped from v44) and splits the time.
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/utils/literal_search_pattern.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';

import '../support/search_engine_test_init.dart';

const books = {
  '1': 'בראשית',
  '3860': 'משנה ברורה',
  '3900': 'בית יוסף',
  '7414': 'מיקרופדיה תלמודית',
  '5869': 'דור המלקטים',
};

int _id = 0;

Future<(int, int, bool)> runOnce(
  SectionSearchWorkerRuntime rt,
  ReceivePort rp,
  Stream<dynamic> stream,
  List<String>? content,
  int contentId,
  String query,
  String source,
) async {
  final id = ++_id;
  final sw = Stopwatch()..start();
  final done = stream.firstWhere((m) => m is Map && m['requestId'] == id);
  rt.onMessage({
    'type': 'search',
    'requestId': id,
    'contentId': contentId,
    'query': query,
    'patternSource': source,
    'rangeStart': null,
    'rangeEnd': null,
    if (content != null) 'content': content,
  });
  final m = await done as Map;
  sw.stop();
  return (
    sw.elapsedMicroseconds,
    (m['results'] as List?)?.length ?? -1,
    m['truncated'] as bool? ?? false,
  );
}

int median(List<int> v) => (v..sort())[v.length ~/ 2];

void main() {
  test('scan bench', () async {
    expect(await tryInitSearchEngine(), isTrue);
    final wholeWord =
        Platform.environment['WHOLE'] == '1'; // default UI = false
    final typed = (Platform.environment['QUERY'] ?? 'שולחן').split('');
    final reps = int.parse(Platform.environment['REPS'] ?? '5');
    final only = Platform.environment['BOOKS']?.split(',');
    for (final entry in books.entries) {
      if (only != null && !only.contains(entry.key)) continue;
      final lines =
          File('/root/w/books/${entry.key}.txt').readAsStringSync().split('\n');
      // clean-all and regex-only split (no yields)
      final sw = Stopwatch()..start();
      final clean = [for (final l in lines) cleanLineForSearch(l)];
      final cleanUs = sw.elapsedMicroseconds;
      final row = <String>['${entry.value} (${lines.length})', 'clean ${cleanUs ~/ 1000}'];
      var prefix = '';
      final firsts = <int>[];
      final perKey = <String, List<int>>{};
      for (var r = 0; r < reps; r++) {
        final rp = ReceivePort();
        final stream = rp.asBroadcastStream();
        final rt = SectionSearchWorkerRuntime(rp.sendPort);
        prefix = '';
        var cid = 1;
        var first = true;
        for (final ch in typed) {
          prefix += ch;
          final src = buildLiteralPattern(prefix, wholeWord: wholeWord)!.source;
          final (us, n, tr) = await runOnce(
            rt, rp, stream, first ? lines : null, cid, prefix, src);
          if (first) firsts.add(us);
          (perKey[prefix] ??= []).add(us);
          if (r == 0) {
            // regex-only cost over clean lines
            final re = compileLiteralPattern(src);
            final s2 = Stopwatch()..start();
            var hits = 0;
            for (final l in clean) {
              for (final m in re.allMatches(l)) {
                if (m.end > m.start) hits++;
              }
            }
            final lit = Stopwatch()..start();
            var c2 = 0;
            for (final l in clean) {
              if (l.contains(prefix)) c2++;
            }
            row.add('[$prefix n=$n${tr ? '+' : ''} regexOnly=${s2.elapsedMicroseconds ~/ 1000} hits=$hits containsLines=$c2 contains=${lit.elapsedMicroseconds ~/ 1000}]');
          }
          first = false;
        }
        rp.close();
      }
      row.add('first(median)=${median(firsts) ~/ 1000}');
      for (final e in perKey.entries) {
        row.add('${e.key}:${median(e.value) ~/ 1000}');
      }
      // ignore: avoid_print
      print(row.join(' | '));
    }
  }, timeout: const Timeout(Duration(minutes: 30)));
}
