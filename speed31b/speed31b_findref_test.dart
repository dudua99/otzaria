// speed31b actions (LOCAL measurement, never committed to an app branch):
// library screen (open, back, filter typing), find-ref typing, opening a book
// until the first text frame, closing a tab.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed31b_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/library/view/library_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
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
  (w) => w is LibraryBookRow && w.book.title == title,
);

final Finder _never = find.byKey(const ValueKey('never'));

bool _loaded(ProbeContext c, [String? title]) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab &&
      tab.bloc.state is TextBookLoaded &&
      (title == null || tab.title == title);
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

Future<void> _book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c), 'book loaded');
  await c.settle();
}

Future<void> _toLibrary(ProbeContext c) async {
  for (var i = 0; i < 3 && _libraryField().evaluate().isEmpty; i++) {
    await c.tap(nav('ספרייה'));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  await c.waitFor(() => _libraryField().evaluate().isNotEmpty, 'library');
  await c.enterText(_libraryField(), '');
  await c.settle();
}

Future<void> _toFindRef(ProbeContext c) async {
  await c.closeAllTabs();
  for (var i = 0; i < 3 && _findRefField().evaluate().isEmpty; i++) {
    await c.tap(nav('איתור'));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  await c.waitFor(() => _findRefField().evaluate().isNotEmpty, 'find-ref');
  await c.enterText(_findRefField(), '');
  await c.settle();
}

/// Types [text] letter by letter, [gapMs] between letters, like a person.
Future<void> _type(ProbeContext c, Finder field, String text, int gapMs) async {
  for (var i = 1; i <= text.length; i++) {
    await c.enterText(field, text.substring(0, i));
    if (i < text.length) {
      await Future<void>.delayed(Duration(milliseconds: gapMs));
    }
  }
}

List<TextBook>? _spread;
Future<List<TextBook>> _realBooks() async {
  if (_spread != null) return _spread!;
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList()
    ..sort((a, b) => a.title.compareTo(b.title));
  final step = all.length ~/ 16;
  return _spread = [for (var i = 0; i < 16; i++) all[i * step]];
}

Future<void> _tabs(ProbeContext c, int n) async {
  final books = await _realBooks();
  await c.closeAllTabs();
  for (var i = 0; i < n - 1; i++) {
    c.tabs.add(
      AddTab(TextBookTab(book: books[i], index: 0, commentators: const [])),
    );
  }
  await c.settle();
  await c.openBook(books[n - 1].title);
  await c.waitFor(() => _loaded(c), 'last tab loaded');
  await c.settle();
}

const _openBooks = ['שמות', 'ויקרא', 'במדבר', 'דברים'];
var _openRep = 0;
String _openTitle = '';

final actions = <ProbeAction>[
  ProbeAction(
    'paste 0',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'ברכות ב'),
    expect: (c) => _findRefResult('ברכות'),
  ),
  ProbeAction(
    'paste 1',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'שולחן ערוך אורח חיים סימן א'),
    expect: (c) => _findRefResult('אורח חיים'),
  ),
  ProbeAction(
    'paste 2',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'שולחן ערוך אורח חיים'),
    expect: (c) => _findRefResult('אורח חיים'),
  ),
  ProbeAction(
    'paste 3',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'שוע אוח סימן קכח ס ה'),
    expect: (c) => _findRefResult('אורח חיים'),
  ),
  ProbeAction(
    'paste 4',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'רמבם הלכות שבת פרק ג'),
    expect: (c) => _findRefResult('שבת'),
  ),
  ProbeAction(
    'paste 5',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'משנה ברורה סימן א'),
    expect: (c) => _findRefResult('משנה ברורה'),
  ),
  ProbeAction(
    'paste 6',
    setup: _toFindRef,
    act: (c) => c.enterText(_findRefField(), 'בראשית פרק א פסוק א'),
    expect: (c) => _findRefResult('בראשית'),
  ),
];

void main() => runActionProbe(actions);
