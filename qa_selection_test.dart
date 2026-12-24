import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:positioned_sliver_list/positioned_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/widgets/smart_text/smart_text.dart';
import 'package:otzaria/text_book/view/selection/drag_preserving_selection.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

/// בחירת שורה בקורא בונה מחדש רק את הפריטים שהבחירה בהם השתנתה, ולא את כל
/// השורות הגלויות (perf2, Refs #1692).
final List<String> _lines = [
  for (var i = 0; i < 100; i++) 'שורה $i בספר הבדיקה',
];

TextBookLoaded _state({bool showLeftPane = false, int? highlightedLine}) =>
    TextBookLoaded(
      book: TextBook(title: 'ספר חלונית'),
      showLeftPane: showLeftPane,
      content: _lines,
      fontSize: 18,
      showSplitView: true,
      activeCommentators: const [],
      commentatorGroups: const [],
      availableCommentators: const [],
      links: const [],
      linksByLine: const {},
      tableOfContents: const [],
      visibleIndices: const [0],
      highlightedLine: highlightedLine,
      searchText: '',
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  Future<EmittingStubTextBookBloc> mount(
    WidgetTester tester, {
    TextBookLoaded? state,
    ValueNotifier<double>? width,
  }) async {
    final initial = state ?? _state();
    final bloc = EmittingStubTextBookBloc(initial);
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final settings = StubSettingsBloc(SettingsState.initial());
    final tab = TextBookTab(book: initial.book, index: 0);
    addTearDown(bloc.close);
    addTearDown(notes.close);
    addTearDown(settings.close);
    addTearDown(tab.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: bloc),
            BlocProvider<PersonalNotesBloc>.value(value: notes),
            BlocProvider<SettingsBloc>.value(value: settings),
          ],
          child: Scaffold(
            body: ValueListenableBuilder<double>(
              valueListenable: width ?? ValueNotifier(800),
              builder: (_, w, child) => Align(
                alignment: Alignment.topRight,
                child: SizedBox(width: w, child: child),
              ),
              child: CombinedView(
                data: initial.content,
                openBookCallback: (_) {},
                openLeftPaneTab: (_, {searchText}) {},
                textSize: 18,
                showCommentaryAsExpansionTiles: false,
                tab: tab,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return bloc;
  }

  /// ההחלפה מגיעה לקורא בפריים שאחרי ה-emit.
  Future<void> emit(
    WidgetTester tester,
    EmittingStubTextBookBloc bloc,
    TextBookLoaded state,
  ) async {
    bloc.emitState(state);
    await tester.pump();
    await tester.pump();
  }

  /// מספר בניות [SmartTextWidget] בזמן [body].
  Future<int> countLineBuilds(Future<void> Function() body) async {
    var builds = 0;
    final previous = debugOnRebuildDirtyWidget;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is SmartTextWidget) builds++;
    };
    try {
      await body();
    } finally {
      debugOnRebuildDirtyWidget = previous;
    }
    return builds;
  }


  String selected(WidgetTester tester) {
    final ctx = tester.element(find.byType(SuperSliverList).first);
    final reg = SelectionContainer.maybeOf(ctx)!
        as MultiSelectableSelectionContainerDelegate;
    return reg.selectables
        .map((s) => s.getSelectedContent()?.plainText ?? '')
        .join('|');
  }

  for (final mode in ['none', 'pane', 'pane+width', 'pane+width+close']) {
    testWidgets('QA select $mode', (tester) async {
      final width = ValueNotifier<double>(800);
      addTearDown(width.dispose);
      final bloc = await mount(tester, width: width);
      Rect r(String t) => tester.getRect(find.textContaining(t, findRichText: true).first);
      final a = r('שורה 3 '), b = r('שורה 6 ');
      await tester.tapAt(a.center, kind: PointerDeviceKind.mouse);
      await tester.pump(const Duration(milliseconds: 400));
      final region = tester.state<SelectionAreaState>(find.byType(DragPreservingSelectionArea).first).selectableRegion;
      region.selectAll(SelectionChangedCause.keyboard);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      // ignore: unused_local_variable
      final unused = b;
      final s0 = selected(tester);
      if (mode != 'none') {
        await emit(tester, bloc, _state(showLeftPane: true));
        if (mode.contains('width')) { width.value = 520; await tester.pump(); await tester.pump(); }
        if (mode.contains('close')) { await emit(tester, bloc, _state()); width.value = 800; await tester.pump(); await tester.pump(); }
      }
      await tester.pump(const Duration(milliseconds: 500));
      final s1 = selected(tester);
      String? copied;
      final prevPrint = debugPrint;
      debugPrint = (String? m, {int? wrapWidth}) {
        if (m != null && m.startsWith('_copyFormattedText called with: ')) copied = m;
      };
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      debugPrint = prevPrint;
      // ignore: avoid_print
      print('QA select $mode: before=${s0.length} after=${s1.length} same=${s0 == s1} copy=${copied?.length} copyHash=${copied.hashCode} selHash=${s1.hashCode}');
      await tester.pumpAndSettle();
    });
  }
}
