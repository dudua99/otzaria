import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_state.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/reading_screen.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:provider/provider.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_navigation_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// מסך הקריאה שומר היסטוריה וכרטיסיות כשהחלון יורד: inactive, ‏hidden ו-paused.
/// בחזרה (paused→hidden→inactive) החלון היה מוסתר ואין מה לשמור מחדש.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _CountingTabsBloc tabsBloc;
  late _CountingHistoryBloc historyBloc;

  Future<void> pumpReadingScreen(WidgetTester tester) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(
      Library(categories: const []),
    );
    final focusRepository = FocusRepository()..resetForTesting();
    final bookmarkBloc = _TestBookmarkBloc();
    final personalNotesBloc = PersonalNotesBloc();
    final tourCubit = TourCubit();
    historyBloc = _CountingHistoryBloc();
    final navigationBloc = StubNavigationBloc();
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    final book = TextBook(title: 'ספר');
    final tab = TextBookTab(
      book: book,
      index: 0,
      blocOverride: TextBookBloc(
        repository: _FakeTextBookRepository(),
        initialState: TextBookInitial.named(book, 0, true, const []),
      )..emit(_loadedState(book)),
    );
    tabsBloc = _CountingTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await tab.bloc.close();
      tab.dispose();
      await tabsBloc.close();
      await settingsBloc.close();
      await historyBloc.close();
      await navigationBloc.close();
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
            BlocProvider<NavigationBloc>.value(value: navigationBloc),
          ],
          child: const MaterialApp(
            home: Directionality(
              textDirection: TextDirection.rtl,
              child: ReadingScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  void setLifecycle(WidgetTester tester, AppLifecycleState state) =>
      tester.binding.handleAppLifecycleStateChanged(state);

  void startResumed(WidgetTester tester) {
    final previous = tester.binding.lifecycleState;
    setLifecycle(tester, AppLifecycleState.resumed);
    addTearDown(
      () => setLifecycle(tester, previous ?? AppLifecycleState.detached),
    );
  }

  testWidgets('מזעור ושחזור: שמירה רק בירידה של החלון', (tester) async {
    startResumed(tester);
    await pumpReadingScreen(tester);
    tabsBloc.saves = 0;
    historyBloc.flushes = 0;

    // המנוע עובר תמיד דרך כל המצבים שבדרך.
    for (final state in const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      setLifecycle(tester, state);
    }
    await tester.pump();
    expect(tabsBloc.saves, 3);
    expect(historyBloc.flushes, 3);

    for (final state in const [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      setLifecycle(tester, state);
    }
    await tester.pump();
    expect(tabsBloc.saves, 3, reason: 'בחזרה מהרקע אין שמירה');
    expect(historyBloc.flushes, 3, reason: 'בחזרה מהרקע אין שמירה');
  });

  testWidgets('מעבר לתוכנה אחרת: שמירה אחת, גם בכל מעבר נוסף', (tester) async {
    startResumed(tester);
    await pumpReadingScreen(tester);
    tabsBloc.saves = 0;
    historyBloc.flushes = 0;

    for (var i = 0; i < 3; i++) {
      setLifecycle(tester, AppLifecycleState.inactive);
      setLifecycle(tester, AppLifecycleState.resumed);
    }
    await tester.pump();
    expect(tabsBloc.saves, 3);
    expect(historyBloc.flushes, 3);
  });
}

class _CountingHistoryBloc extends Bloc<HistoryEvent, HistoryState>
    implements HistoryBloc {
  _CountingHistoryBloc() : super(HistoryInitial()) {
    on<HistoryEvent>((event, emit) {
      if (event is FlushHistory) flushes++;
    });
  }

  int flushes = 0;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _CountingTabsBloc extends Cubit<TabsState> implements TabsBloc {
  _CountingTabsBloc(super.initialState);

  int saves = 0;

  @override
  void add(TabsEvent event) {
    if (event is SaveTabs) saves++;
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

class _FakeTextBookRepository extends TextBookRepository {
  _FakeTextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async => BookContentRange(
    startLine: 0,
    endLine: 0,
    totalLines: 1,
    lines: const ['שורה'],
  );

  @override
  Future<String> getBookContent(TextBook book) async => 'שורה';
}

TextBookLoaded _loadedState(TextBook book) => TextBookLoaded(
  book: book,
  showLeftPane: false,
  content: const ['שורה'],
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: false,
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
