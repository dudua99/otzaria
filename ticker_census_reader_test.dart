// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
import 'package:flutter/material.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_state.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/reading_screen.dart';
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
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:provider/provider.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// issue #4173: מעבר בין טאבים במסך העיון הזיז את סמן פס הגלילה, כי טאב רקע
/// משחרר את תוכנו והערכות הגובה של השורות ששוחררו השתנו.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final themeMode = ValueNotifier(ThemeMode.light);

  late List<TextBookTab> tabs;
  late _TestTabsBloc tabsBloc;

  Future<void> pumpReadingScreen(
    WidgetTester tester, {
    int tabCount = 3,
    TextDirection direction = TextDirection.rtl,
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
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    tabs = [
      for (var i = 0; i < tabCount; i++)
        () {
          final book = TextBook(title: 'ספר $i');
          return TextBookTab(
            book: book,
            index: 0,
            blocOverride: TextBookBloc(
              repository: _FakeTextBookRepository(),
              initialState: TextBookInitial.named(book, 0, true, const []),
            )..emit(_loadedState(book)),
          );
        }(),
    ];
    tabsBloc = _TestTabsBloc(TabsState(tabs: tabs, currentTabIndex: 0));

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
      await bookmarkBloc.close();
      await personalNotesBloc.close();
      await tourCubit.close();
      focusRepository.resetForTesting();
    });

    await tester.pumpWidget(
      MultiProvider(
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
      ),
    );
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
    for (var i = tabCount - 1; i >= 0; i--) {
      await showTab(tester, i);
    }
  }


  // ספירת State שהם TickerProvider לפי ה-TickerMode הקרוב (= מאזיני ה-notifier שלו).
  Map<String, int> census(WidgetTester tester) {
    final perMode = <Element?, int>{};
    var elements = 0;
    void walk(Element e, Element? mode) {
      elements++;
      final m = e.widget is TickerMode ? e : mode;
      if (e is StatefulElement && e.state is TickerProvider) {
        perMode[mode] = (perMode[mode] ?? 0) + 1;
      }
      e.visitChildren((c) => walk(c, m));
    }
    walk(tester.binding.rootElement!, null);
    final values = perMode.values.toList()..sort();
    return {
      'elements': elements,
      'providers': values.fold(0, (a, b) => a + b),
      'modes': perMode.length,
      'maxPerMode': values.isEmpty ? 0 : values.last,
    };
  }

  void log(String step, Map<String, int> c) {
    // ignore: avoid_print
    print('CENSUS\t$step\t${c['elements']}\t${c['providers']}\t${c['modes']}\t${c['maxPerMode']}');
  }

  testWidgets('hang-ticker census: scroll, tab switches, open/close tabs', (tester) async {
    await pumpReadingScreen(tester, tabCount: 5);
    await tester.pump(const Duration(seconds: 1));
    final base = census(tester);
    log('base', base);
    final position = scrollPosition(tester, tabs[0]);
    for (var i = 1; i <= 0; i++) {
      position.jumpTo(position.maxScrollExtent * ((i * 37) % 100) / 100);
      await tester.pump();
      await tester.drag(find.byType(ReadingScreen), Offset(0, i.isEven ? -400 : 400));
      await tester.pump(const Duration(milliseconds: 50));
      if (i % 20 == 0) {
        await tester.pumpAndSettle();
        log('scroll$i', census(tester));
      }
    }
    for (var i = 1; i <= 0; i++) {
      await showTab(tester, i % 5);
      if (i % 20 == 0) {
        await showTab(tester, 0);
        await tester.pumpAndSettle();
        log('switch$i', census(tester));
      }
    }
    final bloc = tester.element(find.byType(ReadingScreen)).read<TabsBloc>() as _TestTabsBloc;
    final closed = <TextBookTab>[];
    addTearDown(() async {
      for (final t in closed) {
        await t.bloc.close();
        t.dispose();
      }
    });
    for (var i = 1; i <= 12; i++) {
      final book = TextBook(title: 'נוסף $i');
      final extra = TextBookTab(
        book: book,
        index: 0,
        blocOverride: TextBookBloc(
          repository: _FakeTextBookRepository(),
          initialState: TextBookInitial.named(book, 0, true, const []),
        )..emit(_loadedState(book)),
      );
      bloc.emit(TabsState(tabs: [...tabs, extra], currentTabIndex: tabs.length));
      await tester.pump();
      final c = tester.widget<PageView>(find.byKey(const ValueKey('normal_tab_view'))).controller!;
      c.jumpToPage(tabs.length);
      await tester.pump(const Duration(milliseconds: 100));
      if (i % 3 == 0) log('opened$i', census(tester));
      bloc.emit(TabsState(tabs: [...tabs], currentTabIndex: 0));
      await tester.pump();
      c.jumpToPage(0);
      await tester.pump(const Duration(milliseconds: 100));
      closed.add(extra);
      if (i % 3 == 0) {
        await tester.pump(const Duration(seconds: 1));
        log('openclose$i', census(tester));
      }
    }
    for (var i = 1; i <= 48; i++) {
      final st = tabs[0].bloc.state as TextBookLoaded;
      tabs[0].bloc.emit(st.copyWith(showSplitView: !st.showSplitView, showLeftPane: i % 3 != 0));
      await tester.pump(const Duration(milliseconds: 400));
      if (i % 12 == 0) log('panes$i', census(tester));
    }
    final st = tabs[0].bloc.state as TextBookLoaded;
    tabs[0].bloc.emit(st.copyWith(showSplitView: false, showLeftPane: true));
    await tester.pump(const Duration(seconds: 1));
    final last = census(tester);
    log('end', last);
  });
}

Finder thumbOf(TextBookTab tab) => find.descendant(
  of: find.byWidgetPredicate(
    (w) => w is TextBookViewerBloc && identical(w.tab, tab),
    skipOffstage: false,
  ),
  matching: find.byKey(
    ScrollablePositionedListScrollbar.thumbKey,
    skipOffstage: false,
  ),
);

ScrollPosition scrollPosition(WidgetTester tester, TextBookTab tab) => tester
    .widget<ScrollablePositionedListScrollbar>(
      find
          .descendant(
            of: find.byWidgetPredicate(
              (w) => w is TextBookViewerBloc && identical(w.tab, tab),
            ),
            matching: find.byType(ScrollablePositionedListScrollbar),
          )
          .first,
    )
    .scrollController
    .scrollController!
    .position;

Future<void> showTab(WidgetTester tester, int index) async {
  final controller = tester
      .widget<PageView>(find.byKey(const ValueKey('normal_tab_view')))
      .controller!;
  final bloc =
      tester.element(find.byType(ReadingScreen)).read<TabsBloc>()
          as _TestTabsBloc;
  bloc.emit(TabsState(tabs: bloc.state.tabs, currentTabIndex: index));
  await tester.pump();
  controller.jumpToPage(index);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

class _FakeHistoryBloc extends Bloc<HistoryEvent, HistoryState>
    implements HistoryBloc {
  _FakeHistoryBloc() : super(HistoryInitial()) {
    on<HistoryEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TextBookLoaded _loadedState(TextBook book) {
  return TextBookLoaded(
    book: book,
    showLeftPane: true,
    content: [for (var i = 0; i < _lineCount; i++) _line(i)],
    fontSize: 18,
    showSplitView: false,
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
