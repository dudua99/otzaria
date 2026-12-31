// speed31d: 20 open tabs (text, PDF, search, tool). What switching, closing
// and opening costs, and what the tabs in the background still do.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs20_test.dart ...
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';

import '../support/action_probe.dart';

final Finder _never = find.byKey(const ValueKey('never'));
final Finder _app = find.byType(MaterialApp);

const _wanted = [
  'בראשית',
  'שמות',
  'ויקרא',
  'במדבר',
  'דברים',
  'ברכות',
  'שבת',
  'עירובין',
  'פסחים',
  'יומא',
  'סוכה',
  'ביצה',
  'תענית',
  'מגילה',
  'חגיגה',
  'יבמות',
];
List<String>? _titles;

Future<List<String>> _bookTitles(ProbeContext c) async {
  if (_titles != null) return _titles!;
  final found = <String>[];
  for (final t in _wanted) {
    try {
      await c.textBook(t);
      found.add(t);
    } catch (_) {}
  }
  probeLog('[TABS] titles found: ${found.length} ${found.join(',')}');
  return _titles = found;
}

String _pdfPath(int i) => '/root/sc/book$i.pdf';

void _reader(ProbeContext c) => c.appContext.read<NavigationBloc>().add(
  const NavigateToScreen(Screen.reading),
);

/// Adds [tab] as the current tab and waits until it has loaded.
Future<void> _addLoaded(ProbeContext c, OpenedTab tab) async {
  c.tabs.add(AddTab(tab));
  _reader(c);
  await c.waitFor(
    () => identical(c.tabs.state.currentTab, tab),
    'tab ${tab.title} current',
  );
  if (tab is TextBookTab) {
    await c.waitFor(
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      'book ${tab.title}',
    );
    await c.waitFor(
      () => (tab.bloc.state as TextBookLoaded).linksLoading == false,
      'links ${tab.title}',
    );
  } else if (tab is PdfBookTab) {
    await c.waitFor(
      () => tab.pdfViewerController.isReady,
      'pdf ${tab.title}',
      timeout: const Duration(seconds: 90),
    );
  }
  await c.settle(timeout: const Duration(seconds: 3));
}

Future<OpenedTab> _make(ProbeContext c, int slot) async {
  final titles = await _bookTitles(c);
  // slots: 0..13 text, 14..15 pdf, 16..17 search, 18..19 tool.
  if (slot < 14) {
    return TextBookTab(
      book: await c.textBook(titles[slot % titles.length]),
      index: 0,
      commentators: const [],
    );
  }
  if (slot < 16) {
    return PdfBookTab(
      book: PdfBook(title: 'pdf ${slot - 13}', path: _pdfPath(slot - 14)),
      pageNumber: 1,
    );
  }
  if (slot < 18) return SearchingTab('חיפוש', null);
  return ToolTab(
    toolId: slot == 18 ? 'builtin.gematria' : 'builtin.calendar',
    title: slot == 18 ? 'גימטריה' : 'לוח שנה',
  );
}

/// The 20 tabs, in this order, with the first text tab current.
Future<void> _ensure20(ProbeContext c) async {
  final tabs = c.tabs.state.tabs;
  if (tabs.length == 20) {
    final first = _indexOfSlot(c, 0);
    if (c.tabs.state.currentTabIndex != first) {
      c.tabs.add(SetCurrentTab(first));
      await c.settle();
    }
    return;
  }
  if (tabs.length != 19) await c.closeAllTabs();
  // A closed tab is put back at its slot from the list of kinds.
  final kinds = c.tabs.state.tabs.map(_slotOf).toSet();
  for (var slot = 0; slot < 20; slot++) {
    if (kinds.contains(slot)) continue;
    final tab = await _make(c, slot);
    _slots[tab] = slot;
    await _addLoaded(c, tab);
  }
  c.tabs.add(SetCurrentTab(_indexOfSlot(c, 0)));
  await c.settle();
  probeLog('[TABS] ${c.tabs.state.tabs.length} tabs ready');
}

final Map<OpenedTab, int> _slots = {};
int _slotOf(OpenedTab t) => _slots[t] ?? -1;
int _indexOfSlot(ProbeContext c, int slot) =>
    c.tabs.state.tabs.indexWhere((t) => _slotOf(t) == slot);

int _target = 1;

ProbeAction _switch(String name, int slot) => ProbeAction(
  name,
  setup: (c) async {
    await _ensure20(c);
    _target = _indexOfSlot(c, slot);
  },
  act: (c) async {
    _watchBlocs(c);
    c.tabs.add(SetCurrentTab(_target));
  },
  expect: (c) => c.tabs.state.currentTabIndex == _target ? _app : _never,
  reset: (c) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    _reportBlocs(name);
  },
);

// State changes of every text tab's bloc during one action: which tab, and
// what changed (visible lines, content, links, other).
final List<StreamSubscription<TextBookState>> _subs = [];
final Map<String, Map<String, int>> _changes = {};
void _watchBlocs(ProbeContext c) {
  for (final s in _subs) {
    unawaited(s.cancel());
  }
  _subs.clear();
  _changes.clear();
  final tabs = c.tabs.state.tabs;
  for (var i = 0; i < tabs.length; i++) {
    final tab = tabs[i];
    if (tab is! TextBookTab) continue;
    final key = 'slot${_slotOf(tab)}';
    var last = tab.bloc.state;
    _subs.add(
      tab.bloc.stream.listen((next) {
        final m = _changes.putIfAbsent(key, () => {});
        void inc(String k) => m[k] = (m[k] ?? 0) + 1;
        inc('states');
        if (last is TextBookLoaded && next is TextBookLoaded) {
          final a = last as TextBookLoaded;
          if (!identical(a.content, next.content)) inc('content');
          if (!identical(a.linksByLine, next.linksByLine)) inc('links');
          if (!identical(a.visibleIndices, next.visibleIndices)) {
            inc('visible');
          }
          if (a.contentVersion != next.contentVersion) inc('contentVersion');
        }
        last = next;
      }),
    );
  }
}

void _reportBlocs(String name) {
  for (final s in _subs) {
    unawaited(s.cancel());
  }
  _subs.clear();
  probeLog('[TABS] $name blocs: $_changes');
}

// What the app does at rest for 10 s: frames, CPU, read syscalls, builds.
// The probe's lag sampler is not running here.
Future<void> _rest(ProbeContext c, String label) async {
  await c.settle(timeout: const Duration(seconds: 8));
  await Future<void>.delayed(const Duration(seconds: 3));
  final frames = <FrameTiming>[];
  void onT(List<FrameTiming> t) => frames.addAll(t);
  SchedulerBinding.instance.addTimingsCallback(onT);
  debugProfileBuildsEnabled = true;
  FlutterTimeline.debugCollectionEnabled = true;
  FlutterTimeline.debugReset();
  final a = ProcSnapshot.take();
  await Future<void>.delayed(const Duration(seconds: 10));
  final b = ProcSnapshot.take();
  final timings = FlutterTimeline.debugCollect();
  FlutterTimeline.debugCollectionEnabled = false;
  debugProfileBuildsEnabled = false;
  SchedulerBinding.instance.removeTimingsCallback(onT);
  final counts = <String, int>{};
  for (final t in timings.timedBlocks) {
    counts[t.name] = (counts[t.name] ?? 0) + 1;
  }
  probeLog(
    '[REST] $label tabs=${c.tabs.state.tabs.length} frames=${frames.length} '
    'cpu_ms=${(b.cpuMs - a.cpuMs).toStringAsFixed(0)} '
    'syscr=${b.syscr - a.syscr} read_kb=${(b.readBytes - a.readBytes) ~/ 1024} '
    'ctx=${b.ctxSwitches - a.ctxSwitches} builds=$counts',
  );
}

void main() => runActionProbe([
  // text -> another text tab (slot 0 -> 7).
  _switch('switch text to text', 7),
  _switch('switch text to pdf', 14),
  _switch('switch text to search', 16),
  _switch('switch text to tool', 19),
  ProbeAction(
    'close current tab',
    setup: _ensure20,
    act: (c) async =>
        c.tabs.add(RemoveTab(c.tabs.state.tabs[_indexOfSlot(c, 0)])),
    expect: (c) => c.tabs.state.tabs.length == 19 ? _app : _never,
  ),
  ProbeAction(
    'close all other tabs',
    setup: _ensure20,
    act: (c) async =>
        c.tabs.add(CloseOtherTabs(c.tabs.state.tabs[_indexOfSlot(c, 0)])),
    expect: (c) => c.tabs.state.tabs.length == 1 ? _app : _never,
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'open 21st tab',
    setup: (c) async {
      await _ensure20(c);
      final titles = await _bookTitles(c);
      _extra = TextBookTab(
        book: await c.textBook(titles.last),
        index: 0,
        commentators: const [],
      );
    },
    act: (c) async => c.tabs.add(AddTab(_extra!)),
    expect: (c) {
      final t = _extra;
      return t != null && t.bloc.state is TextBookLoaded && t.lines.isAttached
          ? _app
          : _never;
    },
    reset: (c) async {
      c.tabs.add(RemoveTab(_extra!));
      await c.settle();
    },
  ),
  ProbeAction(
    'rest 10 s',
    setup: (c) async {
      if (_rested) return;
      _rested = true;
      await _ensure20(c);
      await _rest(c, '20 tabs');
      await c.closeAllTabs();
      await c.openBook((await _bookTitles(c)).first);
      await _rest(c, '1 tab');
      await c.closeAllTabs();
      await _rest(c, '0 tabs');
    },
    act: (c) async => SchedulerBinding.instance.scheduleFrame(),
    expect: (c) => _app,
  ),
  ProbeAction(
    'workspace 20 tabs to 1 tab',
    setup: _inA,
    act: (c) => _switchWs(c, _idOf(c, true)!),
    expect: (c) =>
        _ws(c).state.activeWorkspaceId == _idOf(c, true) &&
            c.tabs.state.tabs.length == 1 &&
            _currentLoaded(c)
        ? _app
        : _never,
  ),
  ProbeAction(
    'workspace 1 tab to 20 tabs',
    setup: (c) async {
      if (_ws(c).state.activeWorkspaceId != _idOf(c, true)) {
        await _inA(c);
        await _switchWs(c, _idOf(c, true)!);
        await c.waitFor(
          () =>
              _ws(c).state.activeWorkspaceId == _idOf(c, true) &&
              c.tabs.state.tabs.length == 1,
          'in B',
        );
      }
    },
    act: (c) => _switchWs(c, _idOf(c, false)!),
    expect: (c) =>
        _ws(c).state.activeWorkspaceId == _idOf(c, false) &&
            c.tabs.state.tabs.length == 20 &&
            _currentLoaded(c)
        ? _app
        : _never,
    reset: (c) async {
      await Future<void>.delayed(const Duration(seconds: 2));
      final kinds = <String, int>{};
      for (final t in c.tabs.state.tabs) {
        final k = t is TextBookTab
            ? 'text:${t.bloc.state.runtimeType}'
            : t is PdfBookTab
            ? 'pdf:${t.pdfViewerController.isReady}'
            : t.runtimeType.toString();
        kinds[k] = (kinds[k] ?? 0) + 1;
      }
      probeLog('[TABS] after workspace 1 -> 20: $kinds');
      await _switchWs(c, _idOf(c, true)!);
      await c.waitFor(
        () => c.tabs.state.tabs.length == 1,
        'in B again',
      );
      await c.settle();
    },
  ),
  // The side pane (TOC) of the text tab is open: switching away and back.
  ProbeAction(
    'switch text with side pane to pdf',
    setup: (c) async {
      await _ensure20(c);
      final tab = c.tabs.state.tabs[_indexOfSlot(c, 0)] as TextBookTab;
      final s = tab.bloc.state;
      if (s is TextBookLoaded && !s.showLeftPane) {
        tab.bloc.add(const ToggleLeftPane(true));
        await c.waitFor(
          () => (tab.bloc.state as TextBookLoaded).showLeftPane,
          'side pane open',
        );
        await c.settle();
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      _target = _indexOfSlot(c, 14);
    },
    act: (c) async {
      _watchBlocs(c);
      c.tabs.add(SetCurrentTab(_target));
    },
    expect: (c) => c.tabs.state.currentTabIndex == _target ? _app : _never,
    reset: (c) async {
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      _reportBlocs('switch text with side pane to pdf');
    },
  ),
]);

TextBookTab? _extra;

// Workspaces: 'B' holds one text tab; the other one holds the 20 tabs.
WorkspaceBloc _ws(ProbeContext c) => c.appContext.read<WorkspaceBloc>();
String? _idOf(ProbeContext c, bool b) {
  for (final w in _ws(c).state.workspaces) {
    if ((w.name == 'B') == b) return w.id;
  }
  return null;
}

Future<void> _switchWs(ProbeContext c, String target) async {
  final bloc = _ws(c);
  bloc.add(
    SwitchToWorkspace(
      sourceWorkspaceId: bloc.state.activeWorkspaceId,
      targetWorkspaceId: target,
      readCurrentTabs: () {
        final state = c.tabs.state;
        return (
          tabs: state.tabs,
          activeTabIndex: state.currentTabIndex,
          activePane: state.activePaneSide,
        );
      },
    ),
  );
}

Future<void> _inA(ProbeContext c) async {
  final a = _idOf(c, false);
  if (a == null || _ws(c).state.activeWorkspaceId != _idOf(c, true)) {
    await _ensure20(c);
  } else {
    await _switchWs(c, a);
    await c.waitFor(
      () =>
          _ws(c).state.activeWorkspaceId == a && c.tabs.state.tabs.length == 20,
      'back in A',
    );
  }
  if (_idOf(c, true) == null) {
    final titles = await _bookTitles(c);
    _ws(c).add(
      AddWorkspace(
        name: 'B',
        tabs: [
          TextBookTab(
            book: await c.textBook(titles.last),
            index: 0,
            commentators: const [],
          ),
        ],
        currentTabIndex: 0,
      ),
    );
    await c.waitFor(() => _idOf(c, true) != null, 'workspace B');
  }
  await c.settle(timeout: const Duration(seconds: 8));
}

bool _currentLoaded(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is TextBookTab &&
      t.bloc.state is TextBookLoaded &&
      t.lines.isAttached;
}

var _rested = false;
