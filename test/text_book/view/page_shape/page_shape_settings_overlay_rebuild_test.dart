import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/text_book/view/commentary_pane/reader_commentary_pane.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_navigation_bloc.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_tabs_bloc.dart';
import '../../../test_helpers/stub_text_book_bloc.dart';

/// פתיחה וסגירה של חלונית ההגדרות הצפה בונות רק אותה: הטקסט הראשי, טורי
/// המפרשים וחלונית הצד אינם תלויים בה.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const bookTitle = 'ספר בדיקה';

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  testWidgets('פתיחה וסגירה של הגדרות צורת הדף אינן בונות את כל המסך', (
    tester,
  ) async {
    final book = TextBook(title: bookTitle);
    final bloc = StubTextBookBloc(_loadedState(book));
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
    final openSettings = ValueNotifier<int>(0);
    final navigationBloc = StubNavigationBloc(
      const NavigationState(currentScreen: Screen.reading),
    );
    final tabsBloc = StubTabsBloc(
      const TabsState(tabs: [], currentTabIndex: 0).copyWith(tabs: [tab]),
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await navigationBloc.close();
      await tabsBloc.close();
      openSettings.dispose();
      tab.dispose();
    });

    await _pumpWithBlocs(
      tester,
      bloc,
      PageShapeScreen(
        openBookCallback: (_) {},
        tab: tab,
        openSettingsNotifier: openSettings,
      ),
      extraProviders: [
        BlocProvider<NavigationBloc>.value(value: navigationBloc),
        BlocProvider<TabsBloc>.value(value: tabsBloc),
      ],
    );
    expect(find.byType(PageShapeSettingsPanel), findsNothing);

    final builds = <Type, int>{};
    debugOnRebuildDirtyWidget = (element, _) {
      final type = element.widget.runtimeType;
      if (type == PageShapeScreen ||
          type == ReaderCommentaryPane ||
          type == SimpleTextViewer) {
        builds[type] = (builds[type] ?? 0) + 1;
      }
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    openSettings.value++;
    await tester.pumpAndSettle();
    expect(find.byType(PageShapeSettingsPanel), findsOneWidget);
    final firstPanel = tester.state(find.byType(PageShapeSettingsPanel));

    openSettings.value++;
    await tester.pumpAndSettle();
    expect(find.byType(PageShapeSettingsPanel), findsNothing);

    // פתיחה נוספת בונה חלונית חדשה, כמו קודם.
    openSettings.value++;
    await tester.pumpAndSettle();
    expect(find.byType(PageShapeSettingsPanel), findsOneWidget);
    expect(
      tester.state(find.byType(PageShapeSettingsPanel)),
      isNot(same(firstPanel)),
    );
    debugOnRebuildDirtyWidget = null;

    expect(builds, isEmpty);
  });
}

Future<void> _pumpWithBlocs(
  WidgetTester tester,
  StubTextBookBloc bloc,
  Widget child, {
  List<BlocProvider> extraProviders = const [],
}) async {
  final notesBloc = StubPersonalNotesBloc(const PersonalNotesState.initial());
  final settingsBloc = StubSettingsBloc(SettingsState.initial());
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await bloc.close();
    await notesBloc.close();
    await settingsBloc.close();
  });
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: bloc),
            BlocProvider<PersonalNotesBloc>.value(value: notesBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
            ...extraProviders,
          ],
          child: child,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

TextBookLoaded _loadedState(TextBook book) => TextBookLoaded(
  book: book,
  showLeftPane: false,
  content: const ['שורה א', 'שורה ב'],
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: true,
  activeCommentators: const [],
  commentatorGroups: const [],
  availableCommentators: const [],
  links: const <Link>[],
  visibleLinks: const <Link>[],
  linksByLine: const {},
  tableOfContents: const [],
  removeNikud: false,
  visibleIndices: const [0, 1],
  selectedIndex: 0,
  selectedIndices: const {0},
  searchText: '',
);
