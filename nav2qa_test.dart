// QA of btn-nav2: side panes open/close/drag, weak interleaved.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/text_book/view/toc_navigator_screen.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';

import '../support/action_probe.dart';

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Finder _never() => find.byKey(const ValueKey('never'));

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
  await c.settle();
}

Future<void> _nav(ProbeContext c, bool open) async {
  final s = _loaded(c);
  if (s != null && s.showLeftPane != open) {
    await c.tap(find.byType(NavPanelToggleButton));
  }
  await c.waitFor(() => _loaded(c)?.showLeftPane == open, 'nav $open');
  await c.settle();
}

Future<void> _comm(ProbeContext c, bool open) async {
  final s = _loaded(c);
  if (s != null && s.showSplitView != open) {
    await c.tap(
      open ? find.byTooltip('הצג מפרשים') : find.byTooltip('סגור חלונית'),
    );
  }
  await c.waitFor(() => _loaded(c)?.showSplitView == open, 'comm $open');
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'open nav panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, false);
    },
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) => find.byType(TocViewer),
  ),
  ProbeAction(
    'close nav panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, true);
    },
    act: (c) => c.tap(find.byType(NavPanelToggleButton)),
    expect: (c) => _loaded(c)?.showLeftPane == false &&
            find.byType(TocViewer).evaluate().isEmpty
        ? find.byType(NavPanelToggleButton)
        : _never(),
  ),
  ProbeAction(
    'drag nav panel edge',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _comm(c, false);
      await _nav(c, true);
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
  ProbeAction(
    'open commentary panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _nav(c, false);
      await _comm(c, false);
    },
    act: (c) => c.tap(find.byTooltip('הצג מפרשים')),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'close commentary panel',
    setup: (c) async {
      await _book(c, 'בראשית');
      await _nav(c, false);
      await _comm(c, true);
    },
    act: (c) => c.tap(find.byTooltip('סגור חלונית')),
    expect: (c) => _loaded(c)?.showSplitView == false &&
            find.byType(TabbedCommentaryPanel).evaluate().isEmpty
        ? find.byType(NavPanelToggleButton)
        : _never(),
  ),
];

void main() => runActionProbe(actions);
