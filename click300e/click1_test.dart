// btn-click300e: real X single mouse clicks (xdotool) on a book card that is
// not previewed. Logs, per click, the time (Timeline us) of the pointer-up
// dispatch, of the first frame build where the card looks selected, and of the
// first frame build where the preview panel shows that book.
import 'dart:developer' show Timeline;
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/widgets/layout/app_card.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder _filterField() => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

bool _selected(Element card) {
  bool? s;
  card.visitChildElements((_) {});
  void walk(Element e) {
    if (s != null) return;
    if (e.widget is AppCard) {
      s = (e.widget as AppCard).selected;
      return;
    }
    e.visitChildElements(walk);
  }

  walk(card);
  return s ?? false;
}

final actions = <ProbeAction>[
  ProbeAction(
    'xdo single clicks',
    act: (c) async {
      final dir = Directory('/tmp/xdo')..createSync(recursive: true);
      final n = int.parse(Platform.environment['XDO_N'] ?? '20');
      int? upAt;
      GestureBinding.instance.pointerRouter.addGlobalRoute((e) {
        if (e is PointerUpEvent) upAt = Timeline.now;
      });
      for (var i = 0; i < n; i++) {
        await c.closeAllTabs();
        await c.tap(nav('ספרייה'));
        await c.settle();
        await c.enterText(_filterField(), '');
        await c.settle();
        await c.enterText(_filterField(), 'בראשית');
        await c.waitFor(
          () => find.byType(BookGridItem).evaluate().length >= 3,
          'book tiles',
        );
        await c.settle();
        await Future<void>.delayed(const Duration(milliseconds: 800));
        // A card that is neither selected nor previewed; alternate two of them.
        final cards = find.byType(BookGridItem).evaluate().toList();
        final free = cards.where((e) => !_selected(e)).toList();
        final target = free[i % 2 == 0 ? 0 : (free.length > 1 ? 1 : 0)];
        final book = (target.widget as BookGridItem).book;
        final at = c.tester.getCenter(
          find.descendant(
            of: find.byWidget(target.widget),
            matching: find.text(book.title),
          ).first,
        );
        int? lookAt, previewAt;
        upAt = null;
        var watching = true;
        void frame(Duration _) {
          if (!watching) return;
          final now = Timeline.now;
          final el = find.byWidget(target.widget).evaluate();
          if (lookAt == null && upAt != null) {
            final cur = find.byWidgetPredicate(
              (w) => w is BookGridItem && identical(w.book, book),
            ).evaluate();
            if (cur.isNotEmpty && _selected(cur.first)) lookAt = now;
          }
          if (previewAt == null && upAt != null) {
            final p = find.byType(BookPreviewPanel).evaluate();
            if (p.isNotEmpty &&
                identical((p.first.widget as BookPreviewPanel).book, book)) {
              previewAt = now;
            }
          }
          el.length;
        }

        SchedulerBinding.instance.addPersistentFrameCallback(frame);
        File('${dir.path}/req-$i').writeAsStringSync(
          '${at.dx.round()} ${at.dy.round()} 0',
        );
        final done = File('${dir.path}/done-$i');
        final clock = Stopwatch()..start();
        while (!done.existsSync() && clock.elapsed.inSeconds < 30) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        await Future<void>.delayed(const Duration(milliseconds: 2500));
        watching = false;
        String ms(int? t) =>
            t == null || upAt == null ? '-' : ((t - upAt!) / 1000).toStringAsFixed(1);
        probeLog(
          'click1 $i book=${book.title} look_ms=${ms(lookAt)} preview_ms=${ms(previewAt)}',
        );
      }
    },
    expect: (c) => find.byType(MaterialApp),
  ),
];

void main() => runActionProbe(actions);
