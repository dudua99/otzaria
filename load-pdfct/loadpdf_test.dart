// load-pdf (local, never committed): what the PDF reader loads around the engine.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';

final _pdf = Platform.environment['ACTION_PROBE_PDF'] ?? '/tmp/w/pdf/בראשית.pdf';
final _trace = Platform.environment['PROBE_SQL_TRACE'];

void mark(String m) {
  if (_trace == null) return;
  File(_trace!).writeAsStringSync(
    'MARK\t${DateTime.now().microsecondsSinceEpoch}\t$m\n',
    mode: FileMode.append,
  );
}

PdfBookTab? _tab(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is PdfBookTab ? t : null;
}

bool _ready(ProbeContext c) =>
    (_tab(c)?.pdfViewerController.isReady ?? false) &&
    _tab(c)!.pdfViewerController.pageCount > 100;

Finder _reading() => find.descendant(
  of: find.ancestor(of: find.text('עיון'), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Future<void> _add(ProbeContext c) async {
  c.tabs.add(
    AddTab(
      PdfBookTab(book: PdfBook(title: 'בראשית', path: _pdf), pageNumber: 1),
    ),
  );
  if (_reading().evaluate().isNotEmpty) await c.tap(_reading());
}

Future<void> _open(ProbeContext c) async {
  if (_tab(c) == null) {
    await c.closeAllTabs();
    await _add(c);
  }
  await c.waitFor(() => _ready(c), 'pdf ready', timeout: const Duration(seconds: 120));
  await c.settle(quiet: const Duration(milliseconds: 1500));
}

final actions = <ProbeAction>[
  ProbeAction(
    'pdf open',
    setup: (c) async {
      await c.closeAllTabs();
      await c.settle(quiet: const Duration(milliseconds: 1500));
    },
    act: (c) async {
      mark('open');
      await _add(c);
    },
    expect: (c) => find.byWidgetPredicate(
      (w) =>
          w is Scaffold &&
          _ready(c) &&
          !_tab(c)!.linksLoadingNotifier.value &&
          _tab(c)!.links.isNotEmpty,
    ),
    reset: (c) async {
      await c.settle(quiet: const Duration(milliseconds: 3000));
      mark('open-end');
    },
  ),
  ProbeAction(
    'pdf next page',
    setup: _open,
    act: (c) async {
      mark('next');
      await c.tap(find.byTooltip('הבא'));
    },
    expect: (c) => find.byType(Scaffold),
    reset: (c) async {
      await c.settle(quiet: const Duration(milliseconds: 1500));
      mark('next-end');
    },
  ),
  ProbeAction(
    'pdf commentary open',
    setup: _open,
    act: (c) async {
      mark('comm');
      await c.tap(find.byTooltip('פתח כרטיסיית מפרשים'));
    },
    expect: (c) => find.text('מפרשים'),
    reset: (c) async {
      await c.settle(quiet: const Duration(milliseconds: 2000));
      mark('comm-end');
      await c.closeAllTabs();
    },
  ),
];

void main() => runActionProbe(actions);
