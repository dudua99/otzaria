import 'dart:io';

import 'package:flutter/material.dart';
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

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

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
    'fling',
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
      final boxes = [
        for (final element in find.byType(SmartTextWidget).evaluate().take(4))
          element.renderObject! as RenderBox,
      ];
      // what the engine shows: each line's top rounded to a whole physical px
      List<int> shown() => [
        for (final box in boxes) (box.localToGlobal(Offset.zero).dy * dpr).round(),
      ];
      var last = shown();
      var frames = 0, split = 0, moved = 0;
      final deltas = <int, int>{};
      (position as ScrollPositionWithSingleContext).goBallistic(double.parse(Platform.environment["QA_V"] ?? "300"));
      for (var f = 0; f < 150; f++) {
        await tester.pump(const Duration(milliseconds: 16));
        final now = shown();
        final d = [for (var i = 0; i < 4; i++) last[i] - now[i]];
        frames++;
        if (d.toSet().length > 1) {
          split++;
          File(Platform.environment['QA_OUT'] ?? '/tmp/fling.txt').writeAsStringSync(
            'split frame $f d=$d raw=${[for (final b in boxes) (b.localToGlobal(Offset.zero).dy * dpr).toStringAsFixed(4)]} px=${position.pixels}\n',
            mode: FileMode.append,
          );
        }
        if (d.any((x) => x != 0)) moved++;
        deltas[d.first] = (deltas[d.first] ?? 0) + 1;
        last = now;
      }
      File(Platform.environment['QA_OUT'] ?? '/tmp/fling.txt').writeAsStringSync(
        'frames $frames moved $moved split $split deltas-of-line0 $deltas pixels ${position.pixels}\n',
        mode: FileMode.append,
      );
    },
  );
}
