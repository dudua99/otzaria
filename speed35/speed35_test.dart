// speed35 (LOCAL measurement, never committed to an app branch): opening a
// book until the first text frame, 20 books of different size, three ways
// (library filter, find-ref result, search-result tab), first and second
// opening (cold sample = first opening of that book in the process, warm =
// the second opening of the same book).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/library/view/library_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder bookRow(String title) => find.byWidgetPredicate(
  (w) => w is LibraryBookRow && w.book is TextBook && w.book.title == title,
);

final Finder _never = find.byKey(const ValueKey('never'));

bool _loaded(ProbeContext c, String title) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab &&
      tab.bloc.state is TextBookLoaded &&
      tab.book.title == title;
}

Finder _libraryField() => find.descendant(
  of: find.descendant(
    of: find.byType(LibraryPanel),
    matching: find.byType(OtzariaSearchField),
  ),
  matching: find.byType(TextField),
);

Finder _findRefField() => find.descendant(
  of: find.byType(FindRefPanel),
  matching: find.byType(TextField),
);

Finder _findRefResult(String text) => find
    .ancestor(
      of: find.descendant(
        of: find.byType(FindRefPanel),
        matching: find.textContaining(text),
      ),
      matching: find.byType(ListTile),
    )
    .hitTestable();

void _mark(String what) {
  // ignore: avoid_print
  print('[S35] $what ${DateTime.now().microsecondsSinceEpoch}');
}

Future<void> _toLibrary(ProbeContext c) async {
  for (var i = 0; i < 3 && _libraryField().evaluate().isEmpty; i++) {
    await c.tap(nav('ספרייה'));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  await c.waitFor(() => _libraryField().evaluate().isNotEmpty, 'library');
}

Future<void> _toFindRef(ProbeContext c) async {
  for (var i = 0; i < 3 && _findRefField().evaluate().isEmpty; i++) {
    await c.tap(nav('איתור'));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  await c.waitFor(() => _findRefField().evaluate().isNotEmpty, 'find-ref');
}

Finder _opened(ProbeContext c, String title) =>
    _loaded(c, title) ? find.byType(ReadingTabStrip) : _never;

ProbeAction _fromLibrary(String title) => ProbeAction(
  'lib|$title',
  setup: (c) async {
    await c.closeAllTabs();
    await _toLibrary(c);
    await c.enterText(_libraryField(), title);
    await c.waitFor(
      () => bookRow(title).hitTestable().evaluate().isNotEmpty,
      'book row $title',
      timeout: const Duration(seconds: 20),
    );
    await c.settle();
  },
  act: (c) {
    _mark('act lib|$title');
    return c.tap(bookRow(title).hitTestable().first);
  },
  expect: (c) => _opened(c, title),
);

ProbeAction _fromFindRef(String title, String query) => ProbeAction(
  'ref|$title',
  setup: (c) async {
    await c.closeAllTabs();
    await _toFindRef(c);
    await c.enterText(_findRefField(), query);
    await c.waitFor(
      () => _findRefResult(title).evaluate().isNotEmpty,
      'find-ref result $title',
      timeout: const Duration(seconds: 20),
    );
    await c.settle();
  },
  act: (c) {
    _mark('act ref|$title');
    return c.tap(_findRefResult(title).first);
  },
  expect: (c) => _opened(c, title),
);

ProbeAction _fromSearch(String title, String word) => ProbeAction(
  'search|$title',
  setup: (c) async {
    await c.closeAllTabs();
    await c.settle();
  },
  act: (c) async {
    final book = await c.textBook(title);
    final line = book.title.isEmpty ? 0 : 40;
    _mark('act search|$title');
    c.tabs.add(
      AddTab(
        TextBookTab(
          book: book,
          index: line,
          searchText: word,
          searchOrigin: InBookSearchOrigin.globalResult,
        ),
      ),
    );
  },
  expect: (c) => _opened(c, title),
);

final actions = <ProbeAction>[
  for (final t in const [
    'משנה טבול יום',
    'מצודת ציון על יונה',
    'דקדוקי הטעמים',
    'מסילת ישרים',
    'סוד ישרים',
    'ברכות',
    'בן איש חי',
    'מחזור ליום כיפור - אשכנז',
  ])
    _fromLibrary(t),
  _fromFindRef('בראשית', 'בראשית א'),
  _fromFindRef('שבת', 'שבת ב'),
  _fromFindRef('משנה ברורה', 'משנה ברורה א'),
  _fromFindRef('ספר החינוך', 'ספר החינוך'),
  _fromFindRef('שלמי כהן קידושין', 'שלמי כהן קידושין'),
  _fromFindRef('צפנת פענח על התורה', 'צפנת פענח על התורה'),
  for (final t in const [
    'הגהות הב"ח על רי"ף מגילה',
    'ערוגת הבושם על יוד - א',
    'ציונים והערות מכות',
    'חפץ חיים על ספרא',
    'איזהו מקומן על חולין',
    'אספקלריה אותיות א - מ',
  ])
    _fromSearch(t, 'אמר'),
];

void main() => runActionProbe(actions);
