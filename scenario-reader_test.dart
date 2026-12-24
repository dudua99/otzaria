// btn-reader actions (local scenario, not committed to the app branch).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> book(ProbeContext c, [String title = 'בראשית']) async {
  await c.closeAllTabs();
  await c.openBook(title);
}

TextBookLoaded? loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Finder when(bool ok) =>
    ok ? find.byType(ReadingTabStrip) : find.byKey(const ValueKey('never'));

Finder button(String start) => find.byTooltip(RegExp('^$start'));

double _font = 0;
bool _nikud = false;

ProbeAction openFromLibrary(String name, String title) => ProbeAction(
  name,
  setup: (c) async {
    await c.closeAllTabs();
    await c.tap(nav('ספרייה'));
    await c.settle();
    await c.enterText(
      find.descendant(
        of: find.byType(OtzariaSearchField),
        matching: find.byType(TextField),
      ),
      title,
    );
    await c.waitFor(() => bookTile(title).evaluate().isNotEmpty, 'book tile');
    await c.settle();
  },
  act: (c) async {
    await c.tap(bookTile(title));
    await Future<void>.delayed(const Duration(milliseconds: 60));
    await c.tap(bookTile(title));
  },
  expect: (c) => when(loaded(c) != null),
);

final actions = <ProbeAction>[
  openFromLibrary('open text book', 'בראשית'),
  ProbeAction(
    'font bigger',
    setup: (c) async {
      await book(c);
      _font = loaded(c)?.fontSize ?? 0;
    },
    act: (c) => c.tap(button('הגדל את גודל הטקסט')),
    expect: (c) => when((loaded(c)?.fontSize ?? 0) > _font),
  ),
  ProbeAction(
    'nikud toggle',
    setup: (c) async {
      await book(c);
      _nikud = loaded(c)?.removeNikud ?? false;
    },
    act: (c) => c.tap(button(_nikud ? 'הצג ניקוד' : 'הסתר ניקוד')),
    expect: (c) => when(loaded(c)?.removeNikud == !_nikud),
  ),
  openFromLibrary('open gemara', 'ברכות'),
];

void main() => runActionProbe(actions);
