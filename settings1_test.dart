// btn-settings1: opening the settings, every tab, search in the settings and a
// switch, with a text book open behind the settings window.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings1_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/search/settings_search_field.dart';
import 'package:otzaria/settings/search/settings_search_results_view.dart';
import 'package:otzaria/settings/tabs/settings_tabs_exports.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/navigation/sidebar_nav_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder side(String label) => find.descendant(
  of: find.byType(SidebarNavItem),
  matching: find.text(label),
);

Finder searchField() => find.descendant(
  of: find.byType(SettingsSearchField),
  matching: find.byType(TextField),
);

/// A book open behind the settings (once), then the settings on [tab].
Future<void> inSettings(ProbeContext c, String tab) async {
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
  if (searchField().evaluate().isNotEmpty) {
    await c.enterText(searchField(), '');
  }
  await c.settle();
  await c.tap(side(tab));
  await c.settle();
}

ProbeAction tabAction(String name, String from, String to, Type page) =>
    ProbeAction(
      'settings tab $name',
      setup: (c) => inSettings(c, from),
      act: (c) => c.tap(side(to)),
      expect: (c) => find.byType(page),
    );

Finder _perBookSwitch() => find.byWidgetPredicate(
  (w) => w is SettingsSwitchTile && w.title == 'שמירת התאמות לכל ספר בנפרד',
);
bool _perBookWas = false;

void main() => runActionProbe([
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
  tabAction('text', 'מראה', 'כתב', TextSettingsTab),
  tabAction('library', 'מראה', 'ספרייה', LibrarySettingsTab),
  tabAction('tools', 'מראה', 'כלים', ToolsSettingsTab),
  tabAction('shortcuts', 'מראה', 'קיצורי מקשים', ShortcutsSettingsTab),
  tabAction('system', 'מראה', 'מערכת', SystemSettingsTab),
  tabAction('about', 'מראה', 'אודות', AboutSettingsTab),
  tabAction('design', 'מערכת', 'מראה', DesignSettingsTab),
  ProbeAction(
    'settings search type',
    setup: (c) => inSettings(c, 'מראה'),
    act: (c) => c.enterText(searchField(), 'גופן'),
    expect: (c) => find.byType(SettingsSearchResultsView),
  ),
  ProbeAction(
    'settings switch per-book',
    setup: (c) async {
      await inSettings(c, 'כתב');
      await Scrollable.ensureVisible(
        c.tester.element(_perBookSwitch()),
        alignment: 0.5,
      );
      await c.settle();
      _perBookWas =
          (c.tester.widget(_perBookSwitch()) as SettingsSwitchTile).value;
    },
    act: (c) => c.tap(
      find.descendant(of: _perBookSwitch(), matching: find.byType(Switch)),
    ),
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is SettingsSwitchTile &&
          w.title == 'שמירת התאמות לכל ספר בנפרד' &&
          w.value != _perBookWas,
    ),
  ),
]);
