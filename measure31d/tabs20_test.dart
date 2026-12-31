// speed31d: 20 open tabs (text, PDF, search, tool). What switching, closing
// and opening costs, and what the tabs in the background still do.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs20_test.dart ...
import 'dart:async';
import 'dart:io';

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
import 'package:otzaria/text_book/bloc/text_book_state.dart';

import '../support/action_probe.dart';

final Finder _never = find.byKey(const ValueKey('never'));
final Finder _app = find.byType(MaterialApp);

const _wanted = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'ברכות', 'שבת', 'עירובין',
  'פסחים', 'יומא', 'סוכה', 'ביצה', 'תענית', 'מגילה', 'חגיגה', 'יבמות',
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

String _pdfPath(int i) => '${Platform.environment['HOME']}/sc/book$i.pdf';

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
  act: (c) async => c.tabs.add(SetCurrentTab(_target)),
  expect: (c) => c.tabs.state.currentTabIndex == _target ? _app : _never,
);

void main() => runActionProbe([
  // text -> another text tab (slot 0 -> 7).
  _switch('switch text to text', 7),
  _switch('switch text to pdf', 14),
  _switch('switch text to search', 16),
  _switch('switch text to tool', 19),
  ProbeAction(
    'close current tab',
    setup: _ensure20,
    act: (c) async => c.tabs.add(RemoveTab(c.tabs.state.tabs[_indexOfSlot(c, 0)])),
    expect: (c) => c.tabs.state.tabs.length == 19 ? _app : _never,
  ),
  ProbeAction(
    'close all other tabs',
    setup: _ensure20,
    act: (c) async => c.tabs.add(CloseOtherTabs(c.tabs.state.tabs[_indexOfSlot(c, 0)])),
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
      return t != null &&
              t.bloc.state is TextBookLoaded &&
              t.lines.isAttached
          ? _app
          : _never;
    },
    reset: (c) async {
      c.tabs.add(RemoveTab(_extra!));
      await c.settle();
    },
  ),
  ProbeAction(
    'rest 10 s with 20 tabs',
    setup: _ensure20,
    act: (c) => Future<void>.delayed(const Duration(seconds: 10)),
    expect: (c) => _app,
  ),
]);

TextBookTab? _extra;
