// btn-readerA3 actions (copy paragraph, note) + btn-readerA (local scenario, not committed to the app branch).
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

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
      .fold(-1, (a, b) => a < 0 || b < a ? b : a);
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
double _lead = 0;

double leadEdge(ProbeContext c) {
  final p = tab(c)?.lines.positionsListener.itemPositions.value;
  if (p == null || p.isEmpty) return 0;
  final f = firstItem(c);
  return p.firstWhere((e) => e.index == f).itemLeadingEdge + f;
}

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

Future<void> _closeMenu(ProbeContext c) async {
  final e = _commentators.evaluate();
  if (e.isNotEmpty) await Navigator.of(e.first).maybePop();
  await c.settle();
}

ProbeAction _nav(String name, String tooltip, String title) => ProbeAction(
  name,
  setup: (c) async {
    await book(c, title);
    _first = firstItem(c);
  },
  act: (c) => c.tap(button(tooltip)),
  expect: (c) => when(firstItem(c) != _first),
);

Finder get _commentators => find.textContaining(RegExp('^מפרשים על'));

Future<void> _openMenu(ProbeContext c) async {
  await c.tester.tapAt(
    readerCenter(c),
    kind: PointerDeviceKind.mouse,
    buttons: kSecondaryMouseButton,
  );
  await c.settle();
}

Future<void> _drag(ProbeContext c) async {
  final at = readerCenter(c) + const Offset(150, 0);
  final g = await c.tester.startGesture(at, kind: PointerDeviceKind.mouse);
  for (var i = 1; i <= 10; i++) {
    await g.moveTo(at + Offset(-30.0 * i, 6.0 * i));
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
  await g.up();
  await c.settle();
}

void _rawKey(LogicalKeyboardKey l, PhysicalKeyboardKey p, ui.KeyEventType t) {
  ServicesBinding.instance.keyEventManager.handleKeyData(
    ui.KeyData(
      timeStamp: Duration(microseconds: DateTime.now().microsecondsSinceEpoch),
      type: t,
      physical: p.usbHidUsage,
      logical: l.keyId,
      character: null,
      synthesized: false,
    ),
  );
}

Future<void> _pageDown(ProbeContext c) async {
  _rawKey(
    LogicalKeyboardKey.pageDown,
    PhysicalKeyboardKey.pageDown,
    ui.KeyEventType.down,
  );
  await Future<void>.delayed(const Duration(milliseconds: 30));
  _rawKey(
    LogicalKeyboardKey.pageDown,
    PhysicalKeyboardKey.pageDown,
    ui.KeyEventType.up,
  );
}

final a3extra = <ProbeAction>[
  ProbeAction(
    'select drag',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
    },
    act: _drag,
    expect: (c) => find.byType(ReadingTabStrip),
  ),
  ProbeAction(
    'menu with selection',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await _drag(c);
    },
    act: (c) => c.tester.tapAt(
      readerCenter(c) + const Offset(30, 25),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    ),
    expect: (c) => _commentators,
    reset: _closeMenu,
  ),
  ProbeAction(
    'copy selection',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await _drag(c);
      await c.tester.tapAt(
        readerCenter(c) + const Offset(30, 25),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await c.settle();
    },
    act: (c) => c.tap(find.text('העתקה').last),
    expect: (c) => when(_commentators.evaluate().isEmpty),
    reset: _closeMenu,
  ),
  ProbeAction(
    'page down',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await c.tester.tapAt(readerCenter(c), kind: PointerDeviceKind.mouse);
      await c.settle();
      _lead = leadEdge(c);
    },
    act: _pageDown,
    expect: (c) => when((leadEdge(c) - _lead).abs() > 0.3),
  ),
];

const _sa = 'שולחן ערוך, אורח חיים';
final _anchorUrl = RegExp(r'otzaria://anchor\?ref=\d+_\d+');

Finder get _preview => find.byType(LinkHoverPreviewContent);

/// Brings the first lines with word anchors (סימן א) into view, once.
Future<void> _toAnchors(ProbeContext c) async {
  final s = loaded(c)!;
  if (find
      .byType(SmartTextWidget)
      .evaluate()
      .any((e) => _anchorUrl.hasMatch((e.widget as SmartTextWidget).text))) {
    return;
  }
  final line = Iterable.generate(
    s.content.length,
  ).firstWhere((i) => s.bodyAnchorLinksAt(i).isNotEmpty);
  await tab(c)!.lines.scrollToLine(line, duration: Duration.zero);
  await c.settle();
}

Future<void> _dismiss(ProbeContext c) async {
  LinkPreviewOverlay.dismiss();
  await c.settle();
}

Future<void> _hoverAnchor(ProbeContext c) async {
  final w = c.tester
      .widgetList<SmartTextWidget>(find.byType(SmartTextWidget))
      .firstWhere((w) => _anchorUrl.hasMatch(w.text));
  w.onAnchorHover!(
    _anchorUrl.firstMatch(w.text)![0]!,
    readerCenter(c),
  );
}

final a3anchor = <ProbeAction>[
  ProbeAction(
    'anchor open',
    setup: (c) async {
      await book(c, _sa);
      await _closeMenu(c);
      await _dismiss(c);
      await _toAnchors(c);
    },
    act: _hoverAnchor,
    expect: (c) => _preview,
    reset: _dismiss,
  ),
  ProbeAction(
    'anchor close',
    setup: (c) async {
      await book(c, _sa);
      await _closeMenu(c);
      await _dismiss(c);
      await _toAnchors(c);
      await _hoverAnchor(c);
      await c.waitFor(() => _preview.evaluate().isNotEmpty, 'preview');
      await c.settle();
    },
    act: (c) async => LinkPreviewOverlay.dismiss(),
    expect: (c) => when(_preview.evaluate().isEmpty),
  ),
];

final actions = <ProbeAction>[
  ...a3extra,
  ...a3anchor,
  ProbeAction(
    'context menu',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
    },
    act: (c) => c.tester.tapAt(
      readerCenter(c),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    ),
    expect: (c) => _commentators,
    reset: _closeMenu,
  ),
  ProbeAction(
    'commentators submenu',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await _openMenu(c);
    },
    act: (c) => c.tap(_commentators.first),
    expect: (c) =>
        find.textContaining(RegExp('^(הצג את כל|פתח את חלונית|בחר מפרשים)')),
    reset: _closeMenu,
  ),
  ProbeAction(
    'click line',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      _sel = loaded(c)?.selectedIndex;
    },
    act: (c) => c.tester.tapAt(
      readerCenter(c) + const Offset(0, 40),
      kind: PointerDeviceKind.mouse,
    ),
    expect: (c) => when(loaded(c)?.selectedIndex != _sel),
  ),
  ProbeAction(
    'copy paragraph',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await _openMenu(c);
    },
    act: (c) => c.tap(find.text('העתק את כל הפסקה').first),
    expect: (c) => when(_commentators.evaluate().isEmpty),
    reset: _closeMenu,
  ),
  ProbeAction(
    'note from menu',
    setup: (c) async {
      await book(c);
      await _closeMenu(c);
      await _openMenu(c);
    },
    act: (c) => c.tap(find.text('הערה').last),
    expect: (c) => find.byWidgetPredicate(
      (w) => w is Dialog || w is AlertDialog,
    ),
    reset: (c) async {
      final d = find.byWidgetPredicate((w) => w is Dialog || w is AlertDialog);
      if (d.evaluate().isNotEmpty)
        await Navigator.of(d.evaluate().first).maybePop();
      await c.settle();
      await _closeMenu(c);
    },
  ),
];

void main() => runActionProbe(actions);
