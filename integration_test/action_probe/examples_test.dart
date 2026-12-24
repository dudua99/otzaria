// The 12 example actions of the action probe, one from each area of the app.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/history/view/history_screen.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_breadcrumb_bar.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

/// The clickable button of a navigation rail item (its label is not).
Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> book(ProbeContext c, [String title = 'בראשית']) async {
  await c.closeAllTabs();
  await c.openBook(title);
}

Future<void> clearLibrarySearch(ProbeContext c) async {
  await c.enterText(
    find.descendant(
      of: find.byType(OtzariaSearchField),
      matching: find.byType(TextField),
    ),
    '',
  );
  await c.settle();
}

/// Closes the dialog that holds [inside] (what Escape does).
Future<void> closeDialog(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

Finder _textBookButton(String tooltipStart) =>
    find.byTooltip(RegExp('^$tooltipStart'));

double _fontSize = 0;

const _commentator = 'תרגום אונקלוס על בראשית';
bool _commentatorWasOn = false;

Finder _commentatorCheckbox() => find.descendant(
  of: find.byWidgetPredicate(
    (w) => w is NavTreeTile && w.title == _commentator,
  ),
  matching: find.byType(Checkbox),
);

List<String> _activeCommentators(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s.activeCommentators : const [];
}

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
        of: find.byType(CustomTitleBar),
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
    act: (c) => c.tap(find.byTooltip('הצג מפרשים')),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'choose commentator',
    // The selection list is lazy: only rows on screen exist, so the row is one
    // near the top (Onkelos, under תורה שבכתב), and the click goes to its
    // checkbox (a click on a text matching 'רש' hit a header or a chip).
    setup: (c) async {
      await book(c);
      if (find.byType(TabbedCommentaryPanel).evaluate().isEmpty) {
        await c.tap(find.byTooltip('הצג מפרשים'));
      }
      await c.waitFor(
        () => find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty,
        'commentary panel',
      );
      await c.settle();
      if (find.byType(CommentatorsSelectionPanel).evaluate().isEmpty) {
        await c.tap(find.byTooltip('בחירת מפרשים'));
      }
      await c.waitFor(
        () => _commentatorCheckbox().evaluate().isNotEmpty,
        'commentator row',
      );
      await c.settle();
      _commentatorWasOn = _activeCommentators(c).contains(_commentator);
    },
    act: (c) => c.tap(_commentatorCheckbox()),
    expect: (c) =>
        _activeCommentators(c).contains(_commentator) != _commentatorWasOn
        ? find.byType(CommentatorsSelectionPanel)
        : find.byKey(const ValueKey('never')),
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
    act: (c) => c.tap(_textBookButton('הגדל את גודל הטקסט')),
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
      // Setup only: the toolbar button's own handler. A click on it can land
      // on the open-tabs hover card of the title bar (btn-nav, 24.12).
      final button = find.byWidgetPredicate(
        (w) => w is BarButton && w.tooltip.startsWith('חיפוש ('),
      );
      await c.waitFor(() => button.evaluate().isNotEmpty, 'search button');
      c.tester.widget<BarButton>(button.first).onPressed!();
      await c.settle();
      await c.waitFor(
        () => find.byType(TextBookSearchView).evaluate().isNotEmpty,
        'in-book search view',
        timeout: const Duration(seconds: 30),
      );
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
      await c.tap(nav('איתור'));
      await c.settle();
      await c.waitFor(
        () => find.byType(FindRefDialog).evaluate().isNotEmpty,
        'find-ref dialog',
      );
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
    reset: (c) => closeDialog(c, find.byType(FindRefDialog)),
  ),
  ProbeAction(
    'library category',
    setup: (c) async {
      await c.closeAllTabs();
      await c.tap(nav('ספרייה'));
      await c.settle();
      await clearLibrarySearch(c);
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
      await c.tap(nav('חיפוש'));
      await c.settle();
      await c.waitFor(
        () => find.byType(EnhancedSearchField).evaluate().isNotEmpty,
        'search dialog',
      );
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
    expect: (c) => find.byType(MySettingsScreen),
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
    act: (c) => c.tap(find.byTooltip(RegExp('^הצג היסטוריה'))),
    expect: (c) => find.byType(HistoryView),
    reset: (c) => closeDialog(c, find.byType(HistoryView)),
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
