// Local-only memory probe for mem31 (never committed to an app branch), from
// perf30-mem's mem30_test: launch, 10 books, close all, 5 searches, close,
// PDF of 300 pages open + close, then search cycles; heap by class + retaining paths.
import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:vm_service/vm_service.dart' as vms;
import 'package:vm_service/vm_service_io.dart' as vms_io;
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('MEM_OUT', defaultValue: '/tmp/w/mem');
const _cycles = int.fromEnvironment('CYCLES', defaultValue: 5);
const _waitMin = int.fromEnvironment('WAIT_MIN', defaultValue: 2);
const _variant = String.fromEnvironment('VARIANT');

void _note(String s) {
  // ignore: avoid_print
  print('[MEM] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

void _json(Map<String, Object?> m) => File(
  '$_out/heap.jsonl',
).writeAsStringSync('${jsonEncode(m)}\n', mode: FileMode.append);

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

class _Probe {
  late vms.VmService s;
  late String mainId;

  Future<void> connect() async {
    final info = await dev.Service.getInfo();
    final u = info.serverUri!;
    final ws = u.replace(scheme: 'ws', path: '${u.path}ws');
    s = await vms_io.vmServiceConnectUri(ws.toString());
    final vm = await s.getVM();
    final iso = vm.isolates!;
    mainId = iso.firstWhere((i) => i.name == 'main', orElse: () => iso.first).id!;
    _note('connected isolates=${iso.map((i) => i.name).toList()}');
  }

  /// Returns class name -> (instances, bytes, classId, lib) of the main isolate.
  Future<Map<String, (int, int, String, String)>> snap(String label) async {
    final vm = await s.getVM();
    final isolates = <Map<String, Object?>>[];
    var heapAll = 0, extAll = 0;
    for (final r in vm.isolates ?? const <vms.IsolateRef>[]) {
      try {
        final m = await s.getMemoryUsage(r.id!);
        heapAll += m.heapUsage ?? 0;
        extAll += m.externalUsage ?? 0;
        isolates.add({
          'name': r.name,
          'heapMb': _mb(m.heapUsage ?? 0),
          'extMb': _mb(m.externalUsage ?? 0),
        });
      } catch (e) {
        isolates.add({'name': r.name, 'err': '$e'});
      }
    }
    final prof = await s.getAllocationProfile(mainId, gc: true);
    final mm = await s.getMemoryUsage(mainId);
    final classes = <String, (int, int, String, String)>{};
    for (final m in prof.members ?? const <vms.ClassHeapStats>[]) {
      final n = m.instancesCurrent ?? 0;
      if (n == 0) continue;
      final lib = m.classRef?.library?.uri ?? '';
      final name = '${m.classRef?.name}@${lib.split('/').last}';
      final prev = classes[name];
      classes[name] = (
        n + (prev?.$1 ?? 0),
        (m.bytesCurrent ?? 0) + (prev?.$2 ?? 0),
        m.classRef?.id ?? '',
        lib,
      );
    }
    final rss = _rss();
    final split = File("/proc/self/status").readAsLinesSync().where((l) => l.startsWith("RssAnon") || l.startsWith("RssFile")).map((l) => l.replaceAll(RegExp(r"\s+"), "")).join(" ");
    _json({
      'label': label,
      'rssMb': rss,
      'rssSplit': split,
      'mainHeapMb': _mb(mm.heapUsage ?? 0),
      'mainExtMb': _mb(mm.externalUsage ?? 0),
      'allHeapMb': _mb(heapAll),
      'allExtMb': _mb(extAll),
      'isolates': isolates,
      'classes': {
        for (final e in classes.entries)
          if (e.value.$2 > 4096 || e.value.$4.startsWith('package:otzaria'))
            e.key: [e.value.$1, e.value.$2],
      },
    });
    _note(
      '$label rss=$rss MB ($split) mainHeap=${_mb(mm.heapUsage ?? 0)} mainExt=${_mb(mm.externalUsage ?? 0)} '
      'allHeap=${_mb(heapAll)} allExt=${_mb(extAll)} isolates=${isolates.length}',
    );
    return classes;
  }

  Future<void> retain(String cls, String classId, {int n = 2}) async {
    try {
      final inst = await s.getInstances(mainId, classId, n);
      for (final o in inst.instances ?? const <vms.ObjRef>[]) {
        final path = await s.getRetainingPath(mainId, o.id!, _variant == 'close' ? 400 : 40);
        final parts = <String>[];
        for (final el in path.elements ?? const <vms.RetainingObject>[]) {
          final v = el.value;
          var t = v is vms.InstanceRef
              ? '${v.classRef?.name}'
              : v is vms.ContextRef
              ? 'Context'
              : v.runtimeType.toString();
          if (el.parentField != null) t += '.${el.parentField}';
          if (el.parentListIndex != null) t += '[${el.parentListIndex}]';
          if (el.parentMapKey != null) t += '{key}';
          parts.add(t);
        }
        final packed = <String>[];
        for (final p in parts) {
          if (packed.isNotEmpty && packed.last.split(' x').first == p) {
            final n = int.tryParse(packed.last.split(' x').length > 1 ? packed.last.split(' x').last : '1') ?? 1;
            packed[packed.length - 1] = '$p x${n + 1}';
          } else {
            packed.add(p);
          }
        }
        _note('  RETAIN $cls (${path.gcRootType}, ${parts.length}): ${packed.join(' <- ')}');
      }
    } catch (e) {
      _note('  RETAIN $cls error $e');
    }
  }

  Future<void> inbound(String cls, String classId, {int n = 5}) async {
    try {
      final inst = await s.getInstances(mainId, classId, n);
      var k = 0;
      for (final o in inst.instances ?? const <vms.ObjRef>[]) {
        k++;
        final refs = await s.getInboundReferences(mainId, o.id!, 50);
        final parts = <String>[];
        for (final r in refs.references ?? const <vms.InboundReference>[]) {
          final src = r.source;
          var t = src is vms.InstanceRef ? '${src.classRef?.name}' : src is vms.ContextRef ? 'Context' : src.runtimeType.toString();
          final pf = r.parentField;
          if (pf is vms.FieldRef) t += '.${pf.name}';
          else if (pf != null) t += '.$pf';
          if (r.parentListIndex != null) t += '[${r.parentListIndex}]';
          parts.add(t);
        }
        _note('  INBOUND $cls #$k: ${parts.join(' | ')}');
      }
    } catch (e) {
      _note('  INBOUND $cls error $e');
    }
  }

  Future<void> retained(String cls, String classId, {int n = 5}) async {
    try {
      final inst = await s.getInstances(mainId, classId, n);
      var total = 0;
      final each = <String>[];
      for (final o in inst.instances ?? const <vms.ObjRef>[]) {
        final r = await s.callMethod('getRetainedSize', isolateId: mainId, args: {'targetId': o.id!});
        final v = int.tryParse((r.json?['valueAsString'] as String?) ?? '') ?? 0;
        total += v;
        each.add('${(v / 1024).round()} KB');
      }
      _note('  RETAINED $cls n=${each.length} total=${_mb(total)} MB [${each.join(', ')}]');
    } catch (e) {
      _note('  RETAINED $cls error $e');
    }
  }
}

double _mb(int b) => (b / 1048576 * 10).round() / 10;

double _rss() {
  final l = File('/proc/self/status')
      .readAsLinesSync()
      .firstWhere((l) => l.startsWith('VmRSS'));
  return (int.parse(l.split(RegExp(r'\s+'))[1]) / 1024 * 10).round() / 10;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('mem31', timeout: Timeout.none, semanticsEnabled: false, (tester) async {
    Directory(_out).createSync(recursive: true);
    try {
      await _body(tester);
    } catch (e, st) {
      _note('BODY FAILED $e\n$st');
      rethrow;
    }
  });
}

Map<String, (int, int, String, String)> _diffBase = const {};

Future<void> _stay(_Probe probe, Map<String, (int, int, String, String)> now, String label) async {
  final grow = now.entries
      .map((e) => (e.key, e.value.$1 - (_diffBase[e.key]?.$1 ?? 0), e.value.$2 - (_diffBase[e.key]?.$2 ?? 0), e.value.$3, e.value.$4))
      .where((e) => e.$3 > 128 * 1024 || (e.$5.startsWith('package:otzaria') && e.$2 > 0))
      .toList()
    ..sort((a, b) => b.$3.compareTo(a.$3));
  _note('[$label] classes above launch: ${grow.length}');
  for (final e in grow.take(40)) {
    _note('  ABOVE ${e.$1} n+${e.$2} +${e.$3 ~/ 1024} KB (${e.$5})');
  }
  for (final e in grow.where((e) => e.$5.startsWith('package:otzaria')).take(6)) {
    if (e.$4.isNotEmpty) await probe.retain(e.$1, e.$4, n: 1);
  }
}

Future<void> _body(WidgetTester tester) async {
  WidgetsApp.debugAllowBannerOverride = false;
  final sw = Stopwatch()..start();
  app.main(const <String>[]);
  while (find.byType(App).evaluate().isEmpty) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
  await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
  _note('lib=${await AppPaths.getLibraryPath()} mode=${const bool.fromEnvironment('dart.vm.product') ? 'release' : (const bool.fromEnvironment('dart.vm.profile') ? 'profile' : 'debug')}');
  final ctx = tester.element(find.byType(App));
  final tabs = ctx.read<TabsBloc>();
  final library = await DataRepository.instance.library;
  final probe = _Probe();
  await probe.connect();
  await _pumpFor(tester, const Duration(seconds: 10));
  tabs.add(CloseAllTabs());
  tabs.add(const ClearRecentlyClosedTabs());
  await windowManager.setSize(const Size(1400, 900));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 5));
  _diffBase = await probe.snap('launch');
  _note('launch at ${sw.elapsed.inSeconds}s');

  final all = library.getAllBooks().whereType<TextBook>().toList();
  TextBook? book(String t) {
    for (final b in all) {
      if (b.title == t) return b;
    }
    _note('missing book $t');
    return null;
  }

  Future<void> waitLoaded(OpenedTab t) async {
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 250));
      if (t is! TextBookTab || t.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(milliseconds: 1500));
  }

  Future<void> closeAll() async {
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 5));
  }

  if (_variant == 'one') {
    for (var run = 1; run <= 3; run++) {
      final b = book('בראשית')!;
      final tab = TextBookTab(book: b, index: 0, commentators: const []);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await waitLoaded(tab);
      await _pumpFor(tester, const Duration(seconds: 3));
      final open = await probe.snap('one_open_$run');
      _note('ONE run=$run open Link n=${open['Link@links.dart']?.$1} rawActivePane=${tabs.state.rawActivePane?.title}');
      await closeAll();
      tabs.add(const ClearRecentlyClosedTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
      final closed = await probe.snap('one_closed_$run');
      _note('ONE run=$run closed Link n=${closed['Link@links.dart']?.$1} TextBookBloc n=${closed['TextBookBloc@text_book_bloc.dart']?.$1} rawActivePane=${tabs.state.rawActivePane?.title}');
    }
    await probe.s.dispose();
    return;
  }

  const titles = [
    'בראשית', 'שמות', 'תהילים', 'ישעיהו', 'ברכות', 'שבת', 'בבא מציעא',
    'משנה תורה, הלכות שבת', 'שולחן ערוך, אורח חיים', 'משנה ברורה',
  ];
  for (final t in titles) {
    final b = book(t);
    if (b == null) continue;
    final tab = TextBookTab(book: b, index: 0, commentators: const []);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await waitLoaded(tab);
  }
  _note('books open=${tabs.state.tabs.length}');
  await probe.snap('books10_open');
  await closeAll();
  _note('after close tabs=${tabs.state.tabs.length} recentlyClosed=${tabs.recentlyClosedTabs.length}');
  await _stay(probe, await probe.snap('books10_closed'), 'books10_closed');
  tabs.add(const ClearRecentlyClosedTabs());
  await _pumpFor(tester, const Duration(seconds: 3));
  {
    final snapB = await probe.snap('books10_closed_cleared');
    _note('rawActivePane after books close=${tabs.state.rawActivePane?.runtimeType} title=${tabs.state.rawActivePane?.title}');
    for (final k in ['TextBookTab@text_tab.dart', 'TextBookBloc@text_book_bloc.dart']) {
      final e = snapB[k];
      if (e != null && e.$3.isNotEmpty) await probe.retained(k, e.$3);
    }
  }

  const queries = ['אברהם אבינו', 'תפילין', 'בית המקדש', 'ויאמר משה', 'שבת'];
  Future<void> searches(int round) async {
    for (final q in queries) {
      final tab = SearchingTab.newSearch('חיפוש: $q', q);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      var waited = 0;
      for (; waited < 240; waited++) {
        await _pumpFor(tester, const Duration(milliseconds: 250));
        final st = tab.searchBloc.state;
        if (waited > 4 && !st.isLoading && st.totalResults > 0) break;
      }
      await _pumpFor(tester, const Duration(seconds: 2));
      if (round == 0) {
        _note('search "$q" results=${tab.searchBloc.state.totalResults} loading=${tab.searchBloc.state.isLoading} after ${waited * 250}ms');
      }
    }
  }

  if (_variant == 'close') {
    await searches(0);
    await probe.snap('close_open');
    await closeAll();
    tabs.add(const ClearRecentlyClosedTabs());
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('rawActivePane=${tabs.state.rawActivePane?.runtimeType} lastReadingPane=${tabs.state.lastReadingPane?.runtimeType} tabs=${tabs.state.tabs.length}');
    final closed = await probe.snap('close_closed');
    for (final k in ['SearchResult@search_engine_types.dart', 'TantivyFullTextSearch@tantivy_full_text_search.dart', 'SearchBloc@search_bloc.dart']) {
      final e = closed[k];
      _note('  COUNT $k n=${e?.$1}');
      if (e != null && e.$3.isNotEmpty) await probe.retained(k, e.$3);
    }
    for (final k in ['SearchingTab@searching_tab.dart', '_TantivyFullTextSearchState@tantivy_full_text_search.dart', 'TextBookTab@text_tab.dart', 'TextBookBloc@text_book_bloc.dart']) {
      final e = closed[k];
      _note('  COUNT $k n=${e?.$1}');
      if (e != null && e.$3.isNotEmpty) await probe.retained(k, e.$3);
    }
    await windowManager.setSize(const Size(1401, 901));
    await _pumpFor(tester, const Duration(seconds: 3));
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 3));
    final relayout = await probe.snap('close_after_resize');
    for (final k in ['SearchResult@search_engine_types.dart', 'TantivyFullTextSearch@tantivy_full_text_search.dart', 'SearchBloc@search_bloc.dart']) {
      _note('  COUNT after resize $k n=${relayout[k]?.$1}');
    }
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 3));
    final nav = await probe.snap('close_after_nav');
    for (final k in ['SearchResult@search_engine_types.dart', 'TantivyFullTextSearch@tantivy_full_text_search.dart', 'SearchBloc@search_bloc.dart']) {
      _note('  COUNT after nav $k n=${nav[k]?.$1}');
      final e = nav[k];
      if (e != null && (e.$1) > 0 && e.$3.isNotEmpty) await probe.retain(k, e.$3, n: 1);
    }
    await probe.s.dispose();
    return;
  }
  await searches(0);
  await probe.snap('search5_open');
  await closeAll();
  await _stay(probe, await probe.snap('search5_closed'), 'search5_closed');
  tabs.add(const ClearRecentlyClosedTabs());
  await _pumpFor(tester, const Duration(seconds: 3));
  await _stay(probe, await probe.snap('search5_closed_cleared'), 'search5_closed_cleared');

  final pdf = PdfBook(title: 'p300', path: '/tmp/w/pdf/p300.pdf');
  final ptab = PdfBookTab(book: pdf, pageNumber: 1);
  tabs.add(AddTab(ptab));
  await _pumpFor(tester, const Duration(seconds: 8));
  await probe.snap('pdf300_open');
  await closeAll();
  tabs.add(const ClearRecentlyClosedTabs());
  await _pumpFor(tester, const Duration(seconds: 5));
  await _stay(probe, await probe.snap('pdf300_closed'), 'pdf300_closed');
  await _pumpFor(tester, Duration(minutes: _waitMin));
  await _stay(probe, await probe.snap('after_${_waitMin}min'), 'after_wait');

  // search cycles: what grows per cycle
  Map<String, (int, int, String, String)>? c1;
  Map<String, (int, int, String, String)> cLast = const {};
  for (var c = 1; c <= _cycles; c++) {
    await searches(c);
    await closeAll();
    tabs.add(const ClearRecentlyClosedTabs());
    await _pumpFor(tester, const Duration(seconds: 3));
    cLast = await probe.snap('search_cycle_$c');
    if (c == 1) c1 = cLast;
  }
  final grow = <String>[];
  for (final e in cLast.entries) {
    final a = c1?[e.key]?.$1 ?? 0;
    if (e.value.$1 - a >= _cycles - 1 && e.value.$4.startsWith('package:')) {
      grow.add('${e.key} cycle1=$a cycle$_cycles=${e.value.$1}');
    }
  }
  _note('classes (package:*) growing >=1 instance/cycle between search cycle 1 and $_cycles: ${grow.length}');
  for (final g in grow) {
    _note('  CYCLEGROW $g');
  }
  for (final g in grow.take(5)) {
    final k = g.split(' ').first;
    await probe.retain(k, cLast[k]!.$3, n: 1);
  }
  _note('finished at ${sw.elapsed.inSeconds}s');
  await probe.s.dispose();
}
