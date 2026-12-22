// אות הציון בראש קטע המפרש בצורת הדף מעוצבת כמו הציון בגוף הספר (#4394).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_display/text_display_exports.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

const _content = ['שורה א', 'שורה ב'];
const _columns = ['left', 'right', 'bottom', 'bottomRight'];
const _commentator = 'מגן אברהם';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final root = Directory.systemTemp.createTempSync('page-shape-head-');
    AppPaths.debugOverrideDataRootPath(root.path);
    addTearDown(() async {
      AppPaths.debugOverrideDataRootPath(null);
      try {
        await root.delete(recursive: true);
      } on FileSystemException catch (_) {}
    });
    await Settings.init(cacheProvider: MemoryCacheProvider());
    LibraryProviderManager.instance.resetForTesting();
  });

  tearDown(LibraryProviderManager.instance.resetForTesting);

  testWidgets('אות הציון בראש קטע המפרש בצורת הדף כמו הציון בגוף הספר', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2400, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    const bookTitle = 'שולחן ערוך, אורח חיים';
    const names = [_commentator];
    final provider = _FakeLibraryProvider(names);
    LibraryProviderManager.instance.seedMappingsForTesting(
      mapping: {
        for (final title in names)
          BookCompositeKey.create(
            title: title,
            categoryId: 1,
            fileType: 'txt',
          ): provider,
      },
      providers: [provider],
    );
    await PageShapeSettingsManager.saveConfiguration(
      bookTitle,
      {for (final c in _columns) c: c == 'left' ? _commentator : null},
      columnVisibility: {for (final c in _columns) c: c == 'left'},
    );

    final book = TextBook(title: bookTitle);
    final loaded = _state(book, names);
    final bloc = _TestTextBookBloc(loaded);
    final settings = StubSettingsBloc(SettingsState.initial());
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
    final tabs = _TestTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));
    final navigation = _TestNavigationBloc(
      const NavigationState(currentScreen: Screen.reading),
    );
    final sidebarTab = ValueNotifier<int?>(null);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await bloc.close();
      await settings.close();
      await notes.close();
      await tabs.close();
      await navigation.close();
      tab.dispose();
      sidebarTab.dispose();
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
              sidebarTabNotifier: sidebarTab,
            ),
          ),
        ),
      ),
    );

    final texts = find.descendant(
      of: find.byWidgetPredicate(
        (widget) =>
            widget is SimpleTextViewer &&
            !widget.isMainText &&
            widget.bookTitle == _commentator,
      ),
      matching: find.byType(SmartTextWidget),
    );
    String line(String words) => tester
        .widgetList<SmartTextWidget>(texts)
        .map((widget) => widget.text)
        .firstWhere((text) => text.contains(words));
    await _pumpUntil(tester, () => texts.evaluate().length >= 2);

    // (א) היא אות הציון של הקישור משורה א בגוף הספר.
    expect(
      line('דבר ראשון'),
      contains('<span class="link-anchor-head link-anchor-'),
    );
    expect(line('דבר ראשון'), contains('>(א)</span> דבר ראשון'));
    // (ג) אינה אות הציון של הקישור משורה ב (ב) — ללא שינוי.
    expect(line('דבר שני'), '(ג) דבר שני');

    // גוף הספר מסתיר את הציונים — גם אות הראש נשארת טקסט רגיל.
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    bloc.emit(
      loaded.copyWith(
        displayOverrides: TextDisplayLayer({
          TextDisplaySlot.root: const TextDisplayPatch(
            anchorMarkers: MarkVisibility.hide,
          ),
        }),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(line('דבר ראשון'), '(א) דבר ראשון');
  });

  testWidgets('אות הראש אינה מזיזה את ציוני מפרש-העל שבאותה שורה', (
    tester,
  ) async {
    const line = '(א) שלום עולם';
    final ownLink = Link(
      heRef: 'שער הציון א',
      index1: 1,
      path2: 'שער הציון.txt',
      index2: 1,
      connectionType: LinkTypes.commentary,
      anchorStart: line.indexOf('עולם'),
      anchorLabel: 'ב',
    );
    final baseLink = Link(
      heRef: 'מגן אברהם א',
      index1: 1,
      path2: '$_commentator.txt',
      index2: 1,
      connectionType: LinkTypes.commentary,
      anchorStart: 2,
      anchorLabel: 'א',
    );
    final book = TextBook(title: 'שולחן ערוך, אורח חיים');
    final bloc = _TestTextBookBloc(_state(book, const [_commentator]));
    final settings = StubSettingsBloc(SettingsState.initial());
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await bloc.close();
      await settings.close();
      await notes.close();
    });

    Future<String> render({required bool headLetter}) async {
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: bloc),
            BlocProvider<SettingsBloc>.value(value: settings),
            BlocProvider<PersonalNotesBloc>.value(value: notes),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: SimpleTextViewer(
                key: ValueKey(headLetter),
                content: const [line],
                fontSize: 18,
                openBookCallback: (_) {},
                bookTitle: _commentator,
                anchorLinksByLine: {
                  1: [ownLink],
                },
                headLetterLinksByLine: headLetter
                    ? {
                        0: [baseLink],
                      }
                    : null,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return tester
          .widgetList<SmartTextWidget>(find.byType(SmartTextWidget))
          .map((widget) => widget.text)
          .firstWhere((text) => text.contains('שלום'));
    }

    String afterHead(String html) =>
        html.substring(html.indexOf('(א)') + '(א)'.length);

    final plain = await render(headLetter: false);
    final marked = await render(headLetter: true);
    expect(plain, contains('otzaria://anchor?ref=0_0'));
    expect(marked, contains('link-anchor-head'));
    // ציון שער הציון לפני "עולם" — באותו מקום עם אות הראש ובלעדיה.
    expect(afterHead(marked).replaceFirst('</span>', ''), afterHead(plain));
  });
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

const _letters = ['א', 'ב'];

Link _link(String title, int line) => Link(
  heRef: '$title ${line + 1}',
  index1: line + 1,
  path2: '$title.txt',
  index2: line + 1,
  connectionType: LinkTypes.commentary,
  targetCategoryId: 1,
  targetFileType: 'txt',
  anchorStart: 2,
  anchorLabel: _letters[line],
);

TextBookLoaded _state(TextBook book, List<String> names) => TextBookLoaded(
  book: book,
  showLeftPane: false,
  content: _content,
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: true,
  activeCommentators: names,
  commentatorGroups: const [],
  availableCommentators: names,
  commentatorsLoaded: true,
  links: [
    for (var line = 0; line < _content.length; line++)
      for (final title in names) _link(title, line),
  ],
  visibleLinks: const [],
  linksByLine: {
    for (var line = 0; line < _content.length; line++)
      line + 1: [for (final title in names) _link(title, line)],
  },
  tableOfContents: const [],
  visibleIndices: const [0],
  selectedIndex: 0,
  searchText: '',
);

class _TestTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TestTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestTabsBloc extends Bloc<TabsEvent, TabsState> implements TabsBloc {
  _TestTabsBloc(super.initialState) {
    on<TabsEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestNavigationBloc extends Bloc<NavigationEvent, NavigationState>
    implements NavigationBloc {
  _TestNavigationBloc(super.initialState) {
    on<NavigationEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeLibraryProvider implements LibraryProvider {
  _FakeLibraryProvider(this.titles);

  final List<String> titles;

  @override
  String get displayName => 'Fake';

  @override
  bool get isInitialized => true;

  @override
  int get priority => 0;

  @override
  String get providerId => 'fake';

  @override
  String get sourceIndicator => 'T';

  @override
  Future<Library> buildLibraryCatalog(
    Map<String, Map<String, dynamic>> metadata,
    String rootPath,
  ) async => throw UnimplementedError();

  @override
  Future<List<Link>> getAllLinksForBook(
    String title,
    int categoryId,
    String fileType,
  ) async => const [];

  @override
  Future<Set<String>> getAvailableBookTitles() async => {
    for (final title in titles) '$title|1|txt',
  };

  @override
  Future<String?> getBookText(
    String title,
    int categoryId,
    String fileType, {
    BookSource preferSource = BookSource.official,
  }) async => '(א) דבר ראשון\n(ג) דבר שני';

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

  @override
  Future<Map<String, List<Book>>> loadBooks(
    Map<String, Map<String, dynamic>> metadata,
  ) async => const {};
}
