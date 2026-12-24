// btn-settings2b: the dialogs and services of the settings (second half):
// books list, library setup, report dialog, dynamic shortcut dialog, change of
// one shortcut, create backup, restore menu, reset dialog, a switch row.
// A text book is open behind the settings window.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/settings2b_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_report/view/app_report_dialog.dart';
import 'package:otzaria/settings/search/settings_search_field.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/shortcuts/view/shortcut_dropdown_tile.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/navigation/sidebar_nav_item.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder side(String label) => find.descendant(
  of: find.byType(SidebarNavItem),
  matching: find.text(label),
);

Finder searchField() => find.descendant(
  of: find.byType(SettingsSearchField),
  matching: find.byType(TextField),
);

Finder byTypeName(String name) =>
    find.byWidgetPredicate((w) => w.runtimeType.toString() == name);

/// The button whose label is [text] (the tap goes to the text, which is
/// inside the button).
Finder button(String text) => find.text(text).last;

Future<void> closeTop(ProbeContext c, Finder inside) async {
  final at = inside.evaluate();
  if (at.isNotEmpty) Navigator.of(at.first).pop();
  await c.settle();
}

/// A book open behind the settings (once), then the settings on [tab].
Future<void> inSettings(ProbeContext c, String tab) async {
  if (c.tabs.state.tabs.isEmpty) {
    await c.openBook('בראשית');
    await c.settle();
  }
  if (find.byType(MySettingsScreen).evaluate().isEmpty) {
    await c.tap(nav('הגדרות'));
    await c.waitFor(
      () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
      'settings',
    );
  }
  if (searchField().evaluate().isNotEmpty) {
    await c.enterText(searchField(), '');
  }
  await c.settle();
  await c.tap(side(tab));
  await c.settle();
}

Future<void> scrollTo(ProbeContext c, Finder f) async {
  await c.tester.ensureVisible(f.last);
  await c.settle();
}

Finder _libraryShortcut() => find.descendant(
  of: find.byWidgetPredicate(
    (w) =>
        w is ShortcutDropDownTile &&
        w.settingKey == 'key-shortcut-open-library-browser',
  ),
  matching: find.byType(AppDropdownField<String>),
);
String _shortcutTarget = '';

Finder _perBookSwitch() => find.byWidgetPredicate(
  (w) => w is SettingsSwitchTile && w.title == 'שמירת התאמות לכל ספר בנפרד',
);
bool _perBookWas = false;

const _booksTitle = 'רשימת הספרים';
String _booksCounter = '';

void main() => runActionProbe([
  ProbeAction(
    'shortcuts tab open',
    setup: (c) => inSettings(c, 'מראה'),
    act: (c) => c.tap(side('קיצורי מקשים')),
    expect: (c) => _libraryShortcut(),
  ),
  ProbeAction(
    'books list open',
    setup: (c) async {
      await inSettings(c, 'מערכת');
      await c.waitFor(
        () => find.text('הצג רשימה').evaluate().isNotEmpty,
        'books count',
      );
      await scrollTo(c, find.text('הצג רשימה'));
    },
    act: (c) => c.tap(button('הצג רשימה')),
    expect: (c) => byTypeName('_BookListRow'),
    reset: (c) => closeTop(c, find.text(_booksTitle)),
  ),
  ProbeAction(
    'books list type',
    setup: (c) async {
      await inSettings(c, 'מערכת');
      await scrollTo(c, find.text('הצג רשימה'));
      await c.tap(button('הצג רשימה'));
      await c.waitFor(
        () => find.text(_booksTitle).evaluate().isNotEmpty,
        'books list',
      );
      await c.settle();
      _booksCounter = _counterText(c);
    },
    act: (c) => c.enterText(
      find.descendant(
        of: byTypeName('_BooksListDialog'),
        matching: find.byType(TextField),
      ),
      'שולחן',
    ),
    expect: (c) => _counterText(c) != _booksCounter
        ? find.text(_booksTitle)
        : find.text('#none#'),
    reset: (c) => closeTop(c, find.text(_booksTitle)),
  ),
  ProbeAction(
    'library setup open',
    setup: (c) async {
      await inSettings(c, 'ספרייה');
      await c.tap(button('אפשרויות מיקום'));
      await c.waitFor(
        () => find.text('מתקדם').evaluate().isNotEmpty,
        'location menu',
      );
      await c.settle();
    },
    act: (c) => c.tap(button('מתקדם')),
    expect: (c) => byTypeName('_LibrarySetupDialogContent'),
    reset: (c) => closeTop(c, byTypeName('_LibrarySetupDialogContent')),
  ),
  ProbeAction(
    'report dialog open',
    setup: (c) async {
      await inSettings(c, 'אודות');
      await scrollTo(c, find.text('דווח על תקלה בתוכנה'));
    },
    act: (c) => c.tap(button('דווח על תקלה בתוכנה')),
    expect: (c) => find.byType(AppReportDialog),
    reset: (c) => closeTop(c, find.byType(AppReportDialog)),
  ),
  ProbeAction(
    'dynamic shortcut open',
    setup: (c) async {
      await inSettings(c, 'קיצורי מקשים');
      await scrollTo(c, find.text('הוסף קיצור דינמי'));
    },
    act: (c) => c.tap(
      find.descendant(
        of: find.ancestor(
          of: find.text('הוסף קיצור דינמי'),
          matching: find.byType(SettingsActionTile),
        ),
        matching: find.text('הוסף'),
      ),
    ),
    expect: (c) => find.text('קיצור דינמי חדש'),
    reset: (c) => closeTop(c, find.text('קיצור דינמי חדש')),
  ),
  ProbeAction(
    'shortcut change',
    setup: (c) async {
      await inSettings(c, 'קיצורי מקשים');
      final field =
          c.tester.widget(_libraryShortcut().first) as AppDropdownField<String>;
      _shortcutTarget = field.entries
          .map((e) => e.value)
          .lastWhere((v) => v != field.value);
    },
    // The menu itself is not measured: the selection callback is what a
    // click on an entry calls (bloc event, write, rebuild of the tab).
    act: (c) async => (c.tester.widget(
      _libraryShortcut().first,
    ) as AppDropdownField<String>).onSelected!(_shortcutTarget),
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is AppDropdownField<String> &&
          w.value == _shortcutTarget &&
          w.key ==
              ValueKey('key-shortcut-open-library-browser_$_shortcutTarget'),
    ),
    reset: (c) async {
      (c.tester.widget(
        _libraryShortcut().first,
      ) as AppDropdownField<String>).onSelected!('ctrl+l');
      await c.settle();
    },
  ),
  ProbeAction(
    'shortcut change no book',
    setup: (c) async {
      await c.closeAllTabs();
      await c.settle();
      if (find.byType(MySettingsScreen).evaluate().isEmpty) {
        await c.tap(nav('הגדרות'));
        await c.waitFor(
          () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
          'settings',
        );
      }
      await c.tap(side('קיצורי מקשים'));
      await c.settle();
      final field =
          c.tester.widget(_libraryShortcut().first) as AppDropdownField<String>;
      _shortcutTarget = field.entries
          .map((e) => e.value)
          .lastWhere((v) => v != field.value);
    },
    act: (c) async =>
        (c.tester.widget(_libraryShortcut().first) as AppDropdownField<String>)
            .onSelected!(_shortcutTarget),
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is AppDropdownField<String> &&
          w.value == _shortcutTarget &&
          w.key ==
              ValueKey('key-shortcut-open-library-browser_$_shortcutTarget'),
    ),
    reset: (c) async {
      (c.tester.widget(_libraryShortcut().first) as AppDropdownField<String>)
          .onSelected!('ctrl+l');
      await c.settle();
    },
  ),
  ProbeAction(
    'backup create',
    setup: (c) async {
      await inSettings(c, 'מערכת');
      await scrollTo(c, find.text('צור כעת'));
    },
    act: (c) => c.tap(button('צור כעת')),
    expect: (c) => find.textContaining(RegExp('נשמר|שגיאה')),
    reset: (c) async {
      dumpTexts('backup');
      await c.settle(timeout: const Duration(seconds: 8));
    },
  ),
  ProbeAction(
    'restore menu',
    setup: (c) async {
      await inSettings(c, 'מערכת');
      await scrollTo(c, find.text('שחזור'));
    },
    act: (c) => c.tap(button('שחזור')),
    expect: (c) => find.text('מהגיבוי האחרון'),
    reset: (c) async {
      dumpTexts('restore');
      final open = find.text('מהגיבוי האחרון').evaluate();
      if (open.isNotEmpty) Navigator.of(open.first).pop();
      await c.settle();
    },
  ),
  ProbeAction(
    'reset settings dialog',
    setup: (c) async {
      await inSettings(c, 'מערכת');
      await scrollTo(c, find.text('איפוס הגדרות'));
    },
    act: (c) => c.tap(button('אפס הגדרות')),
    expect: (c) => find.text('איפוס הגדרות?'),
    reset: (c) => closeTop(c, find.text('איפוס הגדרות?')),
  ),
  ProbeAction(
    'settings switch per-book',
    setup: (c) async {
      await inSettings(c, 'כתב');
      await scrollTo(c, _perBookSwitch());
      _perBookWas =
          (c.tester.widget(_perBookSwitch()) as SettingsSwitchTile).value;
    },
    act: (c) => c.tap(_perBookSwitch()),
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is SettingsSwitchTile &&
          w.title == 'שמירת התאמות לכל ספר בנפרד' &&
          w.value != _perBookWas,
    ),
  ),
]);

String _counterText(ProbeContext c) {
  final f = find.descendant(
    of: byTypeName('ListDialogCounter'),
    matching: find.byType(Text),
  );
  final e = f.evaluate();
  if (e.isEmpty) return '';
  return (e.first.widget as Text).data ?? '';
}

void dumpTexts(String tag) {
  final texts = find
      .byWidgetPredicate((w) => w is Text || w is RichText)
      .evaluate()
      .map((e) {
        final w = e.widget;
        return w is Text
            ? (w.data ?? w.textSpan?.toPlainText() ?? '')
            : (w as RichText).text.toPlainText();
      })
      .where((t) => t.trim().isNotEmpty)
      .toList();
  debugPrint('[s2b] $tag texts: ${texts.join(' | ')}');
}
