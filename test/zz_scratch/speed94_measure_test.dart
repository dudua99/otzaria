import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/content_covered.dart';
import 'package:otzaria/personal_notes/personal_notes_system.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/reading_screen.dart';
import 'package:otzaria/tabs/utils/trackpad_tab_swipe_recognizer.dart';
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
import 'package:provider/provider.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// שינוי גודל החלון עם כמה טאבים פתוחים: טאבי רקע חיים (KeepAlive) אינם
/// מוצגים, ולכן אסור שייבנו וייפרסו מחדש בכל פריים של הגרירה.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final themeMode = ValueNotifier(ThemeMode.light);

  late List<TextBookTab> tabs;
  late _TestTabsBloc tabsBloc;

  Future<void> pumpReadingScreen(
    WidgetTester tester, {
    int tabCount = 3,
    TextDirection direction = TextDirection.rtl,
    bool pageShape = false,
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
    final settingsBloc = _ReaderSettingsBloc();
    tabs = [
      for (var i = 0; i < tabCount; i++)
        () {
          final book = TextBook(title: 'ספר $i');
          return TextBookTab(
            book: book,
            index: 0,
            blocOverride: _TestTextBookBloc(
              _loadedState(book, pageShape: pageShape),
            ),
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
            BlocProvider<NavigationBloc>(
              create: (_) => _ReadingNavigationBloc(),
            ),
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
    // ביקור בכל טאב כדי שייבנה ויישמר חי ברקע.
    for (var i = tabCount - 1; i >= 0; i--) {
      await showTab(tester, i);
    }
  }

  TextBookTab? bookOf(Element element) {
    TextBookTab? tab;
    if (element.widget is TextBookViewerBloc) {
      return (element.widget as TextBookViewerBloc).tab as TextBookTab?;
    }
    element.visitAncestorElements((a) {
      final w = a.widget;
      if (w is TextBookViewerBloc) {
        tab = w.tab as TextBookTab?;
        return false;
      }
      return true;
    });
    return tab;
  }

  String report(String label, Map<String, Map<String, int>> counts) {
    final b = StringBuffer('== $label\n');
    for (final e in counts.entries) {
      final total = e.value.values.fold(0, (a, v) => a + v);
      final top = e.value.entries.toList()
        ..sort((a, c) => c.value.compareTo(a.value));
      b.writeln('  ${e.key}: total=$total');
      for (final t in top.take(40)) {
        b.writeln('    ${t.value}\t${t.key}');
      }
    }
    return b.toString();
  }

  for (final fresh in [false, true]) {
    testWidgets('speed94 measure fresh=$fresh', (tester) async {
      await pumpReadingScreen(tester, tabCount: fresh ? 1 : 2);
      await showTab(tester, 0);
      final first = tabs[0];
      final second = fresh
          ? () {
              final book = TextBook(title: 'ספר שני');
              final t = TextBookTab(
                book: book,
                index: 0,
                blocOverride: _TestTextBookBloc(_loadedState(book)),
              );
              addTearDown(() async {
                await t.bloc.close();
              });
              return t;
            }()
          : tabs[1];
      final counts = <String, Map<String, int>>{};
      debugOnRebuildDirtyWidget = (element, _) {
        final t = bookOf(element);
        final key = t == null
            ? 'outside books'
            : identical(t, first)
            ? 'FIRST book'
            : identical(t, second)
            ? 'SECOND book'
            : 'other book';
        (counts[key] ??= {}).update(
          element.widget.runtimeType.toString(),
          (v) => v + 1,
          ifAbsent: () => 1,
        );
      };
      addTearDown(() => debugOnRebuildDirtyWidget = null);

      final combined = CombinedTab(rightTab: first, leftTab: second);
      final openSet = <Element>{};
      final prevOpen = debugOnRebuildDirtyWidget;
      debugOnRebuildDirtyWidget = (element, b) {
        prevOpen!(element, b);
        openSet.add(element);
      };
      tabsBloc.emit(TabsState(tabs: [combined], currentTabIndex: 0));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      debugOnRebuildDirtyWidget = prevOpen;
      final openRoots = <String, int>{};
      for (final e in openSet) {
        if (!identical(bookOf(e), first)) continue;
        var parentRebuilt = false;
        e.visitAncestorElements((a) {
          parentRebuilt = openSet.contains(a);
          return false;
        });
        if (parentRebuilt) continue;
        final chain = <String>[e.widget.runtimeType.toString()];
        var n = 0;
        e.visitAncestorElements((a) {
          chain.add(a.widget.runtimeType.toString());
          return ++n < 12;
        });
        openRoots.update(chain.join(' < '), (v) => v + 1, ifAbsent: () => 1);
        if (openRoots[chain.join(' < ')] == 1 &&
            (e.widget is Builder ||
                e.widget.runtimeType.toString() == 'ItemSelectionContainer' ||
                e.widget.runtimeType.toString() == 'EnhancedGestureDetector' ||
                e.widget.runtimeType.toString() == '_ChildBuilder' ||
                e.widget is Scaffold)) {
          // ignore: avoid_print
          print('DEPS ${e.toString()}');
        }
      }
      var statefulRoots = 0, otherRoots = 0, firstTotal = 0;
      for (final e in openSet) {
        if (!identical(bookOf(e), first)) continue;
        firstTotal++;
        var parentRebuilt = false;
        e.visitAncestorElements((a) {
          parentRebuilt = openSet.contains(a);
          return false;
        });
        if (parentRebuilt) continue;
        if (e is StatefulElement) {
          statefulRoots++;
        } else {
          otherRoots++;
        }
      }
      // ignore: avoid_print
      print('ROOTKINDS first total=$firstTotal statefulRoots=$statefulRoots otherRoots=$otherRoots');
      // ignore: avoid_print
      print('OPENROOTS first book:');
      for (final r in openRoots.entries) {
        // ignore: avoid_print
        print('  ${r.value}x ${r.key}');
      }
      // ignore: avoid_print
      print(report('OPEN SECOND (first frame) fresh=$fresh', counts));
      counts.clear();
      await tester.pump(const Duration(milliseconds: 500));
      // ignore: avoid_print
      print(report('OPEN SECOND (next 500ms) fresh=$fresh', counts));
      counts.clear();

      final divider = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_PaneDivider',
      );
      expect(divider, findsOneWidget);
      final gesture = await tester.startGesture(tester.getCenter(divider));
      await tester.pump();
      counts.clear();
      final rebuiltThisFrame = <Element>{};
      final prev = debugOnRebuildDirtyWidget;
      debugOnRebuildDirtyWidget = (element, b) {
        prev!(element, b);
        rebuiltThisFrame.add(element);
      };
      for (var f = 0; f < 10; f++) {
        rebuiltThisFrame.clear();
        await gesture.moveBy(const Offset(-20, 0));
        await tester.pump();
        if (f == 3) {
          final roots = <String, int>{};
          for (final e in rebuiltThisFrame) {
            var hasRebuiltAncestor = false;
            e.visitAncestorElements((a) {
              hasRebuiltAncestor = rebuiltThisFrame.contains(a);
              return false;
            });
            if (hasRebuiltAncestor) continue;
            final chain = <String>[e.widget.runtimeType.toString()];
            var n = 0;
            e.visitAncestorElements((a) {
              chain.add(a.widget.runtimeType.toString());
              return ++n < 9;
            });
            final k = '${bookOf(e) == null ? 'OUT' : identical(bookOf(e), first) ? 'FIRST' : 'SECOND'} ${chain.join(' < ')}';
            roots.update(k, (v) => v + 1, ifAbsent: () => 1);
          }
          // ignore: avoid_print
          print('ROOTS frame $f (rebuilt ${rebuiltThisFrame.length}):');
          for (final r in roots.entries) {
            // ignore: avoid_print
            print('  ${r.value}x ${r.key}');
          }
        }
      }
      debugOnRebuildDirtyWidget = prev;
      // ignore: avoid_print
      print(report('DRAG 10 frames fresh=$fresh', counts));
      counts.clear();
      await gesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      // ignore: avoid_print
      print(report('DRAG END fresh=$fresh', counts));
      debugOnRebuildDirtyWidget = null;
    });
  }
}

/// אלמנט בתוך עוטף המדדים של טאב, לא כולל את תוכן הספר עצמו.
bool _isInsideTabWrapper(Element element) {
  if (element.widget is TextBookViewerBloc) return false;
  var inside = false;
  var reachedBook = false;
  element.visitAncestorElements((ancestor) {
    if (ancestor.widget is TextBookViewerBloc) {
      reachedBook = true;
      return false;
    }
    if (ancestor.widget.runtimeType.toString() == '_BackgroundTabMediaQuery') {
      inside = true;
      return false;
    }
    return true;
  });
  return inside && !reachedBook ||
      element.widget.runtimeType.toString() == '_BackgroundTabMediaQuery';
}

PageController pageController(WidgetTester tester) => tester
    .widget<PageView>(find.byKey(const ValueKey('normal_tab_view')))
    .controller!;

MediaQueryData bookMediaQuery(WidgetTester tester, TextBookTab tab) {
  final book = find.byWidgetPredicate(
    (widget) => widget is TextBookViewerBloc && identical(widget.tab, tab),
    skipOffstage: false,
  );
  final scaffold = find.descendant(
    of: book,
    matching: find.byType(Scaffold, skipOffstage: false),
  );
  return MediaQuery.of(tester.element(scaffold.first));
}

ThemeData bookTheme(WidgetTester tester, TextBookTab tab) {
  final book = find.byWidgetPredicate(
    (widget) => widget is TextBookViewerBloc && identical(widget.tab, tab),
    skipOffstage: false,
  );
  final scaffold = find.descendant(
    of: book,
    matching: find.byType(Scaffold, skipOffstage: false),
  );
  return Theme.of(tester.element(scaffold.first));
}

HorizontalDragGestureRecognizer desktopSwipe(WidgetTester tester) {
  final detector = tester.widget<RawGestureDetector>(
    find.byWidgetPredicate(
      (widget) => widget is RawGestureDetector && widget.child is PageView,
    ),
  );
  final factory = detector.gestures[TrackpadTabSwipeRecognizer]!;
  final recognizer = factory.constructor() as HorizontalDragGestureRecognizer;
  factory.initializer(recognizer);
  addTearDown(recognizer.dispose);
  return recognizer;
}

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

/// האם האלמנט שייך למסך ספר שבטאב שאינו הפעיל.
bool _isInsideBackgroundBook(Element element) {
  var insideBook = element.widget is TextBookViewerBloc;
  var background = false;
  element.visitAncestorElements((ancestor) {
    final widget = ancestor.widget;
    if (widget is TextBookViewerBloc) insideBook = true;
    if (widget is ExcludeFocus && widget.key is ObjectKey) {
      background = widget.excluding;
      return false;
    }
    return true;
  });
  return insideBook && background;
}

class _ReaderSettingsBloc extends StubSettingsBloc {
  void setFontSize(double size) => emit(state.copyWith(fontSize: size));
}

class _FakeHistoryBloc extends Bloc<HistoryEvent, HistoryState>
    implements HistoryBloc {
  _FakeHistoryBloc() : super(HistoryInitial()) {
    on<HistoryEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TextBookLoaded _loadedState(TextBook book, {bool pageShape = false}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: true,
    showPageShapeView: pageShape,
    content: [for (var i = 0; i < 100; i++) 'שורה $i'],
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

class _TestTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TestTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {
      if (event is UpdateFontSize && state is TextBookLoaded) {
        emit((state as TextBookLoaded).copyWith(fontSize: event.fontSize));
      }
    });
  }

  @override
  final TextBookRepository repository = _FakeTextBookRepository();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeTextBookRepository extends TextBookRepository {
  _FakeTextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<String> getBookContent(TextBook book) async => 'שורה א\nשורה ב';
}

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

class _ReadingNavigationBloc extends Bloc<NavigationEvent, NavigationState>
    implements NavigationBloc {
  _ReadingNavigationBloc()
    : super(const NavigationState(currentScreen: Screen.reading)) {
    on<NavigationEvent>((event, _) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
