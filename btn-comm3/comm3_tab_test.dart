// btn-comm3 F: a line click in the reader while a commentators tab of the same
// book is shown NEXT TO it (combined tab, both panes visible). The tab listens
// to selectedIndex and asks for the chapter's links on every click.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/commentators_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:otzaria_icons/otzaria_icons.dart';

import '../support/action_probe.dart';

Finder _never() => find.byKey(const ValueKey('never'));

TextBookTab? _bookTab(ProbeContext c) {
  for (final t in c.tabs.state.tabs) {
    if (t is TextBookTab) return t;
    if (t is CombinedTab) {
      for (final p in [t.rightTab, t.leftTab]) {
        if (p is TextBookTab) return p;
      }
    }
  }
  return null;
}

int? _selected(ProbeContext c) {
  final s = _bookTab(c)?.bloc.state;
  return s is TextBookLoaded ? s.selectedIndex : null;
}

// Lines of chapter 1 of בראשית (index 0 is the heading of the chapter).
const _lines = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13];
var _next = 0;
int _target = 2;

Finder _line(int index) => find.descendant(
  of: find.byType(CombinedView).first,
  matching: find.byWidgetPredicate(
    (w) => w is ReaderLineBlock && w.lineIndex == index,
  ),
);

Future<void> _combined(ProbeContext c) async {
  final ready =
      c.tabs.state.tabs.length == 1 && c.tabs.state.tabs.first is CombinedTab;
  if (!ready) {
    await c.closeAllTabs();
    await c.openBook('בראשית');
    await c.settle();
    await c.tap(find.byTooltip('בחר תצוגה').first);
    await c.settle();
    await c.tap(find.text('פתח כרטיסיית מפרשים').last);
    await c.waitFor(() => c.tabs.state.tabs.length > 1, 'commentators tab');
    await c.settle(quiet: const Duration(seconds: 1));
    final book = c.tabs.state.tabs.whereType<TextBookTab>().first;
    final comm = c.tabs.state.tabs.whereType<CommentatorsTab>().first;
    c.tabs.add(CreateCombinedTab(rightTab: book, leftTab: comm));
    await c.waitFor(
      () =>
          c.tabs.state.tabs.length == 1 &&
          c.tabs.state.tabs.first is CombinedTab,
      'combined tab',
    );
    await c.settle(quiet: const Duration(seconds: 2));
  }
  await c.waitFor(() => _line(2).evaluate().isNotEmpty, 'reader lines');
  await c.settle(quiet: const Duration(seconds: 1));
  _target = _lines[_next++ % _lines.length];
  if (_selected(c) == _target) _target = _lines[_next++ % _lines.length];
}

CommentatorsTab? _commTab(ProbeContext c) {
  for (final t in c.tabs.state.tabs) {
    if (t is CommentatorsTab) return t;
    if (t is CombinedTab) {
      for (final p in [t.rightTab, t.leftTab]) {
        if (p is CommentatorsTab) return p;
      }
    }
  }
  return null;
}

// Verse rows (level 1, not "all the chapter") in the tab's own navigation.
Finder _verses() => find.descendant(
  of: find.byType(CommentatorsTabScreen),
  matching: find.byWidgetPredicate(
    (w) =>
        w is NavTreeTile &&
        w.level == 1 &&
        w.icon != OtzariaIcons.book_24_regular,
  ),
);

var _verseNext = 0;
Finder _verseTarget = _never();
int? _navBefore;

Future<void> _verseSetup(ProbeContext c) async {
  await _combined(c);
  if (_verses().evaluate().isEmpty) {
    await c.tap(
      find.descendant(
        of: find.byType(CommentatorsTabScreen),
        matching: find.byType(NavPanelToggleButton),
      ),
    );
    await c.settle(quiet: const Duration(seconds: 1));
  }
  if (_verses().evaluate().isEmpty) {
    // the chapter row: selects the chapter (whole-chapter link load) and
    // opens its rows
    await c.tap(
      find.descendant(
        of: find.byType(CommentatorsTabScreen),
        matching: find.byWidgetPredicate(
          (w) => w is NavTreeTile && w.level == 0 && w.title == 'פרק א',
        ),
      ),
    );
    await c.settle(quiet: const Duration(seconds: 1));
  }
  await c.waitFor(() => _verses().evaluate().length >= 6, 'verse rows');
  await c.settle(quiet: const Duration(seconds: 1));
  final rows = _verses().evaluate().toList();
  final n = rows.length.clamp(1, 12);
  for (var tries = 0; tries < n; tries++) {
    final k = _verseNext++ % n;
    if (!(rows[k].widget as NavTreeTile).isSelected) {
      _verseTarget = _verses().at(k);
      break;
    }
  }
  _navBefore = _commTab(c)?.navigatedIndex;
  probeLog('verse rows: ${rows.length}, nav before $_navBefore');
}

final actions = <ProbeAction>[
  ProbeAction(
    'verse click in commentators pane',
    setup: _verseSetup,
    act: (c) => c.tap(_verseTarget),
    expect: (c) {
      final nav = _commTab(c)?.navigatedIndex;
      return nav != null && nav != _navBefore
          ? find.byType(CommentatorsTabScreen)
          : _never();
    },
  ),
  ProbeAction(
    'line click, commentators pane',
    setup: _combined,
    act: (c) => c.tap(_line(_target)),
    expect: (c) =>
        _selected(c) == _target ? find.byType(CombinedView) : _never(),
  ),
];

void main() => runActionProbe(actions);
