import 'dart:io';
import 'dart:isolate';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/utils/literal_search_pattern.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import '../support/search_engine_test_init.dart';
void main() {
  test('first', () async {
    expect(await tryInitSearchEngine(), isTrue);
    final q = Platform.environment['QUERY'] ?? 'שבת';
    final src = buildLiteralPattern(q, wholeWord: false)!.source;
    var id = 0;
    for (final b in ['3860', '3900', '7414', '5869']) {
      final lines = File('/root/w/books/$b.txt').readAsStringSync().split('\n');
      final cl = <int>[], fs = <int>[];
      for (var r = 0; r < 7; r++) {
        final sw = Stopwatch()..start();
        var n = 0;
        for (final l in lines) { n += cleanLineForSearch(l).length; }
        cl.add(sw.elapsedMilliseconds);
        final rp = ReceivePort();
        final rt = SectionSearchWorkerRuntime(rp.sendPort);
        final done = rp.first;
        sw..reset();
        rt.onMessage({'type': 'search', 'requestId': ++id, 'contentId': 1, 'query': q, 'patternSource': src, 'content': lines});
        final m = await done as Map;
        fs.add(sw.elapsedMilliseconds);
        if (n < 0 || m['type'] != 'result') throw 'x';
      }
      cl.sort(); fs.sort();
      // ignore: avoid_print
      print('R $b clean=${cl[3]} first=${fs[3]}');
    }
  }, timeout: const Timeout(Duration(minutes: 20)));
}
