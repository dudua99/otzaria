import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_event.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_list_screen.dart';
import 'package:otzaria/text_book/view/splited_view/splited_view_screen.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:otzaria/tour/bloc/tour_state.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/utils/navigation/talmud_bavli_open_format.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/navigation/panel_tab_header.dart';

import '../../test_helpers/memory_cache_provider.dart';
import '../../test_helpers/stub_settings_bloc.dart';
import '../../test_helpers/stub_tabs_bloc.dart';
import '../../test_helpers/stub_text_book_bloc.dart';

/// טוגל חלונית המפרשים חייב לעבוד גם במצב "מפרשים מתחת",
/// שבו אותה חלונית משמשת לסינון ולבחירת מפרשים.

final List<int> _simanOf = [];
final List<String> _lines = () {
  final out = <String>[];
  for (var s = 1; s <= 400; s++) {
    out.add('<h2>סימן $s</h2>');
    _simanOf.add(s);
    final seifim = 1 + (s * 5) % 17;
    for (var k = 0; k < seifim; k++) {
      out.add('<b>סעיף ${k + 1}</b> ${List.filled(1 + (s * 7 + k * 3) % 29, 'מילה ארוכה בטקסט').join(' ')}');
      _simanOf.add(s);
    }
  }
  return out;
}();

final List<Link> _links = [
  for (var i = 0; i < _lines.length; i++)
    Link(heRef: 'מגן אברהם $i', index1: i + 1, path2: 'מגן אברהם', index2: i + 1, connectionType: 'commentary', targetSource: BookSource.user, targetCategoryId: 9),
];

TextBookLoaded _st(TextBook book, {int? selected, bool split = true, bool withLinks = false}) => TextBookLoaded(
  book: book,
  showLeftPane: false,
  content: _lines,
  fontSize: 18,
  showSplitView: split,
  activeCommentators: withLinks ? const ['מגן אברהם'] : const [],
  commentatorGroups: const [],
  availableCommentators: withLinks ? const ['מגן אברהם'] : const [],
  commentatorsLoaded: true,
  links: withLinks ? _links : const <Link>[],
  visibleLinks: withLinks ? _links : const <Link>[],
  linksByLine: const {},
  tableOfContents: const [],
  removeNikud: false,
  removePunctuation: false,
  visibleIndices: const [0],
  selectedIndex: selected,
  searchText: '',
  searchMode: SearchMode.exact,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  final splitNotifier = ValueNotifier<bool>(true);
  Future<(TextBookTab, EmittingStubTextBookBloc)> pump(WidgetTester tester, {int? selected, bool split = true, bool withLinks = false}) async {
    splitNotifier.value = split;
    final book = TextBook(title: 'שולחן ערוך');
    final bloc = EmittingStubTextBookBloc(_st(book, selected: selected, split: split, withLinks: withLinks));
    final notes = _TestPersonalNotesBloc(const PersonalNotesState.initial());
    final settings = StubSettingsBloc(SettingsState.initial());
    final tab = TextBookTab(book: book, index: 0, blocOverride: bloc);
    final tabs = StubTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));
    final tour = _TestTourCubit();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await bloc.close(); await notes.close(); await settings.close(); await tabs.close(); await tour.close();
      tab.dispose();
    });
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MultiBlocProvider(
      providers: [
        BlocProvider<TextBookBloc>.value(value: bloc),
        BlocProvider<PersonalNotesBloc>.value(value: notes),
        BlocProvider<SettingsBloc>.value(value: settings),
        BlocProvider<TabsBloc>.value(value: tabs),
        BlocProvider<TourCubit>.value(value: tour),
      ],
      child: MaterialApp(home: Scaffold(body: ValueListenableBuilder<bool>(valueListenable: splitNotifier, builder: (_, sp, _) => SplitedViewScreen(
        content: _lines,
        openBookCallback: (_) {},
        searchTextController: TextEditingValue.empty,
        openLeftPaneTab: (_, {searchText}) {},
        onSelectedTextChanged: null,
        tab: tab,
        showSplitView: sp,
      )))),
    ));
    await tester.pumpAndSettle();
    return (tab, bloc);
  }

  String top(TextBookTab tab) {
    final line = tab.lines.position.value?.topLine;
    return line == null ? 'null' : 'L$line/S${_simanOf[line]}';
  }

  Future<void> wheel(WidgetTester tester, int ticks, {bool settle = true}) async {
    final center = tester.getCenter(find.byType(SplitedViewScreen));
    for (var i = 0; i < ticks; i++) {
      tester.binding.handlePointerEvent(PointerScrollEvent(
        position: center, scrollDelta: const Offset(0, 120), kind: PointerDeviceKind.mouse));
      await tester.pump(const Duration(milliseconds: 16));
    }
    if (settle) {
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
    }
  }

  for (final links in [false, true]) {
    testWidgets('PROBE3 below->side links=$links', (tester) async {
      final (tab, bloc) = await pump(tester, split: false, withLinks: links);
      await wheel(tester, 1500);
      final before = top(tab);
      bloc.emitState(_st(tab.book as TextBook, split: true, withLinks: links));
      splitNotifier.value = true;
      await tester.pumpAndSettle();
      final mid = top(tab);
      final paneOpen = find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty;
      if (!paneOpen) {
        tab.toggleCommentatorsPaneNotifier.value++;
        await tester.pumpAndSettle();
      }
      final after = top(tab);
      // ignore: avoid_print
      print('PROBE3 links=$links before=$before afterSplit=$mid paneAuto=$paneOpen afterPane=$after');
    });
    testWidgets('PROBE4 side pane links=$links', (tester) async {
      final (tab, bloc) = await pump(tester, split: true, withLinks: links);
      final open0 = find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty;
      if (open0) { tab.toggleCommentatorsPaneNotifier.value++; await tester.pumpAndSettle(); }
      await wheel(tester, 1500);
      final before = top(tab);
      tab.toggleCommentatorsPaneNotifier.value++;
      await tester.pumpAndSettle();
      final after = top(tab);
      // ignore: avoid_print
      print('PROBE4 links=$links autoOpen=$open0 before=$before afterPane=$after');
    });
  }

  for (final selected in [null, 5, 100]) {
    for (final rest in [true, false]) {
      testWidgets('PROBE2 selected=$selected rest=$rest', (tester) async {
        final (tab, bloc) = await pump(tester, selected: selected);
        final paneOpen0 = find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty;
        await wheel(tester, 2600, settle: rest);
        final before = top(tab);
        tab.toggleCommentatorsPaneNotifier.value++;
        await tester.pumpAndSettle();
        final after = top(tab);
        final paneOpen1 = find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty;
        tab.toggleCommentatorsPaneNotifier.value++;
        await tester.pumpAndSettle();
        final back = top(tab);
        // ignore: avoid_print
        print('PROBE2 selected=$selected rest=$rest pane=$paneOpen0->$paneOpen1 before=$before afterToggle=$after afterToggle2=$back');
      });
    }
  }
}

class _TestPersonalNotesBloc
    extends Bloc<PersonalNotesEvent, PersonalNotesState>
    implements PersonalNotesBloc {
  _TestPersonalNotesBloc(super.initialState) {
    on<PersonalNotesEvent>((event, emit) => events.add(event));
  }

  final List<PersonalNotesEvent> events = [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestTourCubit extends Cubit<TourState> implements TourCubit {
  _TestTourCubit() : super(const TourState.inactive());

  @override
  Future<void> recordInteraction(TourInteraction interaction) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
