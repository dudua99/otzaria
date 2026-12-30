// perf30-joinB: wheel scroll in the visible reader with 15 text tabs open.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

const _books = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'יהושע', 'שופטים',
  'ישעיהו', 'ירמיהו', 'יחזקאל', 'תהילים', 'משלי', 'איוב', 'רות', 'אסתר',
];

Future<void> ensureTabs(ProbeContext c) async {
  if (c.tabs.state.tabs.length < _books.length) {
    for (final t in _books) {
      if (c.tabs.state.tabs.any((x) => x.title == t)) continue;
      await c.openBook(t);
    }
  }
  final r = find.descendant(
    of: find.ancestor(of: find.text('עיון'), matching: find.byType(NavRailItem)),
    matching: find.byType(IconButton),
  );
  if (r.evaluate().isNotEmpty) await c.tap(r);
  await c.settle();
}

TextBookLoaded? _state(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

int _first = -1;
int _pointer = 7;

void main() => runActionProbe([
  ProbeAction(
    'scroll 400px, 15 tabs',
    setup: (c) async {
      await ensureTabs(c);
      final s = _state(c);
      _first = s == null || s.visibleIndices.isEmpty ? -1 : s.visibleIndices.first;
    },
    act: (c) async {
      final rect = c.tester.getRect(find.byType(CombinedView).first);
      final at = Offset(rect.left + rect.width * 0.5, rect.center.dy);
      final pointer = TestPointer(_pointer++, PointerDeviceKind.mouse);
      await c.tester.sendEventToBinding(pointer.hover(at));
      await c.tester.sendEventToBinding(pointer.scroll(const Offset(0, 400)));
    },
    expect: (c) {
      final s = _state(c);
      return s != null && s.visibleIndices.isNotEmpty && s.visibleIndices.first != _first
          ? find.byType(CombinedView)
          : find.byKey(const ValueKey('never'));
    },
  ),
]);
