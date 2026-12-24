// btn-click300 QA: 50 real X double clicks (xdotool, 60-280 ms) on a book card.
// The app shows the card and writes /tmp/xdo/req-<i> "x y gap"; tool xdo300.sh
// clicks and writes /tmp/xdo/done-<i>; the app then counts the tabs.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder bookTile(String title) => find.byWidgetPredicate(
  (w) => w is BookGridItem && w.book.title == title,
);

Finder _filterField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

Future<void> _bookShown(ProbeContext c) async {
  await c.closeAllTabs();
  await c.tap(nav('ספרייה'));
  await c.settle();
  await c.waitFor(
    () => _filterField().evaluate().isNotEmpty,
    'library filter field',
    timeout: const Duration(seconds: 15),
  );
  await c.enterText(_filterField(), 'בראשית');
  await c.waitFor(() => bookTile('בראשית').evaluate().isNotEmpty, 'book tile');
  await c.settle();
  await Future<void>.delayed(const Duration(milliseconds: 500));
}

final actions = <ProbeAction>[
  ProbeAction(
    'xdo double clicks',
    act: (c) async {
      try {
        await _act(c);
      } catch (e, st) {
        probeLog('xdo ERR $e ${st.toString().split('\n').take(12).join(' / ')}');
        rethrow;
      }
    },
    expect: (c) => find.byType(MaterialApp),
  ),
];

Future<void> _act(ProbeContext c) async {
      final dir = Directory('/tmp/xdo')..createSync(recursive: true);
      final n = int.parse(Platform.environment['XDO_N'] ?? '50');
      var opened = 0;
      for (var i = 0; i < n; i++) {
        try {
          await _bookShown(c);
        } catch (e, st) {
          probeLog('xdo ERR $i $e ${st.toString().split('\n').take(8).join(' / ')}');
          rethrow;
        }
        final dpr = c.tester.binding.platformDispatcher.views.first.devicePixelRatio;
        final title = find.descendant(
          of: bookTile('בראשית').first,
          matching: find.text('בראשית'),
        );
        final at = c.tester.getCenter(
          title.evaluate().isNotEmpty ? title.first : bookTile('בראשית').first,
        );
        final gap = 60 + (220 * i / (n - 1)).round();
        final preview = find.byType(BookPreviewPanel).evaluate().isNotEmpty;
        File('${dir.path}/req-$i').writeAsStringSync(
          '${(at.dx * dpr).round()} ${(at.dy * dpr).round()} $gap',
        );
        final done = File('${dir.path}/done-$i');
        final clock = Stopwatch()..start();
        while (!done.existsSync() && clock.elapsed.inSeconds < 30) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        // Where is the card right after the clicks (did the first click move it)?
        String moved = '-';
        if (bookTile('בראשית').evaluate().isNotEmpty &&
            title.evaluate().isNotEmpty) {
          final now = c.tester.getCenter(title.first);
          moved = '${(now - at).distance.toStringAsFixed(1)}';
        }
        await Future<void>.delayed(const Duration(milliseconds: 1500));
        await c.settle();
        final tabs = c.tabs.state.tabs;
        final ok =
            tabs.length == 1 && tabs.single.title.contains('בראשית');
        if (ok) opened++;
        probeLog(
          'xdo $i gap=$gap dpr=$dpr at=${at.dx.round()},${at.dy.round()} '
          'previewBefore=$preview moved=$moved tabs=${tabs.length} '
          'titles=${tabs.map((t) => t.title).join('|')} ok=$ok',
        );
      }
      probeLog('xdo opened $opened of $n');
}

void main() => runActionProbe(actions);
