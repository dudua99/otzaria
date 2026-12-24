// btn-readerA actions (local scenario, not committed to the app branch).
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';

import '../support/action_probe.dart';

TextBookTab? tab(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is TextBookTab ? t : null;
}

TextBookLoaded? loaded(ProbeContext c) {
  final s = tab(c)?.bloc.state;
  return s is TextBookLoaded ? s : null;
}

int firstItem(ProbeContext c) {
  final p = tab(c)?.lines.positionsListener.itemPositions.value;
  if (p == null || p.isEmpty) return -1;
  return p
      .where((e) => e.itemTrailingEdge > 0)
      .map((e) => e.index)
      .reduce((a, b) => a < b ? a : b);
}

Finder when(bool ok) =>
    ok ? find.byType(ReadingTabStrip) : find.byKey(const ValueKey('never'));

Finder button(String start) => find.byTooltip(RegExp('^$start'));

Finder get scrollbar => find.byType(ScrollablePositionedListScrollbar);

Future<void> book(ProbeContext c, [String title = 'בראשית']) async {
  if (loaded(c)?.book.title != title) {
    await c.closeAllTabs();
    await c.openBook(title);
  }
  await c.settle();
}

Offset readerCenter(ProbeContext c) => c.tester.getCenter(scrollbar.first);

int _first = 0;
double _font = 0;
bool _nikud = false;
bool _cont = false;
int? _sel;

Future<void> wheel(ProbeContext c, double dy) async {
  final at = readerCenter(c);
  final pointer = TestPointer(77, PointerDeviceKind.mouse);
  c.tester.binding.handlePointerEvent(pointer.hover(at));
  c.tester.binding.handlePointerEvent(pointer.scroll(Offset(0, dy)));
}

final actions = <ProbeAction>[
  ProbeAction(
    'wheel down',
    setup: (c) async {
      await book(c, 'מיקרופדיה תלמודית');
      _first = firstItem(c);
    },
    act: (c) => wheel(c, 300),
    expect: (c) => when(firstItem(c) != _first),
  ),
  ProbeAction(
    'scrollbar drag',
    setup: (c) async {
      await book(c, 'מיקרופדיה תלמודית');
      _first = firstItem(c);
    },
    act: (c) async {
      final start = c.tester.getCenter(
        find.byKey(ScrollablePositionedListScrollbar.thumbKey).first,
      );
      final g = await c.tester.startGesture(start,
          kind: PointerDeviceKind.mouse);
      for (var i = 1; i <= 10; i++) {
        await g.moveTo(start + Offset(0, 25.0 * i));
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
      await g.up();
    },
    expect: (c) => when(firstItem(c) != _first),
  ),
  ProbeAction(
    'line click',
    setup: (c) async {
      await book(c);
      _sel = loaded(c)?.selectedIndex;
    },
    act: (c) => c.tester.tapAt(
      readerCenter(c) + Offset(0, (_sel ?? 0).isEven ? 40 : -40),
      kind: PointerDeviceKind.mouse,
    ),
    expect: (c) => when(loaded(c)?.selectedIndex != _sel),
  ),
  ProbeAction(
    'select drag',
    setup: (c) => book(c),
    act: (c) async {
      final at = readerCenter(c) + const Offset(150, 0);
      final g = await c.tester.startGesture(at, kind: PointerDeviceKind.mouse);
      for (var i = 1; i <= 10; i++) {
        await g.moveTo(at + Offset(-30.0 * i, 6.0 * i));
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
      await g.up();
    },
    expect: (c) => find.byType(ReadingTabStrip),
  ),
  ProbeAction(
    'font bigger',
    setup: (c) async {
      await book(c);
      _font = loaded(c)?.fontSize ?? 0;
    },
    act: (c) => c.tap(button('הגדל את גודל הטקסט')),
    expect: (c) => when((loaded(c)?.fontSize ?? 0) > _font),
  ),
  ProbeAction(
    'nikud toggle',
    setup: (c) async {
      await book(c);
      _nikud = loaded(c)?.removeNikud ?? false;
    },
    act: (c) => c.tap(button(_nikud ? 'הצג ניקוד' : 'הסתר ניקוד')),
    expect: (c) => when(loaded(c)?.removeNikud == !_nikud),
  ),
  ProbeAction(
    'continuous mode',
    setup: (c) async {
      await book(c);
      _cont = loaded(c)?.continuousReadingMode ?? false;
    },
    act: (c) =>
        c.tap(button(_cont ? 'הצג כשורות בודדות' : 'הצג כטקסט רציף')),
    expect: (c) => when(loaded(c)?.continuousReadingMode == !_cont),
  ),
];

void main() => runActionProbe(actions);
