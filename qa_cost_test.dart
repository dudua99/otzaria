// QA harness (not committed): cost of decodeAramaicIndex + retained browse list.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';

void main() {
  test('cost', () {
    final json = File('assets/dictionary.json').readAsStringSync();
    final sw = Stopwatch()..start();
    final idx = DictionaryLookupRepository.decodeAramaicIndex(json);
    final cold = sw.elapsedMicroseconds;
    final warm = <int>[];
    for (var i = 0; i < 15; i++) {
      sw.reset();
      DictionaryLookupRepository.decodeAramaicIndex(json);
      warm.add(sw.elapsedMicroseconds);
    }
    warm.sort();
    // the browse part alone, replicated: group + sort + merge
    final browseTimes = <int>[];
    for (var r = 0; r < 15; r++) {
      sw.reset();
      final byKey = <String, List<AramaicDictionaryEntry>>{};
      for (final (i, e) in idx.entries.indexed) {
        (byKey[idx.index[i].normalized] ??= []).add(e);
      }
      final keys = byKey.keys.toList()..sort();
      final out = [
        for (final k in keys)
          byKey[k]!.length == 1
              ? byKey[k]!.single
              : AramaicDictionaryEntry(
                  aramaic: byKey[k]!.first.aramaic,
                  hebrew: DictionaryLookupRepository.mergeAramaicMeanings(
                      byKey[k]!.map((e) => e.hebrew)),
                  dictionary: byKey[k]!.first.dictionary),
      ];
      browseTimes.add(sw.elapsedMicroseconds);
      if (out.isEmpty) fail('x');
    }
    browseTimes.sort();
    var merged = 0, mergedChars = 0;
    try {
      final b = (idx as dynamic).browse as List<AramaicDictionaryEntry>;
      for (final e in b) {
        if (!idx.entries.any((x) => identical(x, e))) {
          merged++;
          mergedChars += e.hebrew.length + e.aramaic.length;
        }
      }
      print('browse=${b.length} newObjects=$merged mergedChars=$mergedChars');
    } catch (_) {
      print('no browse field');
    }
    print('entries=${idx.entries.length} decode cold=${cold ~/ 1000}ms warmMedian=${warm[7] ~/ 1000}ms browsePartMedian=${browseTimes[7] ~/ 1000}ms browsePartMin=${browseTimes.first ~/ 1000}ms');
  });
}
