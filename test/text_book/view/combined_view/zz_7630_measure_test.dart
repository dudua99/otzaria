import 'package:flutter/gestures.dart';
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
import 'package:otzaria/text_book/utils/reading_segment_navigation.dart';
import 'package:otzaria/text_book/utils/reading_segments.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/utils/reading_position.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/widgets/unloaded_paragraph_placeholder.dart';
import 'package:otzaria/tools/dictionary/widgets/laaz_commentary_subblock.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

/// #7630: ספר קצר עם שורות ארוכות (כמו משנה נדרים בדוח: 102 שורות, עד 1771
/// תווים), שרק תחילתו נטענה, בתצוגה רגילה (לא רציפה).
const _count = 102;
final List<String> _lines = [
  for (var i = 0; i < _count; i++)
    i % 10 == 0 ? '<h2>פרק ${i ~/ 10}</h2>' : List.filled(60, 'מילה$i').join(' '),
];

List<bool> _loaded(List<(int, int)> ranges) => [
  for (var i = 0; i < _count; i++) ranges.any((r) => i >= r.$1 && i <= r.$2),
];

TextBookLoaded _state(List<bool> loaded, {int version = 1}) => TextBookLoaded(
  book: _Book(),
  showLeftPane: false,
  content: [for (var i = 0; i < _count; i++) loaded[i] ? _lines[i] : ''],
  contentVersion: version,
  fontSize: 18,
  showSplitView: false,
  activeCommentators: const [],
  commentatorGroups: const [],
  availableCommentators: const [],
  links: const [],
  linksByLine: const {},
  tableOfContents: [TocEntry(text: 'משנה ברורה', index: 0)],
  visibleIndices: const [0],
  searchText: '',
  supportsContinuousReadingMode: true,
  continuousReadingMode: false,
  loadedLineFlags: loaded,
);

class _Book extends TextBook {
  _Book() : super(title: 'משנה ארוכה');
}

class _Bloc extends Bloc<TextBookEvent, TextBookState> implements TextBookBloc {
  _Bloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }
  void emitForTest(TextBookState state) => emit(state);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<(TextBookTab, _Bloc)> _mount(
  WidgetTester tester,
  TextBookLoaded initial,
) async {
  final bloc = _Bloc(initial);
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
            showCommentaryAsExpansionTiles: true,
            tab: tab,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (tab, bloc);
}

int _first(TextBookTab tab) => tab.lines.positionsListener.itemPositions.value
    .where((p) => p.itemTrailingEdge > 0)
    .map((p) => p.index)
    .reduce((a, b) => a < b ? a : b);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final kind in ['wheel', 'trackpad']) {
    testWidgets('גלילה קטנה אל אזור שלא נטען אינה מדלגת שורות רבות ($kind)', (
      tester,
    ) async {
      final (tab, bloc) = await _mount(tester, _state(_loaded([(0, 15)])));
      final center = tester.getCenter(find.byType(CombinedView));
      // גלילה עד סוף האזור הטעון.
      final view = tester.getSize(find.byType(CombinedView));
      Future<void> scrollBy(double dy) async {
        if (kind == 'wheel') {
          await tester.sendEventToBinding(
            PointerScrollEvent(position: center, scrollDelta: Offset(0, dy)),
          );
        } else {
          final pointer = TestPointer(1, PointerDeviceKind.trackpad);
          await tester.sendEventToBinding(pointer.panZoomStart(center));
          for (var i = 0; i < 10; i++) {
            await tester.sendEventToBinding(
              pointer.panZoomUpdate(center, pan: Offset(0, -dy * (i + 1) / 10)),
            );
            await tester.pump(const Duration(milliseconds: 8));
          }
          await tester.sendEventToBinding(pointer.panZoomEnd());
        }
        await tester.pumpAndSettle();
      }
      for (var i = 0; i < 40 && _first(tab) < 15; i++) {
        await scrollBy(view.height / 4);
      }
      final before = _first(tab);
      final lineHeight = tester
          .getSize(find.byWidgetPredicate((w) => w is ReaderLineBlock && w.lineIndex == before))
          .height;
      await scrollBy(400);
      final after = _first(tab);
      // ignore: avoid_print
      print('MEASURE kind=$kind view=$view firstBefore=$before lineH=$lineHeight firstAfter=$after');
      bloc.emitForTest(_state(_loaded([(0, _count - 1)]), version: 2));
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('MEASURE kind=$kind afterFullLoad first=${_first(tab)}');
      expect(after - before, lessThanOrEqualTo(2));
    });
  }
}
