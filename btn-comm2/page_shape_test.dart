// btn-comm2: page shape (columns view) — switch the commentator of a column.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/page_shape_test.dart ...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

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


/// Equality dump (btn-comm2): what every column shows once the screen is
/// quiet — book, highlighted lines, and the lines on screen with their place.
Future<void> _dump(ProbeContext c, String tag) async {
  await Future<void>.delayed(const Duration(seconds: 3));
  await c.settle(quiet: const Duration(seconds: 1), timeout: const Duration(seconds: 10));
  final viewers = find.byType(SimpleTextViewer);
  final out = StringBuffer('[eq] $tag');
  for (final e in viewers.evaluate()) {
    final v = e.widget as SimpleTextViewer;
    final box = e.renderObject as RenderBox?;
    if (box == null || !box.hasSize) continue;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    final lines = <String>[];
    var built = 0;
    for (final l in find
        .descendant(of: find.byWidget(v), matching: find.byType(ReaderLineBlock))
        .evaluate()) {
      final b = l.renderObject as RenderBox?;
      built++;
      if (b == null || !b.hasSize || !b.attached) continue;
      final r = b.localToGlobal(Offset.zero) & b.size;
      if (!r.overlaps(rect)) continue;
      final w = l.widget as ReaderLineBlock;
      lines.add('${w.lineIndex}${w.selected ? '*' : ''}@${(r.top - rect.top).round()}');
    }
    final hl = [...?v.highlightedIndices]..sort();
    out.write(' | ${v.isMainText ? 'MAIN' : v.bookTitle} rect=${rect.left.round()},${rect.top.round()},${rect.width.round()}x${rect.height.round()} built=$built shown=${lines.length} hl=${hl.join(',')} lines=${lines.join(' ')}');
  }
  // ignore: avoid_print
  print(out.toString());
}

final actions = <ProbeAction>[
  ProbeAction(
    'columns view open',
    setup: (c) async {
      await c.closeAllTabs();
      await c.openBook('בראשית');
      await c.settle();
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
    },
    act: (c) => c.tap(find.text('תצוגת טורים').last),
    expect: (c) => _commentaryViewers(),
    reset: (c) async {
      await _dump(c, 'columns view opened');
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
      await c.tap(find.text('מפרשים בצד').last);
      await c.settle();
    },
  ),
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
    reset: (c) => _dump(c, 'after switch to $_target'),
  ),
];

void main() => runActionProbe(actions);
