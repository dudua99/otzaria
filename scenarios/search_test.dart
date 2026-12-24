// btn-search scenarios: the search screen, one row per user action.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder get _field => find.descendant(
  of: find.byType(EnhancedSearchField),
  matching: find.byType(TextField),
);

SearchState? _search() {
  final at = find.byType(TantivySearchResults).evaluate();
  if (at.isEmpty) return null;
  return BlocProvider.of<SearchBloc>(at.first).state;
}

final Finder _never = find.byKey(const ValueKey('never'));

Finder _when(bool ok) => ok ? find.byType(TantivySearchResults) : _never;

bool _done(SearchState? s) =>
    s != null && !s.isLoading && !s.isCounting && s.results.isNotEmpty;

Future<void> _openDialog(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('חיפוש'));
  await c.settle();
  await c.waitFor(
    () => find.byType(EnhancedSearchField).evaluate().isNotEmpty,
    'search dialog',
  );
}

Future<void> _searchFor(ProbeContext c, String q) async {
  await _openDialog(c);
  await c.enterText(_field, q);
  await c.settle();
  await c.tap(find.byKey(const ValueKey('search-dialog-submit')));
  await c.waitFor(() => _done(_search()), 'results of $q');
  await c.settle();
}

int _before = 0;

Finder _treeRow(String title) => find.descendant(
  of: find.byType(SearchNavigationTree),
  matching: find.text(title),
);

void main() => runActionProbe([
  ProbeAction(
    'search open',
    setup: (c) => c.closeAllTabs(),
    act: (c) => c.tap(nav('חיפוש')),
    expect: (c) => find.byType(EnhancedSearchField),
  ),
  ProbeAction(
    'search type key',
    setup: (c) async {
      await _openDialog(c);
      await c.enterText(_field, 'גמילות חסד');
      await c.settle();
    },
    act: (c) => c.enterText(_field, 'גמילות חסדי'),
    expect: (c) => find.text('גמילות חסדי'),
  ),
  ProbeAction(
    'search submit',
    setup: (c) async {
      await _openDialog(c);
      await c.enterText(_field, 'גמילות חסדים');
      await c.settle();
    },
    act: (c) => c.tap(find.byKey(const ValueKey('search-dialog-submit'))),
    expect: (c) => _when(_done(_search())),
  ),
  ProbeAction(
    'search submit large',
    setup: (c) async {
      await _openDialog(c);
      await c.enterText(_field, 'אמר רבי');
      await c.settle();
    },
    act: (c) => c.tap(find.byKey(const ValueKey('search-dialog-submit'))),
    expect: (c) => _when(_done(_search())),
  ),
  ProbeAction(
    'search load more',
    setup: (c) async {
      await _searchFor(c, 'אמר רבי');
      _before = _search()!.results.length;
    },
    act: (c) => c.tap(find.textContaining('טען תוצאות נוספות')),
    expect: (c) {
      final s = _search();
      return _when(s != null && !s.isLoading && s.results.length > _before);
    },
  ),
  ProbeAction(
    'search facet click',
    setup: (c) => _searchFor(c, 'גמילות חסדים'),
    act: (c) => c.tap(_treeRow('הלכה').first),
    expect: (c) {
      final s = _search();
      return _when(
        s != null &&
            !s.isLoading &&
            s.currentFacets.length == 1 &&
            s.currentFacets.first != '/',
      );
    },
  ),
  ProbeAction(
    'search sort order',
    setup: (c) => _searchFor(c, 'גמילות חסדים'),
    act: (c) async {
      await c.tap(find.text('לפי רלוונטיות').last);
      await c.settle();
      await c.tap(find.text('לפי סדר קטלוגי').last);
    },
    expect: (c) {
      final s = _search();
      return _when(s != null && _done(s) && s.sortBy.name == 'catalogue');
    },
  ),
  ProbeAction(
    'search open result',
    setup: (c) => _searchFor(c, 'גמילות חסדים'),
    act: (c) => c.tap(find.byType(EngineResultCard).first),
    expect: (c) => c.tabs.state.tabs.any((t) => t is TextBookTab)
        ? find.byType(MaterialApp)
        : _never,
  ),
]);
