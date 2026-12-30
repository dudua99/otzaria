// perf30-weak: the ten everyday actions, measured on the weak profile.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/weak_test.dart --cpu weak --runs 7 ...
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

/// The clickable button of a navigation rail item (its label is not).
Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder bookRow(String title) => find.byWidgetPredicate(
  (w) => w is LibraryBookRow && w.book.title == title,
);

Future<void> book(ProbeContext c, [String title = 'בראשית']) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _loaded(c), 'book loaded');
  await c.settle();
}

bool _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab && tab.bloc.state is TextBookLoaded;
}

final Finder _never = find.byKey(const ValueKey('never'));

const _tenBooks = [
  'בראשית',
  'שמות',
  'ויקרא',
  'במדבר',
  'דברים',
  'יהושע',
  'שופטים',
  'ישעיהו',
  'ירמיהו',
  'יחזקאל',
];
int _switchTo = 0;

int _firstVisible(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  if (tab is! TextBookTab) return -1;
  final positions = tab.lines.positionsListener.itemPositions.value;
  if (positions.isEmpty) return -1;
  return positions
      .where((p) => p.itemTrailingEdge > 0)
      .map((p) => p.index)
      .reduce((a, b) => a < b ? a : b);
}

int _scrollStart = 0;
int _tabsBefore = 0;

Finder _libraryField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

Finder _findRefField() => find.descendant(
  of: find.byType(FindRefPanel),
  matching: find.byType(TextField),
);

Finder _findRefFirstResult() => find
    .descendant(of: find.byType(FindRefPanel), matching: find.byType(ListTile))
    .hitTestable();

final actions = <ProbeAction>[
  ProbeAction(
    'open book from library',
    setup: (c) async {
      await c.closeAllTabs();
      for (var i = 0; i < 3 && _libraryField().evaluate().isEmpty; i++) {
        await c.tap(nav('ספרייה'));
        await c.settle();
        await Future<void>.delayed(const Duration(seconds: 2));
      }
      await c.waitFor(
        () => _libraryField().evaluate().isNotEmpty,
        'library field',
      );
      await c.enterText(_libraryField(), 'בראשית');
      await c.waitFor(
        () => bookRow('בראשית').hitTestable().evaluate().isNotEmpty,
        'book row',
      );
      await c.settle();
    },
    act: (c) => c.tap(bookRow('בראשית').hitTestable().first),
    expect: (c) => _loaded(c) ? find.byType(ReadingTabStrip) : _never,
  ),
  ProbeAction(
    'open book from find-ref',
    setup: (c) async {
      await c.closeAllTabs();
      if (_findRefField().evaluate().isEmpty) await c.tap(nav('איתור'));
      await c.waitFor(
        () => _findRefField().evaluate().isNotEmpty,
        'find-ref panel',
      );
      await c.enterText(_findRefField(), 'שמות פרק ג');
      await c.waitFor(
        () => _findRefFirstResult().evaluate().isNotEmpty,
        'find-ref result',
        timeout: const Duration(seconds: 30),
      );
      await c.settle();
    },
    act: (c) => c.tap(_findRefFirstResult().first),
    expect: (c) => _loaded(c) ? find.byType(ReadingTabStrip) : _never,
  ),
  ProbeAction(
    'switch tab (10 open)',
    setup: (c) async {
      if (c.tabs.state.tabs.length != _tenBooks.length) {
        await c.closeAllTabs();
        for (final t in _tenBooks) {
          await c.openBook(t);
          await c.waitFor(() => _loaded(c), 'book $t');
        }
      }
      _switchTo = (_switchTo + 3) % _tenBooks.length;
      if (c.tabs.state.currentTab?.title == _tenBooks[_switchTo]) {
        _switchTo = (_switchTo + 1) % _tenBooks.length;
      }
      await c.settle();
    },
    act: (c) => c.tap(
      find
          .descendant(
            of: find.byType(CustomTitleBar),
            matching: find.text(_tenBooks[_switchTo]),
          )
          .first,
    ),
    expect: (c) =>
        c.tabs.state.currentTab?.title == _tenBooks[_switchTo] && _loaded(c)
        ? find.byType(ReadingTabStrip)
        : _never,
  ),
  ProbeAction(
    'open search panel',
    setup: (c) => book(c),
    act: (c) => c.tap(nav('חיפוש')),
    expect: (c) => find.byType(SearchDialog),
    reset: (c) async {
      await c.tap(nav('חיפוש'));
      await c.settle();
    },
  ),
  ProbeAction(
    'open find-ref panel',
    setup: (c) => book(c),
    act: (c) => c.tap(nav('איתור')),
    expect: (c) => find.byType(FindRefPanel),
    reset: (c) async {
      await c.tap(nav('איתור'));
      await c.settle();
    },
  ),
  ProbeAction(
    'open commentary pane',
    setup: (c) => book(c),
    act: (c) => c.tap(find.byTooltip('הצג מפרשים').first),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'open settings',
    setup: (c) => book(c),
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.byType(MySettingsScreen),
    reset: (c) async {
      await c.tap(nav('הגדרות'));
      await c.settle();
    },
  ),
  ProbeAction(
    'open page shape',
    // The view-mode menu is opened in setup; the click on its row is measured.
    setup: (c) async {
      await book(c, 'ברכות');
      await c.tap(find.byTooltip(RegExp('^בחר תצוגה')).first);
      await c.waitFor(
        () => find.text('צורת הדף').hitTestable().evaluate().isNotEmpty,
        'view-mode menu',
      );
      await c.settle();
    },
    act: (c) => c.tap(find.text('צורת הדף').hitTestable().last),
    expect: (c) => find.byType(TalmudDafView),
  ),
  ProbeAction(
    'scroll 200 lines',
    setup: (c) async {
      await book(c, 'ברכות');
      _scrollStart = _firstVisible(c);
    },
    act: (c) async {
      final center = c.tester.getCenter(find.byType(ReadingTabStrip).first);
      final at = Offset(center.dx, center.dy + 300);
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      c.tester.binding.handlePointerEvent(pointer.hover(at));
      for (var i = 0; i < 40; i++) {
        c.tester.binding.handlePointerEvent(
          pointer.scroll(const Offset(0, 300)),
        );
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
    },
    expect: (c) => _firstVisible(c) >= _scrollStart + 150
        ? find.byType(ReadingTabStrip)
        : _never,
  ),
  ProbeAction(
    'close a tab',
    setup: (c) async {
      if (c.tabs.state.tabs.length < 3) {
        await c.closeAllTabs();
        for (final t in _tenBooks.take(5)) {
          await c.openBook(t);
          await c.waitFor(() => _loaded(c), 'book $t');
        }
      }
      _tabsBefore = c.tabs.state.tabs.length;
      await c.settle();
    },
    act: (c) => c.tap(
      find
          .descendant(
            of: find.byType(CustomTitleBar),
            matching: find.byTooltip(RegExp('^סגור כרטיסייה')),
          )
          .first,
    ),
    expect: (c) => c.tabs.state.tabs.length < _tabsBefore && _loaded(c)
        ? find.byType(ReadingTabStrip)
        : _never,
  ),
];

void main() => runActionProbe(actions);
