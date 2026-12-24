// btn-reader3: scrolling a long book with the mouse wheel (2,000 lines).
// Local scenario (not for a PR). Reads the local r3 counters of
// combined_book_screen.dart when they exist (instrumented build).
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart'
    as cv;
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

import '../support/action_probe.dart';

TextBookTab? _tab;
var _done = false;

int _firstVisible() {
  final positions = _tab!.lines.positionsListener.itemPositions.value;
  if (positions.isEmpty) return 0;
  return positions
      .where((p) => p.itemTrailingEdge > 0)
      .map((p) => p.index)
      .reduce((a, b) => a < b ? a : b);
}

Map<String, int> _counters() {
  try {
    return Map.of(cv.r3Counters);
  } catch (_) {
    return const {};
  }
}

ProbeAction _scroll(
  String name,
  String title, {
  int lines = 2000,
}) => ProbeAction(
  name,
  setup: (c) async {
    await c.closeAllTabs();
    _done = false;
    _tab = await c.openBook(title);
    await c.settle(timeout: const Duration(seconds: 10));
    try {
      cv.r3Counters.clear();
    } catch (_) {}
  },
  act: (c) async {
    final box = c.tester.getRect(find.byType(ReaderLineBlock).first);
    final at = Offset(box.center.dx, 400);
    final start = _firstVisible();
    var events = 0;
    while (_firstVisible() < start + lines && events < 3000) {
      GestureBinding.instance.handlePointerEvent(
        PointerScrollEvent(
          position: at,
          scrollDelta: const Offset(0, 120),
          kind: PointerDeviceKind.mouse,
        ),
      );
      events++;
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    probeLog(
      '$name: scrolled $events wheel events, '
      'from item $start to ${_firstVisible()}',
    );
    _done = true;
  },
  expect: (c) => _done
      ? find.byType(ReaderLineBlock)
      : find.byKey(const ValueKey('never')),
  reset: (c) async {
    await c.settle(timeout: const Duration(seconds: 10));
    final r3 = _counters();
    probeLog(
      '$name: r3 ${r3.entries.map((e) => '${e.key}=${e.value}').join(' ')}',
    );
    final out = Platform.environment['R3_COUNTERS'];
    if (out != null && out.isNotEmpty) {
      File(out).writeAsStringSync(
        '$name\t${r3.entries.map((e) => '${e.key}=${e.value}').join(' ')}\n',
        mode: FileMode.append,
      );
    }
    await c.closeAllTabs();
  },
);

final actions = <ProbeAction>[
  _scroll('scroll gemara', 'ברכות'),
  _scroll(
    'scroll shulchan aruch',
    const String.fromEnvironment(
      'R3_SA',
      defaultValue: 'שולחן ערוך, אורח חיים',
    ),
  ),
  _scroll(
    'scroll long book',
    const String.fromEnvironment('R3_LONG', defaultValue: 'משנה ברורה'),
  ),
];

void main() => runActionProbe(actions);
