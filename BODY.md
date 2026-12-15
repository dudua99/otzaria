# #7385 — אין תיקון: הנתונים מהדוח אינם מכריעים

פרטים ב-VERDICT.md. בדיקת המדידה ששימשה (לא נדחפה לענף):

```dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/utils/tab_swipe_log.dart';
import 'package:otzaria/tabs/view/tab_swipe_detector.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_navigation_bloc.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_tabs_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

/// החלקה בשתי אצבעות בלוח מגע מעל צורת הדף (issue #7385): נתוני הדוח —
/// 723 פיקסלים לרוחב בכ-25 אירועים, והדף זז רק 0.28 עמוד במהירות 0.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const bookTitle = 'ספר בדיקה';

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      'page_shape_book_$bookTitle',
      'left|null||right|null||bottom|null||bottomRight|null',
    );
  });

  for (final pageShape in [false, true]) {
    testWidgets('measure ${pageShape ? 'pageShape' : 'plain'}', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final book = TextBook(title: bookTitle);
      final textBookBloc = StubTextBookBloc(_loadedState(book));
      final personalNotesBloc = StubPersonalNotesBloc(
        const PersonalNotesState.initial(),
      );
      final settingsBloc = StubSettingsBloc(SettingsState.initial());
      final tab = TextBookTab(book: book, index: 0, blocOverride: textBookBloc);
      final other = TextBookTab(book: TextBook(title: 'ב'), index: 0);
      final navigationBloc = StubNavigationBloc(
        const NavigationState(currentScreen: Screen.reading),
      );
      final tabsBloc = StubTabsBloc(
        const TabsState(tabs: [], currentTabIndex: 0).copyWith(
          tabs: [tab, other],
        ),
      );
      final controller = PageController();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
        controller.dispose();
        await textBookBloc.close();
        await personalNotesBloc.close();
        await settingsBloc.close();
        await navigationBloc.close();
        await tabsBloc.close();
        tab.dispose();
        other.dispose();
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: MultiBlocProvider(
                providers: [
                  BlocProvider<TextBookBloc>.value(value: textBookBloc),
                  BlocProvider<PersonalNotesBloc>.value(
                    value: personalNotesBloc,
                  ),
                  BlocProvider<SettingsBloc>.value(value: settingsBloc),
                  BlocProvider<NavigationBloc>.value(value: navigationBloc),
                  BlocProvider<TabsBloc>.value(value: tabsBloc),
                ],
                child: TabSwipeDetector(
                  controller: controller,
                  onActiveChanged: (_) {},
                  child: PageView(
                    controller: controller,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      pageShape
                          ? PageShapeScreen(openBookCallback: (_) {}, tab: tab)
                          : const SizedBox.expand(),
                      const SizedBox.expand(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final center = tester.getCenter(find.byType(PageView));
      final gesture = await tester.createGesture(
        kind: PointerDeviceKind.trackpad,
      );
      await gesture.panZoomStart(center, timeStamp: Duration.zero);
      const steps = 25;
      final pages = <double>[];
      for (var i = 1; i <= steps; i++) {
        await gesture.panZoomUpdate(
          center,
          pan: Offset(723 * i / steps, 39 * i / steps),
          timeStamp: Duration(milliseconds: i * 15),
        );
        await tester.pump(const Duration(milliseconds: 15));
        pages.add(controller.page!);
      }
      await gesture.panZoomEnd(
        timeStamp: const Duration(milliseconds: (steps + 1) * 15),
      );
      // ignore: avoid_print
      print('pageShape=$pageShape pages=${pages.map((p) => p.toStringAsFixed(3)).join(' ')}');
      // ignore: avoid_print
      print('log=${TabSwipeLog.of(tabsBloc)}');
      await tester.pumpAndSettle();
    });
  }
}

TextBookLoaded _loadedState(TextBook book) => TextBookLoaded(
  book: book,
  showLeftPane: false,
  content: [for (var i = 0; i < 300; i++) 'שורה $i ' * 30],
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
  removePunctuation: false,
  visibleIndices: const [0],
  selectedIndex: 0,
  searchText: '',
  searchMode: SearchMode.exact,
);
```
