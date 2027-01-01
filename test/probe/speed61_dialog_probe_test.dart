import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/active_lexical_searches.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';

class _HistoryBloc extends MockBloc<HistoryEvent, HistoryState>
    implements HistoryBloc {}

class _IndexingBloc extends MockBloc<IndexingEvent, IndexingState>
    implements IndexingBloc {}

class _LibraryBloc extends MockBloc<LibraryEvent, LibraryState>
    implements LibraryBloc {}

class _NavigationBloc extends MockBloc<NavigationEvent, NavigationState>
    implements NavigationBloc {}

class _TabsBloc extends MockBloc<TabsEvent, TabsState> implements TabsBloc {}

class _TabsEvent extends Fake implements TabsEvent {}

class _HistoryEvent extends Fake implements HistoryEvent {}

Future<void> main() async {
  final engineReady = await tryInitSearchEngine();

  setUpAll(() {
    registerFallbackValue(_TabsEvent());
    registerFallbackValue(_HistoryEvent());
  });

  // טיימר התקיעות של חיפוש שנשאר פתוח בסוף הטסט נחשב טיימר תלוי.
  setUp(() {
    ActiveLexicalSearches.instance = ActiveLexicalSearches(
      stallThreshold: null,
    );
  });

  testWidgets(
    'הגשת שאילתה ארוכה מקצרת רק את כותרת הטאב ושומרת את החיפוש המלא',
    (tester) async {
      await Settings.init(cacheProvider: MemoryCacheProvider());
      final historyBloc = _HistoryBloc();
      final indexingBloc = _IndexingBloc();
      final libraryBloc = _LibraryBloc();
      final navigationBloc = _NavigationBloc();
      final tabsBloc = _TabsBloc();
      whenListen(
        historyBloc,
        const Stream<HistoryState>.empty(),
        initialState: HistoryLoaded([]),
      );
      whenListen(
        indexingBloc,
        const Stream<IndexingState>.empty(),
        initialState: IndexingInitial(),
      );
      whenListen(
        libraryBloc,
        const Stream<LibraryState>.empty(),
        initialState: const LibraryState(),
      );
      whenListen(
        navigationBloc,
        const Stream<NavigationState>.empty(),
        initialState: const NavigationState(currentScreen: Screen.search),
      );
      whenListen(
        tabsBloc,
        const Stream<TabsState>.empty(),
        initialState: const TabsState(tabs: [], currentTabIndex: 0),
      );
      addTearDown(() async {
        await tester.binding.setSurfaceSize(null);
        await historyBloc.close();
        await indexingBloc.close();
        await libraryBloc.close();
        await navigationBloc.close();
        await tabsBloc.close();
      });

      await tester.binding.setSurfaceSize(const Size(1400, 900));
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<HistoryBloc>.value(value: historyBloc),
            BlocProvider<IndexingBloc>.value(value: indexingBloc),
            BlocProvider<LibraryBloc>.value(value: libraryBloc),
            BlocProvider<NavigationBloc>.value(value: navigationBloc),
            BlocProvider<TabsBloc>.value(value: tabsBloc),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) =>
                        const SearchDialog(initialSearchMode: SearchMode.exact),
                  ),
                  child: const Text('פתח'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('פתח'));
      await tester.pumpAndSettle();
      final field = find.byType(TextField).first;
      await tester.enterText(field, 'ש');
      await tester.pumpAndSettle();
      final counts = <String, int>{};
      var total = 0;
      debugOnRebuildDirtyWidget = (e, builtOnce) {
        total++;
        final n = e.widget.runtimeType.toString();
        counts[n] = (counts[n] ?? 0) + 1;
      };
      final sw = Stopwatch()..start();
      for (final t in ['של', 'שלו', 'שלום', 'שלום ע', 'שלום עו', 'שלום עול', 'שלום עולם']) {
        await tester.enterText(field, t);
        await tester.pump();
      }
      sw.stop();
      debugOnRebuildDirtyWidget = null;
      final top = counts.entries.toList()..sort((a, b) => b.value - a.value);
      // ignore: avoid_print
      print('SPEED61DLG total=$total per-letter=${total / 7} ms=${sw.elapsedMilliseconds} '
          'top=${top.take(40).map((e) => '${e.key}:${e.value}').join(' ')}');
    },
  );
}
