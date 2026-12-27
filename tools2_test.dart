// btn-tools2: open each tool from the tools panel (cold = first in process,
// warm = later repetitions). Local scenario, never committed to a PR branch.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/tools/acronyms_dictionary/acronyms_dictionary_screen.dart';
import 'package:otzaria/tools/aramaic_dictionary/aramaic_dictionary_screen.dart';
import 'package:otzaria/tools/biographies/biographies_screen.dart';
import 'package:otzaria/tools/shamor_zachor/screens/shamor_zachor_main_screen.dart';
import 'package:otzaria/tools/tikkun_korim/view/tikkun_korim_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

ProbeAction _open(String name, String label, Type screen) => ProbeAction(
  name,
  setup: (c) async {
    await c.closeAllTabs();
    await c.tap(nav('כלים'));
    await c.settle();
  },
  act: (c) => c.tap(
    find.descendant(of: find.byType(ToolTile), matching: find.text(label)),
  ),
  expect: (c) => find.byType(screen),
  reset: (c) => c.closeAllTabs(),
);

final actions = <ProbeAction>[
  _open('open tikkun korim', 'תיקון קוראים', TikkunKorimScreen),
  _open('open shamor zachor', 'שמור וזכור', ShamorZachorMainScreen),
  _open('open aramaic dictionary', 'מילון ארמי-עברי', AramaicDictionaryScreen),
  _open('open acronyms', 'ראשי תיבות', AcronymsDictionaryScreen),
  _open('open biographies', 'ביוגרפיות', BiographiesScreen),
];

void main() => runActionProbe(actions);
