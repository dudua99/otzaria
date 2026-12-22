import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/pdf_book/utils/pdf_word_highlight_pattern.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

Future<void> main() async {
  final engineReady = await tryInitSearchEngine();

  test('QA 6351: חלופה רב-מילית מקצה לקצה דרך ה-API של Dart', () async {
    final dir = await Directory.systemTemp.createTemp('qa6351');
    final engine = await SearchEngine.newInstance(path: dir.path);
    final texts = {
      1: 'בשנת י"א למלכו',
      2: 'בשנת אחד עשר למלכו',
      3: 'בשנת אחד גדול עשר למלכו',
      4: 'עשר אחד',
    };
    for (final e in texts.entries) {
      await engine.addDocument(
        ordinal: e.key,
        title: 't${e.key}',
        reference: '${e.key}',
        topics: '/root',
        text: e.value,
        segment: BigInt.zero,
        isPdf: false,
        filePath: '/books/${e.key}.txt',
      );
    }
    await engine.commit();
    const alts = {
      1: ['אחד עשר'],
    };
    final results = await engine.searchAdvanced(
      query: 'בשנת י"א למלכו',
      negativeQuery: '',
      facets: const ['/root'],
      limit: 100,
      offset: 0,
      distance: 0,
      negativeDistance: 0,
      customSpacing: const {},
      negativeCustomSpacing: const {},
      alternativeWords: alts,
      negativeAlternativeWords: const {},
      searchOptions: const {},
      negativeSearchOptions: const {},
      order: ResultsOrder.catalogue,
      matchNikud: false,
      matchTaamim: false,
      scope: SearchScope.wordDistance,
      negativeScope: SearchScope.wordDistance,
    );
    final ids = results.map((r) => r.title).toList()..sort();
    // ignore: avoid_print
    print('ids=$ids');
    expect(ids, ['t1', 't2']);

    final pattern = await engine.generateIndexHighlightPattern(
      query: 'בשנת י"א למלכו',
      distance: 0,
      customSpacing: const {},
      alternativeWords: alts,
      searchOptions: const {},
    );
    expect(pattern, isNotNull);
    final pdf = PdfWordHighlightPattern(
      pattern!.matcher!,
      pattern.wordBoundaryEligible,
      WordMatchMode.all,
      0,
    );
    final typed = pdf.allMatches('בשנת י"א למלכו').length;
    final phrase = pdf.allMatches('בשנת אחד עשר למלכו').length;
    // ignore: avoid_print
    print('pdf typed=$typed phrase=$phrase');
    expect(typed, 3);
    expect(phrase, 4);
    engine.dispose();
  }, skip: !engineReady);
}
