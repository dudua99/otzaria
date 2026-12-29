// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
import 'dart:ui'
    show
        Scene,
        SemanticsUpdate,
        ViewFocusDirection,
        ViewFocusEvent,
        ViewFocusState;

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:otzaria/tabs/view/active_pane_marker.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_state.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/core/windowing/app_window_controller.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/app_window_scope.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/reading_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:provider/provider.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_navigation_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// issue #5127: חזרה לטאב שבו הקלידו בשדה החיפוש בספר מיקדה את אזור הקריאה,
/// והיה צריך ללחוץ שוב על השדה כדי להמשיך להקליד.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final themeMode = ValueNotifier(ThemeMode.light);

  late List<TextBookTab> tabs;
  late _TestTabsBloc tabsBloc;

  Future<void> pumpReadingScreen(
    WidgetTester tester, {
    int tabCount = 3,
    bool splitFirstTab = false,
    bool openSearch = true,
    bool pageShape = false,
    Set<int> pageShapeTabs = const {},
    TextDirection direction = TextDirection.rtl,
    Widget Function(Widget)? wrap,
    bool sameBook = false,
    void Function()? onFirstFrame,
  }) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(
      Library(categories: const []),
    );
    final focusRepository = FocusRepository()..resetForTesting();
    final bookmarkBloc = _TestBookmarkBloc();
    final personalNotesBloc = PersonalNotesBloc();
    final tourCubit = TourCubit();
    final historyBloc = _FakeHistoryBloc();
    final navigationBloc = StubNavigationBloc();
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    final sharedBook = sameBook ? TextBook(title: 'ספר משותף') : null;
    tabs = [
      for (var i = 0; i < tabCount; i++)
        () {
          final book = sharedBook ?? TextBook(title: 'ספר $i');
          return TextBookTab(
            book: book,
            index: 0,
            // טקסט חיפוש פותח את הטאב על לשונית החיפוש בספר.
            searchText: openSearch ? 'שלום' : '',
            blocOverride:
                TextBookBloc(
                  repository: _FakeTextBookRepository(),
                  initialState: TextBookInitial.named(book, 0, true, const []),
                )..emit(
                  _loadedState(
                    book,
                    showSearch: openSearch,
                    pageShape: pageShape || pageShapeTabs.contains(i),
                  ),
                ),
          );
        }(),
    ];
    final List<OpenedTab> visibleTabs = splitFirstTab
        ? [CombinedTab(rightTab: tabs[0], leftTab: tabs[1]), ...tabs.skip(2)]
        : tabs;
    tabsBloc = _TestTabsBloc(TabsState(tabs: visibleTabs, currentTabIndex: 0));

    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    addTearDown(() => themeMode.value = ThemeMode.light);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      for (final tab in tabs) {
        await tab.bloc.close();
        tab.dispose();
      }
      await tabsBloc.close();
      await settingsBloc.close();
      await historyBloc.close();
      await navigationBloc.close();
      await bookmarkBloc.close();
      await personalNotesBloc.close();
      await tourCubit.close();
      focusRepository.resetForTesting();
    });

    final screen = MultiProvider(
      providers: [
        Provider<FocusRepository>.value(value: focusRepository),
        ChangeNotifierProvider<ShamorZachorDataProvider>.value(
          value: _FakeShamorZachorDataProvider(),
        ),
        ChangeNotifierProvider<ShamorZachorProgressProvider>.value(
          value: _FakeShamorZachorProgressProvider(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TabsBloc>.value(value: tabsBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
          BlocProvider<BookmarkBloc>.value(value: bookmarkBloc),
          BlocProvider<PersonalNotesBloc>.value(value: personalNotesBloc),
          BlocProvider<TourCubit>.value(value: tourCubit),
          BlocProvider<HistoryBloc>.value(value: historyBloc),
          BlocProvider<NavigationBloc>.value(value: navigationBloc),
        ],
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: themeMode,
          builder: (context, mode, _) => MaterialApp(
            theme: ThemeData(),
            darkTheme: ThemeData.dark(),
            themeMode: mode,
            home: Directionality(
              textDirection: direction,
              child: const ReadingScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(wrap?.call(screen) ?? screen);
    onFirstFrame?.call();
    await tester.pump(const Duration(milliseconds: 500));
    // טווח שהוחל מוכיח שהספר נטען בטווחים, תנאי לשחרור התוכן בטאב רקע.
    for (final tab in tabs) {
      tab.bloc.add(
        ApplyBookContentRanges(
          bookTitle: tab.book.title,
          ranges: [
            (startLine: 1500, totalLines: _lineCount, lines: [_line(1500)]),
          ],
        ),
      );
    }
    await tester.pump();
    // ביקור בכל טאב כדי שייבנה ויישמר חי ברקע.
    for (var i = visibleTabs.length - 1; i >= 0; i--) {
      await showTab(tester, i);
    }
  }

  testWidgets('restore of 3 tabs: first frames', (tester) async {
    Set<Element> elements() {
      final out = <Element>{};
      void visit(Element e) {
        out.add(e);
        e.visitChildren(visit);
      }

      WidgetsBinding.instance.rootElement?.visitChildren(visit);
      return out;
    }

    int rows() =>
        find.byType(ReaderLineBlock, skipOffstage: false).evaluate().length;
    final frames = <String>[];
    var before = elements();
    void record(String name) {
      final after = elements();
      frames.add(
        'HB\trestore3 $name\tmounted=${after.difference(before).length}\t'
        'unmounted=${before.difference(after).length}\trows=${rows()}',
      );
      before = after;
    }

    await pumpReadingScreen(
      tester,
      tabCount: 3,
      openSearch: false,
      onFirstFrame: () => record('first frame'),
    );
    record('after harness visits');
    for (final f in frames) {
      // ignore: avoid_print
      print(f);
    }
  });
}

Future<void> showTab(WidgetTester tester, int index, {OpenedTab? pane}) async {
  final controller = tester
      .widget<PageView>(find.byKey(const ValueKey('normal_tab_view')))
      .controller!;
  final bloc =
      tester.element(find.byType(ReadingScreen)).read<TabsBloc>()
          as _TestTabsBloc;
  bloc.emit(
    TabsState(
      tabs: bloc.state.tabs,
      currentTabIndex: index,
      rawActivePane: pane,
    ),
  );
  await tester.pump();
  controller.jumpToPage(index);
  await tester.pump();
  // גם חימום התוכן של הטאב שהוסתר (160ms) מסתיים.
  await tester.pump(const Duration(milliseconds: 200));
}

class _FakeHistoryBloc extends Bloc<HistoryEvent, HistoryState>
    implements HistoryBloc {
  _FakeHistoryBloc() : super(HistoryInitial()) {
    on<HistoryEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TextBookLoaded _loadedState(
  TextBook book, {
  bool showSearch = true,
  bool pageShape = false,
}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: showSearch,
    content: [for (var i = 0; i < _lineCount; i++) _line(i)],
    fontSize: 18,
    showSplitView: false,
    showPageShapeView: pageShape,
    activeCommentators: const [],
    commentatorGroups: const [],
    availableCommentators: const [],
    links: const <Link>[],
    visibleLinks: const <Link>[],
    linksByLine: const {},
    tableOfContents: const [],
    removeNikud: false,
    removePunctuation: false,
    visibleIndices: const [0],
    selectedIndex: 0,
    searchText: '',
    currentTitle: 'סימן א',
    searchMode: SearchMode.exact,
  );
}

class _FakeTextBookRepository extends TextBookRepository {
  _FakeTextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async {
    final start = startLine.clamp(0, _lineCount - 1);
    final end = endLine.clamp(start, _lineCount - 1);
    return BookContentRange(
      startLine: start,
      endLine: end,
      totalLines: _lineCount,
      lines: [for (var i = start; i <= end; i++) _line(i)],
    );
  }

  @override
  Future<String> getBookContent(TextBook book) async =>
      [for (var i = 0; i < _lineCount; i++) _line(i)].join('\n');
}

const _lineCount = 3000;

/// שורות באורכים שונים, כמו בספר אמיתי.
String _line(int i) => 'שורה $i ' * (1 + i % 7 * 9);

class _TestTabsBloc extends Cubit<TabsState> implements TabsBloc {
  _TestTabsBloc(super.initialState);

  @override
  void add(TabsEvent event) {
    if (event is SetCurrentTab) {
      emit(state.copyWith(currentTabIndex: event.index));
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestBookmarkBloc extends Cubit<BookmarkState> implements BookmarkBloc {
  _TestBookmarkBloc() : super(BookmarkState.initial());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeShamorZachorDataProvider extends ShamorZachorDataProvider {
  @override
  bool get hasData => false;

  @override
  Future<void> ensureLoaded() async {}
}

class _FakeShamorZachorProgressProvider extends ShamorZachorProgressProvider {
  @override
  Future<void> ensureLoaded() async {}
}

class _Window extends Fake implements AppWindowController, AppWindowGeometry {}

class _OtherView extends TestFlutterView {
  _OtherView(TestFlutterView view)
    : super(
        view: view,
        platformDispatcher: view.platformDispatcher,
        display: view.display,
      );

  @override
  int get viewId => 100;

  @override
  void render(Scene scene, {Size? size}) {}

  @override
  void updateSemantics(SemanticsUpdate update) {}
}
