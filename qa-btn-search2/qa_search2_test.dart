// qa-btn-search2: in-book search in בית יוסף — open the pane, the first search
// of a whole word, then the same word typed letter by letter (keys 2..7).
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/qa_search2_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';

import '../support/action_probe.dart';

const _title = 'בית יוסף';
const _word = 'פרוזבול';

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Future<void> _warmed(ProbeContext c) => c.waitFor(
  () {
    final s = _loaded(c);
    if (s == null || s.content.isEmpty) return false;
    final flags = s.loadedLineFlags;
    return flags == null || !flags.contains(false);
  },
  'whole book warmed',
  timeout: const Duration(seconds: 400),
);

bool _bookOpen(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab && tab.book.title == _title && _loaded(c) != null;
}

Future<void> _book(ProbeContext c) async {
  await c.closeAllTabs();
  await c.openBook(_title);
  await c.waitFor(() => _loaded(c) != null, 'book loaded',
      timeout: const Duration(seconds: 120));
  await c.settle();
  await _warmed(c);
  await c.settle();
}

final _view = find.byType(TextBookSearchView);
final _field = find.descendant(of: _view, matching: find.byType(TextField));

TextBookSearchViewState _state(ProbeContext c) =>
    c.tester.state<TextBookSearchViewState>(_view.first);

Future<void> _pressSearch(ProbeContext c) async {
  final button = find.byWidgetPredicate(
    (w) => w is BarButton && w.tooltip.startsWith('חיפוש ('),
  );
  await c.waitFor(() => button.evaluate().isNotEmpty, 'search button');
  c.tester.widget<BarButton>(button.first).onPressed!();
}

Future<void> _openSearch(ProbeContext c) async {
  if (_view.evaluate().isNotEmpty) return;
  await _pressSearch(c);
  await c.settle();
  await c.waitFor(() => _view.evaluate().isNotEmpty, 'in-book search view',
      timeout: const Duration(seconds: 30));
  await c.settle();
}

// The results list object of the last applied search: a new list object is
// assigned only when a search finished (_applySearchResults).
Object? _before;
String _target = '';

Finder _applied(ProbeContext c) {
  if (_view.evaluate().isEmpty) return find.byKey(const ValueKey('never'));
  final s = _state(c);
  final done = !identical(s.searchResults, _before) &&
      s.searchTextController.text == _target &&
      s.searchResults.isNotEmpty;
  return done ? find.textContaining('נמצאו') : find.byKey(const ValueKey('never'));
}

Future<void> _type(ProbeContext c, String text) async {
  _before = _view.evaluate().isEmpty ? null : _state(c).searchResults;
  _target = text;
  await c.enterText(_field, text);
}

Future<void> _typeAndWait(ProbeContext c, String text) async {
  if (_view.evaluate().isNotEmpty &&
      _state(c).searchTextController.text == text &&
      _state(c).searchResults.isNotEmpty) {
    return;
  }
  await _type(c, text);
  await c.waitFor(
      () => _applied(c).evaluate().isNotEmpty, 'results for "$text"',
      timeout: const Duration(seconds: 240));
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'open search pane',
    setup: (c) async {
      if (!_bookOpen(c) || _view.evaluate().isNotEmpty) await _book(c);
    },
    act: _pressSearch,
    expect: (c) => _field,
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'first search $_word',
    setup: (c) async {
      await _book(c);
      await _openSearch(c);
    },
    act: (c) => _type(c, _word),
    expect: _applied,
  ),
  for (var k = 2; k <= _word.length; k++)
    ProbeAction(
      'key $k ${_word.substring(0, k)}',
      setup: (c) async {
        if (!_bookOpen(c)) await _book(c);
        await _openSearch(c);
        await _typeAndWait(c, _word.substring(0, k - 1));
      },
      act: (c) => _type(c, _word.substring(0, k)),
      expect: _applied,
    ),
];

void main() => runActionProbe(actions);
