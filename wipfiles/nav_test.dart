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
import 'package:otzaria/text_book/view/widgets/reader_back_button.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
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


Future<void> _panelOpen(ProbeContext c) async {
  final s = _loaded(c);
  if (s != null && !s.showLeftPane) {
    await c.tap(find.byType(NavPanelToggleButton));
    await c.settle();
  }
  await c.waitFor(() => find.byType(TocViewer).evaluate().isNotEmpty, 'toc');
  await c.settle();
}

Finder _tocTiles() =>
    find.descendant(of: find.byType(TocViewer), matching: find.byType(NavTreeTile));
Finder _tocField() =>
    find.descendant(of: find.byType(TocViewer), matching: find.byType(TextField));
int _tileCount = -1;

final btnNav3Actions = <ProbeAction>[
  // N5: typing in the heading search field of the nav panel.
  ProbeAction(
    'toc search',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      await _panelOpen(c);
      if (c.tester.widget<TextField>(_tocField().first).controller?.text.isNotEmpty ?? false) {
        await c.enterText(_tocField().first, '');
        await c.settle(quiet: const Duration(milliseconds: 800));
      }
      _tileCount = _tocTiles().evaluate().length;
    },
    act: (c) => c.enterText(_tocField().first, 'פרק כ'),
    expect: (c) => _tocTiles().evaluate().length != _tileCount
        ? find.byType(TocViewer)
        : find.byKey(const ValueKey('never')),
    reset: (c) async {
      await c.enterText(_tocField().first, '');
      await c.settle(quiet: const Duration(milliseconds: 800));
    },
  ),
  // N9: back to the previous place after a toc jump.
  ProbeAction(
    'back after jump',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      await _panelOpen(c);
      await c.tap(_tocTiles().at(8));
      await c.settle(quiet: const Duration(milliseconds: 800));
      _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(find.descendant(
      of: find.byType(ReaderBackButton),
      matching: find.byIcon(FluentIcons.bookmark_24_regular),
    ).first),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now < _topLine
          ? find.byType(NavPanelToggleButton)
          : find.byKey(const ValueKey('never'));
    },
  ),
  // N10: click on an in-book search result (closes the pane, jumps).
  ProbeAction(
    'search result jump',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      await _openSearch(c);
      await c.enterText(
        find.descendant(of: find.byType(TextBookSearchView), matching: find.byType(TextField)),
        'אלהים',
      );
      await c.waitFor(() => find.textContaining('נמצאו').evaluate().isNotEmpty, 'results');
      await c.settle(quiet: const Duration(milliseconds: 800));
      _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
    },
    act: (c) => c.tap(find.descendant(
      of: find.byType(TextBookSearchView),
      matching: find.byType(NavTreeContentRow),
    ).at(6)),
    expect: (c) {
      final now = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      return now != _topLine
          ? find.byType(NavPanelToggleButton)
          : find.byKey(const ValueKey('never'));
    },
    reset: (c) => c.closeAllTabs(),
  ),
];

final actions = <ProbeAction>[
  ...btnNav3Actions,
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
      await _book(c, 'בראשית');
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
      await _book(c, 'בראשית');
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
  ProbeAction(
    'next segment warmed',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      await Future<void>.delayed(const Duration(seconds: 3));
      await c.settle();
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
  ProbeAction(
    'next chapter warmed',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _warmed(c);
      await Future<void>.delayed(const Duration(seconds: 3));
      await c.settle();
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
