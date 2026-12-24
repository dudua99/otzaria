// qa-btn-reader3 timing scenario (local, not for a PR), from reader3_scroll_test.dart:
// scroll gemara / shulchan aruch 2,000 lines, open gemara, line click, right click.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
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
  return const {};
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

Finder _line(int n) => find.byType(ReaderLineBlock).at(n);

int _selected() {
  final s = _tab?.bloc.state;
  return s is TextBookLoaded ? (s.selectedIndex ?? -1) : -1;
}

var _clicked = -2;
var _menuBefore = 0;
// 'קישורים' (kReaderLinksMenuLabel) is in the reader's context menu with or
// without a text selection.
Finder _menu() => find.text('קישורים');

final actions = <ProbeAction>[
  _scroll('scroll gemara', 'ברכות'),
  _scroll('scroll shulchan aruch', 'שולחן ערוך, אורח חיים'),
  ProbeAction(
    'open gemara',
    setup: (c) async {
      await c.closeAllTabs();
      _tab = TextBookTab(
        book: await c.textBook('ברכות'),
        index: 0,
        commentators: const [],
      );
      await c.settle();
    },
    act: (c) async {
      c.tabs.add(AddTab(_tab!));
      final reading = find.descendant(
        of: find.ancestor(
          of: find.text('עיון'),
          matching: find.byType(NavRailItem),
        ),
        matching: find.byType(IconButton),
      );
      if (reading.evaluate().isNotEmpty) await c.tap(reading);
    },
    expect: (c) => find.byType(ReaderLineBlock),
    reset: (c) async {
      await c.settle(timeout: const Duration(seconds: 10));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'line click',
    setup: (c) async {
      await c.closeAllTabs();
      _tab = await c.openBook('ברכות');
      await c.settle(timeout: const Duration(seconds: 10));
      _clicked = _selected();
    },
    act: (c) => c.tap(_line(3)),
    expect: (c) => _selected() != _clicked
        ? find.byType(ReaderLineBlock)
        : find.byKey(const ValueKey('never')),
    reset: (c) async {
      await c.settle(timeout: const Duration(seconds: 10));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'right click',
    setup: (c) async {
      await c.closeAllTabs();
      _tab = await c.openBook('ברכות');
      await c.settle(timeout: const Duration(seconds: 10));
      _menuBefore = _menu().evaluate().length;
    },
    act: (c) => c.rightClick(_line(3)),
    expect: (c) => _menu().evaluate().length > _menuBefore
        ? _menu()
        : find.byKey(const ValueKey('never')),
    reset: (c) async {
      await c.settle(timeout: const Duration(seconds: 10));
      final menu = _menu().evaluate();
      if (menu.length > _menuBefore) await Navigator.of(menu.last).maybePop();
      await c.settle();
      await c.closeAllTabs();
      await c.settle();
    },
  ),
];

void main() => runActionProbe(actions);
