// btn-nav actions of the action probe.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/text_book/view/toc_navigator_screen.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';

import '../support/action_probe.dart';

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

/// Waits until the reader holds the whole book (background warming done).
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

/// The book has finished opening: whole text warmed and the links window
/// applied. A jump measured earlier also carries the opening's late states
/// (btn-nav4: on weak they rebuilt the whole reader list 4 more times).
Future<void> _settledBook(ProbeContext c, String title) async {
  await _book(c, title);
  await _warmed(c);
  await c.waitFor(
    () => _loaded(c)?.linksLoading == false,
    'links window applied',
  );
  await c.settle();
}

Future<void> _book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c) != null, 'book loaded');
  await c.settle();
}

Future<void> _openSearch(ProbeContext c) async {
  // Setup only: the toolbar button's own handler (a click on it can land on
  // an overlay of the title bar in this harness).
  final button = find.byWidgetPredicate(
    (w) => w is BarButton && w.tooltip.startsWith('חיפוש ('),
  );
  await c.waitFor(() => button.evaluate().isNotEmpty, 'search button');
  c.tester.widget<BarButton>(button.first).onPressed!();
  await c.settle();
  await c.waitFor(
    () => find.byType(TextBookSearchView).evaluate().isNotEmpty,
    'in-book search view',
    timeout: const Duration(seconds: 30),
  );
  await c.settle();
}

int _topLine = -1;

ProbeAction _search(String name, String title, String query) => ProbeAction(
  name,
  setup: (c) async {
    await _book(c, title);
    await _warmed(c);
    await _openSearch(c);
  },
  act: (c) => c.enterText(
    find.descendant(
      of: find.byType(TextBookSearchView),
      matching: find.byType(TextField),
    ),
    query,
  ),
  expect: (c) => find.textContaining('נמצאו'),
  reset: (c) => c.closeAllTabs(),
);

final actions = <ProbeAction>[
  ProbeAction(
    'open nav panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      // Background warming changes loadedLineFlags and rebuilds the reader;
      // the action measures the panel, not the warming.
      await _warmed(c);
      final s = _loaded(c);
      if (s != null && s.showLeftPane) {
        await c.tap(find.byType(NavPanelToggleButton));
        await c.settle();
      }
    },
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) => find.byType(TocViewer),
  ),
  ProbeAction(
    'toc jump',
    setup: (c) async {
      await _book(c, 'בראשית');
      final s = _loaded(c);
      if (s != null && !s.showLeftPane) {
        await c.tap(find.byType(NavPanelToggleButton));
        await c.settle();
      }
      await c.waitFor(
        () => find.byType(TocViewer).evaluate().isNotEmpty,
        'toc',
      );
      await c.settle();
      _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(
      find
          .descendant(
            of: find.byType(TocViewer),
            matching: find.byType(NavTreeTile),
          )
          .at(6),
    ),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now != _topLine && now > 0
          ? find.byType(TocViewer)
          : find.byKey(const ValueKey('never'));
    },
  ),
  ProbeAction(
    'next chapter',
    setup: (c) async {
      await _settledBook(c, 'בראשית');
      _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(find.byTooltip(RegExp(r'^הדף/פרק הבא'))),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now > _topLine
          ? find.byType(NavPanelToggleButton)
          : find.byKey(const ValueKey('never'));
    },
  ),
  ProbeAction(
    'next segment',
    setup: (c) async {
      await _settledBook(c, 'בראשית');
      _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(find.byTooltip(RegExp(r'^הקטע הבא'))),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now > _topLine
          ? find.byType(NavPanelToggleButton)
          : find.byKey(const ValueKey('never'));
    },
  ),
  _search('in-book search small', 'בראשית', 'אלהים'),
  _search('in-book search big', 'מיקרופדיה תלמודית', 'אלהים'),
  // Dragging the edge of the open nav panel: one width change per frame.
  ProbeAction(
    'drag nav panel edge',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      final s = _loaded(c);
      if (s != null && !s.showLeftPane) {
        await c.tap(find.byType(NavPanelToggleButton));
      }
      await c.waitFor(
        () => find.byType(TocViewer).evaluate().isNotEmpty,
        'nav panel open',
      );
      await c.settle();
    },
    act: (c) async {
      final handle = c.tester.widget<ResizableDragHandle>(
        find
            .descendant(
              of: find.byType(AdaptiveSidePane),
              matching: find.byType(ResizableDragHandle),
            )
            .first,
      );
      handle.onDragStart?.call();
      for (var i = 0; i < 40; i++) {
        handle.onDragDelta?.call(i < 20 ? 6.0 : -6.0);
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
      handle.onDragEnd?.call();
    },
    expect: (c) => find.byType(TocViewer),
  ),
];

void main() => runActionProbe(actions);
