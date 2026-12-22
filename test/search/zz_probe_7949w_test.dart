import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:positioned_sliver_list/positioned_sliver_list.dart'
    show SuperListView;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/widgets/dialogs/app_dialog_frame.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/widgets/misc/middle_click_autoscroll.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';

class _MockHistoryBloc extends MockBloc<HistoryEvent, HistoryState>
    implements HistoryBloc {}

class _MockIndexingBloc extends MockBloc<IndexingEvent, IndexingState>
    implements IndexingBloc {}

class _MockNavigationBloc extends MockBloc<NavigationEvent, NavigationState>
    implements NavigationBloc {}

class _MockLibraryBloc extends MockBloc<LibraryEvent, LibraryState>
    implements LibraryBloc {}

Future<void> main() async {
  final engineReady = await tryInitSearchEngine();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  Future<void> pump(WidgetTester tester) async {
    final historyBloc = _MockHistoryBloc();
    final indexingBloc = _MockIndexingBloc();
    final navigationBloc = _MockNavigationBloc();
    final libraryBloc = _MockLibraryBloc();
    whenListen(historyBloc, const Stream<HistoryState>.empty(),
        initialState: HistoryLoaded(const []));
    whenListen(indexingBloc, const Stream<IndexingState>.empty(),
        initialState: IndexingInitial());
    whenListen(navigationBloc, const Stream<NavigationState>.empty(),
        initialState: const NavigationState(currentScreen: Screen.search));
    final category = Category(
      title: 'תורה',
      description: '',
      shortDescription: '',
      order: 0,
      subCategories: [],
      books: [TextBook(title: 'בראשית', categoryPath: '/תורה')],
      parent: null,
    );
    final library = Library(categories: [category]);
    category.parent = library;
    whenListen(libraryBloc, const Stream<LibraryState>.empty(),
        initialState: LibraryState(library: library));
    addTearDown(() async {
      await tester.binding.setSurfaceSize(null);
    });
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(useMaterial3: true),
      builder: (_, child) => MiddleClickAutoScroll(child: child!),
      home: MultiBlocProvider(
        providers: [
          BlocProvider<HistoryBloc>.value(value: historyBloc),
          BlocProvider<IndexingBloc>.value(value: indexingBloc),
          BlocProvider<NavigationBloc>.value(value: navigationBloc),
          BlocProvider<LibraryBloc>.value(value: libraryBloc),
        ],
        child: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider<HistoryBloc>.value(value: historyBloc),
                    BlocProvider<IndexingBloc>.value(value: indexingBloc),
                    BlocProvider<NavigationBloc>.value(value: navigationBloc),
                    BlocProvider<LibraryBloc>.value(value: libraryBloc),
                  ],
                  child: const Directionality(
                    textDirection: TextDirection.rtl,
                    child: SearchDialog(existingTab: null),
                  ),
                ),
              ),
              child: const Text('פתח'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('פתח'));
    await tester.pumpAndSettle();
  }

  final panel = find.byType(SuperListView);

  for (final where in ['distance', 'searchField']) {
    testWidgets('probe $where', (tester) async {
      await pump(tester);
      final scopeField = find.descendant(
          of: find.byType(SearchScopeMenuButton), matching: find.byType(TextField));
      await tester.tap(scopeField, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(panel, findsOneWidget, reason: 'menu opened');
      final dialogRect = tester.getRect(find.byType(SearchDialog));
      final scopeRect = tester.getRect(scopeField);
      final menuRect = tester.getRect(panel);
      // ignore: avoid_print
      print('dialog=$dialogRect scope=$scopeRect menu=$menuRect');
      Offset p;
      switch (where) {
        case 'dialogEmpty':
          p = Offset(dialogRect.left + 30, dialogRect.bottom - 120);
        case 'searchField':
          final f = find.byType(TextField).first;
          p = tester.getCenter(f);
        case 'title':
          p = Offset(dialogRect.center.dx, dialogRect.top + 30);
        case 'footer':
          p = Offset(dialogRect.center.dx, dialogRect.bottom - 30);
        case 'barrier':
          p = const Offset(5, 5);
        case 'frameTopLeft':
          final r = tester.getRect(find.byType(AppDialogFrame));
          p = r.topLeft + const Offset(12, 80);
        case 'frameBottomRight':
          final r = tester.getRect(find.byType(AppDialogFrame));
          p = r.bottomRight - const Offset(12, 90);
        case 'menuInside':
          p = menuRect.center;
        default:
          p = Offset(scopeRect.left - 200, scopeRect.center.dy);
      }
      final hits = tester.hitTestOnBinding(p).path.map((e) => e.target.runtimeType).take(8).toList();
      // ignore: avoid_print
      print('$where at $p hits $hits');
      await tester.tapAt(p, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('$where => menu ${panel.evaluate().isEmpty ? "CLOSED" : "OPEN"} dialog ${find.byType(SearchDialog).evaluate().isEmpty ? "GONE" : "SHOWN"}');
    }, skip: !engineReady, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }
}
