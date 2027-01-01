// Local probe (never committed): speed86, extra windows on the real app.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/multiview/in_process_tab_drop.dart';
import 'package:otzaria/core/windowing/multiview/view_window_opener.dart';
import 'package:otzaria/core/windowing/multiview/view_window_registry.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:path/path.dart' as p;
import 'package:pdf/widgets.dart' as pw;

late String _pdfPath;
late Directory _data;

void main() {
  if (!AppPaths.isPortable) {
    enableFlutterDriverExtension(
      handler: (_) async => jsonEncode({'error': 'portable.marker missing'}),
    );
    return;
  }
  _data = Directory(
    p.join(p.dirname(Platform.resolvedExecutable), 'otzaria_data'),
  );
  if (_data.existsSync()) _data.deleteSync(recursive: true);
  enableFlutterDriverExtension(handler: _handle, enableTextEntryEmulation: false);
  app.main(const []);
}

ViewWindowRegistry get _registry => ViewWindowOpener.instance.registry;

BuildContext? _ctx(AppWindowKeys? keys) {
  final c = keys?.navigator.currentContext;
  return (c == null || !c.mounted) ? null : c;
}

TabsBloc? get _mainTabs =>
    _ctx(AppWindowKeys.byId(AppWindowId.primary))?.read<TabsBloc>();

Future<void> _until(bool Function() done, String what,
    {Duration timeout = const Duration(seconds: 45)}) async {
  final deadline = DateTime.now().add(timeout);
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      throw TimeoutException('timed out waiting for $what');
    }
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

Future<void> _makePdf() async {
  final doc = pw.Document();
  for (var i = 1; i <= 40; i++) {
    doc.addPage(pw.Page(
      build: (_) => pw.Column(children: [
        pw.Text('Page $i', style: const pw.TextStyle(fontSize: 48)),
        for (var j = 0; j < 30; j++)
          pw.Text('line $j of page $i: lorem ipsum dolor sit amet ' * 2),
      ]),
    ));
  }
  _pdfPath = p.join(_data.path, 'probe.pdf');
  await File(_pdfPath).writeAsBytes(await doc.save(), flush: true);
}

PdfBookTab _pdf(int page) => PdfBookTab(
  book: PdfBook(title: 'probe pdf $page', path: _pdfPath, source: BookSource.user),
  pageNumber: page,
);

// --- build counting per view ---
final Map<int, int> _builds = {};
final Map<int, Map<String, int>> _types = {};
final Map<int, Map<String, int>> _roots = {};
bool _counting = false;

void _onRebuild(Element e, bool builtOnce) {
  if (!_counting) return;
  final v = e.findAncestorWidgetOfExactType<View>();
  final id = v?.view.viewId ?? -1;
  _builds[id] = (_builds[id] ?? 0) + 1;
  final t = e.widget.runtimeType.toString();
  var depth = 0;
  final chain = <String>[];
  e.visitAncestorElements((a) {
    depth++;
    if (chain.length < 14) chain.add(a.widget.runtimeType.toString());
    return true;
  });
  final key = '$t <- ${chain.join(' <- ')}';
  final r = _roots.putIfAbsent(id, () => {});
  r[key] = depth;
  final m = _types.putIfAbsent(id, () => {});
  m[t] = (m[t] ?? 0) + 1;
}

void _start() {
  _builds.clear();
  _types.clear();
  _roots.clear();
  _counting = true;
}

Future<Map<String, Object?>> _stop(String what, Stopwatch sw) async {
  // let everything settle: 1.5 s of frames
  for (var i = 0; i < 30; i++) {
    WidgetsBinding.instance.scheduleFrame();
    await WidgetsBinding.instance.endOfFrame;
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
  _counting = false;
  final top = <String, Object?>{};
  for (final e in _types.entries) {
    final l = e.value.entries.toList()..sort((a, b) => b.value - a.value);
    top['${e.key}'] = {for (final x in l.take(12)) x.key: x.value};
  }
  final roots = <String, Object?>{};
  for (final e in _roots.entries) {
    final l = e.value.entries.toList()..sort((a, b) => a.value - b.value);
    roots['${e.key}'] = [for (final x in l.take(60)) '${x.value}: ${x.key}'];
  }
  return {
    'roots': roots,
    'what': what,
    'ms': sw.elapsedMilliseconds,
    'builds': {for (final e in _builds.entries) '${e.key}': e.value},
    'top': top,
  };
}

ViewWindowEntry? _b;
ViewWindowEntry? _c;

Future<ViewWindowEntry> _open(int page) async {
  final before = _registry.windows.toSet();
  final tab = _pdf(page);
  final ok = await WindowOpener.current.openWindow(tab: tab, inheritPlacement: false);
  tab.dispose();
  if (!ok) throw StateError('window did not open');
  final entry = _registry.windows.where((e) => !before.contains(e)).single;
  await entry.firstFrame;
  final tabs = _ctx(entry.keys)!.read<TabsBloc>();
  await _until(() => tabs.state.tabs.length == 1, 'tab in window');
  final t = tabs.state.tabs.whereType<PdfBookTab>().single;
  await _until(() => t.pdfViewerController.isReady, 'pdf ready');
  return entry;
}

Future<Map<String, Object?>> _step(String what) async {
  final sw = Stopwatch()..start();
  switch (what) {
    case 'openB':
      _start();
      _b = await _open(3);
      return _stop(what, sw);
    case 'openC':
      _start();
      _c = await _open(5);
      return _stop(what, sw);
    case 'moveMainToB':
    case 'moveBToMain':
      final toB = what == 'moveMainToB';
      final srcKeys = toB ? AppWindowKeys.byId(AppWindowId.primary) : _b!.keys;
      final srcId = toB ? AppWindowId.primary : _b!.id;
      final src = _ctx(srcKeys)!.read<TabsBloc>();
      final tab = src.state.tabs.whereType<PdfBookTab>().last;
      final drops = InProcessTabDrops.current;
      final slot = toB
          ? _b!.slot
          : InProcessTabDrops.mainSlot;
      final dst = _ctx(toB ? _b!.keys : AppWindowKeys.byId(AppWindowId.primary))!
          .read<TabsBloc>();
      final n = dst.state.tabs.length;
      _start();
      final sent = await drops.sendTabToWindow(slot, tab);
      if (sent != true) throw StateError('send $sent');
      drops.removeMovedTabs(srcId, src, [tab]);
      await _until(() => dst.state.tabs.length == n + 1, 'received');
      final t = dst.state.tabs.whereType<PdfBookTab>().last;
      await _until(() => t.pdfViewerController.isReady, 'pdf ready in dst');
      return _stop(what, sw);
    case 'closeC':
      final viewId = _c!.handle.view.viewId;
      final entry = _c!;
      _start();
      await entry.controller.close();
      await _until(() => !_registry.windows.contains(entry), 'registry removal');
      await _until(
        () => !ui.PlatformDispatcher.instance.views.any((v) => v.viewId == viewId),
        'view removed',
      );
      return _stop(what, sw);
    case 'idle':
      _start();
      return _stop(what, sw);
  }
  throw ArgumentError(what);
}

Future<String> _handle(String? message) async {
  try {
    final req = jsonDecode(message ?? '{}') as Map<String, Object?>;
    switch (req['type']) {
      case 'ready':
        await _until(() => _mainTabs != null, 'main window',
            timeout: const Duration(minutes: 3));
        await _makePdf();
        debugOnRebuildDirtyWidget = _onRebuild;
        // main gets a PDF tab too
        final main = _mainTabs!;
        main.add(AddTab(_pdf(1)));
        await _until(() => main.state.tabs.whereType<PdfBookTab>().isNotEmpty, 'main pdf');
        final t = main.state.tabs.whereType<PdfBookTab>().last;
        await _until(() => t.pdfViewerController.isReady, 'main pdf ready');
        return jsonEncode({'ok': true, 'mainViews': ui.PlatformDispatcher.instance.views.map((v) => v.viewId).toList()});
      case 'step':
        final r = await _step(req['what']! as String);
        r['views'] = ui.PlatformDispatcher.instance.views.map((v) => v.viewId).toList();
        r['b'] = _b?.handle.view.viewId;
        r['c'] = _c?.handle.view.viewId;
        return jsonEncode(r);
    }
    throw ArgumentError('unknown ${req['type']}');
  } catch (e, st) {
    return jsonEncode({'error': '$e\n$st'});
  }
}
