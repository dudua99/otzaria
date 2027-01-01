// שמירת הגדרה שאף ספר לא מציג אינה בונה מחדש את כותרות העמודים ואת שורות
// התוצאה של החיפוש ב-PDF; הגופן, שהשורות מציגות, עדיין בונה אותן.
import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_bloc.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_event.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_state.dart';
import 'package:otzaria/pdf_book/view/pdf_search_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:pdfrx/pdfrx.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/reader_settings_rebuilds.dart';

class _MockPdfBookBloc extends MockBloc<PdfBookEvent, PdfBookState>
    implements PdfBookBloc {}

class _FakeDocument extends Fake implements PdfDocument {
  @override
  Stream<PdfDocumentEvent> get events => const Stream.empty();
}

class _FakeReadyController extends PdfViewerController {
  @override
  bool get isReady => true;

  @override
  int? get pageNumber => null;

  @override
  PdfDocument get document => _FakeDocument();

  @override
  void invalidate({bool relayout = true}) {}

  @override
  FutureOr<T?> useDocument<T>(
    FutureOr<T> Function(PdfDocument document) task, {
    bool ensureLoaded = true,
    Completer<dynamic>? cancelLoading,
  }) => null;
}

class _FixedSearcher extends PdfTextSearchSession {
  _FixedSearcher(super.controller, this.current);

  final List<PdfTextSearchResult> current;

  @override
  List<PdfTextSearchResult> get matches => current;

  @override
  bool get isSearching => false;

  @override
  double get searchProgress => 1;

  @override
  void startTextSearch(
    Pattern pattern, {
    bool caseInsensitive = true,
    bool goToFirstMatch = true,
    bool searchImmediately = false,
    int? startPageNumber,
    int? maxResults,
  }) {}

  @override
  void stopTextSearch() {}
}

PdfTextSearchResult _match(int page) => PdfTextSearchResult.fromRange(
  PdfPageTextRange(
    pageText: PdfPageText(
      pageNumber: page,
      fullText: 'שלום עולם',
      charRects: List.filled(9, const PdfRect(0, 1, 1, 0)),
      fragments: const [],
    ),
    start: 0,
    end: 4,
  ),
);

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final engineReady = await tryInitSearchEngine();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  testWidgets(
    'שמירת הגדרה שאף ספר לא מציג אינה בונה מחדש את תוצאות החיפוש ב-PDF',
    (tester) async {
      final settings = EmittingSettingsBloc();
      final pdfBookBloc = _MockPdfBookBloc();
      whenListen(
        pdfBookBloc,
        const Stream<PdfBookState>.empty(),
        initialState: PdfBookLoaded(
          book: PdfBook(title: 'ספר בדיקה', path: '/nonexistent/test.pdf'),
          currentPageNumber: 1,
          totalPages: 12,
          isLoading: false,
        ),
      );
      final searchController = TextEditingController(text: 'שלום');
      final focusNode = FocusNode();
      final searcher = _FixedSearcher(_FakeReadyController(), [
        _match(2),
        _match(3),
        _match(3),
      ]);
      addTearDown(settings.close);
      addTearDown(pdfBookBloc.close);
      addTearDown(searchController.dispose);
      addTearDown(focusNode.dispose);
      addTearDown(searcher.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: MultiBlocProvider(
            providers: [
              BlocProvider<SettingsBloc>.value(value: settings),
              BlocProvider<PdfBookBloc>.value(value: pdfBookBloc),
            ],
            child: Scaffold(
              body: SizedBox(
                width: 400,
                child: PdfBookSearchView(
                  textSearcher: searcher,
                  searchController: searchController,
                  focusNode: focusNode,
                  pdfFilePath: '/nonexistent/test.pdf',
                ),
              ),
            ),
          ),
        ),
      );
      searcher.notifyListeners();
      await settle(tester);
      expect(find.byType(NavTreeHeader), findsNWidgets(2));
      expect(find.byType(SearchResultTile), findsNWidgets(3));

      final rebuilds = countRebuildsUnder('PdfBookSearchView');
      await saveSettingsNoReaderShows(tester, settings);
      expect(rebuilds(), 0);

      final grown = await saveSetting(
        tester,
        settings,
        rebuilds,
        (s) => s.copyWith(fontFamily: 'QaFont'),
      );
      expect(grown, greaterThan(0));
    },
    skip: !engineReady,
  );
}
