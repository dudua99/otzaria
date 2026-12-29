import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';

import '../support/search_engine_test_init.dart';
import '../support/seforim_test_library.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ready = await tryInitSearchEngine();
  const lines = [
    'בראשית ברא אלהים את השמים ואת הארץ', // 0 plain
    'בְּרֵאשִׁית בָּרָא אֱלֹהִים אֵת הַשָּׁמַיִם', // 1 vocalized
    'בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים', // 2 teamim
    'שלום עליכם', // 3
  ];
  late SeforimTestLibrary fixture;
  late String book;
  setUpAll(() async {
    if (!ready) return;
    fixture = await SeforimTestLibrary.create([
      const TestLibraryBook(1, 'ספר', lines),
    ]);
    book = fixture.facetOf(1);
  });
  tearDownAll(() async {
    if (ready) await fixture.dispose();
  });
  Future<List<int>> segs(SearchEngineRequest r) async =>
      (await fixture.repository.searchTexts(r))
          .map((x) => x.segment.toInt())
          .toList()
        ..sort();

  test('probe', () async {
    final out = StringBuffer();
    for (final q in [
      'בראשית ברא',
      'בְּרֵאשִׁית בָּרָא',
      'בְּרֵאשִׁ֖ית',
      'בְּרֵאשִׁית',
      'בָּרָא',
    ]) {
      for (final mode in SearchMode.values) {
        for (final nik in [false, true]) {
          try {
            final r = SearchEngineRequest(
              query: q,
              facets: [book],
              limit: 10,
              searchMode: mode,
              matchNikud: nik,
            );
            out.writeln('q=$q mode=$mode nikud=$nik -> ${await segs(r)}');
          } catch (e) {
            out.writeln('q=$q mode=$mode nikud=$nik -> ERROR $e');
          }
        }
      }
      try {
        final r = await searchBookWithEngine(
          fixture.repository,
          query: q,
          bookPath: book,
          limit: 10,
          settings: const InBookSearchSettings(),
        );
        out.writeln(
          'q=$q INBOOK(raw) -> ${r.map((x) => x.segment.toInt()).toList()..sort()}',
        );
        final sq = searchableInBookQuery(q)!;
        final r2 = await searchBookWithEngine(
          fixture.repository,
          query: sq,
          bookPath: book,
          limit: 10,
          settings: const InBookSearchSettings(),
        );
        out.writeln(
          'q=$q INBOOK(searchable "$sq") -> ${r2.map((x) => x.segment.toInt()).toList()..sort()}',
        );
      } catch (e) {
        out.writeln('q=$q INBOOK ERROR $e');
      }
    }
    // ignore: avoid_print
    print(out);
  }, skip: ready ? false : searchEngineSkipReason);
}
