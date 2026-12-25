// btn-launch2 actions (local scenario, not committed to an app branch).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/settings/panels/reading_settings_panel.dart';
import 'package:otzaria/workspaces/view/workspace_switcher_dialog.dart';

import '../support/action_probe.dart';

Future<void> reading(ProbeContext c) async {
  await c.closeAllTabs();
  await c.openBook('בראשית');
}

Future<void> closeDialog(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

ProbeAction dialogAction(String name, String tooltip, Type type) =>
    ProbeAction(
      name,
      setup: reading,
      act: (c) => c.tap(find.byTooltip(RegExp('^$tooltip')).first),
      expect: (c) => find.byType(type),
      reset: (c) => closeDialog(c, find.byType(type)),
    );

final actions = <ProbeAction>[
  dialogAction('title history', 'הצג היסטוריה', HistoryDialog),
  dialogAction('title bookmarks', 'הצג סימניות', BookmarksDialog),
  dialogAction('title workspaces', 'החלף שולחן עבודה', WorkspaceSwitcherDialog),
  // On desktop the button toggles an overlay panel (not a route): close it
  // with the same button.
  ProbeAction(
    'title reading settings',
    setup: reading,
    act: (c) => c.tap(find.byTooltip(RegExp('^הגדרות תצוגת הספרים')).first),
    expect: (c) => find.byType(ReadingSettingsPanel),
    reset: (c) async {
      if (find.byType(ReadingSettingsPanel).evaluate().isNotEmpty) {
        await c.tap(find.byTooltip(RegExp('^הגדרות תצוגת הספרים')).first);
        await c.settle();
      }
    },
  ),
];

void main() => runActionProbe(actions);
