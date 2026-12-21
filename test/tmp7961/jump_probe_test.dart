import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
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
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/reading_position.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

/// מעבר לקטע הקודם בתצוגה המפוצלת לא מבטל את הבחירה של הקטע היעד
/// (issue #5904). visibleIndices מתעדכן באיחור (debounce), ולכן ברגע
/// הנחיתה הוא עוד לא כולל קטע שהיה מעל התצוגה.
final List<String> _lines = [
  for (var d = 0; d < 30; d++) ...[
    '<h2>דף $d</h2>',
    for (var i = 0; i < 6; i++)
      [for (var w = 0; w < 6; w++) 'מילה$d-$i-$w'].join(' '),
  ],
];

TextBookLoaded _state({int? selectedIndex, List<int> visible = const [0]}) =>
    TextBookLoaded(
      book: TextBook(title: 'ספר קטעים'),
      showLeftPane: false,
      content: _lines,
      fontSize: 18,
      showSplitView: true,
      activeCommentators: const [],
      commentatorGroups: const [],
      availableCommentators: const [],
      links: const [],
      linksByLine: const {},
      tableOfContents: const [],
      visibleIndices: visible,
      selectedIndex: selectedIndex,
      searchText: '',
    );

/// בלוק שרושם את אירועי הבחירה, ומעדכן את visibleIndices מהמיקום הנמדד
/// באיחור של 160ms, כמו ה-debounce של הבלוק האמיתי.
class _RecordingBloc extends EmittingStubTextBookBloc {
  _RecordingBloc(super.initialState) {
    on<UpdateSelectedIndex>((event, emit) {
      events.add(event);
      emit(_state(selectedIndex: event.index, visible: _loaded.visibleIndices));
    });
  }

  final List<UpdateSelectedIndex> events = [];
  Timer? _debounce;

  TextBookLoaded get _loaded => state as TextBookLoaded;

  void follow(ValueListenable<ReadingPosition?> position) {
    position.addListener(() {
      final measured = position.value;
      if (measured == null || measured.isTarget) return;
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 160), () {
        if (isClosed) return;
        emitState(
          _state(
            selectedIndex: _loaded.selectedIndex,
            visible: measured.visibleLines,
          ),
        );
      });
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final size in [const Size(1200, 900)]) {
    testWidgets('jump lands on target $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final initial = _state();
      final bloc = _RecordingBloc(initial);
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
              body: CombinedView(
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
      );
      await tester.pumpAndSettle();
      bloc.follow(tab.lines.position);
      for (final target in [7 * 10, 7 * 20 + 3]) {
        final nav = tab.lines.scrollToLine(
          target,
          alignment: target == 70 ? 0.35 : 0.05,
        );
        await tester.pumpAndSettle();
        await nav;
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pumpAndSettle();
        final pos = tab.lines.position.value!;
        final items = tab.lines.positionsListener.itemPositions.value.toList()
          ..sort((a, b) => a.index.compareTo(b.index));
        debugPrint(
          'TARGET $target size=$size top=${pos.topLine} isTarget=${pos.isTarget} vis=${pos.visibleLines}',
        );
        for (final p in items.take(8)) {
          debugPrint(
            '  item ${p.index} ${p.itemLeadingEdge.toStringAsFixed(3)}..${p.itemTrailingEdge.toStringAsFixed(3)}',
          );
        }
      }
    });
  }
}
