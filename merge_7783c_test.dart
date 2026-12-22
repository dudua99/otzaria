// 7783c local: does the live writer's background merge policy reduce many small segments?
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

int segs(String p) =>
    ((jsonDecode(File('$p/meta.json').readAsStringSync()) as Map)['segments']
            as List)
        .length;

Future<void> main() async {
  final ready = await tryInitSearchEngine();
  test('merge', () async {
    if (!ready) fail('engine');
    final p = Platform.environment['OPT7783'] ?? '/opt/dl/idxatt3';
    // ignore: avoid_print
    print('SEGS before=${segs(p)}');
    final engine = await SearchEngine.newInstance(path: p);
    await engine.openIndexWriter();
    if (Platform.environment['OPT7783'] != null) {
      final sw = Stopwatch()..start();
      await engine.optimize();
      // ignore: avoid_print
      print('OPTIMIZE ms=${sw.elapsedMilliseconds} segs=${segs(p)}');
    }
    for (var i = 0; i < (Platform.environment['OPT7783'] != null ? 0 : 6); i++) {
      await engine.commit();
      await Future<void>.delayed(const Duration(seconds: 30));
      // ignore: avoid_print
      print('SEGS t=${(i + 1) * 30}s ${segs(p)}');
    }
    engine.dispose();
    await Future<void>.delayed(const Duration(seconds: 5));
    // ignore: avoid_print
    print('SEGS after dispose ${segs(p)}');
  }, timeout: const Timeout(Duration(minutes: 20)));
}
