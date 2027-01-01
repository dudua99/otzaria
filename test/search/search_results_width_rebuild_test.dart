import 'package:bloc_test/bloc_test.dart';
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
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';

import '../test_helpers/memory_cache_provider.dart';

/// שינוי רוחב של רשימת התוצאות (פתיחת התצוגה המקדימה וסגירתה מונפשות,
/// וגרירת הגבול שלה) פורס מחדש את הכרטיסים, אבל אינו בונה אותם מחדש בכל
/// פריים.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  testWidgets('שינוי רוחב הרשימה אינו בונה מחדש את כרטיסי התוצאות', (
    tester,
  ) async {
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
              id: BigInt.from(i),
              title: 'ספר $i',
              reference: 'ספר $i, פרק א',
              text: 'שלום',
              segment: BigInt.from(i),
              isPdf: false,
              filePath: 'id:$i',
              mergedCount: 1,
              merged: const [],
              textStatus: TextStatus.ok,
              continuesToNextLine: false,
            ),
        ],
      ),
    );
    final settingsBloc = _MockSettingsBloc();
    whenListen(
      settingsBloc,
      const Stream<SettingsState>.empty(),
      initialState: SettingsState.initial(),
    );
    final searchingTab = SearchingTab('חיפוש', 'שלום', searchBloc: searchBloc);
    addTearDown(() async {
      searchingTab.dispose();
      await settingsBloc.close();
    });

    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final width = ValueNotifier<double>(1200);
    addTearDown(width.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: MultiBlocProvider(
          providers: [
            BlocProvider<SearchBloc>.value(value: searchBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
          ],
          child: Scaffold(
            body: ValueListenableBuilder<double>(
              valueListenable: width,
              builder: (context, value, child) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(width: value, child: child),
              ),
              child: TantivySearchResults(tab: searchingTab),
            ),
          ),
        ),
      ),
    );
    // הטעינות האסינכרוניות של כל ספר מסתיימות.
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    expect(find.byType(EngineResultCard), findsNWidgets(bookCount));

    var cardBuilds = 0;
    final previous = debugOnRebuildDirtyWidget;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is EngineResultCard) cardBuilds++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = previous);

    // שנים-עשר פריימים של אנימציית החלונית: הרשימה מצטמצמת ואז חוזרת.
    for (var frame = 1; frame <= 12; frame++) {
      width.value = 1200 - frame * 40.0;
      await tester.pump();
    }
    for (var frame = 1; frame <= 12; frame++) {
      width.value = 720 + frame * 40.0;
      await tester.pump();
    }

    expect(
      tester.getSize(find.byType(TantivySearchResults)).width,
      1200,
      reason: 'הרשימה אכן חזרה לרוחב המלא',
    );
    expect(
      cardBuilds,
      0,
      reason: 'רוחב חדש דורש פריסה מחדש של הכרטיסים, לא בנייה שלהם',
    );
  });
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
