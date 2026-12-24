// btn-tools1 actions (local scenario, never committed to the app branch).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_day_cell.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> calendar(ProbeContext c) async {
  if (find.byType(CalendarWidget).evaluate().isEmpty) {
    await c.closeAllTabs();
    await c.tap(nav('כלים'));
    await c.settle();
    await c.tap(
      find.descendant(of: find.byType(ToolTile), matching: find.text('לוח שנה')),
    );
    await c.waitFor(
      () => find.byType(CalendarWidget).evaluate().isNotEmpty,
      'calendar',
    );
  }
  await c.settle();
}

String _before = '';

String header() => find
    .descendant(of: find.byType(CalendarWidget), matching: find.byType(RichText))
    .evaluate()
    .take(12)
    .map((e) => (e.widget as RichText).text.toPlainText())
    .join('|');

Finder changed() => header() != _before
    ? find.byType(CalendarWidget)
    : find.byKey(const ValueKey('never'));

int _day = 0;

final actions = <ProbeAction>[
  ProbeAction(
    'calendar next month',
    setup: (c) async {
      await calendar(c);
      _before = header();
    },
    act: (c) => c.tap(find.byTooltip('הבא')),
    expect: (c) => changed(),
  ),
  ProbeAction(
    'calendar previous month',
    setup: (c) async {
      await calendar(c);
      _before = header();
    },
    act: (c) => c.tap(find.byTooltip('קודם')),
    expect: (c) => changed(),
  ),
  ProbeAction(
    'calendar select day',
    setup: (c) async {
      await calendar(c);
      _day = (_day + 7) % 28;
    },
    act: (c) => c.tap(find.byType(HoverableDayCell).at(7 + _day)),
    expect: (c) => find.byType(CalendarWidget),
  ),
];

void main() => runActionProbe(actions);
