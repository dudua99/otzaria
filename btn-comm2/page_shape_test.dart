// btn-comm2: page shape (columns view) — switch the commentator of a column.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/page_shape_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';

import '../support/action_probe.dart';

Finder _never() => find.byKey(const ValueKey('never'));

const _a = 'אבן עזרא על בראשית';
const _b = 'רמב"ן על בראשית';
String _target = _a;

Finder _commentaryViewers() => find.byWidgetPredicate(
  (w) => w is SimpleTextViewer && !w.isMainText,
);

List<String?> _shown(ProbeContext c) => [
  for (final v in c.tester.widgetList<SimpleTextViewer>(_commentaryViewers()))
    v.bookTitle,
];

Future<void> _columns(ProbeContext c) async {
  if (find
      .byWidgetPredicate((w) => w.runtimeType.toString() == 'PageShapeScreen')
      .evaluate()
      .isEmpty) {
    await c.closeAllTabs();
    await c.openBook('בראשית');
    await c.settle();
    await c.tap(find.byTooltip('בחר תצוגה').first);
    await c.settle();
    await c.tap(find.text('תצוגת טורים').last);
  }
  await c.waitFor(
    () => _commentaryViewers().evaluate().isNotEmpty,
    'commentary column',
  );
  await c.settle();
}

final actions = <ProbeAction>[
  ProbeAction(
    'page shape switch commentator',
    setup: (c) async {
      await _columns(c);
      final first = _shown(c).first;
      _target = first == _a ? _b : _a;
      await c.rightClick(_commentaryViewers().first);
      await c.waitFor(
        () => find.text('החלף מפרש').evaluate().isNotEmpty,
        'context menu',
      );
      await c.tap(find.text('החלף מפרש').last);
      await c.waitFor(
        () => find.text(_target).evaluate().isNotEmpty,
        'switch submenu',
      );
      await c.settle();
    },
    act: (c) => c.tap(find.text(_target).last),
    expect: (c) => _shown(c).first == _target ? _commentaryViewers() : _never(),
  ),
];

void main() => runActionProbe(actions);
