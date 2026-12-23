// #7050: בכל פתיחה הספרים "נטענים פעמיים" — השלב השני של היברובוקס המקומי
// (ExternalBooksChanged אחרי deferHebrewBooks) מחליף את העץ בעותק חדש.
import 'dart:async';
import 'dart:convert';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FontLoader, rootBundle;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/library/models/library_navigation_history.dart';
import 'package:otzaria/library/services/hebrew_books_tree_merge.dart';
import 'package:otzaria/library/view/library_browser.dart';
import 'package:otzaria/library_update/bloc/library_update_bloc.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/theme/app_seed_colors.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/memory_cache_provider.dart';

class _MockLibraryBloc extends MockBloc<LibraryEvent, LibraryState>
    implements LibraryBloc {
  @override
  final navigationHistory = LibraryNavigationHistory();
}

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _MockNavigationBloc extends MockBloc<NavigationEvent, NavigationState>
    implements NavigationBloc {}

class _MockLibraryUpdateBloc
    extends MockBloc<LibraryUpdateEvent, LibraryUpdateState>
    implements LibraryUpdateBloc {}

class _StubCalendarCubit extends Cubit<CalendarState> implements CalendarCubit {
  _StubCalendarCubit(super.initialState);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// עץ של שלב א' (בלי היברובוקס): מספיק מדפים כדי שהרשת תיגלל.
Library _officialLibrary() {
  final library = Library(categories: []);
  for (var i = 0; i < 60; i++) {
    final category = Category(
      title: 'מדף $i',
      description: '',
      shortDescription: '',
      order: i,
      subCategories: [],
      books: [],
      parent: library,
      isOfficial: true,
    );
    category.books.add(
      TextBook(title: 'ספר $i', category: category, topics: ''),
    );
    library.subCategories.add(category);
  }
  return library;
}

/// מציג את LibraryBrowser על [library] במצב תצוגה [viewMode]; מצבים חדשים
/// של הספרייה נשלחים דרך ה-StreamController המוחזר.
Future<StreamController<LibraryState>> _pumpLibrary(
  WidgetTester tester,
  Library library,
  String viewMode,
) async {
  final libraryStates = StreamController<LibraryState>();
  final libraryBloc = _MockLibraryBloc();
  final settingsBloc = _MockSettingsBloc();
  final navigationBloc = _MockNavigationBloc();
  final libraryUpdateBloc = _MockLibraryUpdateBloc();
  final calendarCubit = _StubCalendarCubit(CalendarState.initial());
  final foldersBloc = CustomFoldersBloc(
    addLibraryEvent: (_) {},
    loadFolders: () => const [],
  );
  whenListen(
    libraryBloc,
    libraryStates.stream,
    initialState: LibraryState(
      library: library,
      currentCategory: library,
    ),
  );
  whenListen(
    settingsBloc,
    const Stream<SettingsState>.empty(),
    initialState: SettingsState.initial().copyWith(
      libraryShowPreview: false,
      libraryViewMode: viewMode,
      hebrewBooksPath: 'C:/hebrewbooks',
    ),
  );
  whenListen(
    navigationBloc,
    const Stream<NavigationState>.empty(),
    initialState: const NavigationState(currentScreen: Screen.library),
  );
  whenListen(
    libraryUpdateBloc,
    const Stream<LibraryUpdateState>.empty(),
    initialState: const LibraryUpdateState(),
  );
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(1200, 900);
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    tester.view.reset();
    await foldersBloc.close();
    await libraryStates.close();
    await libraryBloc.close();
    await settingsBloc.close();
    await navigationBloc.close();
    await libraryUpdateBloc.close();
    await calendarCubit.close();
  });

  final theme =
      AppThemeData.light(
        AppThemeData.createColorScheme(
          AppSeedColors.blue,
          Brightness.light,
        ),
        compactMenuMode: false,
        variant: AppThemeVariant.ofSeed(AppSeedColors.blue),
      ).copyWith(
        textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Rubik'),
      );
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: navigatorKey,
      locale: const Locale('he', 'IL'),
      supportedLocales: const [Locale('he', 'IL')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: theme,
      home: MultiProvider(
        providers: [
          Provider<FocusRepository>.value(value: FocusRepository()),
          BlocProvider<LibraryBloc>.value(value: libraryBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
          BlocProvider<NavigationBloc>.value(value: navigationBloc),
          BlocProvider<LibraryUpdateBloc>.value(value: libraryUpdateBloc),
          BlocProvider<CalendarCubit>.value(value: calendarCubit),
          BlocProvider<CustomFoldersBloc>.value(value: foldersBloc),
        ],
        child: const Scaffold(body: LibraryBrowser()),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  tester.takeException();

  return libraryStates;
}

void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final entry in manifest.cast<Map<String, dynamic>>()) {
      final family = entry['family'] as String;
      if (family == 'Rubik' ||
          family.contains('FluentSystemIcons') ||
          family.contains('OtzariaIcons')) {
        final loader = FontLoader(family);
        for (final font in (entry['fonts'] as List).cast<Map>()) {
          loader.addFont(rootBundle.load(font['asset'] as String));
        }
        await loader.load();
      }
    }
  });

  for (final viewMode in ['grid', 'list']) {
    testWidgets(
      'שלב היברובוקס השני אינו בונה מחדש את התצוגה ואינו מזיז את הגלילה '
      '($viewMode)',
      (tester) async {
        final library = _officialLibrary();
        final libraryStates = await _pumpLibrary(tester, library, viewMode);
        final scrollable = find
            .descendant(
              of: find.byType(LibraryBrowser),
              matching: find.byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              ),
            )
            .first;
        final position = tester.state<ScrollableState>(scrollable).position;
        position.jumpTo(300);
        await tester.pump();
        final card = find.text('מדף 10');
        expect(card, findsWidgets);
        final cardElement = tester.element(card.first);
        final scrollState = tester.state<ScrollableState>(scrollable);

        // שלב ב': אותו עץ + ספר מהתיקייה המקומית (כמו _rebuildVisibleTree).
        final merged = mergeHebrewBooksIntoLibrary(library, [
          PdfBook(
            id: 1,
            title: 'ספר מהיברובוקס',
            path: 'C:/hebrewbooks/1.pdf',
            externalLibraryId: 'hb:1',
          ),
        ], const {});
        expect(identical(merged, library), isFalse);
        libraryStates.add(
          LibraryState(library: merged, currentCategory: merged),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(
          tester.state<ScrollableState>(scrollable),
          same(scrollState),
          reason: 'רשימת המדפים נבנתה מחדש',
        );
        expect(
          tester.state<ScrollableState>(scrollable).position.pixels,
          300,
          reason: 'הגלילה קפצה',
        );
        expect(
          tester.element(card.first),
          same(cardElement),
          reason: 'כרטיסי המדפים נוצרו מחדש',
        );
        await tester.pump(const Duration(seconds: 10));
      },
    );
  }

  // QA ל-#7050: רשת תוצאות החיפוש ורשת המדפים הן גלילות נפרדות. אם שתיהן
  // ממופתחות באותו PageStorageKey (נתיב הקטגוריה), התוצאות נפתחות בגלילה
  // שנשמרה ברשת המדפים.
  testWidgets('רשת תוצאות החיפוש אינה יורשת את גלילת רשת המדפים', (
    tester,
  ) async {
    final library = _officialLibrary();
    final libraryStates = await _pumpLibrary(tester, library, 'grid');
    Finder scrollable() => find
        .descendant(
          of: find.byType(LibraryBrowser),
          matching: find.byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          ),
        )
        .first;
    final gridState = tester.state<ScrollableState>(scrollable());
    gridState.position.jumpTo(300);
    await tester.pump();

    libraryStates.add(
      LibraryState(
        library: library,
        currentCategory: library,
        searchQuery: 'ספר',
        searchResults: [for (final c in library.subCategories) ...c.books],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    tester.takeException();

    final resultsState = tester.state<ScrollableState>(scrollable());
    expect(resultsState, isNot(same(gridState)));
    expect(
      resultsState.position.pixels,
      0,
      reason: 'רשת התוצאות ירשה את גלילת רשת המדפים',
    );
    await tester.pump(const Duration(seconds: 10));
  });
}
