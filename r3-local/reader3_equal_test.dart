// btn-reader3 equality (local, not for a PR): scroll a book with the wheel,
// snapshot the text of every built reader line at checkpoints, then open a
// fresh reader at each checkpoint and compare the same lines.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/smart_text/smart_text.dart';

import '../support/action_probe.dart';

const books = <(String, int)>[
  ('ברכות', 45),
  ('שולחן ערוך, אורח חיים', 45),
  ('משנה ברורה', 40),
  ('בראשית', 35),
  ('שבת', 35),
];

Map<int, String> _lines() {
  final result = <int, String>{};
  for (final e
      in find
          .descendant(
            of: find.byType(CombinedView),
            matching: find.byType(SmartTextWidget),
          )
          .evaluate()) {
    final block = e.findAncestorWidgetOfExactType<ReaderLineBlock>();
    if (block == null) continue;
    result[block.lineIndex] = (e.widget as SmartTextWidget).text;
  }
  return result;
}

int _first(TextBookTab tab) {
  final p = tab.lines.positionsListener.itemPositions.value
      .where((p) => p.itemLeadingEdge >= 0 && p.itemTrailingEdge <= 1)
      .map((p) => p.index);
  return p.isEmpty ? 0 : p.reduce((a, b) => a < b ? a : b);
}

Future<void> _toReader(ProbeContext c) async {
  final reading = find.descendant(
    of: find.ancestor(
      of: find.text('עיון'),
      matching: find.byType(NavRailItem),
    ),
    matching: find.byType(IconButton),
  );
  if (reading.evaluate().isNotEmpty) await c.tap(reading);
}

Future<void> _quiet(ProbeContext c) async {
  for (var i = 0; i < 3; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    await c.settle();
  }
}

final actions = <ProbeAction>[
  ProbeAction(
    'equal after scroll',
    setup: (c) async {
      await c.closeAllTabs();
      final reading = find.descendant(
        of: find.ancestor(
          of: find.text('עיון'),
          matching: find.byType(NavRailItem),
        ),
        matching: find.byType(IconButton),
      );
      if (reading.evaluate().isNotEmpty) await c.tap(reading);
      await c.settle();
    },
    act: (c) async {
      final out = File(
        Platform.environment['ACTION_PROBE_DUMP'] ?? '/tmp/reader3_equal.txt',
      ).openWrite();
      var places = 0, compared = 0, differ = 0;
      final only = Platform.environment['R3_BOOKS']?.split('|');
      for (final (title, checkpoints) in books) {
        if (only != null && !only.contains(title)) continue;
        final book = await c.textBook(title);
        await c.closeAllTabs();
        final tab = TextBookTab(book: book, index: 0);
        c.tabs.add(AddTab(tab));
        await _toReader(c);
        await c.waitFor(
          () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
          'book $title',
        );
        await _quiet(c);
        final snaps = <(int, Map<int, String>)>[];
        final at = Offset(
          c.tester.getRect(find.byType(CombinedView).first).center.dx,
          400,
        );
        for (var k = 0; k < checkpoints; k++) {
          // ~45 lines of wheel between checkpoints
          for (var i = 0; i < 25; i++) {
            GestureBinding.instance.handlePointerEvent(
              PointerScrollEvent(
                position: at,
                scrollDelta: const Offset(0, 120),
                kind: PointerDeviceKind.mouse,
              ),
            );
            await Future<void>.delayed(const Duration(milliseconds: 25));
          }
          await _quiet(c);
          final snap = _lines();
          if (k < 2) {
            probeLog(
              'equal: $title snap item ${_first(tab)} lines ${snap.length} '
              'first ${snap.keys.isEmpty ? -1 : snap.keys.reduce((a, b) => a < b ? a : b)} '
              'smart ${find.byType(SmartTextWidget).evaluate().length}',
            );
          }
          if (snap.isNotEmpty) {
            snaps.add((snap.keys.reduce((a, b) => a < b ? a : b), snap));
          }
        }
        for (final (line, scrolled) in snaps) {
          await c.closeAllTabs();
          final fresh = TextBookTab(book: book, index: line);
          c.tabs.add(AddTab(fresh));
          await _toReader(c);
          await c.waitFor(
            () => fresh.bloc.state is TextBookLoaded && fresh.lines.isAttached,
            'fresh $title $line',
          );
          try {
            await c.waitFor(
              () => _lines().isNotEmpty,
              'lines $title $line',
              timeout: const Duration(seconds: 20),
            );
          } catch (e) {
            probeLog(
              'equal: no lines $title $line: '
              'blocks ${find.byType(ReaderLineBlock).evaluate().length} '
              'views ${find.byType(CombinedView).evaluate().length} '
              'smart ${find.byType(SmartTextWidget).evaluate().length} '
              'tab ${c.tabs.state.currentTab?.title}',
            );
          }
          await _quiet(c);
          final now = _lines();
          if (places < 3) {
            probeLog(
              'equal: fresh $title at $line lines ${now.length} '
              'common ${now.keys.where(scrolled.containsKey).length}',
            );
          }
          places++;
          for (final e in scrolled.entries) {
            final other = now[e.key];
            if (other == null) continue;
            compared++;
            if (other != e.value) {
              differ++;
              out.writeln('DIFF $title line ${e.key} (place $line)');
              out.writeln('  scrolled: ${e.value.replaceAll('\n', r'\n')}');
              out.writeln('  fresh:    ${other.replaceAll('\n', r'\n')}');
            }
          }
        }
        probeLog(
          'equal: $title done, places $places compared $compared differ $differ',
        );
      }
      out.writeln(
        'TOTAL places $places lines compared $compared differ $differ',
      );
      probeLog(
        'equal: TOTAL places $places lines compared $compared differ $differ',
      );
      await out.flush();
      await out.close();
    },
    expect: (c) => find.byType(MaterialApp),
  ),
];

void main() => runActionProbe(actions);
