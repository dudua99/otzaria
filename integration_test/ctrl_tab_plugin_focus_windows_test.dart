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
import 'package:bloc_test/bloc_test.dart';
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
import 'package:otzaria/core/windowing/window_fullscreen_cubit.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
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
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:provider/provider.dart';

import '../test/test_helpers/memory_cache_provider.dart';
import '../test/test_helpers/stub_navigation_bloc.dart';
import '../test/test_helpers/stub_settings_bloc.dart';

/// issue #5127: חזרה לטאב שבו הקלידו בשדה החיפוש בספר מיקדה את אזור הקריאה,
/// והיה צריך ללחוץ שוב על השדה כדי להמשיך להקליד.
import 'dart:ffi' hide Size;
import 'dart:io' show Process;

import 'package:ffi/ffi.dart';
import 'package:integration_test/integration_test.dart';
import 'package:win32/win32.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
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
    List<OpenedTab> extraTabs = const [],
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
    final fullscreenCubit = WindowFullscreenCubit(
      initial: false,
      persist: (_) async {},
    );
    final pluginSystemBloc = _StubPluginSystemBloc();
    whenListen(
      pluginSystemBloc,
      const Stream<PluginSystemState>.empty(),
      initialState: PluginSystemInitial(),
    );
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
    final List<OpenedTab> visibleTabs = [
      if (splitFirstTab) ...[
        CombinedTab(rightTab: tabs[0], leftTab: tabs[1]),
        ...tabs.skip(2),
      ] else
        ...tabs,
      ...extraTabs,
    ];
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
      await fullscreenCubit.close();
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
          BlocProvider<WindowFullscreenCubit>.value(value: fullscreenCubit),
          BlocProvider<PluginSystemBloc>.value(value: pluginSystemBloc),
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

  // הוכחה ב-Windows אמיתי (#8442): חלון-בן נייטיבי לוקח את המקלדת, כמו ה-WebView
  // של תוסף, וה-view של Flutter מקבל WM_KILLFOCUS אמיתי מהמנוע.
  testWidgets('8442 real Windows: focus returns after a native child took it', (
    tester,
  ) async {
    final log = <String>[];
    void say(String s) {
      log.add(s);
      // ignore: avoid_print
      print('P8442 $s');
    }

    final observer = _Observer(say);
    WidgetsBinding.instance.addObserver(observer);
    addTearDown(() {
      WidgetsBinding.instance.removeObserver(observer);
      observer.dispose();
      for (final e in observer.events) {
        say('REC $e');
      }
      for (final e in trace) {
        say('TRACE $e');
      }
      trace.clear();
    });

    await pumpReadingScreen(
      tester,
      tabCount: 2,
      openSearch: false,
      extraTabs: [ToolTab(toolId: 'demo.plugin', title: 'תוסף')],
    );
    final view = _flutterView();
    final root = GetAncestor(view, GA_ROOT);
    say(
      'view=${view.address} root=${root.address} '
      'viewThread=${GetWindowThreadProcessId(view, nullptr)} '
      'dartThread=${GetCurrentThreadId()}',
    );
    // מביאים את החלון לחזית (מנגנון ה-foreground lock של Windows).
    keybd_event(VK_MENU, 0, 0, 0);
    SetForegroundWindow(root);
    keybd_event(VK_MENU, 0, KEYEVENTF_KEYUP, 0);
    await settle(tester);
    say(
      'start: foreground=${GetForegroundWindow().address} focus=${GetFocus().address} '
      'lifecycle=${WidgetsBinding.instance.lifecycleState}',
    );

    await showTab(tester, 1);
    await showTab(tester, 2); // טאב התוסף
    await settle(tester);

    // "ה-WebView" לוקח את המקלדת: חלון-בן נייטיבי בתוך החלון שלנו.
    final child = using(
      (arena) => CreateWindowEx(
        WINDOW_EX_STYLE(0),
        arena.pcwstr('EDIT'),
        arena.pcwstr('plugin'),
        WINDOW_STYLE(WS_CHILD | WS_VISIBLE),
        0,
        0,
        50,
        20,
        root,
        null,
        null,
        null,
      ).value,
    );
    phase = 'child-focus';
    SetFocus(child);
    await settle(tester);
    final focusInChild = GetFocus().address == child.address;
    say(
      'after child focus: focus=${GetFocus().address} child=${child.address} '
      'foreground=${GetForegroundWindow().address} '
      'lifecycle=${WidgetsBinding.instance.lifecycleState} '
      'primary=${FocusManager.instance.primaryFocus}',
    );

    // Ctrl+Shift+Tab שהתוסף מעביר: מעבר לטאב הספר שכבר נפתח.
    phase = 'tab-switch';
    await showTab(tester, 1);
    await settle(tester);
    final focusNow = GetFocus();
    final primary = FocusManager.instance.primaryFocus;
    final pane = primary?.context
        ?.findAncestorWidgetOfExactType<ActivePaneMarker>()
        ?.pane;
    say(
      'after tab switch: focus=${focusNow.address} (view=${view.address}) '
      'lifecycle=${WidgetsBinding.instance.lifecycleState} primary=$primary '
      'paneIsBook=${identical(pane, tabs[1])}',
    );
    DestroyWindow(child);

    expect(
      focusInChild,
      isTrue,
      reason: 'setup: the child must own the keyboard',
    );
    expect(focusNow.address, view.address, reason: log.join('\n'));
    expect(identical(pane, tabs[1]), isTrue, reason: log.join('\n'));
  });

  testWidgets('8442 control: child focus, no tab switch', (tester) async {
    void say(String s) {
      // ignore: avoid_print
      print('P8442c $s');
    }

    final observer = _Observer(say);
    WidgetsBinding.instance.addObserver(observer);
    addTearDown(() {
      WidgetsBinding.instance.removeObserver(observer);
      observer.dispose();
      for (final e in observer.events) {
        say('REC $e');
      }
      for (final e in trace) {
        say('TRACE $e');
      }
      trace.clear();
    });
    await pumpReadingScreen(
      tester,
      tabCount: 2,
      openSearch: false,
      extraTabs: [ToolTab(toolId: 'demo.plugin', title: 'תוסף')],
    );
    final view = _flutterView();
    final root = GetAncestor(view, GA_ROOT);
    keybd_event(VK_MENU, 0, 0, 0);
    SetForegroundWindow(root);
    keybd_event(VK_MENU, 0, KEYEVENTF_KEYUP, 0);
    await showTab(tester, 1);
    await showTab(tester, 2);
    await settle(tester);
    phase = 'ctrl-child-focus';
    final child = using(
      (arena) => CreateWindowEx(
        WINDOW_EX_STYLE(0),
        arena.pcwstr('EDIT'),
        arena.pcwstr('plugin'),
        WINDOW_STYLE(WS_CHILD | WS_VISIBLE),
        0,
        0,
        50,
        20,
        root,
        null,
        null,
        null,
      ).value,
    );
    SetFocus(child);
    await settle(tester);
    phase = 'ctrl-wait';
    await settle(tester);
    await settle(tester);
    say(
      'control end: focus=${GetFocus().address} child=${child.address} view=${view.address} '
      'lifecycle=${WidgetsBinding.instance.lifecycleState}',
    );
    DestroyWindow(child);
  });

  testWidgets('8442 real Windows: another app in front — focus is not stolen', (
    tester,
  ) async {
    void say(String s) {
      // ignore: avoid_print
      print('P8442b $s');
    }

    final observer = _Observer(say);
    WidgetsBinding.instance.addObserver(observer);
    addTearDown(() {
      WidgetsBinding.instance.removeObserver(observer);
      observer.dispose();
      for (final e in observer.events) {
        say('REC $e');
      }
      for (final e in trace) {
        say('TRACE $e');
      }
      trace.clear();
    });
    await pumpReadingScreen(
      tester,
      tabCount: 2,
      openSearch: false,
      extraTabs: [ToolTab(toolId: 'demo.plugin', title: 'תוסף')],
    );
    final view = _flutterView();
    final root = GetAncestor(view, GA_ROOT);
    keybd_event(VK_MENU, 0, 0, 0);
    SetForegroundWindow(root);
    keybd_event(VK_MENU, 0, KEYEVENTF_KEYUP, 0);
    await showTab(tester, 1);
    await showTab(tester, 2);
    await settle(tester);
    // אפליקציה אחרת: notepad בתהליך נפרד, בחזית.
    final proc = await Process.start('notepad.exe', const []);
    addTearDown(proc.kill);
    var other = HWND(nullptr);
    for (var i = 0; i < 50 && other.isNull; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      other = _topWindowOfPid(proc.pid);
    }
    phase = 'notepad';
    keybd_event(VK_MENU, 0, 0, 0);
    SetForegroundWindow(other);
    keybd_event(VK_MENU, 0, KEYEVENTF_KEYUP, 0);
    await settle(tester);
    say(
      'other=${other.address} foreground=${GetForegroundWindow().address} '
      'focus=${GetFocus().address} lifecycle=${WidgetsBinding.instance.lifecycleState}',
    );
    final otherInFront = GetForegroundWindow().address == other.address;

    await showTab(tester, 1);
    await settle(tester);
    say(
      'after tab switch: foreground=${GetForegroundWindow().address} '
      'focus=${GetFocus().address} view=${view.address} '
      'primary=${FocusManager.instance.primaryFocus}',
    );
    expect(otherInFront, isTrue, reason: 'setup: notepad must be in front');
    expect(GetForegroundWindow().address, other.address);
    expect(FocusManager.instance.primaryFocus, isA<FocusScopeNode>());
  });
}

final trace = <String>[];
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    trace.add(
      '[$phase] t=${DateTime.now().millisecondsSinceEpoch % 100000} focus=${GetFocus().address}',
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

HWND _flutterView() {
  final pid = GetCurrentProcessId();
  return using((arena) {
    var top = HWND(nullptr);
    while (true) {
      top = FindWindowEx(
        null,
        top,
        arena.pcwstr('FLUTTER_RUNNER_WIN32_WINDOW'),
        null,
      ).value;
      if (top.isNull) throw StateError('no runner window');
      final p = arena<Uint32>();
      GetWindowThreadProcessId(top, p);
      if (p.value != pid) continue;
      final view = FindWindowEx(
        top,
        null,
        arena.pcwstr('FLUTTERVIEW'),
        null,
      ).value;
      if (!view.isNull) return view;
    }
  });
}

HWND _topWindowOfPid(int pid) {
  return using((arena) {
    var top = HWND(nullptr);
    while (true) {
      top = FindWindowEx(null, top, null, null).value;
      if (top.isNull) return top;
      final p = arena<Uint32>();
      GetWindowThreadProcessId(top, p);
      if (p.value == pid && IsWindowVisible(top)) return top;
    }
  });
}

String phase = 'setup';

class _Observer with WidgetsBindingObserver {
  _Observer(this.say) {
    FocusManager.instance.addListener(_onFocus);
  }
  final void Function(String) say;
  final events = <String>[];
  FocusNode? _last;
  void _onFocus() {
    final now = FocusManager.instance.primaryFocus;
    if (identical(now, _last)) return;
    _last = now;
    final frames = StackTrace.current
        .toString()
        .split('\n')
        .where(
          (l) =>
              l.contains('package:otzaria') ||
              l.contains('focus_manager') ||
              l.contains('view.dart'),
        )
        .take(14)
        .join(' | ');
    events.add('[$phase] primary=$now  STACK: $frames');
  }

  void dispose() => FocusManager.instance.removeListener(_onFocus);
  @override
  void didChangeViewFocus(ViewFocusEvent event) =>
      events.add('[$phase] event: $event');
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      events.add('[$phase] event: lifecycle $state');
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

class _StubPluginSystemBloc
    extends MockBloc<PluginSystemEvent, PluginSystemState>
    implements PluginSystemBloc {}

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

final _keybdEvent = DynamicLibrary.open('user32.dll')
    .lookupFunction<
      Void Function(Uint8, Uint8, Uint32, IntPtr),
      void Function(int, int, int, int)
    >('keybd_event');
// ignore: non_constant_identifier_names
void keybd_event(int vk, int scan, int flags, int extra) =>
    _keybdEvent(vk, scan, flags, extra);
