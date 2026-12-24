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



  testWidgets('QA pictures: the strip in 20 states', (tester) async {
    final theme = ValueNotifier(ThemeData(extensions: const [AppDensity.regular]));
    final language = ValueNotifier(SettingsLanguage.hebrew);
    final scale = ValueNotifier(1.0);
    addTearDown(theme.dispose);
    addTearDown(language.dispose);
    addTearDown(scale.dispose);
    final tabs = <OpenedTab>[
      for (var i = 0; i < 5; i++) _makeTextTab('ספר $i'),
    ];
    final bloc = await pumpBar(
      tester,
      tabs,
      theme: theme,
      language: language,
      textScale: scale,
    );
    var n = 0;
    Future<void> shot() async {
      await tester.pumpAndSettle();
      n++;
      await expectLater(
        find.byType(CustomTitleBar),
        matchesGoldenFile('qa_shots/strip_${n.toString().padLeft(2, '0')}.png'),
      );
    }

    await shot(); // 1 initial
    bloc.emit(bloc.state.copyWith(currentTabIndex: 2));
    await shot(); // 2 switch
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: tester.getCenter(find.text('ספר 3')));
    await shot(); // 3 hover
    bloc.emit(bloc.state.copyWith(currentTabIndex: 4));
    await shot(); // 4 switch while hovering another tab
    await mouse.moveTo(const Offset(5, 700));
    await shot(); // 5 hover out
    tabs[1].title = 'שם חדש';
    bloc.emit(bloc.state.copyWith(forceUpdate: true));
    await shot(); // 6 rename
    tabs[3].isPinned = true;
    bloc.emit(bloc.state.copyWith(forceUpdate: true));
    await shot(); // 7 pin
    bloc.emit(bloc.state.copyWith(selectedTabs: [tabs[1], tabs[2]]));
    await shot(); // 8 multi selection
    bloc.emit(bloc.state.copyWith(selectedTabs: const []));
    await shot(); // 9 clear selection
    final moved = [tabs[0], tabs[4], tabs[1], tabs[2], tabs[3]];
    bloc.emit(bloc.state.copyWith(tabs: moved, currentTabIndex: 1));
    await shot(); // 10 reorder
    final closed = [tabs[0], tabs[4], tabs[2], tabs[3]];
    bloc.emit(bloc.state.copyWith(tabs: closed, currentTabIndex: 0));
    await shot(); // 11 close in the middle
    final combined = CombinedTab(
      rightTab: _makeTextTab('ימין'),
      leftTab: _makeTextTab('שמאל'),
    );
    final tool = ToolTab(toolId: 'builtin.calendar', title: 'לוח שנה');
    final twin = _makeTextTab('ספר 2');
    addTearDown(combined.dispose);
    addTearDown(tool.dispose);
    addTearDown(twin.dispose);
    bloc.emit(bloc.state.copyWith(tabs: [...closed, combined, tool, twin]));
    await shot(); // 12 split, tool, twin
    bloc.emit(bloc.state.copyWith(currentTabIndex: 4));
    await shot(); // 13 select the split tab
    bloc.emit(bloc.state.copyWith(tabs: [...closed, combined, tool], currentTabIndex: 5));
    await shot(); // 14 twin closed, tool selected
    theme.value = ThemeData(
      brightness: Brightness.dark,
      extensions: const [AppDensity.regular],
    );
    await shot(); // 15 dark
    language.value = SettingsLanguage.english;
    await shot(); // 16 english
    scale.value = 1.3;
    await shot(); // 17 text scale
    theme.value = ThemeData(extensions: const [AppDensity.compact]);
    await shot(); // 18 compact light
    final many = <OpenedTab>[
      for (var i = 0; i < 30; i++) _makeTextTab('רבים $i'),
    ];
    for (final t in many) {
      addTearDown(t.dispose);
    }
    tester.view.physicalSize = const Size(700, 800);
    bloc.emit(bloc.state.copyWith(tabs: many, currentTabIndex: 3));
    await shot(); // 19 narrow tabs
    bloc.emit(bloc.state.copyWith(currentTabIndex: 20));
    await shot(); // 20 switch among narrow tabs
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
