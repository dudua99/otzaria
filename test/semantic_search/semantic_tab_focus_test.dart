import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/semantic_search/models/semantic_result_item.dart';
import 'package:otzaria/semantic_search/view/semantic_search_results_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/semantic_search_tab.dart';

import '../test_helpers/memory_cache_provider.dart';
import 'semantic_ui_test_support.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _MockLibraryBloc extends MockBloc<LibraryEvent, LibraryState>
    implements LibraryBloc {}

class _MockNavigationBloc extends MockBloc<NavigationEvent, NavigationState>
    implements NavigationBloc {}

class _MockTabsBloc extends MockBloc<TabsEvent, TabsState>
    implements TabsBloc {}

/// issue #8257: טאב חיפוש חכם שמוצג (גם אחרי הפעלה מחדש, כשהוא משוחזר בלי
/// להריץ את החיפוש) לא ביקש פוקוס לתוכן שלו. הפוקוס נשאר מחוץ לטאב עד לחיצה
/// בעכבר, ובלי בקשת פוקוס בתוך התוכנה ב-Windows המקלדת לא חוזרת לחלון —
/// Ctrl+Tab ו-Ctrl+W לא עבדו. טאב החיפוש הרגיל ממקד את התוכן שלו (#1349).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(
      Library(categories: const []),
    );
  });

  late StreamController<TabsState> tabsStates;
  late StreamController<NavigationState> navigationStates;

  SemanticSearchTab restoredTab(String query) => SemanticSearchTab(
    options: SemanticQueryOptions(query: query),
    createResultsBloc: (_) => buildResultsBloc(
      source: FakeResultsSource(items: [resultItem(1)]),
      recorder: RecordingRecorder(),
    ),
  );

  Future<void> pumpTab(
    WidgetTester tester, {
    required SemanticSearchTab tab,
    required TabsState tabsState,
    Screen screen = Screen.search,
  }) async {
    tabsStates = StreamController<TabsState>.broadcast();
    navigationStates = StreamController<NavigationState>.broadcast();
    final settings = _MockSettingsBloc();
    whenListen(
      settings,
      const Stream<SettingsState>.empty(),
      initialState: SettingsState.initial(),
    );
    final navigation = _MockNavigationBloc();
    whenListen(
      navigation,
      navigationStates.stream,
      initialState: NavigationState(currentScreen: screen),
    );
    final tabs = _MockTabsBloc();
    whenListen(tabs, tabsStates.stream, initialState: tabsState);
    final library = _MockLibraryBloc();
    whenListen(
      library,
      const Stream<LibraryState>.empty(),
      initialState: LibraryState.initial(),
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tabsStates.close();
      await navigationStates.close();
      await settings.close();
      await navigation.close();
      await tabs.close();
      await library.close();
    });

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>.value(value: settings),
          BlocProvider<TabsBloc>.value(value: tabs),
          BlocProvider<NavigationBloc>.value(value: navigation),
          BlocProvider<LibraryBloc>.value(value: library),
        ],
        child: MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(size: Size(900, 700)),
            child: SemanticSearchResultsScreen(
              tab: tab,
              platformSupported: true,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  bool focusIsInsideSemanticTab() {
    final focusContext = FocusManager.instance.primaryFocus?.context;
    return focusContext != null &&
        focusContext
                .findAncestorWidgetOfExactType<SemanticSearchResultsScreen>() !=
            null;
  }

  testWidgets('טאב חיפוש חכם משוחזר שמוצג מקבל פוקוס בתוכן שלו', (
    tester,
  ) async {
    final tab = restoredTab('כבוד אב');
    addTearDown(tab.dispose);
    await pumpTab(
      tester,
      tab: tab,
      tabsState: TabsState(tabs: [tab], currentTabIndex: 0),
    );

    expect(focusIsInsideSemanticTab(), isTrue);
  });

  testWidgets('טאב ברקע לא לוקח פוקוס, ומקבל אותו כשעוברים אליו', (
    tester,
  ) async {
    final tab = restoredTab('כבוד אב');
    final other = restoredTab('אהבת חסד');
    addTearDown(tab.dispose);
    addTearDown(other.dispose);
    await pumpTab(
      tester,
      tab: tab,
      tabsState: TabsState(tabs: [other, tab], currentTabIndex: 0),
    );
    expect(focusIsInsideSemanticTab(), isFalse);

    tabsStates.add(TabsState(tabs: [other, tab], currentTabIndex: 1));
    await tester.pump();
    await tester.pump();

    expect(focusIsInsideSemanticTab(), isTrue);
  });

  testWidgets('חזרה מהספרייה לטאב חיפוש חכם מחזירה אליו את הפוקוס', (
    tester,
  ) async {
    final tab = restoredTab('כבוד אב');
    addTearDown(tab.dispose);
    await pumpTab(
      tester,
      tab: tab,
      tabsState: TabsState(tabs: [tab], currentTabIndex: 0),
      screen: Screen.library,
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    expect(focusIsInsideSemanticTab(), isFalse);

    navigationStates.add(const NavigationState(currentScreen: Screen.search));
    await tester.pump();
    await tester.pump();

    expect(focusIsInsideSemanticTab(), isTrue);
  });

  testWidgets('QA: עדכון של TabsBloc בלי מעבר טאב לא גונב פוקוס משדה אחר', (
    tester,
  ) async {
    final tab = restoredTab('כבוד אב');
    addTearDown(tab.dispose);
    await pumpTab(
      tester,
      tab: tab,
      tabsState: TabsState(tabs: [tab], currentTabIndex: 0),
    );
    expect(focusIsInsideSemanticTab(), isTrue);
    final other = FocusNode(debugLabel: 'other');
    addTearDown(other.dispose);
    final entry = OverlayEntry(
      builder: (_) => Focus(focusNode: other, child: const SizedBox()),
    );
    tester.state<NavigatorState>(find.byType(Navigator)).overlay!.insert(entry);
    await tester.pump();
    other.requestFocus();
    await tester.pump();
    expect(focusIsInsideSemanticTab(), isFalse);

    // אותו טאב פעיל, מצב חדש (למשל עדכון כותרת או רשימה).
    tabsStates.add(TabsState(tabs: [tab], currentTabIndex: 0));
    await tester.pump();
    await tester.pump();
    navigationStates.add(const NavigationState(currentScreen: Screen.search));
    await tester.pump();
    await tester.pump();

    expect(other.hasFocus, isTrue);
    entry.remove();
  });
}
