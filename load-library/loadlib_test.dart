// load-library: loads of library, preview, find-ref, history, bookmarks.
import '../support/action_probe.dart';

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
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_breadcrumb_bar.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

Finder _tanachTile() => find.ancestor(
  of: find.descendant(
    of: find.byType(CategoryGridItem),
    matching: find.textContaining('תנ'),
  ),
  matching: find.byType(CategoryGridItem),
);

Finder _filterField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

Future<void> _home(ProbeContext c) async {
  final home = find.byTooltip('חזרה לתיקיה הראשית');
  if (home.evaluate().isNotEmpty) await c.tap(home.first);
  await c.settle();
}

Future<void> _library(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('ספרייה'));
  await c.settle();
  await c.enterText(_filterField(), '');
  await c.settle();
  await _home(c);
}

final libActions = <ProbeAction>[
  ProbeAction(
    'library typing letters',
    setup: _library,
    act: (c) async {
      const q = 'שולחן ערוך';
      for (var i = 1; i <= q.length; i++) {
        await c.enterText(_filterField(), q.substring(0, i));
        await Future<void>.delayed(const Duration(milliseconds: 150));
      }
    },
    expect: (c) => find
        .byWidgetPredicate(
          (w) => w is BookGridItem && w.book.title.startsWith('שולחן ערוך'),
        )
        .hitTestable(),
    reset: (c) async {
      await c.enterText(_filterField(), '');
      await c.settle();
    },
  ),
  ProbeAction(
    'library idle 10s',
    setup: _library,
    act: (c) => Future<void>.delayed(const Duration(seconds: 10)),
    expect: (c) => _tanachTile(),
  ),
  ProbeAction(
    'library open from reader',
    setup: (c) async {
      await c.closeAllTabs();
      await c.openBook('בראשית');
      await c.settle();
    },
    act: (c) => c.tap(nav('ספרייה')),
    expect: (c) => _tanachTile().hitTestable(),
  ),
  ProbeAction(
    'library category select',
    setup: _library,
    act: (c) => c.tap(_tanachTile().first),
    expect: (c) => find.text('פתח תיקייה').hitTestable(),
  ),
  ProbeAction(
    'library category open',
    setup: (c) async {
      await _library(c);
      await c.tap(_tanachTile().first);
      await c.settle();
    },
    act: (c) => c.tap(find.text('פתח תיקייה')),
    expect: (c) => find.byType(LibraryBreadcrumbBar),
    reset: _home,
  ),
  ProbeAction(
    'library home',
    setup: (c) async {
      await _library(c);
      await c.tap(_tanachTile().first);
      await c.settle();
      await c.tap(find.text('פתח תיקייה'));
      await c.settle();
    },
    act: (c) => c.tap(find.byTooltip('חזרה לתיקיה הראשית').first),
    expect: (c) => _tanachTile().hitTestable(),
  ),
  ProbeAction(
    'library filter typing',
    setup: _library,
    act: (c) => c.enterText(_filterField(), 'משנה ברורה'),
    expect: (c) => bookTile('משנה ברורה').hitTestable(),
    reset: (c) async {
      await c.enterText(_filterField(), '');
      await c.settle();
    },
  ),
  ProbeAction(
    'library book preview',
    setup: (c) async {
      await _library(c);
      await c.enterText(_filterField(), 'בראשית');
      await c.waitFor(
        () => bookTile('בראשית').evaluate().isNotEmpty,
        'book tile',
      );
      await c.settle();
    },
    act: (c) => c.tap(bookTile('בראשית').first),
    expect: (c) => find.byType(BookPreviewPanel),
    reset: (c) async {
      await c.enterText(_filterField(), '');
      await c.settle();
    },
  ),
];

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

Finder _resultRow(String text) => find
    .ancestor(
      of: find.descendant(
        of: find.byType(FindRefDialog),
        matching: find.textContaining(text),
      ),
      matching: find.byType(ListTile),
    )
    .hitTestable();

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

final frActions = <ProbeAction>[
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
        .descendant(
          of: find.byType(HistoryView),
          matching: find.byType(InkWell),
        )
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

void main() => runActionProbe([...libActions, ...frActions]);
