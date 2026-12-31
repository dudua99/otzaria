// speed32a: what the user waits for in the PDF viewer, 300 and 1000 pages.
// open, quick scroll (40 wheel steps), zoom in, thumbnails (open + 40 steps),
// search inside, close. Counts page renders per action (env PDF32_COUNT=1
// needs the local pdfrx hook; without it renders=-1).
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pdf32_test.dart ...
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/pdf_book/view/pdf_search_screen.dart';
import 'package:otzaria/pdf_book/view/pdf_thumbnails_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:pdfrx/pdfrx.dart';

import '../support/action_probe.dart';

final Finder _never = find.byKey(const ValueKey('never'));
PdfBookTab? _tab;
int _startPage = 1;
double _startZoom = 0;

String _path(int n) => Platform.environment['PDF32_DIR'] == null
    ? '/tmp/sc/p$n.pdf'
    : '${Platform.environment['PDF32_DIR']}/p$n.pdf';

void _log(String s) {
  // ignore: avoid_print
  print('[PDF32] $s');
}

PdfBookTab _addTab(ProbeContext c, int n) {
  final tab = _tab = PdfBookTab(
    book: PdfBook(title: 'speed32 p$n', path: _path(n)),
    pageNumber: 1,
  );
  c.tabs.add(AddTab(tab));
  c.appContext.read<NavigationBloc>().add(
    const NavigateToScreen(Screen.reading),
  );
  return tab;
}

Future<PdfBookTab> _open(ProbeContext c, int n) async {
  await c.closeAllTabs();
  final tab = _addTab(c, n);
  await c.waitFor(
    () => tab.pdfViewerController.isReady,
    'pdf ready',
    timeout: const Duration(seconds: 90),
  );
  await c.settle();
  await c.tester.pump(const Duration(seconds: 2));
  return tab;
}

Future<void> _wheel(ProbeContext c, Finder over, {int steps = 40}) async {
  final r = c.tester.getRect(over.first);
  final pointer = TestPointer(7, PointerDeviceKind.mouse);
  c.tester.binding.handlePointerEvent(pointer.hover(r.center));
  for (var i = 0; i < steps; i++) {
    c.tester.binding.handlePointerEvent(pointer.scroll(const Offset(0, 300)));
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}

/// The tab is an icon with a tooltip when the label does not fit.
Finder _pagesTab() {
  final byText = find.text('דפים');
  return byText.evaluate().isNotEmpty ? byText : find.byTooltip('דפים');
}

int _page() => _tab?.pdfViewerController.pageNumber ?? 0;

List<ProbeAction> _actions(int n) => [
  ProbeAction(
    'p$n open',
    setup: (c) => c.closeAllTabs(),
    act: (c) async => _addTab(c, n),
    expect: (c) =>
        (_tab?.pdfViewerController.isReady ?? false) ? find.byType(PdfViewer) : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 500));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n scroll 40 steps',
    setup: (c) async {
      await _open(c, n);
      _startPage = _page();
    },
    act: (c) => _wheel(c, find.byType(PdfViewer)),
    expect: (c) => _page() - _startPage >= 5 ? find.byType(PdfViewer) : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      _log('p$n scroll moved=${_page() - _startPage}');
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n zoom in',
    setup: (c) async {
      await _open(c, n);
      _startZoom = _tab!.pdfViewerController.currentZoom;
    },
    act: (c) => c.tap(find.byTooltip(RegExp(r'^הגדל את התצוגה')).first),
    expect: (c) => (_tab?.pdfViewerController.currentZoom ?? 0) > _startZoom * 1.05
        ? find.byType(PdfViewer)
        : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n thumbnails open',
    setup: (c) async {
      final tab = await _open(c, n);
      if (!tab.showLeftPane.value) tab.toggleNavPaneNotifier.value++;
      await c.waitFor(() => _pagesTab().evaluate().isNotEmpty, 'pane');
      await c.settle();
    },
    act: (c) => c.tap(_pagesTab().first),
    expect: (c) => find.byType(ThumbnailsView),
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n thumbnails scroll 40 steps',
    setup: (c) async {
      final tab = await _open(c, n);
      if (!tab.showLeftPane.value) tab.toggleNavPaneNotifier.value++;
      await c.waitFor(() => _pagesTab().evaluate().isNotEmpty, 'pane');
      await c.settle();
      await c.tester.pump(const Duration(milliseconds: 800));
      await c.tap(_pagesTab().first);
      await c.waitFor(
        () => find.byType(ThumbnailsView).evaluate().isNotEmpty,
        'thumbs',
      );
      await c.settle();
      await c.tester.pump(const Duration(seconds: 1));
    },
    act: (c) => _wheel(c, find.byType(ThumbnailsView)),
    expect: (c) => find.text('30').evaluate().isNotEmpty
        ? find.byType(ThumbnailsView)
        : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n search inside',
    setup: (c) async {
      await _open(c, n);
      await c.tap(find.byTooltip(RegExp(r'^חיפוש$')).first);
      await c.waitFor(
        () => find.byType(PdfBookSearchView).evaluate().isNotEmpty,
        'search view',
      );
      await c.settle();
    },
    act: (c) => c.enterText(
      find.descendant(
        of: find.byType(PdfBookSearchView),
        matching: find.byType(TextField),
      ).first,
      'consectetur',
    ),
    expect: (c) => find.byType(SearchResultTile),
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      _log('p$n search tiles=${find.byType(SearchResultTile).evaluate().length}');
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'p$n close',
    setup: (c) async {
      await _open(c, n);
    },
    act: (c) async {
      final t = _tab;
      if (t != null) c.tabs.add(RemoveTab(t));
    },
    expect: (c) => find.byType(PdfViewer).evaluate().isEmpty
        ? find.byType(MaterialApp)
        : _never,
    reset: (c) => c.closeAllTabs(),
  ),
];

void main() {
  final only = Platform.environment['PDF32_SIZES'] ?? '300,1000';
  runActionProbe([
    for (final s in only.split(','))
      for (final a in _actions(int.parse(s))) _marked(a),
  ]);
}

ProbeAction _marked(ProbeAction a) => ProbeAction(
  a.name,
  setup: a.setup,
  act: (c) {
    _log('BEGIN ${a.name}');
    return a.act(c);
  },
  expect: a.expect,
  reset: (c) async {
    _log('END ${a.name}');
    await a.reset?.call(c);
  },
);
