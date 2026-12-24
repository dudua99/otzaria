import 'dart:io';
import 'dart:isolate';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/utils/literal_search_pattern.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import '../support/search_engine_test_init.dart';

final _heb = RegExp(r'^[א-ת]+$');
String? key(String q) => literalPartialWordMatch(q, wholeWord: false) && _heb.hasMatch(normalizeLiteralQuery(q)) ? normalizeLiteralQuery(q) : null;

void main() {
  test('narrow', () async {
    expect(await tryInitSearchEngine(), isTrue);
    final words = (Platform.environment['WORDS'] ?? 'פרוזבול,שולחן,ברכות,אתרוג,מוקצה').split(',');
    final books = (Platform.environment['BOOKS'] ?? '3860,3900,7414,5869').split(',');
    var id = 0, pairs = 0, diffs = 0;
    for (final b in books) {
      final lines = File(b.contains('/') ? b : '/root/w/books/$b.txt').readAsStringSync().split('\n');
      for (final w in words) {
        final tot = <bool, int>{false: 0, true: 0};
        final res = <bool, List<String>>{false: [], true: []};
        for (final narrow in [false, true]) {
          final rp = ReceivePort();
          final st = rp.asBroadcastStream();
          final rt = SectionSearchWorkerRuntime(rp.sendPort);
          var first = true;
          for (var k = 1; k <= w.length; k++) {
            final q = w.substring(0, k);
            final rid = ++id;
            final done = st.firstWhere((m) => m is Map && m['requestId'] == rid);
            final sw = Stopwatch()..start();
            rt.onMessage({'type': 'search', 'requestId': rid, 'contentId': 1, 'query': q,
              'patternSource': buildLiteralPattern(q, wholeWord: false)!.source,
              'narrowKey': narrow ? key(q) : null, if (first) 'content': lines});
            final m = await done as Map;
            if (!first) tot[narrow] = tot[narrow]! + sw.elapsedMicroseconds;
            first = false;
            res[narrow]!.add('${m['truncated']}|${(m['results'] as List).map((r) => '${r['index']},${r['matchOffset']},${r['snippet']},${r['address']},${r['snippetGroupOffset']},${r['lineLength']}').join(';')}');
          }
          rp.close();
        }
        for (var k = 0; k < w.length; k++) { pairs++; if (res[false]![k] != res[true]![k]) diffs++; }
        // ignore: avoid_print
        print('R ${b.split('/').last} $w keys2..n full=${tot[false]! ~/ 1000} narrowed=${tot[true]! ~/ 1000} ms');
      }
    }
    // ignore: avoid_print
    print('PAIRS=$pairs DIFFS=$diffs');
    expect(diffs, 0);
  }, timeout: const Timeout(Duration(minutes: 30)));
}
