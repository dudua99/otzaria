// speed31: what the app does while the user only reads. A text book with its
// opening commentators, 40 mouse-wheel steps. Counts bloc states, link windows
// and content windows per scroll, next to the probe's frames / CPU / builds.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reading_test.dart ...
import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:ui' show FramePhase, FrameTiming;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';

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
int _states = 0, _visible = 0, _linkWindows = 0, _contentWindows = 0;
int _loadingFlips = 0, _other = 0;
StreamSubscription<TextBookState>? _sub;

Future<void> _open(ProbeContext c, String title) async {
  await c.closeAllTabs();
  await c.openBook(title);
  await c.waitFor(() => _state(c) != null, 'book loaded');
  await c.waitFor(() => _reader.evaluate().isNotEmpty, 'reader');
  await c.waitFor(
    () =>
        !(_state(c)?.linksLoading ?? true) &&
        !(_state(c)?.awaitingInitialLinks ?? true),
    'opening links',
  );
  await c.settle();
  await _openCommentaries(c);
  await c.tester.pump(const Duration(seconds: 1));
  // ignore: avoid_print
  print(
    '[PANE] $title active=${_state(c)?.activeCommentators.length} '
    'panel=${find.byType(TabbedCommentaryPanel).evaluate().length} '
    'links=${_state(c)?.links.length}',
  );
}

/// speed63: the commentary pane open with up to 4 commentators of the book.
Future<void> _openCommentaries(ProbeContext c) async {
  await c.waitFor(() => _state(c)?.commentatorsLoaded ?? false, 'commentators');
  final available = _state(c)!.availableCommentators;
  const prefer = ['רש"י', 'רמב"ן', 'אבן עזרא', 'ספורנו', 'תוספות', 'רשב"ם'];
  final picked = <String>[
    for (final name in prefer)
      ...available.where((t) => t.startsWith('$name ')).take(1),
  ].take(4).toList();
  if (picked.isEmpty) picked.addAll(available.take(4));
  final tab = c.tabs.state.currentTab as TextBookTab;
  tab.applyCommentaryOpening(picked);
  await c.waitFor(
    () => find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty,
    'commentary pane',
  );
  await c.waitFor(
    () =>
        (_state(c)?.activeCommentators.toSet().containsAll(picked) ?? false) &&
        !(_state(c)?.linksLoading ?? true),
    'commentary links',
  );
  await c.settle();
  // ignore: avoid_print
  print('[COMM] ${picked.join(' | ')}');
}

ProbeAction _scroll(String title) => ProbeAction(
  'scroll 40 steps $title',
  setup: (c) async {
    await _open(c, title);
    final s = _state(c)!;
    _startLine = s.visibleIndices.isEmpty ? 0 : s.visibleIndices.first;
    _states = _visible = _linkWindows = _contentWindows = 0;
    _loadingFlips = _other = 0;
    var last = s;
    await _sub?.cancel();
    _sub = _bloc(c)!.stream.listen((next) {
      if (next is! TextBookLoaded) return;
      _states++;
      var known = false;
      if (!identical(next.visibleIndices, last.visibleIndices)) {
        _visible++;
        known = true;
      }
      if (next.linksLoading != last.linksLoading) {
        _loadingFlips++;
        known = true;
      }
      if (!identical(next.linksByLine, last.linksByLine)) {
        _linkWindows++;
        known = true;
      }
      if (next.contentVersion != last.contentVersion) {
        _contentWindows++;
        known = true;
      }
      if (!known) _other++;
      last = next;
    });
  },
  act: (c) async {
    _profMark(title);
    final r = c.tester.getRect(_reader.first);
    final at = Offset(r.center.dx, r.top + r.height * 0.4);
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    c.tester.binding.handlePointerEvent(pointer.hover(at));
    for (var i = 0; i < 40; i++) {
      c.tester.binding.handlePointerEvent(pointer.scroll(const Offset(0, 300)));
      await Future<void>.delayed(const Duration(milliseconds: 16));
    }
  },
  expect: (c) {
    final s = _state(c);
    if (s == null || s.visibleIndices.isEmpty) return _never;
    return s.visibleIndices.first - _startLine >= 40 && !s.linksLoading
        ? _reader
        : _never;
  },
  reset: (c) async {
    await c.tester.pump(const Duration(milliseconds: 1500));
    await _sub?.cancel();
    _sub = null;
    // ignore: avoid_print
    print(
      '[READ] $title moved=${(_state(c)?.visibleIndices.firstOrNull ?? 0) - _startLine} '
      'states=$_states visible=$_visible linkWindows=$_linkWindows '
      'loadingFlips=$_loadingFlips contentWindows=$_contentWindows other=$_other',
    );
    await c.closeAllTabs();
  },
);

void main() => runActionProbe([
  _scroll('ברכות'),
  _scroll('בראשית'),
  _tail('בראשית'),
]);

// The seconds after a scroll: what draws, and which widgets build, per second.
final List<FrameTiming> _tailFrames = [];
void _onTimings(List<FrameTiming> t) => _tailFrames.addAll(t);

Future<void> _scrollOnce(ProbeContext c) async {
  final r = c.tester.getRect(_reader.first);
  final at = Offset(r.center.dx, r.top + r.height * 0.4);
  final pointer = TestPointer(1, PointerDeviceKind.mouse);
  c.tester.binding.handlePointerEvent(pointer.hover(at));
  for (var i = 0; i < 40; i++) {
    c.tester.binding.handlePointerEvent(pointer.scroll(const Offset(0, 300)));
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}

ProbeAction _tail(
  String title, {
  Future<void> Function(ProbeContext c)? open,
  Future<void> Function(ProbeContext c)? scroll,
}) => ProbeAction(
  'after scroll $title',
  setup: (c) async {
    await (open ?? (c) => _open(c, title))(c);
  },
  act: (c) async {
    _tailFrames.clear();
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
    debugProfileBuildsEnabled = true;
    FlutterTimeline.debugCollectionEnabled = true;
    FlutterTimeline.debugReset();
    final t0 = DateTime.now().microsecondsSinceEpoch;
    final threads0 = _threadCpu();
    var lastS = _state(c);
    final tailSub = _bloc(c)?.stream.listen((next) {
      if (next is! TextBookLoaded || lastS == null) return;
      final p = lastS!;
      final ms = (DateTime.now().microsecondsSinceEpoch - t0) ~/ 1000;
      final what = <String>[
        if (!identical(p.visibleIndices, next.visibleIndices)) 'visible',
        if (p.linksLoading != next.linksLoading) 'linksLoading=${next.linksLoading}',
        if (!identical(p.linksByLine, next.linksByLine)) 'linksByLine(${p.links.length}->${next.links.length})',
        if (!identical(p.links, next.links)) 'links',
        if (p.contentVersion != next.contentVersion) 'content',
        if (!identical(p.visibleLinks, next.visibleLinks)) 'visibleLinks',
        if (p.currentTitle != next.currentTitle) 'title',
        if (p.awaitingInitialLinks != next.awaitingInitialLinks) 'awaiting',
        if (p.selectedIndex != next.selectedIndex) 'selected',
        if (p.copyWith(visibleIndices: next.visibleIndices, linksLoading: next.linksLoading, links: next.links, linksByLine: next.linksByLine, visibleLinks: next.visibleLinks, currentTitle: next.currentTitle) != next) 'OTHER',
      ];
      // ignore: avoid_print
      print('[STATE] $title +${ms}ms ${what.join(',')}');
      lastS = next;
    });
    await (scroll ?? _scrollOnce)(c);
    for (var i = 1; i <= 15; i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
      final now = _threadCpu();
      final delta = <String, double>{
        for (final e in now.entries)
          if (e.value - (threads0[e.key] ?? 0) >= 20)
            e.key: e.value - (threads0[e.key] ?? 0),
      };
      final top = delta.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      // ignore: avoid_print
      print(
        '[THREADS] $title sec=$i ${top.map((e) => '${e.key}=${e.value.round()}').join(', ')}',
      );
    }
    await tailSub?.cancel();
    final timings = FlutterTimeline.debugCollect();
    FlutterTimeline.debugCollectionEnabled = false;
    debugProfileBuildsEnabled = false;
    SchedulerBinding.instance.removeTimingsCallback(_onTimings);
    final stamps = _tailFrames
        .map((f) => f.timestampInMicroseconds(FramePhase.buildStart))
        .toList();
    final first = stamps.isEmpty ? 0 : stamps.first;
    final buckets = <int, int>{};
    for (final s in stamps) {
      final b = (s - first) ~/ 1000000;
      buckets[b] = (buckets[b] ?? 0) + 1;
    }
    final phase = RegExp(r'^[A-Z _()]+$');
    final firstBlock = timings.timedBlocks.isEmpty
        ? 0
        : timings.timedBlocks.first.start;
    final perSec = <int, Map<String, int>>{};
    for (final b in timings.timedBlocks) {
      if (phase.hasMatch(b.name)) continue;
      final sec = (b.start - firstBlock) ~/ 1000000;
      final m = perSec.putIfAbsent(sec, () => {});
      m[b.name] = (m[b.name] ?? 0) + 1;
    }
    for (final f in _tailFrames) {
      final b = f.buildDuration.inMicroseconds / 1000;
      final r = f.rasterDuration.inMicroseconds / 1000;
      final at = (f.timestampInMicroseconds(FramePhase.buildStart) - t0) ~/ 1000;
      if (b >= 20) {
        // ignore: avoid_print
        print('[FRAME] $title +${at}ms build=${b.toStringAsFixed(1)} raster=${r.toStringAsFixed(1)}');
      }
    }
    // ignore: avoid_print
    print('[TAIL] $title t0=$t0 frames=${stamps.length} perSecond=$buckets');
    for (final e in perSec.entries) {
      final top = e.value.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      // ignore: avoid_print
      print(
        '[TAIL] $title sec=${e.key} builds=${e.value.values.fold<int>(0, (a, b) => a + b)} '
        '${top.take(25).map((x) => '${x.key}=${x.value}').join(', ')}',
      );
    }
  },
  expect: (c) => _reader,
  reset: (c) => c.closeAllTabs(),
);

/// CPU of every thread of this process, by thread name (ms, since start).
Map<String, double> _threadCpu() {
  final out = <String, double>{};
  for (final t in Directory('/proc/self/task').listSync()) {
    try {
      final name = File('${t.path}/comm').readAsStringSync().trim();
      final stat = File('${t.path}/stat').readAsStringSync();
      final f = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
      final ms = (int.parse(f[11]) + int.parse(f[12])) * 10.0;
      out[name] = (out[name] ?? 0) + ms;
    } catch (_) {}
  }
  return out;
}

// PDF: 40 wheel steps through a generated 60-page PDF (no linked text book).
PdfBookTab? _pdfTab;
int _pdfStartPage = 1;
int _pdfStates = 0;
void _countPdfTitle() => _pdfStates++;

ProbeAction _pdfScroll() => ProbeAction(
  'pdf scroll 40 steps',
  setup: (c) async {
    final tab = await _pdfOpen(c);
    _pdfStartPage = tab.pdfViewerController.pageNumber ?? 1;
    _pdfStates = 0;
    tab.currentTitle.removeListener(_countPdfTitle);
    tab.currentTitle.addListener(_countPdfTitle);
  },
  act: (c) async {
    _profMark('pdf');
    await _pdfWheel(c);
  },
  expect: (c) {
    final page = _pdfTab?.pdfViewerController.pageNumber ?? 0;
    return page - _pdfStartPage >= 5 ? find.byType(PdfViewer) : _never;
  },
  reset: (c) async {
    await c.tester.pump(const Duration(milliseconds: 1500));
    _pdfTab?.currentTitle.removeListener(_countPdfTitle);
    // ignore: avoid_print
    print(
      '[PDF] moved=${(_pdfTab?.pdfViewerController.pageNumber ?? 0) - _pdfStartPage} '
      'pages titleChanges=$_pdfStates',
    );
    await c.closeAllTabs();
  },
);

/// The VM timeline clock at the start of a measured action, for
/// vm_profile_actions.py (CPU samples of exactly that window).
void _profMark(String name) {
  // ignore: avoid_print
  print('[PROF] $name t0=${developer.Timeline.now}');
}

Future<PdfBookTab> _pdfOpen(ProbeContext c) async {
  await c.closeAllTabs();
  final tab = _pdfTab = PdfBookTab(
    book: PdfBook(title: 'speed31 pdf', path: '/tmp/sc/book.pdf'),
    pageNumber: 1,
  );
  c.tabs.add(AddTab(tab));
  c.appContext.read<NavigationBloc>().add(
    const NavigateToScreen(Screen.reading),
  );
  await c.waitFor(
    () => tab.pdfViewerController.isReady,
    'pdf ready',
    timeout: const Duration(seconds: 90),
  );
  await c.settle();
  await c.tester.pump(const Duration(seconds: 2));
  return tab;
}

Future<void> _pdfWheel(ProbeContext c) async {
  final r = c.tester.getRect(find.byType(PdfViewer).first);
  final pointer = TestPointer(2, PointerDeviceKind.mouse);
  c.tester.binding.handlePointerEvent(pointer.hover(r.center));
  for (var i = 0; i < 40; i++) {
    c.tester.binding.handlePointerEvent(pointer.scroll(const Offset(0, 300)));
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}
