// btn-tabs2 question 3 actions (LOCAL, never committed), 15 tabs.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';

import '../support/action_probe.dart';

List<TextBook>? _books;

Future<List<TextBook>> _realBooks() async {
  if (_books != null) return _books!;
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList()
    ..sort((a, b) => a.title.compareTo(b.title));
  // 41 books spread over the library, fixed for every run.
  final step = all.length ~/ 41;
  return _books = [for (var i = 0; i < 41; i++) all[i * step]];
}

/// Exactly [n] tabs, the last one current and shown in the reader.
Future<void> ensureTabs(ProbeContext c, int n) async {
  final books = await _realBooks();
  final state = c.tabs.state;
  final ok =
      state.tabs.length == n &&
      [
        for (final t in state.tabs) t.title,
      ].join('|').startsWith(books.first.title);
  if (!ok) {
    await c.closeAllTabs();
    for (var i = 0; i < n - 1; i++) {
      c.tabs.add(
        AddTab(TextBookTab(book: books[i], index: 0, commentators: const [])),
      );
    }
    await c.settle();
    await c.openBook(books[n - 1].title);
  }
  if (c.tabs.state.currentTabIndex != n - 1) {
    c.tabs.add(SetCurrentTab(n - 1));
  }
  await c.settle();
}

ProbeAction switchTab(int n) => ProbeAction(
  'switch tab $n',
  setup: (c) => ensureTabs(c, n),
  act: (c) async => c.tabs.add(SetCurrentTab(n - 2)),
  expect: (c) => c.tabs.state.currentTabIndex == n - 2
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction closeTab(int n) => ProbeAction(
  'close tab $n',
  setup: (c) => ensureTabs(c, n),
  // The X of the current tab; with many narrow tabs it is not on screen, then
  // the same RemoveTab the X sends.
  act: (c) async {
    final x = find.byTooltip(RegExp(r'^סגור כרטיסייה \('));
    if (n <= 3 && x.evaluate().isNotEmpty) return c.tap(x);
    c.tabs.add(RemoveTab(c.tabs.state.currentTab!));
  },
  expect: (c) => c.tabs.state.tabs.length == n - 1
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction reopenTab(int n) => ProbeAction(
  'reopen closed tab $n',
  setup: (c) async {
    await ensureTabs(c, n);
    c.tabs.add(RemoveTab(c.tabs.state.currentTab!));
    await c.settle();
  },
  act: (c) async => c.tabs.add(const RestoreLastClosedTab()),
  expect: (c) => c.tabs.state.tabs.length == n
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction moveTab(int n) => ProbeAction(
  'move tab $n',
  setup: (c) async {
    await c.closeAllTabs();
    await ensureTabs(c, n);
  },
  // The drop of a drag: the same MoveTab the strip sends.
  act: (c) async => c.tabs.add(MoveTab(c.tabs.state.tabs[2], n - 3)),
  expect: (c) => c.tabs.state.tabs[2].title != _books![2].title
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction pinTab(int n) => ProbeAction(
  'pin tab $n',
  setup: (c) async {
    await ensureTabs(c, n);
    for (final t in c.tabs.state.tabs.where((t) => t.isPinned).toList()) {
      c.tabs.add(TogglePinTab(t));
    }
    await c.settle();
  },
  act: (c) async => c.tabs.add(TogglePinTab(c.tabs.state.tabs[4])),
  expect: (c) => c.tabs.state.tabs.any((t) => t.isPinned)
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction splitTab(int n) => ProbeAction(
  'side by side $n',
  setup: (c) => ensureTabs(c, n),
  act: (c) async => c.tabs.add(
    CreateCombinedTab(
      rightTab: c.tabs.state.currentTab!,
      leftTab: c.tabs.state.tabs[0],
    ),
  ),
  expect: (c) => c.tabs.state.tabs.length == n - 1
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

void main() => runActionProbe([
  moveTab(15),
  pinTab(15),
  splitTab(15),
]);
