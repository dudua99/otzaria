// btn-comm: the commentary actions (panel, commentators, line change, tab, page shape).
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/commentary_test.dart ...
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';

import '../support/action_probe.dart';

TextBookLoaded? _state(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Finder _never() => find.byKey(const ValueKey('never'));

Future<void> _book(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.settle();
}

Future<void> _panel(ProbeContext c, String title) async {
  await _book(c, title);
  if (find.byType(TabbedCommentaryPanel).evaluate().isEmpty) {
    await c.tap(find.byTooltip('הצג מפרשים'));
    await c.waitFor(
      () => find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty,
      'commentary panel',
    );
  }
  await c.settle();
}

Future<void> _selection(ProbeContext c, String title) async {
  await _panel(c, title);
  if (find.byType(CommentatorsSelectionPanel).evaluate().isEmpty) {
    await c.tap(find.byTooltip('בחירת מפרשים'));
    await c.waitFor(
      () => find.byType(CommentatorsSelectionPanel).evaluate().isNotEmpty,
      'selection panel',
    );
  }
  await c.waitFor(
    () => _tileCheckbox('רש"י על בראשית').evaluate().isNotEmpty,
    'rashi tile',
  );
  await c.settle();
}

Finder _tileCheckbox(String title) => find.descendant(
  of: find.byWidgetPredicate((w) => w is NavTreeTile && w.title == title),
  matching: find.byType(Checkbox),
);

List<String> _before = const [];
int _firstVisible = -1;

final actions = <ProbeAction>[
  ProbeAction(
    'open commentary panel',
    setup: (c) => _book(c, 'בראשית'),
    act: (c) => c.tap(find.byTooltip('הצג מפרשים')),
    expect: (c) => find.byType(TabbedCommentaryPanel),
  ),
  ProbeAction(
    'choose commentator',
    setup: (c) async {
      await _selection(c, 'בראשית');
      _before = List.of(_state(c)?.activeCommentators ?? const []);
    },
    act: (c) => c.tap(_tileCheckbox('רש"י על בראשית')),
    expect: (c) {
      final now = _state(c)?.activeCommentators ?? const [];
      return now.contains('רש"י על בראשית') !=
              _before.contains('רש"י על בראשית')
          ? find.byType(CommentatorsSelectionPanel)
          : _never();
    },
  ),
  ProbeAction(
    'all commentators',
    setup: (c) async {
      await _selection(c, 'בראשית');
      _before = List.of(_state(c)?.activeCommentators ?? const []);
    },
    act: (c) => c.tap(
      find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is NavTreeTile && w.title == 'הצג את כל המפרשים',
        ),
        matching: find.byType(Checkbox),
      ),
    ),
    expect: (c) {
      final now = _state(c)?.activeCommentators ?? const [];
      return now.length != _before.length
          ? find.byType(CommentatorsSelectionPanel)
          : _never();
    },
  ),
  ProbeAction(
    'scroll with panel open',
    setup: (c) async {
      await _panel(c, 'בראשית');
      final s = _state(c);
      _firstVisible = s == null || s.visibleIndices.isEmpty
          ? -1
          : s.visibleIndices.first;
    },
    act: (c) async {
      final reader = find.byType(CombinedView).first;
      final rect = c.tester.getRect(reader);
      final at = Offset(rect.left + rect.width * 0.5, rect.center.dy);
      final pointer = TestPointer(7, PointerDeviceKind.mouse);
      await c.tester.sendEventToBinding(pointer.hover(at));
      await c.tester.sendEventToBinding(pointer.scroll(const Offset(0, 400)));
    },
    expect: (c) {
      final s = _state(c);
      return s != null &&
              s.visibleIndices.isNotEmpty &&
              s.visibleIndices.first != _firstVisible
          ? find.byType(TabbedCommentaryPanel)
          : _never();
    },
  ),
  ProbeAction(
    'open commentary tab',
    setup: (c) => _panel(c, 'בראשית'),
    act: (c) => c.tap(find.byTooltip('פתח כרטיסיית מפרשים').first),
    expect: (c) =>
        c.tabs.state.tabs.length > 1 ? find.byType(MaterialApp) : _never(),
  ),
  ProbeAction(
    'page shape',
    setup: (c) => _book(c, 'ברכות'),
    act: (c) => c.tap(find.byTooltip('צורת הדף').first),
    expect: (c) => find.byWidgetPredicate(
      (w) => const {'PageShapeScreen', 'TalmudDafView'}
          .contains(w.runtimeType.toString()),
    ),
  ),
];

void main() => runActionProbe(actions);
