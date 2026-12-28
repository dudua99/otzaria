// load-panels: the side panels / menus of #8306 (library, find-ref, search,
// history, bookmarks, workspaces). Local probe scenario, never committed to an
// app branch.
import '../support/action_probe.dart';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/library/view/library_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';
import 'package:otzaria/workspaces/view/workspaces_view.dart';

const _titles = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'יהושע', 'שופטים',
  'תהילים', 'משלי', 'איוב', 'רות', 'אסתר', 'דניאל', 'עזרא', 'שמואל א',
];

SidePanelsController get _panels => SidePanelsController.current;
TitleBarFlyoutController get _flyout =>
    TitleBarFlyoutController.forWindow(AppWindowKeys.current);

Future<void> _tabs(ProbeContext c) async {
  _panels.close();
  _flyout.close();
  await c.settle();
  if (c.tabs.state.tabs.length >= _titles.length) return;
  await c.closeAllTabs();
  for (final t in _titles) {
    try {
      await c.openBook(t);
    } catch (e) {
      probeLog('loadpanels: could not open $t: $e');
    }
  }
  await c.settle();
}

Finder _field(Type panel) => find.descendant(
  of: find.descendant(
    of: find.byType(panel),
    matching: find.byType(OtzariaSearchField),
  ),
  matching: find.byType(EditableText),
);

Finder _categoryRow() => find.byType(LibraryCategoryRow);

Finder _bookRow(bool Function(String) test) => find.byWidgetPredicate(
  (w) => w is LibraryBookRow && test(w.book.title),
);

Future<void> _openLibrary(ProbeContext c) async {
  await _tabs(c);
  _panels.open(SidePanel.library);
  await c.waitFor(() => _categoryRow().evaluate().isNotEmpty, 'library rows');
  await c.settle();
  final field = _field(LibraryPanel);
  if (field.evaluate().isNotEmpty) {
    await c.enterText(field, '');
    await c.settle();
  }
}

Future<void> _closePanel(ProbeContext c) async {
  _panels.close();
  await c.settle();
}

Future<void> _closeFlyout(ProbeContext c) async {
  _flyout.close();
  await c.settle();
}

int _rowsBefore = 0;

final actions = <ProbeAction>[
  ProbeAction(
    'library first open',
    setup: _tabs,
    act: (c) async => _panels.open(SidePanel.library),
    expect: (c) => _categoryRow().hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'library second open',
    setup: (c) async {
      await _openLibrary(c);
      await _closePanel(c);
    },
    act: (c) async => _panels.open(SidePanel.library),
    expect: (c) => _categoryRow().hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'library typing letters',
    setup: _openLibrary,
    act: (c) async {
      const q = 'שולחן ערוך';
      for (var i = 1; i <= q.length; i++) {
        await c.enterText(_field(LibraryPanel), q.substring(0, i));
        await Future<void>.delayed(const Duration(milliseconds: 150));
      }
    },
    expect: (c) => _bookRow((t) => t.startsWith('שולחן ערוך')).hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'library filter one-shot',
    setup: _openLibrary,
    act: (c) => c.enterText(_field(LibraryPanel), 'משנה ברורה'),
    expect: (c) => _bookRow((t) => t == 'משנה ברורה').hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'library open folder',
    setup: _openLibrary,
    act: (c) async {
      _rowsBefore = _categoryRow().evaluate().length;
      await c.tap(_categoryRow().first);
    },
    expect: (c) => _categoryRow().evaluate().length > _rowsBefore
        ? _categoryRow().first
        : find.byKey(const ValueKey('never')),
    reset: _closePanel,
  ),
  ProbeAction(
    'library close',
    setup: _openLibrary,
    act: (c) async => _panels.close(),
    expect: (c) => find.byType(LibraryPanel).evaluate().isEmpty
        ? find.byType(MaterialApp)
        : find.byKey(const ValueKey('never')),
  ),
  ProbeAction(
    'findref open',
    setup: _tabs,
    act: (c) async => _panels.open(SidePanel.findRef),
    expect: (c) => _field(FindRefPanel).hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'findref typing',
    setup: (c) async {
      await _tabs(c);
      _panels.open(SidePanel.findRef);
      await c.waitFor(
        () => _field(FindRefPanel).evaluate().isNotEmpty,
        'findref field',
      );
      await c.settle();
    },
    act: (c) async {
      const q = 'משנה ברורה סימן א';
      for (var i = 1; i <= q.length; i++) {
        await c.enterText(_field(FindRefPanel), q.substring(0, i));
        await Future<void>.delayed(const Duration(milliseconds: 120));
      }
    },
    expect: (c) => find
        .descendant(
          of: find.byType(FindRefPanel),
          matching: find.textContaining('משנה ברורה'),
        )
        .hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'switch library to findref',
    setup: _openLibrary,
    act: (c) async => _panels.open(SidePanel.findRef),
    expect: (c) => _field(FindRefPanel).hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'search panel open',
    setup: _tabs,
    act: (c) async => _panels.openSearch(),
    expect: (c) => find.byType(SearchDialog).hitTestable(),
    reset: _closePanel,
  ),
  ProbeAction(
    'history open',
    setup: _tabs,
    act: (c) async => _flyout.open(TitleBarFlyout.history),
    expect: (c) => find.byType(HistoryView).hitTestable(),
    reset: _closeFlyout,
  ),
  ProbeAction(
    'bookmarks open',
    setup: _tabs,
    act: (c) async => _flyout.open(TitleBarFlyout.bookmarks),
    expect: (c) => find.byType(BookmarkView).hitTestable(),
    reset: _closeFlyout,
  ),
  ProbeAction(
    'workspaces open',
    setup: _tabs,
    act: (c) async => _flyout.open(TitleBarFlyout.workspaces),
    expect: (c) => find.byType(WorkspacesView).hitTestable(),
    reset: _closeFlyout,
  ),
];

void main() => runActionProbe(actions);
