// #8505 real-app shot: the right-click menu of an open PDF book.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

const _pdf = '/tmp/shotpdf/ספר לדוגמה.pdf';
bool _shot = false;

void _logMenu() {
  final texts = find
      .byType(Text)
      .evaluate()
      .map((e) => (e.widget as Text).data ?? '')
      .where((t) => t.isNotEmpty)
      .toList();
  probeLog('[SHOT] screen texts: ${texts.join(' | ')}');
  probeLog(
    '[SHOT] entry "פתיחה בקורא PDF של המחשב" present: '
    '${find.text('פתיחה בקורא PDF של המחשב').evaluate().isNotEmpty}',
  );
}

final actions = <ProbeAction>[
  ProbeAction(
    'pdf menu',
    setup: (c) async {
      await c.closeAllTabs();
      c.tabs.add(
        AddTab(
          PdfBookTab(
            book: PdfBook(title: 'ספר לדוגמה', path: _pdf),
            pageNumber: 1,
          ),
        ),
      );
      final reading = find.descendant(
        of: find.ancestor(
          of: find.text('עיון'),
          matching: find.byType(NavRailItem),
        ),
        matching: find.byType(IconButton),
      );
      if (reading.evaluate().isNotEmpty) await c.tap(reading);
      await c.waitFor(
        () => find.byType(PdfBookScreen).evaluate().isNotEmpty,
        'pdf screen',
      );
      await Future<void>.delayed(const Duration(seconds: 6));
      await c.settle();
    },
    act: (c) => c.rightClick(find.byType(PdfBookScreen)),
    expect: (c) {
      final found = find.text('חיפוש בספר');
      if (found.evaluate().isNotEmpty && !_shot) {
        _shot = true;
        _logMenu();
        probeLog('[SHOT] ready pdf-menu');
      }
      return found;
    },
  ),
];

void main() => runActionProbe(actions);
