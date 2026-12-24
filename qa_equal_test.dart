// qa-btn-reader3 equality (local, not for a PR; from reader3_equal_test.dart):
// ALL SmartTextWidget texts of a line in tree order (lines with a heading have
// two), pass A = wheel scroll, pass B = commentators changed while scrolled
// (QA_PASS=A|B|AB). Originally: scroll a book with the wheel,
// snapshot the text of every built reader line at checkpoints, then open a
// fresh reader at each checkpoint and compare the same lines.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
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

// Only the reader of [tab]: a book can show a second CombinedView (companion,
// e.g. ביאור הלכה next to משנה ברורה) whose line indices overlap.
TextBookTab? _owner;
var _otherViews = 0;

Map<int, String> _lines() {
  final parts = <int, List<String>>{};
  for (final e
      in find
          .descendant(
            of: find.byType(CombinedView),
            matching: find.byType(SmartTextWidget),
          )
          .evaluate()) {
    final block = e.findAncestorWidgetOfExactType<ReaderLineBlock>();
    if (block == null) continue;
    final view = e.findAncestorWidgetOfExactType<CombinedView>();
    if (_owner != null && !identical(view?.tab, _owner)) {
      _otherViews++;
      continue;
    }
    (parts[block.lineIndex] ??= []).add((e.widget as SmartTextWidget).text);
  }
  return {for (final e in parts.entries) e.key: e.value.join(' \u241E ')};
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
      final passes = (Platform.environment['QA_PASS'] ?? 'A').split('');
      for (final pass in passes)
      for (final (title, cps) in books) {
        if (only != null && !only.contains(title)) continue;
        final checkpoints = pass == 'B' ? (cps + 1) ~/ 4 : cps;
        List<String>? chosen;
        final book = await c.textBook(title);
        await c.closeAllTabs();
        final tab = TextBookTab(book: book, index: 0);
        _owner = tab;
        c.tabs.add(AddTab(tab));
        await _toReader(c);
        await c.waitFor(
          () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
          'book $title',
        );
        await _quiet(c);
        final snaps = <(int, Map<int, String>, List<String>?)>[];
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
          if (pass == 'B') {
            final st = tab.bloc.state;
            if (st is TextBookLoaded) {
              final avail = st.availableCommentators;
              // alternate between two different choices at every checkpoint
              final pick = avail.isEmpty
                  ? <String>[]
                  : (k.isEven
                      ? avail.take(2).toList()
                      : avail.skip(avail.length > 3 ? 2 : 0).take(1).toList());
              chosen = pick;
              tab.bloc.add(UpdateCommentators(pick, isUserAction: true));
              await _quiet(c);
            }
          }
          final snap = _lines();
          if (k < 2) {
            probeLog(
              'equal: $title snap item ${_first(tab)} lines ${snap.length} '
              'first ${snap.keys.isEmpty ? -1 : snap.keys.reduce((a, b) => a < b ? a : b)} '
              'smart ${find.byType(SmartTextWidget).evaluate().length} '
              'views ${find.byType(CombinedView).evaluate().length} '
              'other-reader lines so far $_otherViews',
            );
          }
          if (snap.isNotEmpty) {
            snaps.add((snap.keys.reduce((a, b) => a < b ? a : b), snap, chosen));
          }
        }
        for (final (line, scrolled, comm) in snaps) {
          await c.closeAllTabs();
          final fresh = TextBookTab(book: book, index: line, commentators: comm);
          _owner = fresh;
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
              out.writeln('DIFF $pass $title line ${e.key} (place $line)');
              out.writeln('  scrolled: ${e.value.replaceAll('\n', r'\n')}');
              out.writeln('  fresh:    ${other.replaceAll('\n', r'\n')}');
            }
          }
        }
        probeLog(
          'equal: pass $pass $title done, places $places compared $compared differ $differ',
        );
      }
      out.writeln('lines of other readers skipped: $_otherViews');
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
