// Local-only memory probe for perf30-mem (never committed to an app branch).
// 15 text tabs + page shape + 2 PDF: RSS and Dart heap per phase, allocation
// profile by class (forced GC), 20 open/close cycles, retaining paths.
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
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:vm_service/vm_service.dart' as vms;
import 'package:vm_service/vm_service_io.dart' as vms_io;
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('MEM_OUT', defaultValue: '/tmp/w/mem');
const _cycles = int.fromEnvironment('CYCLES', defaultValue: 20);
const _waitMin = int.fromEnvironment('WAIT_MIN', defaultValue: 5);
const _variant = String.fromEnvironment('VARIANT');
const _clearEach = bool.fromEnvironment('CLEAR_EACH');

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
          if (e.value.$2 > 4096 || e.value.$4.startsWith('package:otzaria') || e.value.$4 == 'dart:ui' || e.key.contains('Pdf'))
            e.key: [e.value.$1, e.value.$2],
      },
    });
    _note(
      '$label rss=$rss MB ($split) mainHeap=${_mb(mm.heapUsage ?? 0)} mainExt=${_mb(mm.externalUsage ?? 0)} '
      'allHeap=${_mb(heapAll)} allExt=${_mb(extAll)} isolates=${isolates.length}',
    );
    _note(_smapsSummary());
    return classes;
  }

  Future<void> retain(String cls, String classId, {int n = 2}) async {
    try {
      final inst = await s.getInstances(mainId, classId, n);
      for (final o in inst.instances ?? const <vms.ObjRef>[]) {
        final path = await s.getRetainingPath(mainId, o.id!, 40);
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
        _note('  RETAIN $cls (${path.gcRootType}): ${parts.join(' <- ')}');
      }
    } catch (e) {
      _note('  RETAIN $cls error $e');
    }
  }
}


String _smapsSummary() {
  final lines = File('/proc/self/smaps').readAsLinesSync();
  final agg = <String, int>{};
  final big = <(int, String)>[];
  String? cat;
  int size = 0;
  String head = '';
  final hdr = RegExp(r'^([0-9a-f]+)-([0-9a-f]+) (\S+) \S+ \S+ (\d+)\s*(.*)$');
  for (final l in lines) {
    final m = hdr.firstMatch(l);
    if (m != null) {
      final start = int.tryParse(m.group(1)!, radix: 16) ?? 0;
      final end = int.tryParse(m.group(2)!, radix: 16) ?? 0;
      final inode = m.group(4)!;
      final name = m.group(5)!.trim();
      size = (end - start) ~/ 1024;
      head = '${m.group(1)} ${size}kB ${m.group(3)} $name';
      if (inode != '0' && !name.startsWith('[')) {
        cat = null;
      } else if (name.isNotEmpty) {
        cat = name.startsWith('[anon:') ? name : name;
      } else {
        final a64 = start % (64 << 20) == 0;
        final a2 = start % (2 << 20) == 0;
        cat = a64 ? 'anon@64M' : (a2 ? 'anon@2M' : 'anon@other');
      }
      continue;
    }
    if (cat != null && l.startsWith('Anonymous:')) {
      final kb = int.parse(l.split(RegExp(r'\s+'))[1]);
      agg[cat!] = (agg[cat!] ?? 0) + kb;
      if (kb > 8192) big.add((kb, head));
    }
  }
  big.sort((a, b) => b.$1.compareTo(a.$1));
  final cats = agg.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  return 'SMAPS ' + cats.take(12).map((e) => '${e.key}=${e.value ~/ 1024}M').join(' ') +
      '\n  BIG ' + big.take(14).map((e) => '${e.$1 ~/ 1024}M[${e.$2}]').join(' | ');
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

  testWidgets('perf30-mem', timeout: Timeout.none, semanticsEnabled: false, (tester) async {
    Directory(_out).createSync(recursive: true);
    try {
      await _body(tester);
    } catch (e, st) {
      _note('BODY FAILED $e\n$st'); exit(3);
      rethrow;
    }
  });
}

Future<void> _body(WidgetTester tester) async {
  {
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
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 5));
    final base = await probe.snap('launch');
    _note('launch at ${sw.elapsed.inSeconds}s');

    final all = library.getAllBooks().whereType<TextBook>().toList();
    TextBook? book(String t) {
      for (final b in all) {
        if (b.title == t) return b;
      }
      _note('missing book $t');
      return null;
    }

    const titles = [
      'בראשית', 'שמות', 'ויקרא', 'תהילים', 'ישעיהו', 'ברכות', 'שבת', 'עירובין',
      'פסחים', 'בבא מציעא', 'משנה תורה, הלכות שבת', 'שולחן ערוך, אורח חיים',
      'משנה ברורה', 'רש"י על בראשית', 'ספר החינוך',
    ];
    final pdfA = PdfBook(title: 'test_a', path: '/tmp/w/pdf/test_a.pdf');
    final pdfB = PdfBook(title: 'test_b', path: '/tmp/w/pdf/test_b.pdf');

    Future<void> waitLoaded(OpenedTab t) async {
      for (var i = 0; i < 60; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 250));
        if (t is! TextBookTab || t.bloc.state is TextBookLoaded) break;
      }
      await _pumpFor(tester, const Duration(milliseconds: 1500));
    }

    Future<List<OpenedTab>> openSet(List<String> ts, {bool shape = true, int pdfs = 2}) async {
      final opened = <OpenedTab>[];
      for (final t in ts) {
        final b = book(t);
        if (b == null) continue;
        final tab = TextBookTab(book: b, index: 0, commentators: const []);
        tabs.add(AddTab(tab));
        ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
        await waitLoaded(tab);
        opened.add(tab);
      }
      if (shape) {
        final tab = TextBookTab(
          book: book('ברכות')!,
          index: 0,
          commentators: const [],
          showPageShapeView: true,
        );
        tabs.add(AddTab(tab));
        await waitLoaded(tab);
        opened.add(tab);
      }
      for (final p in [pdfA, pdfB].take(pdfs)) {
        final tab = PdfBookTab(book: p, pageNumber: 1);
        tabs.add(AddTab(tab));
        await _pumpFor(tester, const Duration(seconds: 3));
        opened.add(tab);
      }
      return opened;
    }

    Future<void> visitAll() async {
      final n = tabs.state.tabs.length;
      for (var i = 0; i < n; i++) {
        tabs.add(SetCurrentTab(i));
        await _pumpFor(tester, const Duration(milliseconds: 1500));
      }
    }

    Future<void> closeAllButOne() async {
      final keep = tabs.state.tabs.first;
      tabs.add(CloseOtherTabs(keep, confirmedTabs: tabs.state.tabs.toSet()));
      await _pumpFor(tester, const Duration(seconds: 5));
    }

    if (_variant.isEmpty) {
    await openSet(titles);
    _note('tabs open=${tabs.state.tabs.length} (${tabs.state.tabs.map((t) => t.runtimeType).toSet()})');
    await probe.snap('opened');
    await visitAll();
    await probe.snap('visited');
    await closeAllButOne();
    _note('after close tabs=${tabs.state.tabs.length} recentlyClosed=${tabs.recentlyClosedTabs.length}');
    final closed = await probe.snap('closed_all_but_one');
    await _pumpFor(tester, Duration(minutes: _waitMin));
    final later0 = await probe.snap('after_${_waitMin}min');

    // classes of the app that stay after closing (vs launch)
    final stay = <String>[];
    for (final e in later0.entries) {
      final b0 = base[e.key]?.$1 ?? 0;
      if (e.value.$4.startsWith('package:otzaria') && e.value.$1 > b0) {
        stay.add('${e.key} ${e.value.$1 - b0} (+${(e.value.$2 - (base[e.key]?.$2 ?? 0)) ~/ 1024} KB)');
      }
    }
    _note('app classes above launch after close+wait: ${stay.length}');
    for (final s in stay) {
      _note('  STAY $s');
    }
    final topGrow = later0.entries
        .map((e) => (e.key, e.value.$2 - (base[e.key]?.$2 ?? 0), e.value.$3))
        .where((e) => e.$2 > 256 * 1024)
        .toList()
      ..sort((a, b) => b.$2.compareTo(a.$2));
    _note('top classes by bytes above launch (after wait):');
    for (final e in topGrow.take(25)) {
      _note('  GROW ${e.$1} +${e.$2 ~/ 1024} KB');
    }
    for (final e in topGrow.take(4)) {
      if (e.$3.isNotEmpty) await probe.retain(e.$1, e.$3, n: 1);
    }
    _note('closed snapshot classes=${closed.length}');
    }
    final later = await probe.snap('before_cycles');

    // ---- leak cycles: open 6 text + page shape + 1 PDF, visit, close ----
    const cycleTitles = ['בראשית', 'ברכות', 'שבת', 'תהילים', 'משנה ברורה', 'ספר החינוך'];
    Map<String, (int, int, String, String)>? c1;
    Map<String, (int, int, String, String)> cLast = later;
    for (var c = 1; c <= _cycles; c++) {
      switch (_variant) {
        case 'text':
          await openSet(cycleTitles, shape: false, pdfs: 0);
        case 'pdf':
          await openSet(const [], shape: false, pdfs: 2);
        case 'shape':
          await openSet(const [], shape: true, pdfs: 0);
        default:
          await openSet(cycleTitles, pdfs: 1);
      }
      await visitAll();
      await closeAllButOne();
      if (_clearEach) {
        tabs.add(const ClearRecentlyClosedTabs());
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      cLast = await probe.snap('cycle_$c');
      _note('  ui: ' + cLast.entries.where((e) => e.value.$4 == 'dart:ui' || e.key.startsWith('Pdf')).map((e) => '${e.key}=${e.value.$1}').join(' '));
      if (c == 1) c1 = cLast;
    }
    final grow = <String>[];
    for (final e in cLast.entries) {
      final a = c1?[e.key]?.$1 ?? 0;
      if (e.value.$1 - a >= _cycles - 1 && e.value.$4.startsWith('package:')) {
        grow.add('${e.key} cycle1=$a cycle$_cycles=${e.value.$1}');
      }
    }
    _note('classes (package:*) growing >=1 instance/cycle between cycle 1 and $_cycles: ${grow.length}');
    for (final g in grow) {
      _note('  CYCLEGROW $g');
    }
    for (final g in grow.take(5)) {
      final k = g.split(' ').first;
      await probe.retain(k, cLast[k]!.$3, n: 1);
    }
    // what the recently-closed list holds
    tabs.add(const ClearRecentlyClosedTabs());
    await _pumpFor(tester, const Duration(seconds: 3));
    await probe.snap('after_clear_recently_closed');
    _note('finished at ${sw.elapsed.inSeconds}s');
    exit(0);
    await probe.s.dispose();
  }
}
