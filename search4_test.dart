// btn-search4 actions of the action probe: the in-book search pane.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/search4_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';

import '../support/action_probe.dart';

const _big = 'מיקרופדיה תלמודית';
const _small = 'בראשית';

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
  timeout: const Duration(seconds: 240),
);

Future<void> _book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c) != null, 'book loaded');
  await c.settle();
  await _warmed(c);
}

final _searchButton = find.byWidgetPredicate(
  (w) => w is BarButton && w.tooltip.startsWith('חיפוש ('),
);

Future<void> _pressSearchButton(ProbeContext c) async {
  await c.waitFor(() => _searchButton.evaluate().isNotEmpty, 'search button');
  c.tester.widget<BarButton>(_searchButton.first).onPressed!();
}

Future<void> _openSearch(ProbeContext c) async {
  await _pressSearchButton(c);
  await c.settle();
  await c.waitFor(
    () => find.byType(TextBookSearchView).evaluate().isNotEmpty,
    'in-book search view',
    timeout: const Duration(seconds: 30),
  );
  await c.settle();
}

final _field = find.descendant(
  of: find.byType(TextBookSearchView),
  matching: find.byType(TextField),
);

String _countText() {
  for (final e in find.textContaining('נמצאו').evaluate()) {
    final w = e.widget;
    if (w is Text) return w.data ?? '';
  }
  return '';
}

Future<void> _searched(ProbeContext c, String title, String query) async {
  await _book(c, title);
  await _openSearch(c);
  await c.enterText(_field, query);
  await c.waitFor(
    () => find.textContaining('נמצאו').evaluate().isNotEmpty,
    'results',
    timeout: const Duration(seconds: 120),
  );
  await c.settle();
}

final _never = find.byKey(const ValueKey('never'));
int _top = -1;
String _count = '';

final actions = <ProbeAction>[
  ProbeAction(
    'ib open pane',
    setup: (c) => _book(c, _small),
    act: (c) => _pressSearchButton(c),
    expect: (c) => find.byType(TextBookSearchView),
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib key small',
    setup: (c) async {
      await _book(c, _small);
      await _openSearch(c);
    },
    act: (c) => c.enterText(_field, 'אלהים'),
    expect: (c) => find.textContaining('נמצאו'),
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib key big',
    setup: (c) async {
      await _book(c, _big);
      await _openSearch(c);
    },
    act: (c) => c.enterText(_field, 'אלהים'),
    expect: (c) => find.textContaining('נמצאו'),
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib next result big',
    setup: (c) async {
      await _searched(c, _big, 'אלהים');
      _top = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(find.byTooltip('התוצאה הבאה')),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now != _top ? find.byType(TextBookSearchView) : _never;
    },
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib whole word off big',
    setup: (c) async {
      await _searched(c, _big, 'אלהים');
      _count = _countText();
    },
    act: (c) => c.tap(find.byTooltip(RegExp(r'^מחפש מילים שלמות'))),
    expect: (c) {
      final now = _countText();
      return now.isNotEmpty && now != _count
          ? find.byType(TextBookSearchView)
          : _never;
    },
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib regex big',
    setup: (c) async {
      await _book(c, _big);
      await _openSearch(c);
    },
    act: (c) => c.enterText(_field, '/אלהים\\S*/'),
    expect: (c) => find.textContaining('נמצאו'),
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib clear big',
    setup: (c) => _searched(c, _big, 'אלהים'),
    act: (c) => c.tap(
      find.descendant(
        of: find.byType(TextBookSearchView),
        matching: find.byTooltip('נקה'),
      ),
    ),
    expect: (c) =>
        find.textContaining('נמצאו').evaluate().isEmpty &&
            (_loaded(c)?.searchText ?? 'x').isEmpty
        ? find.byType(TextBookSearchView)
        : _never,
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'ib close pane big',
    setup: (c) => _searched(c, _big, 'אלהים'),
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) => find.byType(TextBookSearchView).evaluate().isEmpty
        ? _searchButton
        : _never,
    reset: (c) => c.closeAllTabs(),
  ),
];

void main() => runActionProbe(actions);
