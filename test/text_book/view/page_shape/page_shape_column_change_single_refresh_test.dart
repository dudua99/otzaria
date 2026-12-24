// שינוי של טור בצורת הדף (החלפת מפרש, הסתרת טור) שומר את ההגדרה. השמירה
// חוזרת אל המסך עצמו דרך Settings.changes; כשההגדרה השמורה זהה למה שכבר
// מוצג אסור לטעון אותה שוב ולרענן את הקישורים פעם שנייה (btn-comm2).
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/data_providers/shared_preferences_cache.dart';
import 'package:otzaria/library/models/library.dart';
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
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../test_helpers/stub_navigation_bloc.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_tabs_bloc.dart';

const _content = ['שורה א', 'שורה ב'];
const _names = ['מפרש שמאל', 'מפרש תחתון', 'מפרש חלופי'];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final root = Directory.systemTemp.createTempSync('page-shape-echo-');
    AppPaths.debugOverrideDataRootPath(root.path);
    addTearDown(() async {
      AppPaths.debugOverrideDataRootPath(null);
      await root.delete(recursive: true);
    });
    SharedPreferences.setMockInitialValues({});
    await Settings.init(cacheProvider: SharePreferenceCache());
    LibraryProviderManager.instance.resetForTesting();
  });

  tearDown(LibraryProviderManager.instance.resetForTesting);

  Finder commentaryViewer() => find.byWidgetPredicate(
    (widget) => widget is SimpleTextViewer && !widget.isMainText,
  );

  testWidgets('שינוי טור מרענן את הקישורים פעם אחת, ושינוי מבחוץ עדיין חל', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final provider = _FakeLibraryProvider(_names);
    LibraryProviderManager.instance.seedMappingsForTesting(
      mapping: {
        for (final title in _names)
          BookCompositeKey.create(
            title: title,
            categoryId: 1,
            fileType: 'txt',
          ): provider,
      },
      providers: [provider],
    );
    final book = TextBook(title: 'ספר הד');
    await PageShapeSettingsManager.saveConfiguration(book.title, {
      'left': _names[0],
      'right': null,
      'bottom': _names[1],
      'bottomRight': null,
    });

    final bloc = _RecordingBloc(_state(book));
    final settings = StubSettingsBloc(SettingsState.initial());
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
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
            body: PageShapeScreen(openBookCallback: (_) {}, tab: tab),
          ),
        ),
      ),
    );
    await _pumpUntil(tester, () => commentaryViewer().evaluate().length == 2);
    await tester.pumpAndSettle();
    final afterLoad = bloc.refreshCount;
    expect(afterLoad, 1);

    List<String?> shown() => [
      for (final viewer in tester.widgetList<SimpleTextViewer>(
        commentaryViewer(),
      ))
        viewer.bookTitle,
    ];
    expect(shown(), [_names[0], _names[1]]);

    // החלפת המפרש בטור התחתון: רענון אחד, ההגדרה נשמרת.
    tester
        .widgetList<SimpleTextViewer>(commentaryViewer())
        .last
        .onSwitchCommentator!(_names[2]);
    await _pumpUntil(
      tester,
      () =>
          PageShapeSettingsManager.loadConfiguration(book.title)?['bottom'] ==
          _names[2],
    );
    await _pumpUntil(tester, () => shown().contains(_names[2]));
    await tester.pumpAndSettle();
    expect(shown(), [_names[0], _names[2]]);
    expect(bloc.refreshCount, afterLoad + 1);

    // שינוי של אותה הגדרה מבחוץ (חלון אחר, חלונית ההגדרות) עדיין נטען.
    await PageShapeSettingsManager.saveConfiguration(book.title, {
      'left': _names[0],
      'right': null,
      'bottom': _names[1],
      'bottomRight': null,
    });
    await _pumpUntil(tester, () => shown().contains(_names[1]));
    await tester.pumpAndSettle();
    expect(shown(), [_names[0], _names[1]]);
    expect(bloc.refreshCount, afterLoad + 2);

    // שמירה מבחוץ של מה שכבר מוצג אינה משנה דבר ואינה מרעננת.
    await PageShapeSettingsManager.saveConfiguration(book.title, {
      'left': _names[0],
      'right': null,
      'bottom': _names[1],
      'bottomRight': null,
    });
    await tester.pumpAndSettle();
    expect(shown(), [_names[0], _names[1]]);
    expect(bloc.refreshCount, afterLoad + 2);

    // הסתרת טור ריק: רענון אחד, ההסתרה נשמרת.
    final hideButtons = find.text('הסתר טור זה');
    final emptyColumns = hideButtons.evaluate().length;
    expect(emptyColumns, greaterThan(0));
    await tester.tap(hideButtons.first);
    await _pumpUntil(
      tester,
      () => PageShapeSettingsManager.getColumnVisibility(
        book.title,
      ).containsValue(false),
    );
    await tester.pumpAndSettle();
    expect(find.text('הסתר טור זה'), findsNWidgets(emptyColumns - 1));
    expect(shown(), [_names[0], _names[1]]);
    expect(bloc.refreshCount, afterLoad + 3);
  });

  testWidgets('שמירה מבחוץ בזמן הטעינה הראשונה אינה משאירה את המסך בטעינה', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final book = TextBook(title: 'ספר טעינה');
    final bloc = _RecordingBloc(_state(book));
    final settings = StubSettingsBloc(SettingsState.initial());
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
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

    final defaults =
        Completer<
          ({Map<String, String?> commentators, Map<String, bool> visibility})
        >();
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
              defaultsLoader: (book, available) => defaults.future,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('בחר מפרש'), findsNothing);

    // הגדרה ריקה שנשמרת מבחוץ זהה לשדות ההתחלתיים של המסך.
    await PageShapeSettingsManager.saveConfiguration(book.title, {
      'left': null,
      'right': null,
      'bottom': null,
      'bottomRight': null,
    });
    await tester.pump();
    defaults.complete((
      commentators: <String, String?>{'left': _names[0]},
      visibility: <String, bool>{},
    ));
    await tester.pumpAndSettle();

    expect(find.text('בחר מפרש'), findsWidgets);
    expect(bloc.refreshCount, 1);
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

Link _link(String title, int line) => Link(
  heRef: '$title ${line + 1}',
  index1: line + 1,
  path2: '$title.txt',
  index2: line + 1,
  connectionType: LinkTypes.commentary,
  targetCategoryId: 1,
  targetFileType: 'txt',
);

TextBookLoaded _state(TextBook book, [List<String> names = _names]) =>
    TextBookLoaded(
      book: book,
      showLeftPane: false,
      content: _content,
      fontSize: 18,
      showSplitView: false,
      showPageShapeView: true,
      activeCommentators: names,
      commentatorGroups: [
        CommentatorGroup(title: 'ראשונים', commentators: names),
      ],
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
  }) async => '$title שורה 1\n$title שורה 2';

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

class _RecordingBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  int refreshCount = 0;

  _RecordingBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {
      if (event is RefreshLinksForCurrentWindow) refreshCount++;
    });
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
