import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';

import '../support/search_engine_test_init.dart';
import '../support/seforim_test_library.dart';

/// inbook8440b probe: the request the text book's search panel sends
/// (facets empty, the book as a line range).
Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ready = await tryInitSearchEngine();
  late SeforimTestLibrary fixture;

  setUpAll(() async {
    if (!ready) return;
    fixture = await SeforimTestLibrary.create([
      const TestLibraryBook(1, 'אחר', ['שבת אחרת', 'בשבת אחרת']),
      const TestLibraryBook(2, 'ברכות', [
        'שבת שלום',
        'בשבת קודש',
        'והשבת היא',
        'כלום',
      ]),
    ]);
  });
  tearDownAll(() async {
    if (ready) await fixture.dispose();
  });

  for (final (name, settings) in [
    ('exact', const InBookSearchSettings()),
    (
      'grammatical prefixes',
      const InBookSearchSettings(
        searchOptions: {
          'שבת_0': {'קידומות דקדוקיות': true},
        },
      ),
    ),
    (
      'prefixes',
      const InBookSearchSettings(
        searchOptions: {
          'שבת_0': {'קידומות': true},
        },
      ),
    ),
    (
      'advanced + grammatical prefixes',
      const InBookSearchSettings(
        searchMode: SearchMode.advanced,
        searchOptions: {
          'שבת_0': {'קידומות דקדוקיות': true},
        },
      ),
    ),
  ]) {
    test('panel request: $name', () async {
      final book = fixture.library.getAllBooks().firstWhere((b) => b.id == 2);
      final key = BookIdentity.indexedFilePath(book);
      final hits = await searchBookWithEngine(
        fixture.repository,
        query: 'שבת',
        limit: 1001,
        bookRange: BookLineRange(filePath: key, start: 0),
        settings: settings,
      );
      // ignore: avoid_print
      print(
        'PROBE $name key=$key ext=${book.externalLibraryId} '
        'hits=${hits.map((h) => '${h.filePath}:${h.segment}').toList()}',
      );
      final withFacet = await searchBookWithEngine(
        fixture.repository,
        query: 'שבת',
        limit: 1001,
        bookPath: fixture.facetOf(2),
        settings: settings,
      );
      // ignore: avoid_print
      print(
        'PROBE-facet $name '
        'hits=${withFacet.map((h) => '${h.filePath}:${h.segment}').toList()}',
      );
      expect(hits, isNotEmpty);
    });
  }
}
