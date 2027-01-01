import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/models/search_preview_target.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';

import '../test_helpers/memory_cache_provider.dart';

/// פתיחת התצוגה המקדימה וסגירתה מונפשות, ובכל פריים משתנה רוחב רשימת
/// התוצאות. רוחב חדש פורס מחדש את הכרטיסים, אבל אינו בונה אותם מחדש.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    registerFallbackValue(const SetCurrentTab(0));
  });


  for (final preview in [false, true]) {
  testWidgets('probe speed65 preview=$preview', (tester) async {
    const bookCount = 6;
    final library = Library(categories: const []);
    library.books.addAll([
      for (var i = 1; i <= bookCount; i++) TextBook(id: i, title: 'ספר $i'),
    ]);
    DataRepository.instance.library = Future.value(library);
    final previousFiles = FileSystemData.instance;
    FileSystemData.instance = _NoTanachFileSystem();
    addTearDown(() => FileSystemData.instance = previousFiles);
    final searchBloc = _StaticSearchBloc(
      SearchState(
        searchQuery: 'שלום',
        totalResults: bookCount,
        configuration: const SearchConfiguration(searchMode: SearchMode.exact),
        results: [
          for (var i = 1; i <= bookCount; i++)
            SearchResult(
              id: BigInt.from(i), title: 'ספר $i', reference: 'ספר $i, פרק א',
              text: 'שלום', segment: BigInt.from(i), isPdf: false,
              filePath: 'id:$i', mergedCount: 1, merged: const [],
              textStatus: TextStatus.ok, continuesToNextLine: false,
            ),
        ],
      ),
    );
    final settingsBloc = _MockSettingsBloc();
    whenListen(settingsBloc, const Stream<SettingsState>.empty(),
      initialState: SettingsState.initial().copyWith(searchShowPreview: preview));
    final tabsBloc = _MockTabsBloc();
    whenListen(tabsBloc, const Stream<TabsState>.empty(),
      initialState: const TabsState(tabs: [], currentTabIndex: 0));
    final events = <TabsEvent>[];
    when(() => tabsBloc.add(any())).thenAnswer((i) { events.add(i.positionalArguments.first as TabsEvent); });
    final searchingTab = SearchingTab('חיפוש', 'שלום', searchBloc: searchBloc);
    addTearDown(() async { searchingTab.dispose(); await settingsBloc.close(); });
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final ticker = ValueNotifier(true);
    await tester.pumpWidget(MaterialApp(home: MultiBlocProvider(providers: [
      BlocProvider<SearchBloc>.value(value: searchBloc),
      BlocProvider<SettingsBloc>.value(value: settingsBloc),
      BlocProvider<TabsBloc>.value(value: tabsBloc),
    ], child: Scaffold(body: ValueListenableBuilder<bool>(valueListenable: ticker, builder: (c, on, child) => TickerMode(enabled: on, child: child!), child: TantivySearchResults(tab: searchingTab, showPreviewPane: true))))));
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
    final counts = <String, int>{};
    final chainCounts = <String, int>{};
    var total = 0;
    final previous = debugOnRebuildDirtyWidget;
    debugOnRebuildDirtyWidget = (element, _) { total++; if (element.widget is AnimatedContainer || element.widget is ResizableDragHandle || element.widget is TweenAnimationBuilder<double>) { final chain = <String>[]; element.visitAncestorElements((a) { final t = a.widget.runtimeType.toString(); if (!t.startsWith('_') && chain.length < 14) chain.add(t); return chain.length < 14; }); chainCounts[chain.join('<')] = (chainCounts[chain.join('<')] ?? 0) + 1; } final n = element.widget.runtimeType.toString(); counts[n] = (counts[n] ?? 0) + 1; };
    addTearDown(() => debugOnRebuildDirtyWidget = previous);
    void report(String label) {
      final top = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
      // ignore: avoid_print
      print('P65 preview=$preview $label total=$total events=${events.map((e) => e.runtimeType).toList()} top=${top.take(12).map((e) => '${e.key}:${e.value}').join(', ')}');
      for (final e in chainCounts.entries) { print('  CH ${e.value} ${e.key}'); }
      chainCounts.clear(); counts.clear(); total = 0; events.clear();
    }
    Future<void> settle() async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
        await tester.pump(const Duration(milliseconds: 16));
      }
      for (var i = 0; i < 40; i++) { await tester.pump(const Duration(milliseconds: 16)); }
    }
    await tester.tap(find.byType(EngineResultCard).at(2));
    await settle();
    report('tap');
    if (preview) {
      await tester.tap(find.byType(EngineResultCard).at(2));
      await tester.pump(const Duration(milliseconds: 20));
      await tester.tap(find.byType(EngineResultCard).at(2));
      await settle();
      report('doubletap');
    }
    ticker.value = false;
    await settle();
    report('hide');
    ticker.value = true;
    await settle();
    report('show');
    await tester.tap(find.byType(EngineResultCard).at(3));
    await settle();
    report('tap2');
  });
  }
}

class _StaticSearchBloc extends SearchBloc {
  _StaticSearchBloc(SearchState initialSearchState) {
    emit(initialSearchState);
  }

  @override
  void add(SearchEvent event) {}
}

class _NoTanachFileSystem implements FileSystemData {
  @override
  Future<bool> isTanachBook(
    String title, {
    int? categoryId,
    String? fileType,
  }) async => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _MockTabsBloc extends MockBloc<TabsEvent, TabsState> implements TabsBloc {}
