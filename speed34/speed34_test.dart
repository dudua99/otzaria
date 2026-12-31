// speed34 (LOCAL measurement, never committed to an app branch): opening the
// library and a large category (שו״ת > אחרונים, 272 books), opening the
// settings, every settings page, and switching between them.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed34_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/library_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/settings/search/settings_search_field.dart';
import 'package:otzaria/settings/tabs/settings_tabs_exports.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/navigation/sidebar_nav_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder side(String label) => find.descendant(
  of: find.byType(SidebarNavItem),
  matching: find.text(label),
);

Finder _libraryField() => find.descendant(
  of: find.descendant(
    of: find.byType(LibraryPanel),
    matching: find.byType(OtzariaSearchField),
  ),
  matching: find.byType(TextField),
);

const _top = 'שו״ת';
const _sub = 'אחרונים';

Finder _category(String title, {String? parent}) => find
    .byWidgetPredicate(
      (w) =>
          w is LibraryCategoryRow &&
          w.category.title == title &&
          (parent == null || w.category.parent?.title == parent),
    )
    .hitTestable();

bool? _expanded(String title, {String? parent}) {
  final f = _category(title, parent: parent);
  if (f.evaluate().isEmpty) return null;
  return (f.evaluate().first.widget as LibraryCategoryRow).isExpanded;
}

/// The row of [sub] (under [top]) shows it open.
Finder _isOpen(String sub, String top) => find.byWidgetPredicate(
  (w) =>
      w is LibraryCategoryRow &&
      w.category.title == sub &&
      w.category.parent?.title == top &&
      w.isExpanded == true,
);

/// A book row of [sub] (under [top]) on screen.
Finder _bookIn(String sub, String top) => find
    .byWidgetPredicate(
      (w) =>
          w is LibraryBookRow &&
          w.book.category?.title == sub &&
          w.book.category?.parent?.title == top,
    )
    .hitTestable();

Finder _showMore() => find.byType(LibraryShowMoreRow).hitTestable();

Future<void> _toLibrary(ProbeContext c) async {
  if (c.tabs.state.tabs.isEmpty) {
    await c.openBook('בראשית');
    await c.settle();
  }
  for (var i = 0; i < 3 && _libraryField().evaluate().isEmpty; i++) {
    await c.tap(nav('ספרייה'));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  await c.waitFor(() => _libraryField().evaluate().isNotEmpty, 'library');
  await c.enterText(_libraryField(), '');
  await c.settle();
}

Future<void> _setTop(ProbeContext c, bool open) async {
  await c.waitFor(() => _category(_top).evaluate().isNotEmpty, 'top row');
  if (_expanded(_top) != open) {
    await c.tap(_category(_top));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
}

Future<void> _setSub(ProbeContext c, bool open) async {
  await c.waitFor(
    () => _category(_sub, parent: _top).evaluate().isNotEmpty,
    'sub row',
  );
  if (_expanded(_sub, parent: _top) != open) {
    await c.tap(_category(_sub, parent: _top));
    await c.settle();
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
}

/// The library closed, a book open behind it, the tree folded.
Future<void> _libraryClosed(ProbeContext c) async {
  await _toLibrary(c);
  if (_category(_top).evaluate().isNotEmpty) {
    if (_expanded(_sub, parent: _top) == true) await _setSub(c, false);
    await _setTop(c, false);
  }
  await c.tap(nav('עיון'));
  await c.settle();
  await Future<void>.delayed(const Duration(milliseconds: 500));
}

Finder _searchField() => find.descendant(
  of: find.byType(SettingsSearchField),
  matching: find.byType(TextField),
);

Future<void> _inSettings(ProbeContext c, String tab) async {
  if (c.tabs.state.tabs.isEmpty) {
    await c.openBook('בראשית');
    await c.settle();
  }
  if (find.byType(MySettingsScreen).evaluate().isEmpty) {
    await c.tap(nav('הגדרות'));
    await c.waitFor(
      () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
      'settings',
    );
  }
  if (_searchField().evaluate().isNotEmpty) {
    await c.enterText(_searchField(), '');
  }
  await c.settle();
  await c.tap(side(tab));
  await c.settle();
}

ProbeAction _tab(String name, String from, String to, Type page) =>
    ProbeAction(
      'settings tab $name',
      setup: (c) => _inSettings(c, from),
      act: (c) => c.tap(side(to)),
      expect: (c) => find.byType(page),
    );

void main() => runActionProbe([
  ProbeAction(
    'library open',
    setup: _libraryClosed,
    act: (c) => c.tap(nav('ספרייה')),
    expect: (c) => _category(_top),
  ),
  ProbeAction(
    'library expand top',
    setup: (c) async {
      await _toLibrary(c);
      if (_expanded(_top) == true) {
        if (_expanded(_sub, parent: _top) == true) await _setSub(c, false);
      }
      await _setTop(c, false);
    },
    act: (c) => c.tap(_category(_top)),
    expect: (c) => _category(_sub, parent: _top),
  ),
  ProbeAction(
    'library expand large',
    setup: (c) async {
      await _toLibrary(c);
      await _setTop(c, true);
      await _setSub(c, false);
    },
    act: (c) => c.tap(_category(_sub, parent: _top)),
    expect: (c) => _isOpen(_sub, _top),
  ),
  ProbeAction(
    'library show all',
    setup: (c) async {
      // a fresh "show more" needs the folder closed and opened again only
      // while the panel is new; it stays full afterwards, so measure the
      // first time it appears and otherwise the reopen of the full folder.
      await _toLibrary(c);
      await _setTop(c, true);
      await _setSub(c, true);
    },
    act: (c) async {
      if (_showMore().evaluate().isNotEmpty) await c.tap(_showMore());
    },
    expect: (c) => _bookIn(_sub, _top),
  ),
  ProbeAction(
    'library collapse large',
    setup: (c) async {
      await _toLibrary(c);
      await _setTop(c, true);
      await _setSub(c, true);
    },
    act: (c) => c.tap(_category(_sub, parent: _top)),
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is LibraryCategoryRow &&
          w.category.title == _sub &&
          w.category.parent?.title == _top &&
          w.isExpanded == false,
    ),
  ),
  ProbeAction(
    'settings open',
    setup: (c) async {
      if (c.tabs.state.tabs.isEmpty) await c.openBook('בראשית');
      await c.tap(nav('עיון'));
      await c.settle();
    },
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.byType(DesignSettingsTab),
  ),
  _tab('text', 'מראה', 'כתב', TextSettingsTab),
  _tab('library', 'מראה', 'ספרייה', LibrarySettingsTab),
  _tab('tools', 'מראה', 'כלים', ToolsSettingsTab),
  _tab('shortcuts', 'מראה', 'קיצורי מקשים', ShortcutsSettingsTab),
  _tab('system', 'מראה', 'מערכת', SystemSettingsTab),
  _tab('about', 'מראה', 'אודות', AboutSettingsTab),
  _tab('design', 'מערכת', 'מראה', DesignSettingsTab),
  _tab('library from text', 'כתב', 'ספרייה', LibrarySettingsTab),
  _tab('system from library', 'ספרייה', 'מערכת', SystemSettingsTab),
]);
