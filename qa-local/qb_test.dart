// qa-btn-readerB (local, not for a PR), from readerb_test.dart: the report dialog
// on a big, a small and a medium book, cold sample only (--warm 0).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

import '../support/action_probe.dart';

Finder _line(int index) => find.descendant(
  of: find.byType(CombinedView).first,
  matching: find.byWidgetPredicate(
    (w) => w is ReaderLineBlock && w.lineIndex == index,
  ),
);

Future<void> _closeOverlays(ProbeContext c) async {
  for (var i = 0; i < 3; i++) {
    final dialogs = find.byType(Dialog);
    if (dialogs.evaluate().isNotEmpty) {
      Navigator.of(c.tester.element(dialogs.last)).pop();
      await c.settle();
      continue;
    }
    if (find.text('העתקה').evaluate().isNotEmpty ||
        find.text('ייצוא הספר').evaluate().isNotEmpty) {
      await c.tester.tapAt(const Offset(640, 790));
      await c.settle();
    }
  }
}

Future<void> _reader(ProbeContext c, [String title = 'בראשית']) async {
  await _closeOverlays(c);
  final tab = c.tabs.state.currentTab;
  if (tab is! TextBookTab || tab.book.title != title) {
    await c.closeAllTabs();
    await c.openBook(title);
  }
  await c.waitFor(() => _line(2).evaluate().isNotEmpty, 'reader lines');
  await c.settle(quiet: const Duration(milliseconds: 500));
}

const _bigBook = 'מיקרופדיה תלמודית';

ProbeAction _reportIn(String title) => ProbeAction(
  'report eq $title',
  setup: (c) async {
    await _reader(c, title);
    await c.rightClick(_line(3));
    await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
    await c.settle();
  },
  act: (c) => c.tap(find.text('דווח על טעות בספר').last),
  expect: (c) => find.byType(Dialog),
  reset: _closeOverlays,
);

Future<void> _menuBig(ProbeContext c) async {
  await _reader(c, _bigBook);
  await c.rightClick(_line(3));
  await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
  await c.settle();
}

Future<void> _menu(ProbeContext c) async {
  await _reader(c);
  await c.rightClick(_line(2));
  await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
  await c.settle();
}

Future<void> _toolbar(ProbeContext c, String tooltip) async {
  await _reader(c);
  if (find.byTooltip(tooltip).evaluate().isEmpty) {
    await c.tap(find.byTooltip(RegExp('^עוד פעולות')));
    await c.waitFor(
      () =>
          find.text(tooltip).evaluate().isNotEmpty ||
          find.byTooltip(tooltip).evaluate().isNotEmpty,
      'overflow menu',
    );
    await c.settle();
  }
}

Future<void> _actToolbar(ProbeContext c, String tooltip) async {
  final text = find.text(tooltip);
  if (text.evaluate().isNotEmpty) {
    await c.tap(text.last);
  } else {
    await c.tap(find.byTooltip(tooltip).last);
  }
}

final actions = <ProbeAction>[
  ProbeAction(
    'report big',
    setup: _menuBig,
    act: (c) => c.tap(find.text('דווח על טעות בספר').last),
    expect: (c) => find.byType(Dialog),
    reset: _closeOverlays,
  ),
  _reportIn('בראשית'),
  _reportIn('ברכות'),
  // Control: the big book's opening work finished (3 s without a frame)
  // before the right click.
  ProbeAction(
    'report big settled',
    setup: (c) async {
      await _reader(c, _bigBook);
      await c.settle(
        quiet: const Duration(seconds: 3),
        timeout: const Duration(seconds: 60),
      );
      await c.rightClick(_line(3));
      await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
      await c.settle(
        quiet: const Duration(seconds: 2),
        timeout: const Duration(seconds: 30),
      );
    },
    act: (c) => c.tap(find.text('דווח על טעות בספר').last),
    expect: (c) => find.byType(Dialog),
    reset: _closeOverlays,
  ),
];

void main() => runActionProbe(actions);
