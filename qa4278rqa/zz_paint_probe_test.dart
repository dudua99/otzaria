import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_text_book_bloc.dart';

import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

List<String> _content(int lineCount) =>
    List.generate(lineCount, (i) => List.filled(40, 'מילה$i').join(' '));

TextBookLoaded _loadedState(List<String> content) => TextBookLoaded(
  book: TextBook(title: 'ספר בדיקה'),
  showLeftPane: false,
  content: content,
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: false,
  activeCommentators: const [],
  commentatorGroups: const [],
  availableCommentators: const [],
  links: const [],
  visibleLinks: const [],
  linksByLine: const {},
  tableOfContents: const [],
  removeNikud: false,
  visibleIndices: const [0],
  selectedIndex: null,
  searchText: '',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  testWidgets(
    'בגלילה איטית כל שורות הקורא זזות יחד בפיקסלים שלמים (issue #4278)',
    (tester) async {
      const dpr = 1.25;
      tester.view.physicalSize = const Size(900 * dpr, 700 * dpr);
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.reset);

      final content = _content(200);
      final textBookBloc = StubTextBookBloc(_loadedState(content));
      final personalNotesBloc = StubPersonalNotesBloc(
        const PersonalNotesState.initial(),
      );
      final settingsBloc = StubSettingsBloc(SettingsState.initial());
      final tab = TextBookTab(book: TextBook(title: 'ספר בדיקה'), index: 0);
      addTearDown(textBookBloc.close);
      addTearDown(personalNotesBloc.close);
      addTearDown(settingsBloc.close);
      addTearDown(tab.dispose);

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('he', 'IL'),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('he', 'IL')],
          home: MultiBlocProvider(
            providers: [
              BlocProvider<TextBookBloc>.value(value: textBookBloc),
              BlocProvider<PersonalNotesBloc>.value(value: personalNotesBloc),
              BlocProvider<SettingsBloc>.value(value: settingsBloc),
            ],
            child: Scaffold(
              body: CombinedView(
                data: content,
                openBookCallback: (_) {},
                openLeftPaneTab: (_, {searchText}) {},
                textSize: 18,
                showCommentaryAsExpansionTiles: false,
                tab: tab,
                isPreviewMode: false,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final position = tester
          .state<ScrollableState>(
            find
                .descendant(
                  of: find.byType(ScrollablePositionedList),
                  matching: find.byType(Scrollable),
                )
                .first,
          )
          .position;
      position.jumpTo(200);
      await tester.pump();
      // אותן שורות לאורך כל הבדיקה; ההיסט זז בפחות משני פיקסלים.
      final viewport = tester.renderObject<RenderViewportBase>(
        find.descendant(of: find.byType(ScrollablePositionedList), matching: find.byType(Viewport)).first);
      bool under(RenderObject o) {
        RenderObject? p = o;
        while (p != null) { if (identical(p, viewport)) return true; p = p.parent; }
        return false;
      }
      for (final step in [0.1, 0.4, 1.0, 0.8]) {
        final painted = <String>[];
        debugOnProfilePaint = (o) { if (!under(o)) painted.add(o.runtimeType.toString() + (o.isRepaintBoundary ? '[B]' : '')); };
        position.jumpTo(position.pixels + step);
        await tester.pump();
        debugOnProfilePaint = null;
        // ignore: avoid_print
        print('STEP $step pixels=${position.pixels} outside-viewport painted=${painted.length}: ${painted.join(",")}');
      }
    },
  );
}
