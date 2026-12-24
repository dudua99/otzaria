// btn-comm2 F: a line click in the reader while a commentators tab of the same
// book is open (the tab listens to selectedIndex and reloads the chapter's links).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

import '../support/action_probe.dart';

Finder _never() => find.byKey(const ValueKey('never'));

TextBookTab? _bookTab(ProbeContext c) =>
    c.tabs.state.tabs.whereType<TextBookTab>().firstOrNull;

int? _selected(ProbeContext c) {
  final s = _bookTab(c)?.bloc.state;
  return s is TextBookLoaded ? s.selectedIndex : null;
}

int _target = 2;

Finder _line(int index) => find.descendant(
  of: find.byType(CombinedView).first,
  matching: find.byWidgetPredicate(
    (w) => w is ReaderLineBlock && w.lineIndex == index,
  ),
);

Future<void> _reader(ProbeContext c, {required bool commentatorsTab}) async {
  final hasTab = c.tabs.state.tabs.length > 1;
  if (_bookTab(c) == null || hasTab != commentatorsTab) {
    await c.closeAllTabs();
    await c.openBook('בראשית');
    await c.settle();
    if (commentatorsTab) {
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
      await c.tap(find.text('פתח כרטיסיית מפרשים').last);
      await c.waitFor(() => c.tabs.state.tabs.length > 1, 'commentators tab');
      await c.settle(quiet: const Duration(seconds: 1));
    }
  }
  if (c.tabs.state.currentTabIndex != 0) {
    c.tabs.add(const SetCurrentTab(0));
    await c.waitFor(() => c.tabs.state.currentTabIndex == 0, 'book tab');
  }
  await c.waitFor(() => _line(2).evaluate().isNotEmpty, 'reader lines');
  await c.settle(quiet: const Duration(seconds: 1));
  _target = _selected(c) == 2 ? 3 : 2;
}

ProbeAction _click(String name, {required bool commentatorsTab}) =>
    ProbeAction(
      name,
      setup: (c) => _reader(c, commentatorsTab: commentatorsTab),
      act: (c) => c.tap(_line(_target)),
      expect: (c) =>
          _selected(c) == _target ? find.byType(CombinedView) : _never(),
    );

final actions = <ProbeAction>[
  _click('line click', commentatorsTab: false),
  _click('line click, commentators tab open', commentatorsTab: true),
];

void main() => runActionProbe(actions);
