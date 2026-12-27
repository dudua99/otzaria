// load-reader actions (LOCAL, never committed). Marks go to $LEDGER_DIR/marks.tsv
// so that the SQL ledger (patched sqlite3) can be split per action.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

final _ledger = Platform.environment['LEDGER_DIR'];
void mark(String what) {
  if (_ledger == null) return;
  File('$_ledger/marks.tsv').writeAsStringSync(
    '${DateTime.now().microsecondsSinceEpoch}\t$what\n',
    mode: FileMode.append,
  );
}

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Future<void> _settledBook(ProbeContext c) async {
  await c.waitFor(() {
    final s = _loaded(c);
    if (s == null || s.content.isEmpty) return false;
    final flags = s.loadedLineFlags;
    return (flags == null || !flags.contains(false)) && !s.linksLoading;
  }, 'book settled', timeout: const Duration(seconds: 240));
  await c.settle();
}

Future<void> _book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await _settledBook(c);
}

int _topLine = -1;

ProbeAction _m(ProbeAction a) => ProbeAction(
  a.name,
  setup: (c) async {
    mark('setup\t${a.name}');
    await a.setup?.call(c);
  },
  act: (c) async {
    mark('act\t${a.name}');
    await a.act(c);
  },
  expect: a.expect,
  reset: (c) async {
    mark('reset\t${a.name}');
    await a.reset?.call(c);
  },
);

ProbeAction _openFromLibrary(String title) => ProbeAction(
  'open $title',
  setup: (c) async {
    await c.closeAllTabs();
    await c.tap(nav('ספרייה'));
    await c.settle();
    await c.enterText(
      find.descendant(
        of: find.byType(OtzariaSearchField),
        matching: find.byType(TextField),
      ),
      title,
    );
    await c.waitFor(() => bookTile(title).evaluate().isNotEmpty, 'book tile');
    await c.settle();
  },
  act: (c) async {
    await c.tap(bookTile(title));
    await Future<void>.delayed(const Duration(milliseconds: 60));
    await c.tap(bookTile(title));
  },
  expect: (c) => find.descendant(
    of: find.byType(ReadingTabStrip),
    matching: find.textContaining(title),
  ),
);

ProbeAction _scroll(String title) => ProbeAction(
  'scroll 200 lines $title',
  setup: (c) async {
    await _book(c, title);
    _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
  },
  act: (c) async {
    final center = c.tester.getCenter(find.byType(ReadingTabStrip)) +
        const Offset(0, 350);
    for (var i = 0; i < 400; i++) {
      final top = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
      if (top - _topLine >= 200) break;
      c.tester.binding.handlePointerEvent(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, 120)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
  },
  expect: (c) {
    final now = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
    return now - _topLine >= 200
        ? find.byType(ReadingTabStrip)
        : find.byKey(const ValueKey('never'));
  },
);

ProbeAction _nextSegments(String title) => ProbeAction(
  'next segment x5 $title',
  setup: (c) async {
    await _book(c, title);
    _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
  },
  act: (c) async {
    for (var i = 0; i < 5; i++) {
      final before = _loaded(c)?.visibleIndices.firstOrNull ?? -1;
      await c.tap(find.byTooltip(RegExp(r'^הקטע הבא')));
      await c.waitFor(
        () => (_loaded(c)?.visibleIndices.firstOrNull ?? -1) > before,
        'moved',
      );
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
  },
  expect: (c) => (_loaded(c)?.visibleIndices.firstOrNull ?? -1) > _topLine
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction _switchBack() => ProbeAction(
  'switch tab and back',
  setup: (c) async {
    await _book(c, 'ברכות');
    await c.openBook('בראשית');
    await _settledBook(c);
  },
  act: (c) async {
    await c.tap(
      find.descendant(
        of: find.byType(CustomTitleBar),
        matching: find.textContaining('ברכות'),
      ),
    );
    await c.waitFor(() => c.tabs.state.currentTab?.title == 'ברכות', 'b');
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    await c.tap(
      find.descendant(
        of: find.byType(CustomTitleBar),
        matching: find.textContaining('בראשית'),
      ),
    );
  },
  expect: (c) => c.tabs.state.currentTab?.title == 'בראשית'
      ? find.byType(ReadingTabStrip)
      : find.byKey(const ValueKey('never')),
);

ProbeAction _scrollJustOpened(String title, int line) => ProbeAction(
  'scroll just opened $title@$line',
  setup: (c) async {
    await c.closeAllTabs();
    final tab = TextBookTab(
      book: await c.textBook(title),
      index: line,
      commentators: const [],
    );
    c.tabs.add(AddTab(tab));
    await c.waitFor(
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      'book $title',
    );
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _topLine = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
  },
  act: (c) async {
    final center = c.tester.getCenter(find.byType(ReadingTabStrip)) +
        const Offset(0, 350);
    for (var i = 0; i < 400; i++) {
      final top = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
      if (top - _topLine >= 200) break;
      c.tester.binding.handlePointerEvent(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, 120)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
  },
  expect: (c) {
    final now = _loaded(c)?.visibleIndices.firstOrNull ?? 0;
    return now - _topLine >= 200
        ? find.byType(ReadingTabStrip)
        : find.byKey(const ValueKey('never'));
  },
);

final actions = <ProbeAction>[
  _scrollJustOpened('משנה ברורה', 9000),
  _scrollJustOpened('שולחן ערוך, אורח חיים', 2500),
  _openFromLibrary('בראשית'),
  _openFromLibrary('ברכות'),
  _openFromLibrary('משנה ברורה'),
  _scroll('בראשית'),
  _scroll('ברכות'),
  _nextSegments('בראשית'),
  _nextSegments('ברכות'),
  _switchBack(),
].map(_m).toList();

void main() => runActionProbe(actions);
