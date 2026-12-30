// perf30-joinB: 15 text tabs. Font size change (load-hidden3), the title-bar
// flyouts (history / bookmarks / workspaces, since #8306 they are not routes),
// a plain dialog over the reader (load-settings, ModalRoute.of), a tab switch.
// "+2s" actions wait 2 s inside act so debounced saves (workspaces) are counted.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/tour_target_keys.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/workspaces/view/workspaces_view.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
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
  await ensureTabs(c);
  final r = nav('עיון');
  if (r.evaluate().isNotEmpty) await c.tap(r);
  await c.settle();
}

TitleBarFlyoutController flyouts(ProbeContext c) =>
    TitleBarFlyoutController.of(c.tester.element(find.byType(Scaffold).first));

Future<void> closeFlyout(ProbeContext c) async {
  flyouts(c).close();
  await c.settle();
}

double _fontTarget = 26;
ProbeAction font(String name) => ProbeAction(
  name,
  setup: toReader,
  act: (c) async {
    final bloc = c.appContext.read<SettingsBloc>();
    _fontTarget = bloc.state.fontSize == 26 ? 28 : 26;
    bloc.add(UpdateFontSize(_fontTarget));
    await c.waitFor(() => bloc.state.fontSize == _fontTarget, 'font');
  },
  expect: (c) => find.byType(Scaffold),
);

int _tab = 0;

void main() => runActionProbe([
  font('font change'),
  ProbeAction(
    'history flyout open',
    setup: toReader,
    act: (c) => c.tap(
      find.byKey(TourTargetKeys.of(c.appContext).titleBarHistoryButton),
    ),
    expect: (c) => find.byType(HistoryView),
    reset: closeFlyout,
  ),
  ProbeAction(
    'bookmarks flyout open',
    setup: toReader,
    act: (c) => c.tap(
      find.byKey(TourTargetKeys.of(c.appContext).titleBarBookmarkButton),
    ),
    expect: (c) => find.byType(BookmarkView),
    reset: closeFlyout,
  ),
  ProbeAction(
    'workspaces flyout open +2s',
    setup: toReader,
    act: (c) async {
      flyouts(c).toggle(TitleBarFlyout.workspaces);
      await wait2(c);
    },
    expect: (c) => find.byType(WorkspacesView),
    reset: closeFlyout,
  ),
  ProbeAction(
    'dialog over reader open',
    setup: toReader,
    act: (c) async {
      showDialog<void>(
        context: c.tester.element(find.byType(Scaffold).first),
        builder: (_) => const AlertDialog(content: Text('probe dialog')),
      );
    },
    expect: (c) => find.text('probe dialog'),
    reset: (c) async {
      final at = find.text('probe dialog').evaluate();
      if (at.isNotEmpty) Navigator.of(at.first).pop();
      await c.settle();
    },
  ),
  ProbeAction(
    'tab switch +2s',
    setup: toReader,
    act: (c) async {
      _tab = (_tab + 3) % c.tabs.state.tabs.length;
      c.tabs.add(SetCurrentTab(_tab));
      await wait2(c);
    },
    expect: (c) => find.byType(Scaffold),
  ),
]);
