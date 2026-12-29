// #8442: Ctrl+Shift+Tab twice after a click inside a REAL plugin WebView2,
// in the real app (app.main) with a really installed plugin. Windows only.
import 'dart:async';
import 'dart:ffi' hide Size;
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/services/plugin_runtime_dispatcher.dart';
import 'package:otzaria/plugins/services/plugin_webview_runtime.dart';
import 'package:otzaria/plugins/view/plugin_tab_page.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:path/path.dart' as p;
import 'package:win32/win32.dart';

import 'support/installed_plugin_app.dart';
import 'support/perf_fixture.dart';

const _id = 'org.otzaria.qa8442';
const _html = '''<!doctype html><html lang="he" dir="rtl"><meta charset="utf-8">
<body style="margin:0;background:#eef"><textarea id="t" style="width:95vw;height:90vh;font-size:24px">כאן</textarea></body></html>''';

void say(String s) {
  // ignore: avoid_print
  print('P8442R $s');
}

String cls(HWND h) => using((a) {
  final b = a<Uint16>(128).cast<Utf16>();
  GetClassName(h, PWSTR(b), 128);
  return b.toDartString();
});

final _user32 = DynamicLibrary.open('user32.dll');
final _keybd = _user32
    .lookupFunction<
      Void Function(Uint8, Uint8, Uint32, IntPtr),
      void Function(int, int, int, int)
    >('keybd_event');
final _mouse = _user32
    .lookupFunction<
      Void Function(Uint32, Uint32, Uint32, Uint32, IntPtr),
      void Function(int, int, int, int, int)
    >('mouse_event');
final _setCursor = _user32
    .lookupFunction<Int32 Function(Int32, Int32), int Function(int, int)>(
      'SetCursorPos',
    );

HWND flutterView() {
  final pid = GetCurrentProcessId();
  return using((arena) {
    var top = HWND(nullptr);
    while (true) {
      top = FindWindowEx(
        null,
        top,
        arena.pcwstr('FLUTTER_RUNNER_WIN32_WINDOW'),
        null,
      ).value;
      if (top.isNull) throw StateError('no runner window');
      final q = arena<Uint32>();
      GetWindowThreadProcessId(top, q);
      if (q.value != pid) continue;
      final view = FindWindowEx(
        top,
        null,
        arena.pcwstr('FLUTTERVIEW'),
        null,
      ).value;
      if (!view.isNull) return view;
    }
  });
}

Future<void> sleepMs(int ms) =>
    Future<void>.delayed(Duration(milliseconds: ms));

Future<void> waitFor(bool Function() c, String what, {int seconds = 60}) async {
  final sw = Stopwatch()..start();
  while (!c()) {
    if (sw.elapsed.inSeconds > seconds) throw TimeoutException(what);
    await sleepMs(50);
  }
}

// כמו מקלדת אמיתית: עם scan code, ממנו הדפדפן גוזר את e.code.
void key(int vk, {bool up = false}) => _keybd(
  vk,
  MapVirtualKey(vk, MAPVK_VK_TO_VSC),
  up ? KEYEVENTF_KEYUP : 0,
  0,
);

void ctrlShiftTab() {
  key(VK_CONTROL);
  key(VK_SHIFT);
  key(VK_TAB);
  key(VK_TAB, up: true);
  key(VK_SHIFT, up: true);
  key(VK_CONTROL, up: true);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('8442 real plugin WebView2: Ctrl+Shift+Tab twice', (
    tester,
  ) async {
    final temp = await Directory(
      await Directory.systemTemp.resolveSymbolicLinks(),
    ).createTemp('qa8442-');
    final fixture = PerfFixture(Directory(p.join(temp.path, 'app')));
    await fixture.prepare(preparationOnly: true);
    final context = await startInstalledProbeApp(tester);
    final tabs = context.read<TabsBloc>();
    final plugins = context.read<PluginSystemBloc>();
    final dir = await Directory(p.join(temp.path, 'plugin')).create();
    await File(p.join(dir.path, 'index.html')).writeAsString(_html);
    final manifest = PluginManifest.fromJson({
      'schemaVersion': 1,
      'id': _id,
      'name': 'בדיקת 8442',
      'version': '1.0.0',
      'entrypoint': 'index.html',
      'permissions': ['reader.context_menu'],
      'network': {'enabled': false},
      'contributes': {
        'toolTab': {'allowMultipleInstances': true},
      },
    });
    final now = DateTime.utc(2020);
    await PluginRegistryRepository().savePluginWithPermissions(
      InstalledPlugin(
        pluginId: _id,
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
      {'reader.context_menu': true},
    );

    plugins.add(LoadPlugins());
    await waitFor(
      () => switch (plugins.state) {
        PluginSystemLoaded(:final plugins) => plugins.any(
          (x) => x.pluginId == _id,
        ),
        _ => false,
      },
      'plugin loaded',
    );
    final titles = perfBooks.keys.take(2).toList();
    for (final t in titles) {
      tabs.add(AddTab(TextBookTab(book: TextBook(title: t), index: 0)));
    }
    context.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final pluginTab = ToolTab(
      toolId: _id,
      title: 'תוסף',
      allowMultipleInstances: true,
    );
    tabs.add(AddTab(pluginTab));
    await waitFor(
      () =>
          tabs.state.currentTab == pluginTab &&
          PluginRuntimeDispatcher.instance.controllerOf(
                _id,
                instanceId: pluginTab.instanceId,
              ) !=
              null,
      'plugin tab open',
    );
    await sleepMs(4000);
    final controller = PluginRuntimeDispatcher.instance.controllerOf(
      _id,
      instanceId: pluginTab.instanceId,
    )!;
    await controller.evaluateJavascript(
      source: "window.__qa=[];window.__qaLast=function(){return window.__qa.slice(-6)};window.addEventListener('keydown',function(e){window.__qa.push(e.key+'/'+e.code+'|c'+e.ctrlKey+'|s'+e.shiftKey+'|t'+e.isTrusted+'|p'+e.defaultPrevented)},true);",
    );
    Future<String> js() async =>
        '${await controller.evaluateJavascript(source: "JSON.stringify({keys:window.__qa.slice(-6),n:(window.__otzariaHostShortcuts||[]).length,fixed:(window.__otzariaHostShortcuts||[]).filter(function(s){return s.id.indexOf('fixed:')==0}).map(function(s){return s.id+'/'+s.key+'/'+s.codes}).slice(0,3),bridge:!!window.flutter_inappwebview,active:document.activeElement&&document.activeElement.tagName})")}';
    final flutterKeys = <String>[];
    bool onKey(KeyEvent e) {
      flutterKeys.add('${e.runtimeType}:${e.logicalKey.keyLabel}');
      return false;
    }

    HardwareKeyboard.instance.addHandler(onKey);
    addTearDown(() => HardwareKeyboard.instance.removeHandler(onKey));
    final view = flutterView();
    final root = GetAncestor(view, GA_ROOT);
    _keybd(VK_MENU, 0, 0, 0);
    SetForegroundWindow(root);
    _keybd(VK_MENU, 0, KEYEVENTF_KEYUP, 0);
    await sleepMs(500);
    // ביקור בשני הספרים ובחזרה לתוסף, כמו אצל המדווח.
    final n = tabs.state.tabs.length;
    final pluginIndex = tabs.state.tabs.indexOf(pluginTab);
    say(
      'tabs=$n pluginIndex=$pluginIndex titles=${tabs.state.tabs.map((t) => t.title).toList()}',
    );
    for (final i in [pluginIndex - 1, pluginIndex - 2, pluginIndex]) {
      tabs.add(SetCurrentTab(i));
      await sleepMs(1500);
    }
    var stuck = 0;
    for (var cycle = 1; cycle <= 5; cycle++) {
      tabs.add(SetCurrentTab(pluginIndex));
      await sleepMs(1500);
      final box = tester.getRect(find.byType(PluginTabPage).first);
      final dpr = tester.view.devicePixelRatio;
      final pt = calloc<POINT>()
        ..ref.x = (box.center.dx * dpr).round()
        ..ref.y = (box.center.dy * dpr).round();
      ClientToScreen(view, pt);
      _setCursor(pt.ref.x, pt.ref.y);
      calloc.free(pt);
      await sleepMs(200);
      _mouse(0x0002, 0, 0, 0, 0); // LEFTDOWN
      _mouse(0x0004, 0, 0, 0, 0); // LEFTUP
      await sleepMs(1200);
      final f0 = GetFocus();
      say(
        'cycle=$cycle after click: current=${tabs.state.currentTabIndex} '
        'focus=${cls(f0)} focusIsView=${f0.address == view.address} '
        'foregroundOurs=${GetAncestor(GetForegroundWindow(), GA_ROOT).address == root.address} '
        'lifecycle=${WidgetsBinding.instance.lifecycleState}',
      );
      flutterKeys.clear();
      ctrlShiftTab();
      await sleepMs(1500);
      say(
        'cycle=$cycle js=${await js()} flutterKeys=$flutterKeys primary=${FocusManager.instance.primaryFocus}',
      );
      flutterKeys.clear();
      final i1 = tabs.state.currentTabIndex;
      final f1 = GetFocus();
      say(
        'cycle=$cycle after 1st: current=$i1 focus=${cls(f1)} '
        'focusIsView=${f1.address == view.address} lifecycle=${WidgetsBinding.instance.lifecycleState}',
      );
      ctrlShiftTab();
      await sleepMs(1500);
      final i2 = tabs.state.currentTabIndex;
      say('cycle=$cycle after2 flutterKeys=$flutterKeys js=${await js()}');
      final f2 = GetFocus();
      say(
        'cycle=$cycle after 2nd: current=$i2 focus=${cls(f2)} '
        'focusIsView=${f2.address == view.address} lifecycle=${WidgetsBinding.instance.lifecycleState}',
      );
      final ok = i1 == pluginIndex - 1 && i2 == pluginIndex - 2;
      if (!ok) stuck++;
      say(
        'cycle=$cycle RESULT ${ok ? 'second switch worked' : 'STUCK'} ($pluginIndex -> $i1 -> $i2)',
      );
    }
    say('SUMMARY click-scenario stuck=$stuck of 5');
    // כמו אצל המדווח: רק מקלדת, בלי לחיצה בתוסף. ספר -> תוסף -> ספר -> ספר.
    var kbStuck = 0;
    for (var cycle = 1; cycle <= 5; cycle++) {
      tabs.add(const SetCurrentTab(0));
      await sleepMs(1500);
      final seen = <int>[tabs.state.currentTabIndex];
      final focus = <String>[];
      for (var k = 0; k < 3; k++) {
        flutterKeys.clear();
        ctrlShiftTab();
        await sleepMs(1500);
        seen.add(tabs.state.currentTabIndex);
        final f = GetFocus();
        focus.add(
          '${cls(f)}${f.address == view.address ? '*' : ''}/${flutterKeys.length}',
        );
      }
      final ok =
          seen.join(',') ==
          '0,$pluginIndex,${pluginIndex - 1},${pluginIndex - 2}';
      if (!ok) kbStuck++;
      say(
        'kb cycle=$cycle tabs=${seen.join('->')} focus=$focus ${ok ? 'OK' : 'STUCK'} js=${await js()}',
      );
    }
    say('SUMMARY keyboard-scenario stuck=$kbStuck of 5');
    // הקשות מהירות (250ms), וכמה זמן עד שהפוקוס הנייטיבי חוזר ל-Flutter.
    var fastStuck = 0;
    for (var cycle = 1; cycle <= 5; cycle++) {
      tabs.add(const SetCurrentTab(0));
      await sleepMs(1500);
      ctrlShiftTab(); // אל התוסף
      await sleepMs(1500);
      final atPlugin = tabs.state.currentTabIndex;
      final sw = Stopwatch()..start();
      ctrlShiftTab(); // מהתוסף אל הספר
      int? backMs;
      while (sw.elapsedMilliseconds < 250) {
        if (backMs == null && GetFocus().address == view.address) {
          backMs = sw.elapsedMilliseconds;
        }
        await sleepMs(10);
      }
      final mid = tabs.state.currentTabIndex;
      ctrlShiftTab(); // מהר, אל הספר הקודם
      while (sw.elapsedMilliseconds < 2000) {
        if (backMs == null && GetFocus().address == view.address) {
          backMs = sw.elapsedMilliseconds;
        }
        await sleepMs(10);
      }
      final last = tabs.state.currentTabIndex;
      final ok =
          atPlugin == pluginIndex &&
          mid == pluginIndex - 1 &&
          last == pluginIndex - 2;
      if (!ok) fastStuck++;
      say(
        'fast cycle=$cycle tabs=0->$atPlugin->$mid->$last focusBackMs=$backMs ${ok ? 'OK' : 'STUCK'}',
      );
    }
    say('SUMMARY fast-scenario stuck=$fastStuck of 5');
  }, timeout: const Timeout(Duration(minutes: 8)));
}
