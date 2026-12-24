// btn-readerB2: submenus of the reader's context menu (rb6) and the text
// display panel (TextBookDisplayPanel).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_display/view/text_display_bar_button.dart';

import '../support/action_probe.dart';

Finder _line(int index) => find.descendant(
  of: find.byType(CombinedView).first,
  matching: find.byWidgetPredicate(
    (w) => w is ReaderLineBlock && w.lineIndex == index,
  ),
);

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Future<void> _closeOverlays(ProbeContext c) async {
  for (var i = 0; i < 3; i++) {
    if (find.text('העתקה').evaluate().isNotEmpty ||
        find.byType(TextDisplayPopupPanel).evaluate().isNotEmpty) {
      await c.tester.tapAt(const Offset(640, 790));
      await c.settle();
    }
  }
}

/// The book is open and finished opening (whole text + links window).
Future<void> _reader(ProbeContext c, [String title = 'בראשית']) async {
  await _closeOverlays(c);
  final tab = c.tabs.state.currentTab;
  if (tab is! TextBookTab || tab.book.title != title) {
    await c.closeAllTabs();
    await c.openBook(title);
  }
  await c.waitFor(() => _line(2).evaluate().isNotEmpty, 'reader lines');
  await c.waitFor(() {
    final s = _loaded(c);
    final flags = s?.loadedLineFlags;
    return s != null &&
        !s.linksLoading &&
        (flags == null || !flags.contains(false));
  }, 'book settled', timeout: const Duration(seconds: 240));
  await c.settle(quiet: const Duration(milliseconds: 500));
}

Future<void> _menu(ProbeContext c) async {
  await _reader(c);
  await c.rightClick(_line(2));
  await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
  await c.settle();
}

Future<void> _panel(ProbeContext c) async {
  await _reader(c);
  await c.tap(find.byTooltip(textDisplayMenuTooltip).last);
  await c.waitFor(
    () => find.byType(TextDisplayPopupPanel).evaluate().isNotEmpty,
    'display panel',
  );
  await c.settle();
}

bool _punctuationRemoved(ProbeContext c) =>
    _loaded(c)?.bodyDisplayProfile.removePunctuation ?? false;
bool _wasRemoved = false;

final actions = <ProbeAction>[
  ProbeAction(
    'commentators submenu',
    setup: _menu,
    act: (c) => c.tap(find.text('מפרשים על פסקה זו').last),
    expect: (c) => find.textContaining('אונקלוס'),
    reset: _closeOverlays,
  ),
  ProbeAction(
    'links submenu',
    setup: _menu,
    act: (c) => c.tap(find.text('קישורים').last),
    expect: (c) => find.textContaining('רש"י'),
    reset: _closeOverlays,
  ),
  ProbeAction(
    'display panel open',
    setup: (c) async {
      await _reader(c);
      await c.settle();
    },
    act: (c) => c.tap(find.byTooltip(textDisplayMenuTooltip).last),
    expect: (c) => find.byType(TextDisplayPopupPanel),
    reset: _closeOverlays,
  ),
  ProbeAction(
    'display panel punctuation',
    setup: (c) async {
      await _panel(c);
      _wasRemoved = _punctuationRemoved(c);
    },
    act: (c) => c.tap(find.text('סימני פיסוק').last),
    expect: (c) => _punctuationRemoved(c) != _wasRemoved
        ? find.byType(TextDisplayPopupPanel)
        : find.byKey(const ValueKey('never')),
    reset: _closeOverlays,
  ),
];

void main() => runActionProbe(actions);
