// load-pageshape: page-shape (columns) view loads. LOCAL ONLY, never commit.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/db_read_worker.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';


import '../support/action_probe.dart';

Finder _never() => find.byKey(const ValueKey('never'));
Finder _byTypeName(String name) =>
    find.byWidgetPredicate((w) => w.runtimeType.toString() == name);

Finder _commentaryViewers() =>
    find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText);
Finder _mainViewer() =>
    find.byWidgetPredicate((w) => w is SimpleTextViewer && w.isMainText);

TextBookTab? _active(ProbeContext c) {
  final s = c.tabs.state;
  final t = s.tabs.isEmpty ? null : s.tabs[s.currentTabIndex];
  return t is TextBookTab ? t : null;
}

TextBookLoaded? _state(ProbeContext c) {
  final s = _active(c)?.bloc.state;
  return s is TextBookLoaded ? s : null;
}

void _zero() {
  zzLineBuilds.clear();
  zzProbeCounts.clear();
  zzProbeLog.clear();
  zzProbeClock.reset();
  zzProbeStacks = true;
}

void _dumpCounts(String tag) {
  final keys = zzProbeCounts.keys.toList()..sort();
  final total = zzProbeCounts.values.fold<int>(0, (a, b) => a + b);
  probeLog('[db] $tag total=$total');
  probeLog('[lines] $tag $zzLineBuilds');
  for (final l in zzProbeLog) {
    probeLog('[dbt] $l');
  }
  for (final k in keys) {
    probeLog('[db]   ${zzProbeCounts[k]} x $k');
  }
}

Future<void> _toColumns(ProbeContext c) async {
  await c.tap(find.byTooltip('בחר תצוגה').first);
  await c.settle();
  await c.tap(find.text('תצוגת טורים').last);
  await c.waitFor(
    () => _commentaryViewers().evaluate().isNotEmpty,
    'commentary column',
  );
  await c.settle();
  // panes load their text after the first frame
  await Future<void>.delayed(const Duration(seconds: 3));
  await c.settle();
}

Future<void> _columnsBook(ProbeContext c, String title) async {
  await c.openBook(title);
  await c.settle();
  await _toColumns(c);
}

Future<void> _single(ProbeContext c) async {
  final t = _active(c);
  if (c.tabs.state.tabs.length == 1 &&
      t?.book.title == 'בראשית' &&
      _byTypeName('PageShapeScreen').evaluate().isNotEmpty) {
    await c.settle();
    return;
  }
  await c.closeAllTabs();
  await _columnsBook(c, 'בראשית');
}

Future<void> _two(ProbeContext c) async {
  if (c.tabs.state.tabs.length == 2 &&
      _active(c)?.book.title == 'בראשית' &&
      _byTypeName('PageShapeScreen').evaluate().isNotEmpty) {
    await c.settle();
    return;
  }
  await c.closeAllTabs();
  await _columnsBook(c, 'שמות');
  await _columnsBook(c, 'בראשית');
}

int _first = -1;
double _font = 0;

Future<void> _scroll(ProbeContext c, double dy) async {
  final rect = c.tester.getRect(_mainViewer().first);
  final at = Offset(rect.center.dx, rect.center.dy);
  final pointer = TestPointer(7, PointerDeviceKind.mouse);
  await c.tester.sendEventToBinding(pointer.hover(at));
  await c.tester.sendEventToBinding(pointer.scroll(Offset(0, dy)));
}

Finder _scrolled(ProbeContext c) {
  final s = _state(c);
  return s != null &&
          s.visibleIndices.isNotEmpty &&
          s.visibleIndices.first != _first
      ? _mainViewer()
      : _never();
}

Finder _fontChanged(ProbeContext c) {
  final s = _state(c);
  return s != null && s.fontSize != _font ? _mainViewer() : _never();
}

Future<void> _prepScroll(ProbeContext c) async {
  final s = _state(c);
  _first = s == null || s.visibleIndices.isEmpty ? -1 : s.visibleIndices.first;
  _zero();
}

Future<void> _prepFont(ProbeContext c) async {
  _font = _state(c)?.fontSize ?? 0;
  _zero();
}

Future<void> _fontButton(ProbeContext c) async {
  final up = find.byTooltip(RegExp('^הגדל את גודל הטקסט'));
  final down = find.byTooltip(RegExp('^הקטן את גודל הטקסט'));
  // alternate so the size stays in range
  await c.tap(_font >= 30 ? down.first : up.first);
}

final actions = <ProbeAction>[
  ProbeAction(
    'ps scroll',
    setup: (c) async {
      await _single(c);
      await _prepScroll(c);
    },
    act: (c) => _scroll(c, 500),
    expect: _scrolled,
    reset: (c) async => _dumpCounts('ps scroll'),
  ),
  ProbeAction(
    'ps font',
    setup: (c) async {
      await _single(c);
      await _prepFont(c);
    },
    act: _fontButton,
    expect: _fontChanged,
    reset: (c) async => _dumpCounts('ps font'),
  ),
  ProbeAction(
    'ps to side',
    setup: (c) async {
      await _single(c);
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
      _zero();
    },
    act: (c) => c.tap(find.text('מפרשים בצד').last),
    expect: (c) => _byTypeName('PageShapeScreen').evaluate().isEmpty
        ? find.byType(MaterialApp)
        : _never(),
    reset: (c) async => _dumpCounts('ps to side'),
  ),
  ProbeAction(
    'ps back to columns',
    setup: (c) async {
      await _single(c);
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
      await c.tap(find.text('מפרשים בצד').last);
      await c.settle();
      await Future<void>.delayed(const Duration(seconds: 2));
      await c.settle();
      await c.tap(find.byTooltip('בחר תצוגה').first);
      await c.settle();
      _zero();
    },
    act: (c) => c.tap(find.text('תצוגת טורים').last),
    expect: (c) => _commentaryViewers(),
    reset: (c) async {
      await Future<void>.delayed(const Duration(seconds: 3));
      _dumpCounts('ps back to columns');
    },
  ),
  ProbeAction(
    'ps2 scroll',
    setup: (c) async {
      await _two(c);
      await _prepScroll(c);
    },
    act: (c) => _scroll(c, 500),
    expect: _scrolled,
    reset: (c) async => _dumpCounts('ps2 scroll'),
  ),
  ProbeAction(
    'ps2 font',
    setup: (c) async {
      await _two(c);
      await _prepFont(c);
    },
    act: _fontButton,
    expect: _fontChanged,
    reset: (c) async => _dumpCounts('ps2 font'),
  ),
];

void main() => runActionProbe(actions);
