// QA btn-tabs2: callbacks of a strip item that was NOT rebuilt act on the current strip.
import 'package:bloc_test/bloc_test.dart';
import 'package:otzaria/work_status/work_status_cubit.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/bloc/workspace_state.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/tab_background_painter.dart';
import 'package:otzaria/navigation/view/tab_visuals.dart';
import 'package:otzaria/core/windowing/app_window_scope.dart';
import 'package:otzaria/core/windowing/window_fullscreen_cubit.dart';
import 'package:otzaria/core/windowing/window_manager_app_window_controller.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/settings/l10n/settings_language.dart';
import 'package:otzaria/settings/l10n/settings_text_scope.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/theme/app_density.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';

import '../helpers/memory_settings_cache.dart';
import '../test_helpers/stub_settings_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  Future<_TestTabsBloc> pumpBar(
    WidgetTester tester,
    List<OpenedTab> tabs, {
    int current = 0,
    double width = 1400,
    ValueNotifier<ThemeData>? theme,
    ValueNotifier<SettingsLanguage>? language,
    ValueNotifier<double>? textScale,
  }) async {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final tabsBloc = _TestTabsBloc(
      TabsState(tabs: tabs, currentTabIndex: current),
    );
    final navigationBloc = _TestNavigationBloc(
      const NavigationState(currentScreen: Screen.reading),
    );
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    final workspaceBloc = _MockWorkspaceBloc();
    whenListen(
      workspaceBloc,
      const Stream<WorkspaceState>.empty(),
      initialState: const WorkspaceState(workspaces: []),
    );
    final pluginBloc = _MockPluginSystemBloc();
    whenListen(
      pluginBloc,
      const Stream<PluginSystemState>.empty(),
      initialState: PluginSystemInitial(),
    );
    addTearDown(() async {
      debugOnRebuildDirtyWidget = null;
      for (final tab in tabs) {
        tab.dispose();
      }
      await tabsBloc.close();
      await navigationBloc.close();
      await settingsBloc.close();
    });
    final themes = theme ?? ValueNotifier(ThemeData());
    final languages = language ?? ValueNotifier(SettingsLanguage.hebrew);
    final scales = textScale ?? ValueNotifier(1.0);
    Widget app() => AppWindowScope(
      controller: const WindowManagerAppWindowController(),
      geometry: const WindowManagerAppWindowController(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<WorkStatusCubit>(create: (_) => WorkStatusCubit()),
          BlocProvider<TabsBloc>.value(value: tabsBloc),
          BlocProvider<HistoryBloc>.value(value: _TestHistoryBloc()),
          BlocProvider<WorkspaceBloc>.value(value: workspaceBloc),
          BlocProvider<NavigationBloc>.value(value: navigationBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
          BlocProvider<PluginSystemBloc>.value(value: pluginBloc),
          BlocProvider<WindowFullscreenCubit>(
            create: (_) =>
                WindowFullscreenCubit(initial: false, persist: (_) async {}),
          ),
        ],
        child: ListenableBuilder(
          listenable: Listenable.merge([themes, languages, scales]),
          builder: (_, _) => MaterialApp(
            theme: themes.value,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scales.value)),
              child: SettingsTextScope(
                language: languages.value,
                child: child!,
              ),
            ),
            home: Scaffold(
              body: CustomTitleBar(onReadingSettingsPressed: () {}),
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    return tabsBloc;
  }

  /// מספר הכרטיסיות שתוכנן נבנה מחדש עד שהשורה נרגעת.
  Future<int> rebuiltItems(
    WidgetTester tester,
    void Function() change,
  ) async {
    var count = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is TabTitleTooltip) count++;
    };
    change();
    await tester.pumpAndSettle();
    debugOnRebuildDirtyWidget = null;
    return count;
  }

  Finder itemOf(String title) => find.ancestor(
    of: find.text(title),
    matching: find.byType(TabActivationRegion),
  );


  testWidgets('QA: middle click, X and context menu of an item that was not rebuilt', (
    tester,
  ) async {
    final tabs = <OpenedTab>[
      for (var i = 0; i < 6; i++) _makeTextTab('ספר $i'),
    ];
    final bloc = await pumpBar(tester, tabs);
    // close in the middle, then switch: 'ספר 5' (now index 4) is not rebuilt by the switch
    final rest = [tabs[0], tabs[1], tabs[3], tabs[4], tabs[5]];
    bloc.emit(bloc.state.copyWith(tabs: rest));
    await tester.pumpAndSettle();
    var rebuilt5 = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      final w = element.widget;
      if (w is TabTitleTooltip && w.title == 'ספר 5') rebuilt5++;
    };
    bloc.emit(bloc.state.copyWith(currentTabIndex: 1));
    await tester.pumpAndSettle();
    debugOnRebuildDirtyWidget = null;
    expect(rebuilt5, 0);
    bloc.events.clear();

    // context menu on 'ספר 3' (index 2): "close tabs after" closes 4 and 5
    await tester.tap(find.text('ספר 3'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('סגור כרטיסיות מ'));
    await tester.pumpAndSettle();
    final removed = bloc.events.whereType<RemoveTabs>().single;
    expect(removed.tabs, [tabs[4], tabs[5]]);
    bloc.events.clear();

    // middle click on the not rebuilt 'ספר 5' closes exactly it
    await tester.tap(find.text('ספר 5'), buttons: kMiddleMouseButton);
    await tester.pumpAndSettle();
    expect(bloc.events.whereType<RemoveTab>().single.tab, same(tabs[5]));
    bloc.events.clear();

    // plain click on it selects its CURRENT index (4)
    await tester.tap(find.text('ספר 5'));
    await tester.pumpAndSettle();
    expect(bloc.events.whereType<SetCurrentTab>().single.index, 4);
  });

  testWidgets('QA: Ctrl click on an item that was not rebuilt toggles it', (
    tester,
  ) async {
    final tabs = <OpenedTab>[
      for (var i = 0; i < 5; i++) _makeTextTab('ספר $i'),
    ];
    final bloc = await pumpBar(tester, tabs);
    bloc.emit(bloc.state.copyWith(selectedTabs: [tabs[1]]));
    await tester.pumpAndSettle();
    bloc.events.clear();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(find.text('ספר 4'));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(bloc.events.whereType<ToggleTabSelection>().single.tab, same(tabs[4]));
    expect(bloc.events.whereType<SetCurrentTab>(), isEmpty);
  });

  testWidgets('QA: dark mode recolours the multi-selection of an unchanged item', (
    tester,
  ) async {
    final tabs = <OpenedTab>[
      for (var i = 0; i < 4; i++) _makeTextTab('ספר $i'),
    ];
    final theme = ValueNotifier(ThemeData(brightness: Brightness.light));
    addTearDown(theme.dispose);
    final bloc = await pumpBar(tester, tabs, theme: theme);
    bloc.emit(bloc.state.copyWith(selectedTabs: [tabs[3]]));
    await tester.pumpAndSettle();
    Color? bg() => tester
        .widgetList<CustomPaint>(find.descendant(
          of: find.ancestor(of: find.text('ספר 3'), matching: find.byType(TabActivationRegion)),
          matching: find.byType(CustomPaint),
        ))
        .map((p) => p.painter)
        .whereType<TabBackgroundPainter>()
        .first
        .color;
    final light = bg();
    theme.value = ThemeData(brightness: Brightness.dark);
    await tester.pumpAndSettle();
    expect(bg(), isNot(light));
  });
}

class _TestHistoryBloc extends Cubit<HistoryState> implements HistoryBloc {
  _TestHistoryBloc() : super(HistoryInitial());

  @override
  void add(Object? event) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TextBookTab _makeTextTab(String title, {String currentTitle = ''}) {
  final book = TextBook(title: title);
  final bloc = _TestTextBookBloc(
    TextBookLoaded(
      book: book,
      showLeftPane: false,
      content: const ['שורה א'],
      fontSize: 18,
      showSplitView: false,
      activeCommentators: const [],
      commentatorGroups: const [],
      availableCommentators: const [],
      links: const [],
      visibleLinks: const [],
      linksByLine: const {},
      tableOfContents: const [],
      removeNikud: false,
      removePunctuation: false,
      visibleIndices: const [0],
      selectedIndex: 0,
      searchText: '',
      currentTitle: currentTitle,
    ),
  );
  final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
  tab.currentTitle.value = currentTitle;
  return tab;
}

class _TestTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TestTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestTabsBloc extends Cubit<TabsState> implements TabsBloc {
  _TestTabsBloc(super.initialState);

  final events = <TabsEvent>[];

  @override
  void add(TabsEvent event) => events.add(event);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestNavigationBloc extends Cubit<NavigationState>
    implements NavigationBloc {
  _TestNavigationBloc(super.initialState);

  @override
  void add(NavigationEvent event) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockPluginSystemBloc
    extends MockBloc<PluginSystemEvent, PluginSystemState>
    implements PluginSystemBloc {}

class _MockWorkspaceBloc extends MockBloc<WorkspaceEvent, WorkspaceState>
    implements WorkspaceBloc {}
