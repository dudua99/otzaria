// load-settings: settings screen + search, personal notes, bookmarks, history,
// workspace dialog, and the disk writes that small actions cause.
// "+2s" actions wait 2 s inside act so debounced writes (history 1.5 s) are counted.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/search/settings_search_field.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/tour_target_keys.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/navigation/sidebar_nav_item.dart';
import 'package:otzaria/workspaces/view/workspace_switcher_dialog.dart';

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

Finder tooltipStarts(String prefix) => find.byWidgetPredicate(
  (w) => w is Tooltip && (w.message ?? '').startsWith(prefix),
);

Future<void> wait2(ProbeContext c) =>
    Future<void>.delayed(const Duration(milliseconds: 2200));

const _books = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'יהושע', 'שופטים',
  'ישעיהו', 'ירמיהו', 'יחזקאל', 'תהילים', 'משלי', 'איוב', 'רות', 'אסתר',
];

Future<void> ensureTabs(ProbeContext c) async {
  if (c.tabs.state.tabs.length >= _books.length) return;
  for (final t in _books) {
    if (c.tabs.state.tabs.any((x) => x.title == t)) continue;
    await c.openBook(t);
  }
  await c.settle();
}

Future<void> toReader(ProbeContext c) async {
  final r = nav('עיון');
  if (r.evaluate().isNotEmpty) await c.tap(r);
  await c.settle();
}

Future<void> inSettings(ProbeContext c, String tab) async {
  await ensureTabs(c);
  if (find.byType(MySettingsScreen).evaluate().isEmpty) {
    await c.tap(nav('הגדרות'));
    await c.waitFor(
      () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
      'settings',
    );
  }
  if (searchField().evaluate().isNotEmpty) await c.enterText(searchField(), '');
  await c.settle();
  await c.tap(side(tab));
  await c.settle();
}

Future<void> closeTop(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

Finder _perBookSwitch() => find.byWidgetPredicate(
  (w) => w is SettingsSwitchTile && w.title == 'שמירת התאמות לכל ספר בנפרד',
);
bool _perBookWas = false;
int _target = 0;

ProbeAction font(String name) => ProbeAction(
  name,
  setup: (c) async {
    await ensureTabs(c);
    await toReader(c);
  },
  act: (c) async {
    final bloc = c.appContext.read<SettingsBloc>();
    _fontTarget = bloc.state.fontSize == 26 ? 28 : 26;
    bloc.add(UpdateFontSize(_fontTarget));
    await c.waitFor(() => bloc.state.fontSize == _fontTarget, 'font');
  },
  expect: (c) => find.byType(Scaffold),
);
double _fontTarget = 26;

void main() => runActionProbe([
  font('font change, settings never opened'),
  ProbeAction(
    'tab switch 15 +2s',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
      _target = (c.tabs.state.currentTabIndex + 1) % c.tabs.state.tabs.length;
    },
    act: (c) async {
      c.tabs.add(SetCurrentTab(_target));
      await c.waitFor(() => c.tabs.state.currentTabIndex == _target, 'switch');
      await wait2(c);
    },
    expect: (c) => find.byType(Scaffold),
  ),
  ProbeAction(
    'settings open',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
    },
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.byType(MySettingsScreen),
    reset: (c) => toReader(c),
  ),
  ProbeAction(
    'settings switch +2s',
    setup: (c) async {
      await inSettings(c, 'כתב');
      await c.tester.ensureVisible(_perBookSwitch().last);
      await c.settle();
      _perBookWas =
          (c.tester.widget(_perBookSwitch()) as SettingsSwitchTile).value;
    },
    act: (c) async {
      await c.tap(_perBookSwitch());
      await wait2(c);
    },
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is SettingsSwitchTile &&
          w.title == 'שמירת התאמות לכל ספר בנפרד' &&
          w.value != _perBookWas,
    ),
  ),
  ProbeAction(
    'settings search type',
    setup: (c) => inSettings(c, 'מראה'),
    act: (c) => c.enterText(searchField(), 'גופן'),
    expect: (c) => find.byType(MySettingsScreen),
  ),
  ProbeAction(
    'settings closed idle 10s',
    setup: (c) async {
      await inSettings(c, 'כתב');
      await toReader(c);
    },
    act: (c) => Future<void>.delayed(const Duration(seconds: 10)),
    expect: (c) => find.byType(Scaffold),
  ),
  font('font change, settings hidden'),
  ProbeAction(
    'history dialog open',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
    },
    act: (c) => c.tap(find.byKey(TourTargetKeys.of(c.appContext).titleBarHistoryButton)),
    expect: (c) => find.byType(HistoryDialog),
    reset: (c) => closeTop(c, find.byType(HistoryDialog)),
  ),
  ProbeAction(
    'bookmarks dialog open',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
    },
    act: (c) => c.tap(find.byKey(TourTargetKeys.of(c.appContext).titleBarBookmarkButton)),
    expect: (c) => find.byType(BookmarksDialog),
    reset: (c) => closeTop(c, find.byType(BookmarksDialog)),
  ),
  ProbeAction(
    'workspace dialog open +2s',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
    },
    act: (c) async {
      await c.tap(tooltipStarts('החלף שולחן עבודה').first);
      await wait2(c);
    },
    expect: (c) => find.byType(WorkspaceSwitcherDialog),
    reset: (c) => closeTop(c, find.byType(WorkspaceSwitcherDialog)),
  ),
  ProbeAction(
    'reader idle 10s',
    setup: (c) async {
      await ensureTabs(c);
      await toReader(c);
    },
    act: (c) => Future<void>.delayed(const Duration(seconds: 10)),
    expect: (c) => find.byType(Scaffold),
  ),
]);
