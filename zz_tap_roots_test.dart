import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:flutter/gestures.dart';
import 'package:otzaria/widgets/selection/item_selection_container.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/widgets/selection_gutter_painter.dart';
import 'package:otzaria/widgets/smart_text/smart_text.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_text_book_bloc.dart';

/// בחירת שורה בקורא בונה מחדש רק את הפריטים שהבחירה בהם השתנתה, ולא את כל
/// השורות הגלויות (perf2, Refs #1692).
final List<String> _lines = [
  for (var i = 0; i < 100; i++) 'שורה $i בספר הבדיקה',
];

TextBookLoaded _state({int? selectedIndex, int? highlightedLine}) =>
    TextBookLoaded(
      book: TextBook(title: 'ספר בחירה'),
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
      selectedIndex: selectedIndex,
      selectedIndices: {?selectedIndex},
      highlightedLine: highlightedLine,
      searchText: '',
    );


class SelBloc extends EmittingStubTextBookBloc {
  SelBloc(super.initialState) {
    on<UpdateSelectedIndex>((e, emit) {
      final s = state as TextBookLoaded;
      emit(s.copyWith(selectedIndex: e.index, selectedIndices: {?e.index}));
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  testWidgets('real tap rebuild roots', (tester) async {
    final initial = _state();
    final bloc = SelBloc(initial);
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
    final rebuilt = <Element>[];
    var smart = 0;
    var fresh = 0; var isbSameEl = 0; var isbSameW = 0;
    final freshEls = <Element>[];
    final smartWidgets = <Widget>{};
    final smartEls = <Element>{};
    for (final e in find.byType(SmartTextWidget).evaluate()) { smartWidgets.add(e.widget); smartEls.add(e); }
    final isbEls = find.byType(ItemSelectionContainer).evaluate().toSet();
    final isbW = isbEls.map((e) => e.widget).toSet();
    var sameWidget = 0;
    debugOnRebuildDirtyWidget = (element, builtOnce) {
      rebuilt.add(element);
      if (!builtOnce) freshEls.add(element);
      if (element.widget is ItemSelectionContainer) { if (isbEls.contains(element)) isbSameEl++; if (isbW.contains(element.widget)) isbSameW++; }
      if (element.widget is SmartTextWidget) { smart++; if (smartEls.contains(element)) fresh++; if (smartWidgets.contains(element.widget)) sameWidget++; }
    };
    // ignore: avoid_print
    print('[readerA] --- TAP ---');
    final target = find.byType(SmartTextWidget).at(5);
    await tester.tap(target, kind: PointerDeviceKind.mouse);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
    await tester.pumpAndSettle();
    debugOnRebuildDirtyWidget = null;
    final set = rebuilt.toSet();
    final roots = <String>[];
    for (final e in set) {
      var has = false;
      e.visitAncestorElements((a) {
        if (set.contains(a)) { has = true; return false; }
        return true;
      });
      if (!has) roots.add(e.widget.runtimeType.toString());
    }
    final lvl2 = <String>[];
    for (final e in set) {
      final anc = <Element>[];
      e.visitAncestorElements((a) {
        if (set.contains(a)) anc.add(a);
        return true;
      });
      if (anc.length == 1) lvl2.add('${e.widget.runtimeType}');
    }
    final fset = freshEls.toSet();
    for (final e in fset) {
      var has = false;
      e.visitAncestorElements((a) { if (fset.contains(a)) { has = true; return false; } return true; });
      if (!has) {
        final ch = <String>[];
        e.visitAncestorElements((a) { ch.add('${a.widget.runtimeType}${set.contains(a) ? '*' : ''}'); return ch.length < 25; });
        // ignore: avoid_print
        print('FRESHROOT ${e.widget.runtimeType} key=${e.widget.key} < ${ch.join(' < ')}');
      }
    }
    final counts = <String, int>{};
    for (final e in rebuilt) {
      final k = e.widget.runtimeType.toString();
      counts[k] = (counts[k] ?? 0) + 1;
    }
    // ignore: avoid_print
    print('COUNTS ReaderItemBox=${counts['ReaderItemBox']} ItemSelectionContainer=${counts['ItemSelectionContainer']} RepaintBoundary=${counts['RepaintBoundary']} BlocBuilderSettings=${counts['BlocBuilder<SettingsBloc, SettingsState>']}');
    final smartEl = set.where((e) => e.widget is SmartTextWidget).first;
    final chain = <String>[];
    smartEl.visitAncestorElements((a) {
      chain.add('${a.widget.runtimeType}${set.contains(a) ? '*' : ''}');
      return chain.length < 45;
    });
    // ignore: avoid_print
    print('CHAIN ${chain.join(' < ')}');
    // ignore: avoid_print
    print('LVL2 ${lvl2.length}: ${lvl2.take(40).join(', ')}');
    // order of rebuild (first 40)
    // ignore: avoid_print
    print('ORDER: ${rebuilt.take(60).map((e) => e.widget.runtimeType).join(' > ')}');
    // ignore: avoid_print
    print('ISB sameEl=$isbSameEl sameW=$isbSameW SAMEEL=$fresh SAMEWIDGET=$sameWidget SMART=$smart TOTAL=${rebuilt.length} selected=${(bloc.state as TextBookLoaded).selectedIndex} ROOTS=${roots.length}: ${roots.take(60).join(', ')}');
  });
}
