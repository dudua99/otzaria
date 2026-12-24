// btn-pdfui: the PDF reader's toolbar on a 150-page Hebrew PDF with an outline
// (made with Chromium from generated Hebrew text: ACTION_PROBE_PDF).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

final _pdf =
    Platform.environment['ACTION_PROBE_PDF'] ?? '/tmp/w/pdf/probe-book.pdf';

PdfBookTab? _tab(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is PdfBookTab ? t : null;
}

Future<void> _open(ProbeContext c) async {
  if (_tab(c) == null) {
    await c.closeAllTabs();
    c.tabs.add(
      AddTab(
        PdfBookTab(
          book: PdfBook(title: 'probe-book', path: _pdf),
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
    await c.settle();
  }
  await c.waitFor(
    () =>
        (_tab(c)?.pdfViewerController.isReady ?? false) &&
        _tab(c)!.pdfViewerController.pageCount > 100,
    'pdf ready',
    timeout: const Duration(seconds: 120),
  );
  await c.settle(quiet: const Duration(milliseconds: 800));
}

Finder _tip(String t) => find.byTooltip(t);

final actions = <ProbeAction>[
  ProbeAction(
    'pdf next page',
    setup: _open,
    act: (c) => c.tap(_tip('הבא')),
    expect: (c) => find.byType(Scaffold),
  ),
  ProbeAction(
    'pdf zoom in',
    setup: _open,
    act: (c) => c.tap(_tip('הגדל את התצוגה')),
    expect: (c) => find.byType(Scaffold),
    reset: (c) => c.tap(_tip('הקטן את התצוגה')),
  ),
  ProbeAction(
    'pdf search open',
    setup: _open,
    act: (c) => c.tap(_tip('חיפוש')),
    expect: (c) => find.byType(TextField),
    reset: (c) => c.tap(_tip('חיפוש')),
  ),
  ProbeAction(
    'pdf view mode menu',
    setup: _open,
    act: (c) => c.tap(_tip('מצב תצוגה')),
    expect: (c) => find.byType(MenuItemButton),
    reset: (c) => c.tester.tapAt(const Offset(640, 790)),
  ),
];

void main() => runActionProbe(actions);
