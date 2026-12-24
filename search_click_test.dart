// btn-search scenarios: the search screen, one row per user action.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/models/search_preview_target.dart';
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

SearchPreviewTarget? _shownBefore;

SearchPreviewTarget? _shown(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is SearchingTab ? tab.previewTarget.value : null;
}

Future<void> _previewFirst(ProbeContext c) async {
  await _searchFor(c, 'גמילות חסדים');
  await c.tap(find.byType(EngineResultCard).first);
  await c.waitFor(() => _shown(c) != null, 'preview of the first result');
  await c.settle();
  _shownBefore = _shown(c);
}

void main() => runActionProbe([
  ProbeAction(
    // btn-click300b: the pane shows result 1, the user clicks result 2.
    'search switch preview',
    setup: _previewFirst,
    act: (c) => c.tap(find.byType(EngineResultCard).at(1)),
    expect: (c) {
      final now = _shown(c);
      return _when(now != null && !identical(now, _shownBefore));
    },
    reset: _start,
  ),
  ProbeAction(
    // The pane is closed: the first click waits as before (control row).
    'search first preview',
    setup: (c) => _searchFor(c, 'גמילות חסדים'),
    act: (c) => c.tap(find.byType(EngineResultCard).first),
    expect: (c) => _when(_shown(c) != null),
    reset: _start,
  ),
  ProbeAction(
    // Double click on another result while the pane is open: opens the book.
    'search double click opens',
    setup: _previewFirst,
    act: (c) async {
      await c.tap(find.byType(EngineResultCard).at(1));
      await Future<void>.delayed(const Duration(milliseconds: 90));
      await c.tap(find.byType(EngineResultCard).at(1));
    },
    expect: (c) => _when(c.tabs.state.tabs.any((t) => t is TextBookTab)),
    reset: _start,
  ),
]);
