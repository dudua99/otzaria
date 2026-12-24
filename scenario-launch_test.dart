// btn-launch actions (local scenario, not committed to an app branch).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/library/view/library_browser.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> reading(ProbeContext c) async {
  await c.closeAllTabs();
  await c.openBook('בראשית');
}

Future<void> closeDialog(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

Future<void> closeLauncher(ProbeContext c) async {
  if (find.byType(ToolsLauncherPanel).evaluate().isNotEmpty) {
    await c.tap(nav('עיון'));
    await c.settle();
  }
}

bool _full = false;

final actions = <ProbeAction>[
  ProbeAction(
    'nav library',
    setup: reading,
    act: (c) => c.tap(nav('ספרייה')),
    expect: (c) => find.byType(LibraryBrowser),
  ),
  ProbeAction(
    'nav reading',
    setup: (c) async {
      await reading(c);
      await c.tap(nav('ספרייה'));
      await c.settle();
    },
    act: (c) => c.tap(nav('עיון')),
    expect: (c) => find.byType(ReadingTabStrip),
  ),
  ProbeAction(
    'nav search',
    setup: reading,
    act: (c) => c.tap(nav('חיפוש')),
    expect: (c) => find.byType(EnhancedSearchField),
  ),
  ProbeAction(
    'nav find-ref',
    setup: reading,
    act: (c) => c.tap(nav('איתור')),
    expect: (c) => find.byType(FindRefDialog),
    reset: (c) => closeDialog(c, find.byType(FindRefDialog)),
  ),
  ProbeAction(
    'nav tools',
    setup: reading,
    act: (c) => c.tap(nav('כלים')),
    expect: (c) => find.byType(ToolsLauncherPanel),
    reset: closeLauncher,
  ),
  ProbeAction(
    'nav extensions',
    setup: reading,
    act: (c) => c.tap(nav('הרחבות')),
    expect: (c) => find.byType(ToolsLauncherPanel),
    reset: closeLauncher,
  ),
  ProbeAction(
    'nav settings',
    setup: reading,
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.byType(MySettingsScreen),
  ),
  ProbeAction(
    'full screen',
    setup: (c) async {
      await reading(c);
      _full = find.byTooltip(RegExp('^צא ממסך מלא')).evaluate().isNotEmpty;
    },
    act: (c) => c.tap(
      find.byTooltip(RegExp(_full ? '^צא ממסך מלא' : '^מסך מלא')).first,
    ),
    expect: (c) => find.byTooltip(RegExp(_full ? '^מסך מלא' : '^צא ממסך מלא')),
  ),
];

void main() => runActionProbe(actions);
