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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_text_book_bloc.dart';

final List<String> _lines = [
  for (var i = 0; i < 1200; i++)
    'סימן $i ${List.filled(1 + (i * 7) % 23, 'מילה ארוכה בטקסט').join(' ')}',
];

TextBookLoaded _state() => TextBookLoaded(
  book: TextBook(title: 'ספר רוחב'),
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
  visibleIndices: const [0],
  searchText: '',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  Future<TextBookTab> mount(WidgetTester tester, ValueNotifier<double> width) async {
    final initial = _state();
    final bloc = EmittingStubTextBookBloc(initial);
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final settings = StubSettingsBloc(SettingsState.initial());
    final tab = TextBookTab(book: initial.book, index: 0);
    addTearDown(bloc.close);
    addTearDown(notes.close);
    addTearDown(settings.close);
    addTearDown(tab.dispose);
    await tester.binding.setSurfaceSize(const Size(1000, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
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
              valueListenable: width,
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
    return tab;
  }

  int top(TextBookTab tab) {
    final ps = tab.lines.positionsListener.itemPositions.value
        .where((p) => p.itemLeadingEdge >= 0 && p.itemLeadingEdge <= 1)
        .toList()
      ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
    return ps.first.index;
  }

  Future<void> wheel(WidgetTester tester, int ticks, {bool settle = true}) async {
    final center = tester.getCenter(find.byType(CombinedView));
    for (var i = 0; i < ticks; i++) {
      tester.binding.handlePointerEvent(
        PointerScrollEvent(
          position: center,
          scrollDelta: const Offset(0, 120),
          kind: PointerDeviceKind.mouse,
        ),
      );
      await tester.pump(const Duration(milliseconds: 16));
    }
    if (settle) {
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
    }
  }

  Future<void> animateWidth(WidgetTester tester, ValueNotifier<double> w, double to) async {
    final from = w.value;
    for (var f = 1; f <= 15; f++) {
      w.value = from + (to - from) * f / 15;
      await tester.pump(const Duration(milliseconds: 16));
    }
    await tester.pumpAndSettle();
  }

  for (final ticks in [40, 200, 600]) {
    for (final rest in [true, false]) {
      testWidgets('PROBE ticks=$ticks rest=$rest', (tester) async {
        final width = ValueNotifier<double>(1000);
        addTearDown(width.dispose);
        final tab = await mount(tester, width);
        await wheel(tester, ticks, settle: rest);
        final before = top(tab);
        await animateWidth(tester, width, 600);
        final after = top(tab);
        await animateWidth(tester, width, 1000);
        final back = top(tab);
        // ignore: avoid_print
        print('PROBE ticks=$ticks rest=$rest before=$before afterNarrow=$after afterWiden=$back');
      });
    }
  }
}
