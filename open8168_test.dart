// Scenario for #8168 (local, never committed): open text books from the library tile.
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
    await c.tap(bookTile(title).first);
    await Future<void>.delayed(const Duration(milliseconds: 60));
    await c.tap(bookTile(title).first);
  },
  expect: (c) {
    final tab = c.tabs.state.currentTab;
    final loaded = tab is TextBookTab && tab.bloc.state is TextBookLoaded;
    return loaded
        ? find.descendant(
            of: find.byType(ReadingTabStrip),
            matching: find.textContaining(title),
          )
        : find.byKey(const ValueKey('never'));
  },
);

void main() => runActionProbe([
  openFromLibrary('open bava batra', 'בבא בתרא'),
  openFromLibrary('open temura', 'תמורה'),
  openFromLibrary('open shemot', 'שמות'),
  openFromLibrary('open mishna kidushin', 'משנה קידושין'),
]);
