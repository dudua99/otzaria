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
    'library open from book',
    setup: (c) => _book(c, 'בראשית'),
    act: (c) => c.tap(nav('ספרייה')),
    expect: (c) => _libraryField().hitTestable(),
  ),
  ProbeAction(
    'library back to book',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _toLibrary(c);
    },
    act: (c) => c.tap(nav('עיון')),
    expect: (c) => _libraryField().hitTestable().evaluate().isEmpty &&
            _loaded(c)
        ? find.byType(ReadingTabStrip).hitTestable()
        : _never,
  ),
  ProbeAction(
    'library filter typing',
    setup: (c) async {
      await c.closeAllTabs();
      await _toLibrary(c);
    },
    act: (c) => _type(c, _libraryField(), 'משנה ברורה', 120),
    expect: (c) => bookRow('משנה ברורה').hitTestable(),
    reset: (c) async {
      await c.enterText(_libraryField(), '');
      await c.settle();
    },
  ),
  ProbeAction(
    'find-ref typing short',
    setup: _toFindRef,
    act: (c) => _type(c, _findRefField(), 'ברכות ב', 120),
    expect: (c) => _findRefResult('ברכות'),
  ),
  ProbeAction(
    'find-ref typing long',
    setup: _toFindRef,
    act: (c) => _type(c, _findRefField(), 'שולחן ערוך אורח חיים סימן א', 120),
    expect: (c) => _findRefResult('אורח חיים'),
  ),
  ProbeAction(
    'book open from library',
    setup: (c) async {
      _openTitle = _openBooks[_openRep++ % _openBooks.length];
      await c.closeAllTabs();
      await _toLibrary(c);
      await c.enterText(_libraryField(), _openTitle);
      await c.waitFor(
        () => bookRow(_openTitle).hitTestable().evaluate().isNotEmpty,
        'book row',
      );
      await c.settle();
    },
    act: (c) => c.tap(bookRow(_openTitle).hitTestable().first),
    expect: (c) => _loaded(c, _openTitle)
        ? find.byType(ReadingTabStrip).hitTestable()
        : _never,
  ),
  ProbeAction(
    'close tab 15',
    setup: (c) => _tabs(c, 15),
    act: (c) async => c.tabs.add(RemoveTab(c.tabs.state.currentTab!)),
    expect: (c) =>
        c.tabs.state.tabs.length == 14 ? find.byType(ReadingTabStrip) : _never,
  ),
  ProbeAction(
    'close tab 3 (X)',
    setup: (c) => _tabs(c, 3),
    act: (c) async {
      final x = find.byTooltip(RegExp(r'^סגור כרטיסייה'));
      if (x.evaluate().isNotEmpty) return c.tap(x.first);
      c.tabs.add(RemoveTab(c.tabs.state.currentTab!));
    },
    expect: (c) =>
        c.tabs.state.tabs.length == 2 ? find.byType(ReadingTabStrip) : _never,
  ),
];

void main() => runActionProbe(actions);
