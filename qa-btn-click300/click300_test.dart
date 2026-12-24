// btn-click300 QA: folder single click, book single click, open by double click.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/click300_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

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

Future<void> _bookShown(ProbeContext c) async {
  await _library(c);
  await c.enterText(_filterField(), 'בראשית');
  await c.waitFor(() => bookTile('בראשית').evaluate().isNotEmpty, 'book tile');
  await c.settle();
}

Future<void> _clearFilter(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('ספרייה'));
  await c.settle();
  await c.enterText(_filterField(), '');
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'folder single click',
    setup: _library,
    act: (c) => c.tap(_tanachTile().first),
    expect: (c) => find.text('פתח תיקייה').hitTestable(),
  ),
  ProbeAction(
    'book single click',
    setup: _bookShown,
    act: (c) => c.tap(bookTile('בראשית').first),
    expect: (c) => find.byType(BookPreviewPanel),
    reset: _clearFilter,
  ),
  ProbeAction(
    'open by double click',
    setup: _bookShown,
    act: (c) async {
      await c.tap(bookTile('בראשית'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await c.tap(bookTile('בראשית'));
    },
    expect: (c) => find.descendant(
      of: find.byType(ReadingTabStrip),
      matching: find.textContaining('בראשית'),
    ),
    reset: _clearFilter,
  ),
];

void main() => runActionProbe(actions);
