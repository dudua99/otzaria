// btn-widgets: a caret move / click inside a search field that already holds
// text (no text change). Screens: history window (200 rows, ItemsListView),
// library search (OtzariaSearchField).
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/widgets_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder _historyField() => find.descendant(
  of: find.byType(HistoryView),
  matching: find.byType(EditableText),
);

Finder _libraryField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(EditableText),
);

TextEditingController _controller(ProbeContext c, Finder f) =>
    c.tester.widget<EditableText>(f.first).controller;

Future<void> _seedHistory(ProbeContext c) async {
  final bloc = c.appContext.read<HistoryBloc>();
  bool full() =>
      bloc.state is HistoryLoaded &&
      (bloc.state as HistoryLoaded).history.length >= 200;
  if (full()) return;
  // History keeps one row per book: 200 different books, as a heavy user has.
  final library = await DataRepository.instance.library;
  final books = library.getAllBooks().whereType<TextBook>().take(200).toList();
  bloc.add(
    BulkAddHistory([
      for (var i = 0; i < books.length; i++)
        Bookmark(
          ref: '${books[i].title} פרק ${i % 50 + 1}',
          book: books[i],
          index: i,
        ),
    ]),
  );
  await c.waitFor(full, 'history seeded');
}

Future<void> _openHistoryWithQuery(ProbeContext c) async {
  // No book open: on weak a book opened here kept rebuilding its lines
  // (SmartTextWidget) inside the measured window.
  await c.closeAllTabs();
  await _seedHistory(c);
  await c.tap(find.byTooltip(RegExp('^הצג היסטוריה')));
  await c.waitFor(() => _historyField().evaluate().isNotEmpty, 'history field');
  await c.enterText(_historyField(), 'פרק 1');
  await c.settle();
}

Future<void> _closeHistory(ProbeContext c) async {
  final at = find.byType(HistoryView).evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

void main() => runActionProbe([
  ProbeAction(
    'history caret',
    setup: _openHistoryWithQuery,
    // Home: the caret moves to the start, the text stays.
    act: (c) async {
      final ctl = _controller(c, _historyField());
      ctl.selection = const TextSelection.collapsed(offset: 0);
    },
    expect: (c) => find.byType(HistoryView),
    reset: _closeHistory,
  ),
  ProbeAction(
    'history select all',
    setup: _openHistoryWithQuery,
    act: (c) async {
      final ctl = _controller(c, _historyField());
      ctl.selection = TextSelection(
        baseOffset: 0,
        extentOffset: ctl.text.length,
      );
    },
    expect: (c) => find.byType(HistoryView),
    reset: _closeHistory,
  ),
  ProbeAction(
    'library field click',
    setup: (c) async {
      await c.closeAllTabs();
      await c.tap(nav('ספרייה'));
      await c.waitFor(
        () => _libraryField().evaluate().isNotEmpty,
        'library field',
      );
      await c.enterText(_libraryField(), 'שבת');
      await c.waitFor(
        () => find.byType(BookGridItem).evaluate().isNotEmpty,
        'library results',
      );
      await c.settle();
      FocusManager.instance.primaryFocus?.unfocus();
      await c.settle();
    },
    // a mouse click into the field: focus + caret, the text stays
    act: (c) => c.tap(find.byType(OtzariaSearchField)),
    expect: (c) => find.byType(OtzariaSearchField),
    reset: (c) async {
      await c.enterText(_libraryField(), '');
      await c.settle();
    },
  ),
]);
