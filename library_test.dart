// btn-library actions: library screen, categories, breadcrumb, filter, preview.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/library_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_breadcrumb_bar.dart';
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

final actions = <ProbeAction>[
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

void main() => runActionProbe(actions);
