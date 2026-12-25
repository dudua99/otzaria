// shots for #8226: בראשית at the start of פרשת ויחי (line 1496 = מז, כח).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

final _dir = Platform.environment['SHOTS_DIR'] ?? '/tmp/shots';
var _done = false;

Future<void> _shot(ProbeContext c, String name) async {
  final ready = File('$_dir/ready_$name.txt')..createSync(recursive: true);
  ready.writeAsStringSync('x');
  final done = File('$_dir/done_$name.txt');
  for (var i = 0; i < 300 && !done.existsSync(); i++) {
    await c.tester.pump(const Duration(milliseconds: 100));
  }
}

String _rect(Rect r) =>
    'top ${r.top.toStringAsFixed(1)} bottom ${r.bottom.toStringAsFixed(1)}';

void _note(String s) => stderr.writeln('[SHOTS] $s');

final actions = <ProbeAction>[
  ProbeAction(
    'shot',
    setup: (c) async {
      if (_done) return;
      await c.closeAllTabs();
      final book = await c.textBook('בראשית');
      final tab = TextBookTab(book: book, index: 1494, commentators: const []);
      c.tabs.add(AddTab(tab));
      final reading = find.descendant(
        of: find.ancestor(
          of: find.text('עיון'),
          matching: find.byType(NavRailItem),
        ),
        matching: find.byType(IconButton),
      );
      if (reading.evaluate().isNotEmpty) await c.tap(reading);
      await c.waitFor(
        () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
        'book',
      );
      await c.settle(quiet: const Duration(seconds: 3));
    },
    act: (c) async {
      if (_done) return;
      _done = true;
      for (final t in ['פרשת ויחי', 'ראשון']) {
        final f = find.textContaining(t, findRichText: true);
        _note(
          '"$t": ${f.evaluate().length} '
          '${f.evaluate().isEmpty ? '' : _rect(c.tester.getRect(f.first))}',
        );
      }
      _note(
        'rail: ${find.text('ספרייה').evaluate().length} ספרייה, '
        '${find.textContaining('אינדוקס').evaluate().length} אינדוקס',
      );
      await _shot(c, 'parasha');
    },
    expect: (c) => find.textContaining('פרשת ויחי', findRichText: true),
  ),
];

void main() => runActionProbe(actions);
