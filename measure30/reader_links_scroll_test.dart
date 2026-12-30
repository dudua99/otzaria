// readerlinks30: scrolling a text book with commentators, 40 wheel steps.
// Each new window of links used to rebuild the whole reader twice
// (linksLoading on, then the links). Counts reader builds and frames.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_links_scroll_test.dart ...
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';

import '../support/action_probe.dart';

final Finder _never = find.byKey(const ValueKey('never'));
final Finder _reader = find.byType(CombinedView);

TextBookLoaded? _state(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

TextBookBloc? _bloc(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab ? tab.bloc : null;
}

int _startLine = 0;
int _loadingFlips = 0;
int _linkWindows = 0;

Future<void> _open(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _state(c) != null, 'book loaded');
  await c.waitFor(() => _reader.evaluate().isNotEmpty, 'reader');
  await c.waitFor(
    () => !(_state(c)?.linksLoading ?? true) &&
        !(_state(c)?.awaitingInitialLinks ?? true),
    'opening links',
  );
  await c.settle();
  await c.tester.pump(const Duration(seconds: 1));
}

ProbeAction _scroll(String title) => ProbeAction(
  'scroll 40 steps $title',
  setup: (c) async {
    await _open(c, title);
    final s = _state(c)!;
    _startLine = s.visibleIndices.isEmpty ? 0 : s.visibleIndices.first;
    _loadingFlips = 0;
    _linkWindows = 0;
    var last = s;
    _bloc(c)!.stream.listen((next) {
      if (next is! TextBookLoaded) return;
      if (next.linksLoading != last.linksLoading) _loadingFlips++;
      if (!identical(next.linksByLine, last.linksByLine)) _linkWindows++;
      last = next;
    });
  },
  act: (c) async {
    final r = c.tester.getRect(_reader.first);
    final at = Offset(r.center.dx, r.top + r.height * 0.4);
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    c.tester.binding.handlePointerEvent(pointer.hover(at));
    for (var i = 0; i < 40; i++) {
      c.tester.binding.handlePointerEvent(
        pointer.scroll(const Offset(0, 300)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 16));
    }
  },
  expect: (c) {
    final s = _state(c);
    if (s == null || s.visibleIndices.isEmpty) return _never;
    // Moved, and the links of the last window arrived.
    return s.visibleIndices.first - _startLine >= 40 && !s.linksLoading
        ? _reader
        : _never;
  },
  reset: (c) async {
    await c.tester.pump(const Duration(milliseconds: 1500));
    // ignore: avoid_print
    print(
      '[LINKS] $title moved=${(_state(c)?.visibleIndices.firstOrNull ?? 0) - _startLine} '
      'loadingFlips=$_loadingFlips linkWindows=$_linkWindows',
    );
    await c.closeAllTabs();
  },
);

void main() => runActionProbe([_scroll('ברכות'), _scroll('בראשית')]);
