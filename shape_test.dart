// perf30-shape: page shape (columns view, "תצוגת טורים") on the weak profile.
// Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/shape_test.dart --cpu weak --runs 3 --warm 2 ...
import 'dart:developer' as dev;

import 'package:flutter/gestures.dart';
import 'package:vm_service/vm_service.dart' as vms;
import 'package:vm_service/vm_service_io.dart' as vms_io;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';

import '../support/action_probe.dart';

bool _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  return tab is TextBookTab && tab.bloc.state is TextBookLoaded;
}

bool _isShape(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  if (tab is! TextBookTab) return false;
  final s = tab.bloc.state;
  return s is TextBookLoaded && s.showPageShapeView;
}

final Finder _never = find.byKey(const ValueKey('never'));
final Finder _shape = find.byType(PageShapeScreen);

List<double> _offsets(ProbeContext c) => [
  for (final e in find
      .descendant(of: _shape, matching: find.byType(Scrollable))
      .evaluate())
    if ((e as StatefulElement).state is ScrollableState &&
        (e.state as ScrollableState).position.hasPixels)
      (e.state as ScrollableState).position.pixels,
];

List<double> _start = const [];
bool _moved(ProbeContext c, double by) {
  final now = _offsets(c);
  for (var i = 0; i < now.length && i < _start.length; i++) {
    if (now[i] - _start[i] >= by) return true;
  }
  return false;
}

Future<void> _openBook(ProbeContext c) async {
  await _ensureProfiler();
  await c.closeAllTabs();
  await c.openBook('ברכות');
  await c.waitFor(() => _loaded(c), 'book loaded');
  await c.settle();
}

Future<void> _openMenu(ProbeContext c) async {
  await c.tap(find.byTooltip(RegExp('^בחר תצוגה')).first);
  await c.waitFor(
    () => find.text('תצוגת טורים').hitTestable().evaluate().isNotEmpty,
    'view-mode menu',
  );
  await c.settle();
}

Future<void> _openShape(ProbeContext c) async {
  await _openBook(c);
  await _openMenu(c);
  await c.tap(find.text('תצוגת טורים').hitTestable().last);
  await c.waitFor(() => _shape.evaluate().isNotEmpty, 'page shape');
  await c.settle();
  await c.tester.pump(const Duration(seconds: 2));
  // ignore: avoid_print
  print('[SHAPE] scrollables=${_offsets(c).length}');
}

Offset _mainColumn(ProbeContext c) {
  final r = c.tester.getRect(_shape.first);
  return Offset(r.center.dx, r.top + r.height * 0.4);
}


const _profile = bool.fromEnvironment('SHAPE_PROFILE');
int _t0 = 0, _t1 = 0;
vms.VmService? _svc;

Future<void> _ensureProfiler() async {
  if (!_profile || _svc != null) return;
  final info = await dev.Service.getInfo();
  final u = info.serverUri!;
  _svc = await vms_io.vmServiceConnectUri(
    u.replace(scheme: 'ws', path: '${u.path}ws').toString(),
  );
  await _svc!.setFlag('profiler', 'true');
  await _svc!.setFlag('profile_period', '250');
}

Future<void> _dumpProfile(String label) async {
  if (!_profile || _t1 <= _t0) return;
  await _ensureProfiler();
  final vm = await _svc!.getVM();
  final main = vm.isolates!.firstWhere((i) => i.name == 'main');
  final cs = await _svc!.getCpuSamples(main.id!, _t0, _t1 - _t0);
  final fns = cs.functions ?? const <vms.ProfileFunction>[];
  String name(int i) {
    final f = fns[i].function;
    final n = f is vms.FuncRef ? '${f.owner is vms.ClassRef ? '${(f.owner as vms.ClassRef).name}.' : ''}${f.name}' : '${f is vms.NativeFunction ? f.name : f}';
    final url = fns[i].resolvedUrl ?? '';
    return '$n (${url.split('/').last})';
  }
  final self = <int, int>{}, incl = <int, int>{};
  bool probe(int i) {
    final u = fns[i].resolvedUrl ?? '';
    return u.endsWith('action_probe.dart') || u.endsWith('shape_test.dart');
  }
  final samples = [
    for (final s in cs.samples ?? const <vms.CpuSample>[])
      if ((s.stack ?? const <int>[]).isNotEmpty && !s.stack!.any(probe) &&
          !s.stack!.any((i) => name(i).startsWith('_EventHandler._sendData')))
        s,
  ];
  for (final s in samples) {
    final st = s.stack!;
    self[st.first] = (self[st.first] ?? 0) + 1;
    for (final i in st.toSet()) {
      incl[i] = (incl[i] ?? 0) + 1;
    }
  }
  final n = samples.length;
  String app(Map<int, int> m) {
    final e = m.entries
        .where((x) => (fns[x.key].resolvedUrl ?? '').contains('otzaria/lib/') ||
            (fns[x.key].resolvedUrl ?? '').startsWith('package:otzaria'))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return e.take(40).map((x) => '    ${(100 * x.value / n).toStringAsFixed(1)}% ${name(x.key)} ${fns[x.key].resolvedUrl}').join('\n');
  }
  String top(Map<int, int> m) {
    final e = m.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return e.take(45).map((x) => '    ${(100 * x.value / n).toStringAsFixed(1)}% ${name(x.key)}').join('\n');
  }
  // ignore: avoid_print
  print('[PROF] $label samples=$n of ${cs.samples?.length} window=${(_t1 - _t0) ~/ 1000}ms\n  INCL\n${top(incl)}\n  SELF\n${top(self)}\n  APP\n${app(incl)}');
}

void main() => runActionProbe([
  ProbeAction(
    'open page shape',
    setup: (c) async {
      await _openBook(c);
      await _openMenu(c);
    },
    act: (c) async {
      _t0 = dev.Timeline.now;
      await c.tap(find.text('תצוגת טורים').hitTestable().last);
    },
    expect: (c) => _isShape(c) ? _shape : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 1500));
      _t1 = dev.Timeline.now;
      await _dumpProfile('open page shape');
      await c.closeAllTabs();
    },
  ),
  ProbeAction(
    'switch to page shape tab',
    setup: (c) async {
      await _openShape(c);
      await c.openBook('בראשית');
      await c.waitFor(() => _loaded(c) && !_isShape(c), 'second book');
      await c.settle();
    },
    act: (c) async => c.tabs.add(const SetCurrentTab(0)),
    expect: (c) => _isShape(c) && _shape.evaluate().isNotEmpty ? _shape : _never,
    reset: (c) => c.closeAllTabs(),
  ),
  ProbeAction(
    'page shape scroll columns',
    setup: (c) async {
      await _openShape(c);
      _start = _offsets(c);
    },
    act: (c) async {
      _t0 = dev.Timeline.now;
      final at = _mainColumn(c);
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      c.tester.binding.handlePointerEvent(pointer.hover(at));
      for (var i = 0; i < 40; i++) {
        c.tester.binding.handlePointerEvent(
          pointer.scroll(const Offset(0, 300)),
        );
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
    },
    expect: (c) => _moved(c, 2000) ? _shape : _never,
    reset: (c) async {
      await c.tester.pump(const Duration(milliseconds: 500));
      _t1 = dev.Timeline.now;
      await _dumpProfile('scroll columns');
      await c.closeAllTabs();
    },
  ),
]);
