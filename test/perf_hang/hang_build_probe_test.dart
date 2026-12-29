import 'dart:async';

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
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/widgets/unloaded_paragraph_placeholder.dart';

import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';

import '../test_helpers/stub_navigation_bloc.dart';
import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// ספר בצורת משנה ברורה: 18 אלף שורות, כותרת סימן כל 10 שורות, TOC של
/// רשומה אחת, ורק תחילתו נטענה כשקופצים רחוק.
const _count = int.fromEnvironment('HB_COUNT', defaultValue: 4507);
const _target = int.fromEnvironment('HB_TARGET', defaultValue: 3900);
final List<String> _lines = [
  for (var i = 0; i < _count; i++)
    i % 10 == 0
        ? '<h2>סימן ${i ~/ 10}</h2>'
        : '(א) היה קורא - ה"ה לד"ת שאם היה עוסק בתורה ונכנס לבית הכנסת '
              'ומצא צבור שקורין ק"ש צריך לקרות עמהם פסוק ראשון $i',
];

List<bool> _loaded(List<(int, int)> ranges) => [
  for (var i = 0; i < _count; i++) ranges.any((r) => i >= r.$1 && i <= r.$2),
];

TextBookLoaded _state(
  List<bool> loaded, {
  int version = 1,
  bool continuous = false,
  bool pageShape = false,
}) => TextBookLoaded(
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
  continuousReadingMode: continuous,
  showPageShapeView: pageShape,
  loadedLineFlags: loaded,
);

class _Book extends TextBook {
  _Book() : super(title: 'ספר שורות לא טעונות');
}

class _Bloc extends Bloc<TextBookEvent, TextBookState> implements TextBookBloc {
  _Bloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }
  void emitForTest(TextBookState state) => emit(state);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<(TextBookTab, _Bloc)> _mountPage(
  WidgetTester tester,
  TextBookLoaded initial,
) async {
  final bloc = _Bloc(initial);
  final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
  final settings = StubSettingsBloc(SettingsState.initial());
  // מסך שאינו הקריאה: התצוגה לא מבקשת פוקוס ואינה נזקקת ל-TabsBloc.
  final navigation = StubNavigationBloc(
    const NavigationState(currentScreen: Screen.settings),
  );
  final tab = TextBookTab(book: initial.book, index: 0);
  addTearDown(bloc.close);
  addTearDown(notes.close);
  addTearDown(settings.close);
  addTearDown(navigation.close);
  addTearDown(tab.dispose);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('he', 'IL'),
      home: MultiBlocProvider(
        providers: [
          BlocProvider<TextBookBloc>.value(value: bloc),
          BlocProvider<PersonalNotesBloc>.value(value: notes),
          BlocProvider<SettingsBloc>.value(value: settings),
          BlocProvider<NavigationBloc>.value(value: navigation),
        ],
        child: Scaffold(
          body: BlocBuilder<TextBookBloc, TextBookState>(
            builder: (context, state) => SimpleTextViewer(
              content: (state as TextBookLoaded).content,
              fontSize: 18,
              openBookCallback: (_) {},
              isMainText: true,
              lines: tab.lines,
              tab: tab,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (tab, bloc);
}

Future<(TextBookTab, _Bloc)> _mountCombinedFirstFrame(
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
  return (tab, bloc);
}

/// כל ה-Element שבעץ עכשיו.
Set<Element> _elements() {
  final out = <Element>{};
  void visit(Element e) {
    out.add(e);
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  return out;
}

/// כמה Element חדשים הורכבו וכמה פורקו בפריים אחד.
Future<(int, int)> _frame(
  WidgetTester tester,
  FutureOr<void> Function() act,
) async {
  final before = _elements();
  final sw = Stopwatch()..start();
  await act();
  await tester.pump();
  sw.stop();
  final after = _elements();
  final mounted = after.difference(before).length;
  final unmounted = before.difference(after).length;
  _times.add(sw.elapsedMicroseconds);
  return (mounted, unmounted);
}

final _times = <int>[];

void _report(String name, (int, int) frame) {
  // ignore: avoid_print
  print(
    'HB\t$name\tmounted=${frame.$1}\tunmounted=${frame.$2}\titems=${_builtItems()}\tus=${_times.last}',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final continuous in [false, true]) {
    final mode = continuous ? 'continuous' : 'regular';
    testWidgets('$mode: first frame + far jump into unloaded', (tester) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late TextBookTab tab;
      final open = await _frame(tester, () async {
        (tab, _) = await _mountCombinedFirstFrame(
          tester,
          _state(_loaded([(0, 300)]), continuous: continuous),
        );
      });
      _report('$mode open', open);
      await tester.pumpAndSettle();
      final jump = await _frame(tester, () {
        unawaited(tab.lines.jumpToLine(_target));
      });
      _report('$mode far-jump', jump);
      await tester.pumpAndSettle();
      final back = await _frame(tester, () {
        unawaited(tab.lines.jumpToLine(10));
      });
      _report('$mode jump-back', back);
      await tester.pumpAndSettle();
      final close = await _frame(
        tester,
        () => tester.pumpWidget(const SizedBox()),
      );
      _report('$mode close', close);
    });
  }

  testWidgets('page shape: first frame + far jump into unloaded', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (tab, _) = await _mountPage(
      tester,
      _state(_loaded([(0, 300)]), pageShape: true),
    );
    final jump = await _frame(tester, () {
      unawaited(tab.lines.jumpToLine(_target));
    });
    _report('pageshape far-jump', jump);
    await tester.pumpAndSettle();
    final close = await _frame(
      tester,
      () => tester.pumpWidget(const SizedBox()),
    );
    _report('pageshape close', close);
  });
}

int _builtItems() =>
    find.byType(ReaderLineBlock, skipOffstage: false).evaluate().length +
    find
        .byType(UnloadedParagraphPlaceholder, skipOffstage: false)
        .evaluate()
        .length;
