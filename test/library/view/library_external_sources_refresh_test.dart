import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/models/library.dart';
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
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:provider/provider.dart';

import '../../helpers/memory_settings_cache.dart';

class _SettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _NavigationBloc extends MockBloc<NavigationEvent, NavigationState>
    implements NavigationBloc {}

class _UpdateBloc extends MockBloc<LibraryUpdateEvent, LibraryUpdateState>
    implements LibraryUpdateBloc {}

class _CalendarCubit extends Cubit<CalendarState> implements CalendarCubit {
  _CalendarCubit() : super(CalendarState.initial());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ReadyIndex extends Fake implements TantivyDataProvider {
  @override
  Future<bool> reopenIndex({bool force = false}) async => true;
}

class _Repository extends DataRepository {
  final otzar = <ExternalLibraryBook>[
    ExternalLibraryBook(title: 'קובץ חיצוני', id: 1, link: 'https://x'),
  ];
  final hebrew = <Book>[
    ExternalLibraryBook(title: 'חיבור חיצוני', id: 2, link: 'https://y'),
  ];

  @override
  Future<List<ExternalLibraryBook>> getOtzarBooks() async => otzar;

  @override
  Future<List<Book>> getHebrewBooks() async => hebrew;
}

const _query = 'חיצוני';

void main() {
  late TantivyDataProvider previousIndex;
  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    previousIndex = TantivyDataProvider.instance;
    TantivyDataProvider.instance = _ReadyIndex();
  });
  tearDown(() => TantivyDataProvider.instance = previousIndex);

  testWidgets(
    'מעבר מ"אל תציג" ל"הצג הכל" מרענן את החיפוש הפתוח (issue #8132)',
    (tester) async {
      final library = Library(categories: []);
      final local = TextBook(title: 'ספר מקומי');
      library.books.add(local);
      final repository = _Repository()
        ..library = Future.value(library)
        ..localHebrewBooks = Future.value(const []);
      final bloc = (await tester.runAsync(
        () async => LibraryBloc(repository: repository),
      ))!;
      final off = SettingsState.initial().copyWith(
        libraryViewMode: 'list',
        libraryShowPreview: false,
        showExternalBooks: false,
        showOtzarHachochma: false,
        showHebrewBooks: false,
      );
      final settingsStates = StreamController<SettingsState>.broadcast();
      final settings = _SettingsBloc();
      whenListen(settings, settingsStates.stream, initialState: off);
      final navigation = _NavigationBloc();
      whenListen(
        navigation,
        const Stream<NavigationState>.empty(),
        initialState: const NavigationState(currentScreen: Screen.library),
      );
      final update = _UpdateBloc();
      whenListen(
        update,
        const Stream<LibraryUpdateState>.empty(),
        initialState: const LibraryUpdateState(),
      );
      final calendar = _CalendarCubit();
      final focus = FocusRepository()..resetForTesting();
      focus.librarySearchController.text = _query;

      Future<void> settle() async {
        for (var i = 0; i < 20; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 50));
        }
      }

      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1200, 800);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppThemeData.light(
            ColorScheme.fromSeed(seedColor: Colors.blue),
            compactMenuMode: false,
          ),
          home: MultiProvider(
            providers: [
              Provider<FocusRepository>.value(value: focus),
              BlocProvider<LibraryBloc>.value(value: bloc),
              BlocProvider<SettingsBloc>.value(value: settings),
              BlocProvider<NavigationBloc>.value(value: navigation),
              BlocProvider<LibraryUpdateBloc>.value(value: update),
              BlocProvider<CalendarCubit>.value(value: calendar),
              BlocProvider<CustomFoldersBloc>(
                create: (_) => CustomFoldersBloc(addLibraryEvent: (_) {}),
              ),
            ],
            child: const SettingsTextScope(
              language: SettingsLanguage.hebrew,
              child: LibraryBrowser(),
            ),
          ),
        ),
      );
      await settle();
      bloc.emit(LibraryState(library: library, currentCategory: library));
      bloc.add(const UpdateSearchQuery(_query));
      bloc.add(const SearchBooks(showLocalHebrewBooks: false));
      await settle();
      expect(bloc.state.searchQuery, _query);
      expect(bloc.state.searchResults, isEmpty);

      // אותו רצף מצבים ש-ExternalCatalogSettingsHelper.updateExternalSourceMode
      // ('all') מייצר: שלושה אירועים נפרדים ל-SettingsBloc.
      var s = off.copyWith(showExternalBooks: true);
      settingsStates.add(s);
      await tester.pump();
      s = s.copyWith(showOtzarHachochma: true);
      settingsStates.add(s);
      await tester.pump();
      s = s.copyWith(showHebrewBooks: true);
      settingsStates.add(s);
      await tester.pump();
      await settle();

      expect(
        bloc.state.searchResults?.map((b) => b.title),
        containsAll(['קובץ חיצוני', 'חיבור חיצוני']),
      );
      expect(find.text('קובץ חיצוני'), findsWidgets);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() async {
        await bloc.close();
        await settingsStates.close();
        await settings.close();
        await navigation.close();
        await update.close();
        await calendar.close();
        repository.bookSearchWorkerForTesting.dispose();
      });
      focus.librarySearchController.clear();
      focus.resetForTesting();
    },
  );
}
