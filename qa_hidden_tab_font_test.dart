import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_state.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart'
    hide UpdateFontSize;
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/reading_position.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/memory_cache_provider.dart';

/// טאב רקע לא מעבד שינויי הגדרות (גופן, ניקוד, פיסוק) בכל שינוי, אלא פעם אחת
/// כשהוא מוצג, ולפני הפריים שמציג אותו.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => registerFallbackValue(const UpdateFontSize(0)));

  late FocusRepository focusRepository;
  late _TestBookmarkBloc bookmarkBloc;
  late PersonalNotesBloc personalNotesBloc;
  late TourCubit tourCubit;

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(
      Library(categories: const []),
    );
    focusRepository = FocusRepository()..resetForTesting();
    bookmarkBloc = _TestBookmarkBloc();
    personalNotesBloc = PersonalNotesBloc();
    tourCubit = TourCubit();
  });

  tearDown(() async {
    await bookmarkBloc.close();
    await personalNotesBloc.close();
    await tourCubit.close();
    focusRepository.resetForTesting();
  });

  Future<
    ({
      _MockTextBookBloc bloc,
      TextBookTab tab,
      TextBookTab other,
      _TestTabsBloc tabsBloc,
      _TestSettingsBloc settingsBloc,
      ValueNotifier<bool> shown,
    })
  >
  pumpHiddenTab(
    WidgetTester tester, {
    Stream<TextBookState> states = const Stream.empty(),
    TextBookState Function(TextBook book)? initialState,
  }) async {
    final book = TextBook(title: 'ספר בדיקה');
    final bloc = _MockTextBookBloc();
    when(() => bloc.isClosed).thenReturn(false);
    whenListen(
      bloc,
      states,
      initialState:
          initialState?.call(book) ?? _loadedState(book, fontSize: 18),
    );
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
    final otherBook = TextBook(title: 'ספר אחר');
    final otherBloc = _MockTextBookBloc();
    whenListen(
      otherBloc,
      const Stream<TextBookState>.empty(),
      initialState: _loadedState(otherBook, fontSize: 18),
    );
    final other = TextBookTab(
      book: otherBook,
      index: 0,
      blocOverride: otherBloc,
    );
    final tabsBloc = _TestTabsBloc(
      TabsState(tabs: [other, tab], currentTabIndex: 0),
    );
    final settingsBloc = _TestSettingsBloc(SettingsState.initial());
    final shown = ValueNotifier(false);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await bloc.close();
      await otherBloc.close();
      await tabsBloc.close();
      await settingsBloc.close();
      shown.dispose();
      tab.dispose();
      other.dispose();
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
            BlocProvider<TextBookBloc>.value(value: bloc),
            BlocProvider<TabsBloc>.value(value: tabsBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
            BlocProvider<BookmarkBloc>.value(value: bookmarkBloc),
            BlocProvider<PersonalNotesBloc>.value(value: personalNotesBloc),
            BlocProvider<TourCubit>.value(value: tourCubit),
          ],
          child: MaterialApp(
            // כמו ב-ReadingScreen: טאב רקע מקבל TickerMode כבוי.
            home: ValueListenableBuilder<bool>(
              valueListenable: shown,
              builder: (_, isShown, child) =>
                  TickerMode(enabled: isShown, child: child!),
              child: TextBookViewerBloc(
                tab: tab,
                isInCombinedView: false,
                openBookCallback: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    return (
      bloc: bloc,
      tab: tab,
      other: other,
      tabsBloc: tabsBloc,
      settingsBloc: settingsBloc,
      shown: shown,
    );
  }

  testWidgets('QA: גודל גופן המפרשים שהשתנה בהסתרה מוחל בהצגה', (tester) async {
    final h = await pumpHiddenTab(tester);
    final base = SettingsState.initial();
    h.settingsBloc.emitStateForTest(
      base.copyWith(commentatorsFontSize: base.commentatorsFontSize + 6),
    );
    await tester.pump();
    verifyNever(() => h.bloc.add(any(that: isA<UpdateBookReadingMetrics>())));
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, h.tab], currentTabIndex: 1),
    );
    await tester.idle();
    final ev = verify(
      () => h.bloc.add(captureAny(that: isA<UpdateBookReadingMetrics>())),
    ).captured.cast<UpdateBookReadingMetrics>();
    expect(ev.single.commentatorsFontSize, base.commentatorsFontSize + 6);
  });

  testWidgets('QA: טאב שנבחר ב-TabsBloc אבל TickerMode כבוי מחיל מיד', (
    tester,
  ) async {
    final h = await pumpHiddenTab(tester);
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, h.tab], currentTabIndex: 1),
    );
    await tester.idle();
    for (final size in [24.0, 26.0]) {
      h.settingsBloc.emitStateForTest(
        SettingsState.initial().copyWith(fontSize: size),
      );
      await tester.pump();
    }
    verify(() => h.bloc.add(const UpdateFontSize(24))).called(1);
    verify(() => h.bloc.add(const UpdateFontSize(26))).called(1);
  });

  testWidgets('QA: חלונית בטאב מפוצל שנבחר מחילה מיד ובבחירה', (tester) async {
    final h = await pumpHiddenTab(tester);
    h.settingsBloc.emitStateForTest(
      SettingsState.initial().copyWith(fontSize: 30),
    );
    await tester.pump();
    verifyNever(() => h.bloc.add(any(that: isA<UpdateFontSize>())));
    final other2 = TextBookTab(book: TextBook(title: 'ג'), index: 0);
    addTearDown(other2.dispose);
    final combined = CombinedTab(rightTab: other2, leftTab: h.tab);
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, combined], currentTabIndex: 1),
    );
    await tester.idle();
    verify(() => h.bloc.add(const UpdateFontSize(30))).called(1);
    h.settingsBloc.emitStateForTest(
      SettingsState.initial().copyWith(fontSize: 32),
    );
    await tester.pump();
    verify(() => h.bloc.add(const UpdateFontSize(32))).called(1);
  });

  testWidgets('QA: בחירה ויציאה לפני הפריים, ואז שינוי נוסף בהסתרה', (
    tester,
  ) async {
    final h = await pumpHiddenTab(tester);
    h.settingsBloc.emitStateForTest(
      SettingsState.initial().copyWith(fontSize: 30),
    );
    await tester.pump();
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, h.tab], currentTabIndex: 1),
    );
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, h.tab], currentTabIndex: 0),
    );
    await tester.idle();
    verify(() => h.bloc.add(const UpdateFontSize(30))).called(1);
    h.settingsBloc.emitStateForTest(
      SettingsState.initial().copyWith(fontSize: 34),
    );
    await tester.pump();
    verifyNever(() => h.bloc.add(any(that: isA<UpdateFontSize>())));
    h.shown.value = true;
    await tester.pump();
    verify(() => h.bloc.add(const UpdateFontSize(34))).called(1);
  });

  testWidgets('QA: גודל + משפחת גופן בהסתרה: טעינה מחדש בגודל החדש', (
    tester,
  ) async {
    final h = await pumpHiddenTab(tester);
    final base = SettingsState.initial();
    h.settingsBloc.emitStateForTest(base.copyWith(fontSize: 30));
    await tester.pump();
    h.settingsBloc.emitStateForTest(
      base.copyWith(fontSize: 30, fontFamily: '${base.fontFamily}X'),
    );
    await tester.pump();
    final loads = verify(
      () => h.bloc.add(captureAny(that: isA<LoadContent>())),
    ).captured.cast<LoadContent>();
    expect(loads.last.fontSize, 30);
    h.shown.value = true;
    await tester.pump();
    verify(() => h.bloc.add(const UpdateFontSize(30))).called(1);
  });

  testWidgets('QA: dispose בזמן שינוי ממתין לא זורק', (tester) async {
    final h = await pumpHiddenTab(tester);
    h.settingsBloc.emitStateForTest(
      SettingsState.initial().copyWith(fontSize: 30),
    );
    await tester.pump();
    await tester.pumpWidget(const SizedBox.shrink());
    h.tabsBloc.emitForTest(
      TabsState(tabs: [h.other, h.tab], currentTabIndex: 1),
    );
    await tester.idle();
    expect(tester.takeException(), isNull);
    verifyNever(() => h.bloc.add(any(that: isA<UpdateFontSize>())));
  });
}

TextBookLoaded _loadedState(TextBook book, {required double fontSize}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: false,
    content: const ['שורה א', 'שורה ב', 'שורה ג'],
    fontSize: fontSize,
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

class _MockTextBookBloc extends MockBloc<TextBookEvent, TextBookState>
    implements TextBookBloc {}

class _TestSettingsBloc extends Bloc<SettingsEvent, SettingsState>
    implements SettingsBloc {
  _TestSettingsBloc(super.initialState) {
    on<SettingsEvent>((event, emit) {});
  }

  void emitStateForTest(SettingsState state) => emit(state);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestTabsBloc extends Cubit<TabsState> implements TabsBloc {
  _TestTabsBloc(super.initialState);

  void emitForTest(TabsState state) => emit(state);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestBookmarkBloc extends Cubit<BookmarkState> implements BookmarkBloc {
  _TestBookmarkBloc() : super(BookmarkState.initial());

  @override
  bool addBookmark({
    required String ref,
    required Book book,
    required int index,
    List<String>? commentatorsToShow,
    BookmarkTargetKind targetKind = BookmarkTargetKind.book,
    String? label,
    String? workspaceId,
    ReadingAnchor? readingAnchor,
  }) {
    return true;
  }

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
