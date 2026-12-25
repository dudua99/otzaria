// btn-tools1b step 2 (local scenario, never committed to the app branch).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_settings_panel.dart';
import 'package:otzaria/tools/gematria/gematria_search_screen.dart';
import 'package:otzaria/tools/measurement_converter/measurement_converter_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/widgets/layout/floating_panel.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder tile(String label) =>
    find.descendant(of: find.byType(ToolTile), matching: find.text(label));

Future<void> launcher(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('כלים'));
  await c.waitFor(() => tile('לוח שנה').evaluate().isNotEmpty, 'launcher');
  await c.settle();
}

Future<void> calendar(ProbeContext c) async {
  if (find.byType(CalendarWidget).evaluate().isEmpty) {
    await launcher(c);
    await c.tap(tile('לוח שנה'));
    await c.waitFor(
      () => find.byType(CalendarWidget).evaluate().isNotEmpty,
      'calendar',
    );
  }
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'tools launcher open',
    setup: (c) async {
      await c.closeAllTabs();
      await c.settle();
    },
    act: (c) => c.tap(nav('כלים')),
    expect: (c) => tile('גימטריה'),
  ),
  ProbeAction(
    'open calendar',
    setup: launcher,
    act: (c) => c.tap(tile('לוח שנה')),
    expect: (c) => find.byType(CalendarWidget),
  ),
  ProbeAction(
    'open measurement converter',
    setup: launcher,
    act: (c) => c.tap(tile('מדות ושיעורים')),
    expect: (c) => find.byType(MeasurementConverterScreen),
  ),
  ProbeAction(
    'open gematria',
    setup: launcher,
    act: (c) => c.tap(tile('גימטריה')),
    expect: (c) => find.byType(GematriaSearchScreen),
  ),
  ProbeAction(
    'calendar week view',
    setup: calendar,
    act: (c) => c.tap(find.text('שבוע')),
    expect: (c) => find.byWidgetPredicate(
      (w) => w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('week-'),
    ),
    reset: (c) async {
      await c.tap(find.text('חודש'));
      await c.settle();
    },
  ),
  ProbeAction(
    'calendar jump to date',
    setup: calendar,
    act: (c) => c.tap(find.byTooltip('מעבר לתאריך')),
    expect: (c) => find.byType(FloatingPanel),
    reset: (c) async {
      await c.tap(find.byTooltip('סגור מעבר לתאריך'));
      await c.settle();
    },
  ),
  ProbeAction(
    'calendar settings panel',
    setup: calendar,
    act: (c) => c.tap(find.byTooltip('הגדרות לוח שנה')),
    expect: (c) => find.byType(CalendarSettingsPanel),
    reset: (c) async {
      await c.tap(find.byTooltip('הגדרות לוח שנה'));
      await c.settle();
    },
  ),
  ProbeAction(
    'calendar times panel',
    setup: calendar,
    act: (c) => c.tap(find.byTooltip('זמנים')),
    expect: (c) => find.byType(CalendarWidget),
    reset: (c) async {
      await c.tap(find.byTooltip('זמנים'));
      await c.settle();
    },
  ),
  ProbeAction(
    'calendar events panel',
    setup: calendar,
    act: (c) => c.tap(find.byTooltip('אירועים')),
    expect: (c) => find.byType(CalendarWidget),
    reset: (c) async {
      await c.tap(find.byTooltip('אירועים'));
      await c.settle();
    },
  ),
];

void main() => runActionProbe(actions);
