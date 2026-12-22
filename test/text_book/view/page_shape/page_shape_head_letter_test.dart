import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/book_common/utils/link_anchor_variants.dart';
import 'package:otzaria/book_protection/models/book_protection.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/tab_page_shape_layout.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/models/book_notes.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_display/text_display_exports.dart';
import 'package:otzaria/widgets/smart_text/raised_markers.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_navigation_bloc.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_tabs_bloc.dart';

// #4394 (rest22, 4394q): אות הציון שבראש דיבור המפרש מעוצבת כציון שלה בגוף
// הספר — גם בעמודות צורת הדף, לא רק בחלונית המפרשים (#7669). הבדיקה מציירת
// את צורת הדף האמיתית ומשווה את מה שהשכבה המורמת מציירת בראש שורת המפרש
// לציון אותו קישור בטקסט הראשי.

const _mainTitle = 'main';
// מג"א — כתב מרובע, עגולים; שערי תשובה — מקורות, מרובעים (בטקסט "(א)").
const _left = 'מגן אברהם';
const _right = 'שערי תשובה על שולחן ערוך אורח חיים';
const _letters = ['א', 'ב', 'ג', 'ד', 'ה', 'ו', 'ז', 'ח', 'ט', 'י'];

List<String> _lines(String title) => [
  for (final letter in _letters) '($letter) <b>דיבור המתחיל</b>. $title כאן',
];

final _content = [
  for (var i = 0; i < _letters.length; i++) 'יתגבר כארי לעמוד בבוקר $i',
];

final _links = [
  for (var i = 0; i < _letters.length; i++)
    for (final title in [_left, _right]) _link(i + 1, title, i + 1),
];

Link _link(int source, String title, int target) => Link(
  heRef: '$title, ${_letters[source - 1]}',
  index1: source,
  path2: title,
  index2: target,
  connectionType: LinkTypes.commentary,
  targetCategoryId: 1,
  targetFileType: 'txt',
  anchorStart: 4,
  anchorLabel: _letters[source - 1],
);

typedef _Painted = ({String text, String? font, double size, Color? color});

List<_Painted> _painted(WidgetTester tester, Finder within) => [
  for (final element
      in find
          .descendant(of: within, matching: find.byType(RaisedMarkerOverlay))
          .evaluate())
    if (element.renderObject case final RenderRaisedMarkerOverlay render)
      for (final placement in render.debugPlacements())
        if (render.debugPaintedSpan(placement) case final TextSpan span)
          (
            text: span.toPlainText(),
            font: span.style?.fontFamily,
            size: span.style!.fontSize!,
            color: span.style?.color,
          ),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('צורת הדף: אות הראש בעמודת המפרש כציון שבגוף הספר', (
    tester,
  ) async {
    final root = Directory.systemTemp.createTempSync('4394q-');
    AppPaths.debugOverrideDataRootPath(root.path);
    addTearDown(() async {
      AppPaths.debugOverrideDataRootPath(null);
      LibraryProviderManager.instance.resetForTesting();
      await root.delete(recursive: true);
    });
    LibraryProviderManager.instance.resetForTesting();
    final (bloc, _) = await _pumpPageShape(tester);
    await _pumpUntil(tester, () => _commentaryViewer().evaluate().length == 2);
    await tester.pumpAndSettle();

    final main = find.byWidgetPredicate(
      (w) => w is SimpleTextViewer && w.isMainText,
    );
    final mainPainted = _painted(tester, main);
    for (final title in [_left, _right]) {
      final variant = kLinkAnchorVariants[linkAnchorStyleIndexFor(title)];
      final marker = variant.delimiter.wrap('א');
      final base = mainPainted.where((p) => p.text == marker).toList();
      expect(base, isNotEmpty, reason: '$title: $mainPainted');
      expect(base.first.font, variant.fontFamily);

      final column = find.byWidgetPredicate(
        (w) => w is SimpleTextViewer && !w.isMainText && w.bookTitle == title,
      );
      final viewer = tester.widget<SimpleTextViewer>(column);
      final head = _painted(tester, column);
      expect(
        head.map((p) => p.text),
        containsAll([marker, variant.delimiter.wrap('ב')]),
        reason: '$title: $head',
      );
      final first = head.firstWhere((p) => p.text == marker);
      expect(first.font, base.first.font);
      expect(first.color, base.first.color);
      expect(
        first.size / viewer.fontSize,
        closeTo(base.first.size / 18, 0.001),
      );
    }

    // גוף הספר בלי ציונים — גם אות הראש בעמודה כמו שהיא בטקסט.
    bloc.add(
      const ApplyDisplayPatch(
        target: TextTarget.body,
        patch: TextDisplayPatch(anchorMarkers: MarkVisibility.hide),
      ),
    );
    await tester.pumpAndSettle();
    expect(_painted(tester, _commentaryViewer()), isEmpty);
  });
}

Finder _commentaryViewer() => find.byWidgetPredicate(
  (widget) => widget is SimpleTextViewer && !widget.isMainText,
);

Future<(TextBookBloc, TextBookTab)> _pumpPageShape(
  WidgetTester tester,
) async {
  tester.view.physicalSize = const Size(1800, 1000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final provider = _FakeCommentaryProvider();
  LibraryProviderManager.instance.seedMappingsForTesting(
    mapping: {
      for (final title in [_left, _right])
        BookCompositeKey.create(title: title, categoryId: 1, fileType: 'txt'):
            provider,
    },
    providers: [provider],
  );

  final book = TextBook(title: _mainTitle);
  final tab = TextBookTab(book: book, index: 0, showPageShapeView: true);
  tab.pageShapeLayout.setOverride(
    PageShapeTabLayout(
      commentators: const {'left': _left, 'right': _right},
      visibility: const {'bottom': false, 'bottomRight': false},
    ),
  );
  final bloc = TextBookBloc(
    initialState: TextBookInitial.named(
      book,
      0,
      false,
      const [_left, _right],
      showPageShapeView: true,
    ),
    repository: _TextBookRepository(),
    readingPosition: tab.lines.position,
    pageShapeLayout: tab.pageShapeLayout,
    protectionLoader: (_) async => BookProtection.none,
    bookNotesLoader: (_) async => BookNotes.empty,
    quickPreviewLoader: (
      _,
      _, {
      categoryId,
      fileType,
      preferSource = BookSource.official,
    }) async => null,
  );
  final settings = StubSettingsBloc(SettingsState.initial());
  final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
  final tabs = StubTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));
  final navigation = StubNavigationBloc(
    const NavigationState(currentScreen: Screen.reading),
  );
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await bloc.close();
    await settings.close();
    await notes.close();
    await tabs.close();
    await navigation.close();
    tab.dispose();
  });

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<TextBookBloc>.value(value: bloc),
        BlocProvider<SettingsBloc>.value(value: settings),
        BlocProvider<PersonalNotesBloc>.value(value: notes),
        BlocProvider<TabsBloc>.value(value: tabs),
        BlocProvider<NavigationBloc>.value(value: navigation),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: PageShapeScreen(
            openBookCallback: (_) {},
            tab: tab,
          ),
        ),
      ),
    ),
  );
  bloc.add(
    const LoadContent(
      fontSize: 18,
      showSplitView: false,
      removeNikud: false,
      loadCommentators: false,
    ),
  );
  await _pumpUntil(tester, () => bloc.state is TextBookLoaded);
  expect(bloc.state, isA<TextBookLoaded>());
  bloc.add(const UpdateAvailableCommentators([_left, _right], []));
  return (bloc, tab);
}

/// טעינת טור מפרש עוברת דרך Isolate.run, ולכן ממתינים בזמן אמת עד לתנאי.
Future<void> _pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 100 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

class _TextBookRepository extends TextBookRepository {
  _TextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<String> getBookContent(TextBook book) async => _content.join('\n');

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async => null;

  @override
  Future<bool> supportsContinuousReadingMode(TextBook book) async => false;

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) async => const [];

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => _links;
}

class _FakeCommentaryProvider extends Fake implements LibraryProvider {
  @override
  String get displayName => 'Fake';

  @override
  bool get isInitialized => true;

  @override
  int get priority => 0;

  @override
  String get providerId => 'fake';

  @override
  Future<List<Link>> getAllLinksForBook(
    String title,
    int categoryId,
    String fileType,
  ) async => const [];

  @override
  Future<Set<String>> getAvailableBookTitles() async => {
    '$_left|1|txt',
    '$_right|1|txt',
  };

  @override
  Future<String?> getBookText(
    String title,
    int categoryId,
    String fileType, {
    BookSource preferSource = BookSource.official,
  }) async => _lines(title).join('\n');

  @override
  Future<List<TocEntry>?> getBookToc(
    String title,
    int categoryId,
    String fileType, {
    BookSource preferSource = BookSource.official,
  }) async => const [];

  @override
  Future<String> getLinkContent(Link link) async => '';

  @override
  Future<bool> hasBook(String title, int categoryId, String fileType) async =>
      true;

  @override
  Future<void> initialize() async {}
}
