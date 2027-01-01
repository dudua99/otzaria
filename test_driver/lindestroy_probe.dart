// Local probe (never committed): 50 open/close cycles of extra Dart windows
// on Linux with a PDF tab and a plugin tab, through the real app.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/multiview/multiview_flag.dart';
import 'package:otzaria/core/windowing/multiview/view_window_opener.dart';
import 'package:otzaria/core/windowing/multiview/view_window_registry.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:path/path.dart' as p;
import 'package:pdf/widgets.dart' as pw;

const _pluginId = 'org.otzaria.lindestroy-probe';
const _html = '''<!doctype html><html lang="he" dir="rtl"><meta charset="utf-8">
<title>probe</title><body style="font:20px sans-serif">
<h1>בדיקת תוסף בחלון נוסף</h1><canvas id="c" width="600" height="300"></canvas>
<script>const c=document.getElementById('c').getContext('2d');let t=0;
(function f(){t++;c.fillStyle='hsl('+(t%360)+',70%,50%)';c.fillRect((t*7)%600,(t*3)%300,40,40);requestAnimationFrame(f);})();
</script></body></html>''';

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

Future<void> _installPlugin() async {
  final dir = await Directory(p.join(_data.path, 'probe-plugin')).create();
  await File(p.join(dir.path, 'index.html')).writeAsString(_html);
  final manifest = PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': _pluginId,
    'name': 'בדיקת הריסת חלון',
    'version': '1.0.0',
    'entrypoint': 'index.html',
    'permissions': <String>[],
    'network': {'enabled': false},
    'contributes': {
      'toolTab': {'allowMultipleInstances': true},
    },
  });
  final now = DateTime.utc(2020);
  await PluginRegistryRepository().savePluginWithPermissions(
    InstalledPlugin(
      pluginId: manifest.id,
      name: manifest.name,
      version: manifest.version,
      installPath: dir.path,
      entrypointPath: 'index.html',
      enabled: true,
      pinned: false,
      manifest: manifest,
      installedAt: now,
      updatedAt: now,
    ),
    const {},
  );
  PluginRegistryRepository.notifyInventoryChanged();
}

final _log = <Map<String, Object?>>[];

/// One cycle. [mode]: 0 = close after the PDF is ready and the plugin page
/// has run for a while; 1 = close right at the first frame (frame in flight);
/// 2 = close while the PDF is still being laid out / rendered.
Future<Map<String, Object?>> _cycle(int i, {required bool plugin}) async {
  final mode = i % 3;
  final pdfActive = !plugin || i.isEven;
  final pdf = PdfBookTab(
    book: PdfBook(title: 'probe pdf', path: _pdfPath, source: BookSource.user),
    pageNumber: 1 + (i % 40),
  );
  final tool = ToolTab(
    toolId: _pluginId,
    title: 'probe plugin',
    allowMultipleInstances: true,
  );
  final before = _registry.windows.toSet();
  final clock = Stopwatch()..start();
  final opened = await WindowOpener.current.openWindow(
    tab: pdfActive ? pdf : tool,
    tabs: plugin ? [pdf, tool] : [pdf],
    inheritPlacement: false,
  );
  pdf.dispose();
  tool.dispose();
  if (!opened) throw StateError('cycle $i: window did not open');
  final entry = _registry.windows.where((e) => !before.contains(e)).single;
  final viewId = entry.handle.view.viewId;
  await entry.firstFrame;
  final firstFrameMs = clock.elapsedMilliseconds;
  final tabs = _ctx(entry.keys)!.read<TabsBloc>();
  await _until(
    () => tabs.state.tabs.length == (plugin ? 2 : 1),
    'tabs in window',
  );
  if (mode == 0) {
    if (pdfActive) {
      final t = tabs.state.tabs.whereType<PdfBookTab>().single;
      await _until(() => t.pdfViewerController.isReady, 'pdf ready');
    }
    await Future<void>.delayed(const Duration(milliseconds: 1500));
  } else if (mode == 2) {
    await Future<void>.delayed(Duration(milliseconds: 30 + (i * 37) % 200));
  }
  WidgetsBinding.instance.scheduleFrame();
  await entry.controller.close();
  await _until(() => !_registry.windows.contains(entry), 'registry removal');
  await _until(
    () => !ui.PlatformDispatcher.instance.views.any((v) => v.viewId == viewId),
    'view $viewId removed',
  );
  // The main window still paints after the close.
  WidgetsBinding.instance.scheduleFrame();
  await WidgetsBinding.instance.endOfFrame;
  return {
    'i': i,
    'mode': mode,
    'active': pdfActive ? 'pdf' : 'plugin',
    'plugin': plugin,
    'firstFrameMs': firstFrameMs,
    'totalMs': clock.elapsedMilliseconds,
  };
}

Future<String> _handle(String? message) async {
  try {
    final req = jsonDecode(message ?? '{}') as Map<String, Object?>;
    switch (req['type']) {
      case 'ready':
        await _until(() => _mainTabs != null, 'main window',
            timeout: const Duration(minutes: 3));
        await _makePdf();
        await _installPlugin();
        final ctx = _ctx(AppWindowKeys.byId(AppWindowId.primary))!;
        final bloc = ctx.read<PluginSystemBloc>();
        await _until(
          () => switch (bloc.state) {
            PluginSystemLoaded(:final plugins) =>
              plugins.any((x) => x.pluginId == _pluginId),
            _ => false,
          },
          'plugin loaded',
        );
        return jsonEncode({
          'multiview': MultiViewMode.enabled,
          'owner': MultiViewMode.ownerInstalled,
          'pid': pid,
        });
      case 'cycle':
        final r = await _cycle(
          req['i']! as int,
          plugin: req['plugin'] != false,
        );
        _log.add(r);
        return jsonEncode(r);
    }
    throw ArgumentError('unknown ${req['type']}');
  } catch (e, st) {
    return jsonEncode({'error': '$e\n$st'});
  }
}
