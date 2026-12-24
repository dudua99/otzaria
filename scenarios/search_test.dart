// btn-search scenarios: the search screen, one row per user action.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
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

/// Results of a NEW search for [q]: the state of the previous tab (same query,
/// still in the tree for a frame) does not count.
bool _doneFor(SearchState? s, String q) =>
    _done(s) && s!.searchQuery == q && !identical(s, _stateAtAct);

SearchState? _stateAtAct;

bool _done(SearchState? s) =>
    s != null && !s.isLoading && !s.isCounting && s.results.isNotEmpty;

/// Pops every open SearchDialog (what Escape does), so each repetition starts
/// from the main screen.
Future<void> _closeDialogs(ProbeContext c) async {
  for (var i = 0; i < 3; i++) {
    final at = find.byType(SearchDialog).evaluate();
    if (at.isEmpty) break;
    // The dialog is a DialogRoute on the root navigator (showDialogUntilTornDown).
    Navigator.of(at.first, rootNavigator: true).pop();
    await c.waitFor(
      () => find.byType(SearchDialog).evaluate().isEmpty,
      'search dialog closed',
    );
    await c.settle();
  }
}

Future<void> _start(ProbeContext c) async {
  await _closeDialogs(c);
  await c.closeAllTabs();
  await c.settle();
}

Future<void> _openDialog(ProbeContext c) async {
  await _start(c);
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

Finder get _scopeField => find.descendant(
  of: find.byType(SearchScopeMenuButton),
  matching: find.byType(TextField),
);

Future<void> _scopeTyped(ProbeContext c, String text) async {
  await _openDialog(c);
  await c.tap(_scopeField);
  await c.settle();
  if (text.isNotEmpty) {
    await c.enterText(_scopeField, text);
    await c.settle();
  }
}
String _sortFrom = '';
String _sortTo = '';
const _sortLabels = {
  'relevance': 'לפי רלוונטיות',
  'catalogue': 'לפי סדר קטלוגי',
  'generation': 'לפי סדר הדורות',
};

Finder _treeRow(String title) => find.descendant(
  of: find.byType(SearchNavigationTree),
  matching: find.text(title),
);

void main() => runActionProbe([
  ProbeAction(
    'search open',
    setup: _start,
    act: (c) => c.tap(nav('חיפוש')),
    expect: (c) => find.byType(EnhancedSearchField),
    reset: _closeDialogs,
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
    reset: _closeDialogs,
  ),
  ProbeAction(
    // First letter in the scope filter: a full scan of the scope tree.
    'scope type first letter',
    setup: (c) => _scopeTyped(c, ''),
    act: (c) => c.enterText(_scopeField, 'ר'),
    expect: (c) => find.text('ר'),
    reset: _closeDialogs,
  ),
  ProbeAction(
    'scope type next letter',
    setup: (c) => _scopeTyped(c, 'רמ'),
    act: (c) => c.enterText(_scopeField, 'רמב'),
    expect: (c) => find.text('רמב'),
    reset: _closeDialogs,
  ),
  ProbeAction(
    'search submit',
    setup: (c) async {
      await _openDialog(c);
      await c.enterText(_field, 'גמילות חסדים');
      await c.settle();
    },
    act: (c) {
      _stateAtAct = _search();
      return c.tap(find.byKey(const ValueKey('search-dialog-submit')));
    },
    expect: (c) => _when(_doneFor(_search(), 'גמילות חסדים')),
  ),
  ProbeAction(
    'search submit large',
    setup: (c) async {
      await _openDialog(c);
      await c.enterText(_field, 'אמר רבי');
      await c.settle();
    },
    act: (c) {
      _stateAtAct = _search();
      return c.tap(find.byKey(const ValueKey('search-dialog-submit')));
    },
    expect: (c) => _when(_doneFor(_search(), 'אמר רבי')),
  ),
  ProbeAction(
    // The user scrolls to the end of the results: the list loads the next
    // page by itself (auto load near the end).
    'search scroll to end',
    setup: (c) async {
      await _searchFor(c, 'אמר רבי');
      _before = _search()!.results.length;
    },
    act: (c) async {
      final scrollable = find
          .descendant(
            of: find.byType(TantivySearchResults),
            matching: find.byType(Scrollable),
          )
          .first;
      final state = c.tester.state<ScrollableState>(scrollable);
      state.position.jumpTo(state.position.maxScrollExtent);
    },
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
    setup: (c) async {
      await _searchFor(c, 'גמילות חסדים');
      final now = _search()!.sortBy.name;
      _sortFrom = _sortLabels[now]!;
      _sortTo = now == 'catalogue' ? 'generation' : 'catalogue';
      await c.tap(find.text(_sortFrom).last);
      await c.settle();
    },
    act: (c) => c.tap(find.text(_sortLabels[_sortTo]!).last),
    expect: (c) {
      final s = _search();
      return _when(s != null && _done(s) && s.sortBy.name == _sortTo);
    },
  ),
  ProbeAction(
    'search open result',
    setup: (c) => _searchFor(c, 'גמילות חסדים'),
    act: (c) => c.tap(find.byType(EngineResultCard).first),
    // With the preview pane on (default) a click shows the result in it.
    expect: (c) {
      final tab = c.tabs.state.currentTab;
      return (tab is SearchingTab && tab.previewTarget.value != null) ||
              c.tabs.state.tabs.any((t) => t is TextBookTab)
          ? find.byType(TantivySearchResults)
          : _never;
    },
  ),
]);

// For search_diag_test.dart.
Future<void> startForDiag(ProbeContext c) => _start(c);
Future<void> closeDialogsForDiag(ProbeContext c) => _closeDialogs(c);
