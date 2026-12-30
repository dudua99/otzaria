// perf30-first: the FIRST use of a feature after launch against the second.
// Every action runs in its own launch (--only), so its cold sample is the
// first use in the process; the warm samples use other queries / books, so no
// result cache answers them.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/first_test.dart --only '<name>' ...
import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_report/services/recent_book_opens.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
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

bool _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab && tab.bloc.state is TextBookLoaded;
}

Future<void> book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c), 'book loaded');
  await c.settle();
}

const _books = ['בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'יהושע'];
const _searches = [
  'גמילות חסדים',
  'בית המקדש',
  'תלמוד תורה',
  'קריאת שמע',
  'ארץ ישראל',
  'יום הכיפורים',
];
const _refs = [
  'ברכות ב',
  'שבת קיב',
  'משנה ברורה סימן א',
  'רמבם הלכות שבת פרק ג',
  'שמות פרק ג',
  'פסחים נ',
];
final _rep = <String, int>{};
// FIRST_BOOK_OFFSET shifts the book lists, so the cold sample can open
// another book than בראשית (to tell "first open" from "this book").
final int _offset =
    int.tryParse(Platform.environment['FIRST_BOOK_OFFSET'] ?? '') ?? 0;
int _next(String name) => _rep[name] = (_rep[name] ?? (_offset - 1)) + 1;

// VM timeline window of the last act -> content, for the CPU sampler
// (tool/perf_probe/vm_profile_windows.py reads the TLWIN lines).
int? _t0;
int? _t1;
void _mark0() {
  _t0 = dev.Timeline.now;
  _t1 = null;
}

bool _mark1(bool done) {
  if (done && _t1 == null && _t0 != null) _t1 = dev.Timeline.now;
  return done;
}

Future<void> _printWindow(String name) async {
  final attempts = RecentBookOpens.instance.collect()['attempts'] as List;
  if (attempts.isNotEmpty) {
    // ignore: avoid_print
    print('OPENPHASES $name ${jsonEncode(attempts.first)}');
  }
  if (_t0 != null && _t1 != null) {
    // ignore: avoid_print
    print('TLWIN $name $_t0 $_t1');
  }
  _t0 = _t1 = null;
}

Finder _libraryField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

Finder _searchField() => find.descendant(
  of: find.byType(EnhancedSearchField),
  matching: find.byType(TextField),
);

Finder _findRefField() => find.descendant(
  of: find.byType(FindRefPanel),
  matching: find.byType(TextField),
);

Finder _findRefFirstResult() => find
    .descendant(of: find.byType(FindRefPanel), matching: find.byType(ListTile))
    .hitTestable();

String _query = '';
String _book = '';

bool _searchDone(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  if (tab is! SearchingTab) return false;
  final s = tab.searchBloc.state;
  return !s.isLoading && s.results.isNotEmpty;
}

final actions = <ProbeAction>[
  ProbeAction(
    'first text search',
    setup: (c) async {
      _query = _searches[_next('search') % _searches.length];
      await c.closeAllTabs();
      for (var i = 0; i < 3 && _searchField().evaluate().isEmpty; i++) {
        await c.tap(nav('חיפוש'));
        await c.settle();
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      await c.waitFor(
        () => _searchField().evaluate().isNotEmpty,
        'search field',
      );
      await c.enterText(_searchField(), _query);
      await c.settle();
    },
    act: (c) => c.tap(find.byKey(const ValueKey('search-dialog-submit'))),
    expect: (c) =>
        _searchDone(c) ? find.byType(EnhancedSearchField) : _never,
  ),
  ProbeAction(
    'first find-ref query',
    setup: (c) async {
      _query = _refs[_next('ref') % _refs.length];
      await c.closeAllTabs();
      for (var i = 0; i < 3 && _findRefField().evaluate().isEmpty; i++) {
        await c.tap(nav('איתור'));
        await c.settle();
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      await c.waitFor(
        () => _findRefField().evaluate().isNotEmpty,
        'find-ref panel',
      );
      await c.enterText(_findRefField(), '');
      await c.settle();
    },
    act: (c) => c.enterText(_findRefField(), _query),
    expect: (c) {
      final field = _findRefField().evaluate();
      if (field.isEmpty) return _never;
      final tf = field.first.widget as TextField;
      if (tf.controller?.text != _query) return _never;
      return _findRefFirstResult();
    },
  ),
  ProbeAction(
    'first book open',
    setup: (c) async {
      _book = _books[_next('book') % _books.length];
      await c.closeAllTabs();
      for (var i = 0; i < 3 && _libraryField().evaluate().isEmpty; i++) {
        await c.tap(nav('ספרייה'));
        await c.settle();
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      await c.waitFor(
        () => _libraryField().evaluate().isNotEmpty,
        'library field',
      );
      await c.enterText(_libraryField(), _book);
      await c.waitFor(
        () => bookRow(_book).hitTestable().evaluate().isNotEmpty,
        'book row',
      );
      await c.settle();
    },
    act: (c) {
      _mark0();
      return c.tap(bookRow(_book).hitTestable().first);
    },
    expect: (c) =>
        _mark1(_loaded(c) && c.tabs.state.currentTab?.title == _book)
        ? find.byType(ReadingTabStrip)
        : _never,
    reset: (c) => _printWindow('first book open $_book'),
  ),
  ProbeAction(
    'first commentary pane',
    setup: (c) => book(c, _books[_next('comm') % _books.length]),
    act: (c) => c.tap(find.byTooltip('הצג מפרשים').first),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'first settings',
    setup: (c) => book(c, _books[_next('set') % _books.length]),
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.byType(MySettingsScreen),
    reset: (c) async {
      await c.tap(nav('הגדרות'));
      await c.settle();
    },
  ),
];

void main() => runActionProbe(actions);
