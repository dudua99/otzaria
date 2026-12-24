// The 12 example actions of the action probe, one from each area of the app.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_breadcrumb_bar.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

Finder nav(String label) =>
    find.descendant(of: find.byType(NavRailItem), matching: find.text(label));

Future<void> book(ProbeContext c, [String title = 'בראשית']) async {
  await c.closeAllTabs();
  await c.openBook(title);
}

Future<void> escape(ProbeContext c) async {
  await c.key(LogicalKeyboardKey.escape);
  await c.settle();
}

double _fontSize = 0;

final actions = <ProbeAction>[
  ProbeAction(
    'open text book',
    setup: (c) async {
      await c.closeAllTabs();
      await c.tap(nav('ספרייה'));
      await c.settle();
      await c.enterText(
        find.descendant(
          of: find.byType(OtzariaSearchField),
          matching: find.byType(TextField),
        ),
        'בראשית',
      );
      await c.waitFor(
        () => bookTile('בראשית').evaluate().isNotEmpty,
        'book tile',
      );
      await c.settle();
    },
    // Double click on the tile (a single click only shows the preview).
    act: (c) async {
      await c.tap(bookTile('בראשית'));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await c.tap(bookTile('בראשית'));
    },
    expect: (c) => find.descendant(
      of: find.byType(ReadingTabStrip),
      matching: find.textContaining('בראשית'),
    ),
  ),
  ProbeAction(
    'switch tab',
    setup: (c) async {
      await book(c, 'שמות');
      await c.openBook('בראשית');
      await c.settle();
    },
    act: (c) => c.tap(
      find.descendant(
        of: find.byType(ReadingTabStrip),
        matching: find.textContaining('שמות'),
      ),
    ),
    expect: (c) => (c.tabs.state.currentTab?.title ?? '').contains('שמות')
        ? find.byType(ReadingTabStrip)
        : find.byKey(const ValueKey('never')),
  ),
  ProbeAction(
    'open commentary panel',
    setup: (c) => book(c),
    act: (c) => c.key(LogicalKeyboardKey.keyC, control: true, shift: true),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'choose commentator',
    setup: (c) async {
      await book(c);
      await c.key(LogicalKeyboardKey.keyC, control: true, shift: true);
      await c.settle();
      if (find.byType(CommentatorsSelectionPanel).evaluate().isEmpty) {
        await c.tap(find.byTooltip('בחירת מפרשים'));
        await c.settle();
      }
    },
    act: (c) => c.tap(
      find.descendant(
        of: find.byType(CommentatorsSelectionPanel),
        matching: find.textContaining('רש'),
      ),
    ),
    expect: (c) => find.descendant(
      of: find.byType(CommentatorsSelectionPanel),
      matching: find.byWidgetPredicate((w) => w is Checkbox && w.value == true),
    ),
  ),
  ProbeAction(
    'font bigger',
    setup: (c) async {
      await book(c);
      final state = c.tabs.state.currentTab;
      _fontSize = state is TextBookTab && state.bloc.state is TextBookLoaded
          ? (state.bloc.state as TextBookLoaded).fontSize
          : 0;
    },
    act: (c) => c.key(LogicalKeyboardKey.equal, control: true),
    expect: (c) {
      final tab = c.tabs.state.currentTab;
      final s = tab is TextBookTab ? tab.bloc.state : null;
      return s is TextBookLoaded && s.fontSize > _fontSize
          ? find.byType(ReadingTabStrip)
          : find.byKey(const ValueKey('never'));
    },
  ),
  ProbeAction(
    'in-book search',
    setup: (c) async {
      await book(c);
      await c.key(LogicalKeyboardKey.keyF, control: true);
      await c.settle();
    },
    act: (c) => c.enterText(
      find.descendant(
        of: find.byType(TextBookSearchView),
        matching: find.byType(TextField),
      ),
      'אלהים',
    ),
    expect: (c) => find.textContaining('נמצאו'),
  ),
  ProbeAction(
    'find-ref typing',
    setup: (c) async {
      await c.closeAllTabs();
      await c.key(LogicalKeyboardKey.keyO, control: true);
      await c.settle();
    },
    act: (c) => c.enterText(
      find.descendant(
        of: find.byType(FindRefDialog),
        matching: find.byType(TextField),
      ),
      'ברכות ב',
    ),
    expect: (c) => find
        .descendant(
          of: find.byType(FindRefDialog),
          matching: find.textContaining('ברכות ב'),
        )
        .hitTestable(),
    reset: escape,
  ),
  ProbeAction(
    'library category',
    setup: (c) async {
      await c.closeAllTabs();
      await c.tap(nav('ספרייה'));
      await c.settle();
      await c.tap(
        find.descendant(
          of: find.byType(CategoryGridItem),
          matching: find.textContaining('תנ'),
        ),
      );
      await c.settle();
    },
    act: (c) => c.tap(find.text('פתח תיקייה')),
    expect: (c) => find.byType(LibraryBreadcrumbBar),
    reset: (c) async {
      final home = find.byTooltip('חזרה לתיקיה הראשית');
      if (home.evaluate().isNotEmpty) await c.tap(home);
      await c.settle();
    },
  ),
  ProbeAction(
    'search submit',
    setup: (c) async {
      await c.closeAllTabs();
      await c.key(LogicalKeyboardKey.keyF, control: true, shift: true);
      await c.settle();
      await c.enterText(
        find.descendant(
          of: find.byType(EnhancedSearchField),
          matching: find.byType(TextField),
        ),
        'גמילות חסדים',
      );
      await c.settle();
    },
    act: (c) => c.tap(find.byKey(const ValueKey('search-dialog-submit'))),
    expect: (c) => find.byType(TantivySearchResults),
  ),
  ProbeAction(
    'settings open',
    setup: (c) => c.closeAllTabs(),
    act: (c) => c.tap(nav('הגדרות')),
    expect: (c) => find.text('קיצורי מקשים').hitTestable(),
    reset: (c) async {
      await c.tap(nav('ספרייה'));
      await c.settle();
    },
  ),
  ProbeAction(
    'calendar next month',
    setup: (c) async {
      await c.closeAllTabs();
      if (find.byType(CalendarWidget).evaluate().isEmpty) {
        await c.tap(nav('כלים'));
        await c.settle();
        await c.tap(
          find.descendant(
            of: find.byType(ToolTile),
            matching: find.text('לוח שנה'),
          ),
        );
        await c.waitFor(
          () => find.byType(CalendarWidget).evaluate().isNotEmpty,
          'calendar',
        );
      }
      await c.settle();
      _calendarHeader = _header();
    },
    act: (c) => c.tap(find.byTooltip('הבא')),
    expect: (c) => _header() != _calendarHeader
        ? find.byType(CalendarWidget)
        : find.byKey(const ValueKey('never')),
  ),
  ProbeAction(
    'history open',
    setup: (c) => book(c),
    act: (c) => c.key(LogicalKeyboardKey.keyH, control: true),
    expect: (c) => find.byType(HistoryView),
    reset: escape,
  ),
];

String _calendarHeader = '';

String _header() {
  final texts = find
      .descendant(
        of: find.byType(CalendarWidget),
        matching: find.byType(RichText),
      )
      .evaluate()
      .take(12)
      .map((e) => (e.widget as RichText).text.toPlainText());
  return texts.join('|');
}

void main() => runActionProbe(actions);
