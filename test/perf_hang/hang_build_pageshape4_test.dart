import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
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
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_navigation_bloc.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_tabs_bloc.dart';

/// עזר משותף לבדיקות issue #7071 (קובץ לכל בדיקה: מטמונים סטטיים של צורת
/// הדף נשמרים בין בדיקות באותו קובץ).
///
/// issue #7071: בבא בתרא קלח. — לרש"י אין קישורים אחרי דף פא, ובצורת הדף
/// הטור שלו הציג את רש"י מדף ב (תחילת הספר) במקום לומר שאין רש"י כאן.
const _left = 'Rashi';
const _right = 'Rashbam';
const _bottom = 'Tosafot';
const _bottomRight = 'Ran';
const _all = [_left, _right, _bottom, _bottomRight];
const _lineCount = 4507;
var _partial = false;

List<String> _lines(String title) => [
  for (var i = 0; i < _lineCount; i++) '$title paragraph $i',
];

final _content = [for (var i = 0; i < _lineCount; i++) 'שורה $i'];

Link _link(int source, String title, int target) => Link(
  heRef: '',
  index1: source,
  path2: '$title.txt',
  index2: target,
  connectionType: LinkTypes.commentary,
  targetCategoryId: 1,
  targetFileType: 'txt',
);

/// רשב"ם מקושר לאורך כל הספר; רש"י רק לשורות [rashiSources].
List<Link> _linksWithRashiOn(Iterable<int> rashiSources) => [
  for (var i = 1; i <= _lineCount; i += 4) _link(i, _right, i),
  for (final source in rashiSources) _link(source, _left, source),
];

/// פותח את צורת הדף בשורה [initialIndex] כשלרש"י קישורים רק לשורות
/// [rashiSources], ובודק שהטור שלו אומר שאין בו פירוש כאן.
Future<void> _pumpUntilLinksLoaded(
  WidgetTester tester,
  TextBookBloc bloc,
) async {
  await _pumpUntil(
    tester,
    () =>
        _viewerFor(_right).evaluate().isNotEmpty &&
        !(bloc.state as TextBookLoaded).linksLoading &&
        (bloc.state as TextBookLoaded).links.isNotEmpty,
  );
  await tester.pumpAndSettle();
}

TextBookTab _tabOf(WidgetTester tester) =>
    tester.widget<PageShapeScreen>(find.byType(PageShapeScreen)).tab!;

Finder _viewerFor(String title) => find.byWidgetPredicate(
  (widget) =>
      widget is SimpleTextViewer &&
      !widget.isMainText &&
      widget.bookTitle == title,
);

Future<(TextBookBloc, TextBookTab)> pumpPageShape4(
  WidgetTester tester, {
  required int initialIndex,
  required List<Link> links,
}) async {
  tester.view.physicalSize = const Size(1800, 1000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final provider = _FakeCommentaryProvider();
  LibraryProviderManager.instance.seedMappingsForTesting(
    mapping: {
      for (final title in _all)
        BookCompositeKey.create(title: title, categoryId: 1, fileType: 'txt'):
            provider,
    },
    providers: [provider],
  );

  // כותרת לכל בדיקה: מטמוני התוכן הסטטיים נשמרים בין בדיקות לפי כותרת.
  final book = TextBook(title: 'main $initialIndex');
  final tab = TextBookTab(
    book: book,
    index: initialIndex,
    showPageShapeView: true,
  );
  tab.pageShapeLayout.setOverride(
    PageShapeTabLayout(
      commentators: const {
        'left': _left,
        'right': _right,
        'bottom': _bottom,
        'bottomRight': _bottomRight,
      },
      visibility: const {'bottom': true, 'bottomRight': true},
    ),
  );
  final bloc = TextBookBloc(
    initialState: TextBookInitial.named(
      book,
      initialIndex,
      false,
      _all,
      showPageShapeView: true,
    ),
    repository: _TextBookRepository(links),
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
  bloc.add(const UpdateAvailableCommentators(_all, []));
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
  _TextBookRepository(this._links) : super(fileSystem: FileSystemData.instance);

  final List<Link> _links;

  @override
  Future<String> getBookContent(TextBook book) async {
    if (_partial) return Completer<String>().future;
    return _content.join('\n');
  }

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async {
    if (!_partial) return null;
    // רק החלון הראשון נטען; כל טווח אחר "בדרך" (כמו מחשב איטי).
    if (startLine > 1500) return Completer<BookContentRange?>().future;
    final start = startLine.clamp(0, 1500);
    final end = endLine.clamp(start, 1500);
    return BookContentRange(
      startLine: start,
      endLine: end,
      totalLines: _lineCount,
      lines: _content.sublist(start, end + 1),
    );
  }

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
  }) async => [
    // כמו במסד: רק קישורי חלון השורות המבוקש (index1 מבוסס 1).
    for (final link in _links)
      if (link.index1 - 1 >= startIndex && link.index1 - 1 <= endIndex) link,
  ];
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
    for (final t in _all) '$t|1|txt',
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

Set<Element> _elements() {
  final out = <Element>{};
  void visit(Element e) {
    out.add(e);
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  return out;
}

int _rows() =>
    find.byType(ReaderLineBlock, skipOffstage: false).evaluate().length;

Future<void> _measure(
  WidgetTester tester,
  String name,
  FutureOr<void> Function() act,
) async {
  final before = _elements();
  final sw = Stopwatch()..start();
  await act();
  await tester.pump();
  sw.stop();
  final after = _elements();
  // ignore: avoid_print
  print(
    'HB\t$name\tmounted=${after.difference(before).length}\t'
    'unmounted=${before.difference(after).length}\trows=${_rows()}\t'
    'us=${sw.elapsedMicroseconds}',
  );
}

void main() {
  setUpAll(() => Settings.init(cacheProvider: MemoryCacheProvider()));
  tearDown(() => _partial = false);
  testWidgets('page shape + 4 commentators: far jump', (tester) async {
    final links = [
      for (var i = 1; i <= _lineCount; i++)
        for (final t in _all) _link(i, t, i),
    ];
    final (bloc, tab) = await pumpPageShape4(
      tester,
      initialIndex: 10,
      links: links,
    );
    await _pumpUntilLinksLoaded(tester, bloc);
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print(
      'HB\tpageshape4 settled\trows=${_rows()}\telements=${_elements().length}',
    );
    await _measure(tester, 'pageshape4 far-jump', () {
      unawaited(tab.lines.jumpToLine(3900));
    });
    for (var i = 0; i < 6; i++) {
      await _measure(tester, 'pageshape4 after-jump frame ${i + 1}', () async {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 30)),
        );
      });
    }
    await tester.pumpAndSettle();
    await _measure(tester, 'pageshape4 close', () async {
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
  testWidgets('page shape + 4 commentators: far jump, main text partly loaded', (
    tester,
  ) async {
    final links = [
      for (var i = 1; i <= _lineCount; i++)
        for (final t in _all) _link(i, t, i),
    ];
    _partial = true;
    final (bloc, tab) = await pumpPageShape4(
      tester,
      initialIndex: 11,
      links: links,
    );
    await _pumpUntil(
      tester,
      () =>
          !(bloc.state as TextBookLoaded).linksLoading &&
          (bloc.state as TextBookLoaded).links.isNotEmpty,
    );
    await _pumpFor(tester);
    await _pumpFor(tester);
    // ignore: avoid_print
    print(
      'HB\tpageshape4 settled\trows=${_rows()}\telements=${_elements().length}',
    );
    await _measure(tester, 'pageshape4-partial far-jump', () {
      unawaited(tab.lines.jumpToLine(3900));
    });
    for (var i = 0; i < 6; i++) {
      await _measure(
        tester,
        'pageshape4-partial after-jump frame ${i + 1}',
        () async {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 30)),
          );
        },
      );
    }
    await _pumpFor(tester);
    await _measure(tester, 'pageshape4-partial close', () async {
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}

Future<void> _pumpFor(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}
