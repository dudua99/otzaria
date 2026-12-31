// speeddaf31 (local only): what the fixed page shape (lib/tzurat_hadaf) costs
// while the user reads: open Genesis, 20 page turns, zoom, wheel scroll,
// commentary pane open/close, mouse hover. Library v45 (fixed_page_* tables).
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart \
//        --release v45-20261229144852 ...
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_bloc.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_event.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_state.dart';
import 'package:otzaria/tzurat_hadaf/repository/fixed_page_preferences.dart';
import 'package:otzaria/tzurat_hadaf/repository/integrated_page_reader.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_availability.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_repository.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';

import '../support/action_probe.dart';

final Finder _never = find.byKey(const ValueKey('never'));
final Finder _pager = find.byType(TalmudDafPager);
final Finder _page = find.byType(DafSelectablePage);

TextBookTab? _tab(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is TextBookTab ? t : null;
}

TalmudDafBloc? _daf(ProbeContext c) {
  final e = _pager.evaluate();
  if (e.isEmpty) return null;
  return e.first.read<TalmudDafBloc>();
}

int _index(ProbeContext c) {
  final s = _daf(c)?.state;
  return s is TalmudDafReady ? s.index : -1;
}

Set<String> _shownLabels() => {
  for (final e in _page.evaluate())
    (e.widget as DafSelectablePage).semanticsLabel ?? '',
};

// Counters per action.
Map<String, int> _req0 = {};
int _reads0 = 0;
int _states = 0, _visible = 0, _linkWindows = 0, _contentWindows = 0;
int _dafStates = 0;
StreamSubscription<TextBookState>? _sub;
StreamSubscription<TalmudDafState>? _dafSub;

int _pageReads(ProbeContext c) {
  final s = _daf(c)?.state;
  final src = s is TalmudDafReady ? s.source : null;
  return src is TalmudDafRepository ? src.debugPageReads : 0;
}

void _startCounting(ProbeContext c) {
  _req0 = Map.of(IntegratedPageReader.debugRequests);
  _reads0 = _pageReads(c);
  _states = _visible = _linkWindows = _contentWindows = _dafStates = 0;
  final bloc = _tab(c)?.bloc;
  if (bloc != null) {
    var last = bloc.state;
    _sub = bloc.stream.listen((next) {
      _states++;
      if (next is TextBookLoaded && last is TextBookLoaded) {
        final l = last as TextBookLoaded;
        if (!identical(next.visibleIndices, l.visibleIndices)) _visible++;
        if (!identical(next.linksByLine, l.linksByLine)) _linkWindows++;
        if (next.contentVersion != l.contentVersion) _contentWindows++;
      }
      last = next;
    });
  }
  _dafSub = _daf(c)?.stream.listen((_) => _dafStates++);
}

Future<void> _stopCounting(ProbeContext c, String name) async {
  await c.tester.pump(const Duration(milliseconds: 1500));
  await _sub?.cancel();
  await _dafSub?.cancel();
  _sub = _dafSub = null;
  final req = <String, int>{
    for (final MapEntry(:key, :value) in IntegratedPageReader.debugRequests.entries)
      if (value - (_req0[key] ?? 0) > 0) key: value - (_req0[key] ?? 0),
  };
  // ignore: avoid_print
  print(
    '[DAF] $name readerRequests=$req pageReads=${_pageReads(c) - _reads0} '
    'dafStates=$_dafStates bookStates=$_states visible=$_visible '
    'linkWindows=$_linkWindows contentWindows=$_contentWindows '
    'index=${_index(c)} shown=${_shownLabels()}',
  );
}

Future<TextBook> _genesis(ProbeContext c) => c.textBook('בראשית');

Future<void> _open(ProbeContext c, {bool wait = true}) async {
  final book = await _genesis(c);
  await FixedPagePreferences.save(book, true);
  await TalmudDafAvailability.ensureLoaded();
  final tab = TextBookTab(
    book: book,
    index: 0,
    commentators: const [],
    splitedView: false,
    showFixedPageView: true,
  );
  c.appContext.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
  c.tabs.add(AddTab(tab));
  if (!wait) return;
  await c.waitFor(() => _page.evaluate().isNotEmpty, 'fixed page', timeout: const Duration(minutes: 3));
  await c.waitFor(() => _index(c) >= 0, 'daf ready');
  await c.settle();
  await c.tester.pump(const Duration(seconds: 2));
  await c.settle();
}

Future<void> _wheel(ProbeContext c, int steps, double dy) async {
  final r = c.tester.getRect(_pager.first);
  final at = Offset(r.center.dx, r.top + r.height * 0.5);
  final pointer = TestPointer(1, PointerDeviceKind.mouse);
  c.tester.binding.handlePointerEvent(pointer.hover(at));
  for (var i = 0; i < steps; i++) {
    c.tester.binding.handlePointerEvent(pointer.scroll(Offset(0, dy)));
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}

ProbeAction _openAction() => ProbeAction(
  'open בראשית fixed page',
  setup: (c) async {
    await c.closeAllTabs();
    _req0 = Map.of(IntegratedPageReader.debugRequests);
    _reads0 = 0;
  },
  act: (c) => _open(c, wait: false),
  expect: (c) => _page.evaluate().isNotEmpty && _index(c) >= 0 ? _page : _never,
  reset: (c) async {
    _dafSub = null;
    await _stopCounting(c, 'open');
    await c.closeAllTabs();
  },
);

int _target = 0;

ProbeAction _turnAction() => ProbeAction(
  'turn 20 pages',
  setup: (c) async {
    await c.closeAllTabs();
    await _open(c);
    _startCounting(c);
  },
  act: (c) async {
    final start = _index(c);
    _target = start + 20;
    for (var i = 1; i <= 20; i++) {
      _daf(c)!.add(const TalmudDafNextPage());
      await c.waitFor(() => _index(c) == start + i, 'page ${start + i}');
      await c.settle(quiet: const Duration(milliseconds: 100));
      await Future<void>.delayed(const Duration(milliseconds: 150));
    }
  },
  expect: (c) => _index(c) == _target ? _pager : _never,
  reset: (c) async {
    await _stopCounting(c, 'turn20');
    await c.closeAllTabs();
  },
);

ProbeAction _zoomAction() => ProbeAction(
  'zoom in 3 + out 3',
  setup: (c) async {
    await c.closeAllTabs();
    await _open(c);
    _startCounting(c);
  },
  act: (c) async {
    for (final t in ['הגדלה', 'הגדלה', 'הגדלה', 'הקטנה', 'הקטנה', 'הקטנה']) {
      await c.tap(find.byTooltip(RegExp('^$t')));
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
  },
  expect: (c) => _pager,
  reset: (c) async {
    await _stopCounting(c, 'zoom');
    await c.closeAllTabs();
  },
);

int _scrollStart = 0;
ProbeAction _scrollAction() => ProbeAction(
  'wheel scroll 40 steps',
  setup: (c) async {
    await c.closeAllTabs();
    await _open(c);
    _scrollStart = _index(c);
    _startCounting(c);
  },
  act: (c) => _wheel(c, 40, 300),
  expect: (c) => _index(c) > _scrollStart ? _pager : _never,
  reset: (c) async {
    await _stopCounting(c, 'scroll40');
    await c.closeAllTabs();
  },
);

ProbeAction _paneAction() => ProbeAction(
  'commentary pane open + close',
  setup: (c) async {
    await c.closeAllTabs();
    await _open(c);
    _startCounting(c);
  },
  act: (c) async {
    await c.tap(find.byTooltip(RegExp('^מפרשים, קישורים והערות')));
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    await c.tap(find.byTooltip(RegExp('^מפרשים, קישורים והערות')));
  },
  expect: (c) => _pager,
  reset: (c) async {
    await _stopCounting(c, 'pane');
    await c.closeAllTabs();
  },
);

ProbeAction _hoverAction() => ProbeAction(
  'mouse hover 60 moves',
  setup: (c) async {
    await c.closeAllTabs();
    await _open(c);
    _startCounting(c);
  },
  act: (c) async {
    final r = c.tester.getRect(_page.first);
    final pointer = TestPointer(2, PointerDeviceKind.mouse);
    for (var i = 0; i < 60; i++) {
      final f = i / 59;
      final at = Offset(r.left + r.width * (0.1 + 0.8 * f), r.top + 80 + 400 * f);
      c.tester.binding.handlePointerEvent(pointer.hover(at));
      await Future<void>.delayed(const Duration(milliseconds: 16));
    }
  },
  expect: (c) => _pager,
  reset: (c) async {
    await _stopCounting(c, 'hover');
    await c.closeAllTabs();
  },
);

void main() => runActionProbe([
  _openAction(),
  _turnAction(),
  _zoomAction(),
  _scrollAction(),
  _paneAction(),
  _hoverAction(),
]);
