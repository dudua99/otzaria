// btn-findref actions: find-ref dialog, history and bookmarks windows.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/findref_test.dart ...
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> closeDialog(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

Finder _findRefField() => find.descendant(
  of: find.byType(FindRefDialog),
  matching: find.byType(TextField),
);

Future<void> _openFindRef(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('איתור'));
  await c.settle();
  await c.waitFor(
    () => find.byType(FindRefDialog).evaluate().isNotEmpty,
    'find-ref dialog',
  );
}

/// A result row of the find-ref list (a ListTile whose texts contain [text]).
Finder _resultRow(String text) => find
    .ancestor(
      of: find.descendant(
        of: find.byType(FindRefDialog),
        matching: find.textContaining(text),
      ),
      matching: find.byType(ListTile),
    )
    .hitTestable();

/// 200 reading rows of real text books, 20 of them in the legacy
/// "title N" form that the history window resolves line by line.
final _legacyRows = int.parse(Platform.environment['PROBE_LEGACY'] ?? '20');

Future<void> _seedHistory(ProbeContext c) async {
  final bloc = c.appContext.read<HistoryBloc>();
  if (bloc.state.history.length >= 150) return;
  final library = c.appContext.read<LibraryBloc>().state.library!;
  final books = library
      .getAllBooks()
      .whereType<TextBook>()
      .where((b) => b.id != null && (b.filePath?.isEmpty ?? true))
      .take(200)
      .toList();
  final rows = <Bookmark>[
    for (var i = 0; i < books.length; i++)
      Bookmark(
        ref: i < _legacyRows
            ? '${books[i].title} ${i + 3}'
            : '${books[i].title} א, ב',
        book: books[i],
        index: i < _legacyRows ? i + 2 : 1,
      ),
  ];
  bloc.add(BulkAddHistory(rows));
  await c.waitFor(
    () => bloc.state.history.length >= 150,
    'seeded history',
  );
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'find-ref open',
    setup: (c) => c.closeAllTabs(),
    act: (c) => c.tap(nav('איתור')),
    expect: (c) => _findRefField(),
    reset: (c) => closeDialog(c, find.byType(FindRefDialog)),
  ),
  ProbeAction(
    'find-ref typing',
    setup: _openFindRef,
    act: (c) => c.enterText(_findRefField(), 'ברכות ב'),
    expect: (c) => _resultRow('ברכות'),
    reset: (c) => closeDialog(c, find.byType(FindRefDialog)),
  ),
  ProbeAction(
    'find-ref typing long',
    setup: _openFindRef,
    act: (c) => c.enterText(_findRefField(), 'שולחן ערוך אורח חיים'),
    expect: (c) => _resultRow('אורח חיים'),
    reset: (c) => closeDialog(c, find.byType(FindRefDialog)),
  ),
  ProbeAction(
    'find-ref open result',
    setup: (c) async {
      await _openFindRef(c);
      await c.enterText(_findRefField(), 'בראשית א');
      await c.waitFor(
        () => _resultRow('בראשית').evaluate().isNotEmpty,
        'find-ref result',
      );
      await c.settle();
    },
    act: (c) => c.tap(_resultRow('בראשית').first),
    expect: (c) => find.descendant(
      of: find.byType(ReadingTabStrip),
      matching: find.textContaining('בראשית'),
    ),
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'history open 200',
    setup: (c) async {
      await c.closeAllTabs();
      await _seedHistory(c);
    },
    act: (c) => c.tap(find.byTooltip(RegExp('^הצג היסטוריה'))),
    expect: (c) => find
        .descendant(of: find.byType(HistoryView), matching: find.byType(InkWell))
        .hitTestable(),
    reset: (c) => closeDialog(c, find.byType(HistoryView)),
  ),
  ProbeAction(
    'history typing',
    setup: (c) async {
      await c.closeAllTabs();
      await _seedHistory(c);
      await c.tap(find.byTooltip(RegExp('^הצג היסטוריה')));
      await c.waitFor(
        () => find.byType(HistoryView).evaluate().isNotEmpty,
        'history',
      );
      await c.settle();
    },
    act: (c) => c.enterText(
      find.descendant(
        of: find.byType(HistoryView),
        matching: find.byType(TextField),
      ),
      'ברכות',
    ),
    expect: (c) => find
        .descendant(
          of: find.byType(HistoryView),
          matching: find.textContaining('ברכות'),
        )
        .hitTestable(),
    reset: (c) => closeDialog(c, find.byType(HistoryView)),
  ),
  ProbeAction(
    'bookmarks open',
    setup: (c) => c.closeAllTabs(),
    act: (c) => c.tap(find.byTooltip(RegExp('^הצג סימניות'))),
    expect: (c) => find.byType(BookmarkView),
    reset: (c) async {
      await closeDialog(c, find.byType(BookmarkView));
    },
  ),
];

void main() => runActionProbe(actions);
