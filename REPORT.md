DONE

# 7283p — real-app shots

Environment: same machine/setup as prbody/7053r-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs, Xvfb 1920x1080 + openbox, he_IL.UTF-8, DPR 1, window 1280x800, library v41).
BEFORE = upstream/dev aa2dcb38d; AFTER = feat/plugin-network-optional-7283 595d09f35.
Two local development plugins installed through ConfirmDevPluginInstall (sourceType development, network.access granted): /root/shots/plug_req (no network.required) and /root/shots/plug_opt (network.required=false). Offline mode toggled with UpdateOfflineMode; tools panel opened with ToolsLauncherController.open().

## manifests
```json
{"schemaVersion": 1, "id": "test.netreq", "name": "רשת חובה", "version": "1.0.0", "description": "תוסף בדיקה", "author": "test", "entrypoint": "index.html", "minAppVersion": "0.9.0", "sdkVersion": "1.x", "permissions": ["network.access"], "network": {"enabled": true, "allowlist": ["https://api.example.com/v1"]}, "contributes": {"toolTab": {"defaultPinned": false}}}
{"schemaVersion": 1, "id": "test.netopt", "name": "רשת אופציונלית", "version": "1.0.0", "description": "תוסף בדיקה", "author": "test", "entrypoint": "index.html", "minAppVersion": "0.9.0", "sdkVersion": "1.x", "permissions": ["network.access"], "network": {"enabled": true, "required": false, "allowlist": ["https://api.example.com/v1"]}, "contributes": {"toolTab": {"defaultPinned": false}}}
```

## PNGs (qa-shots/7283-real eabdf0d9b)
- after_tools_offline.png 1280x800
- after_tools_online.png 1280x800
- before_tools_offline.png 1280x800
- before_tools_online.png 1280x800
- compare_tools_offline.png 2560x800
- compare_tools_online.png 2560x800

## [SHOTS] BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
tools_online offline=false installed=[test.netreq(granted=true,required=null,blocked=true), test.netopt(granted=true,required=null,blocked=true)]
tools_online text "רשת חובה" count=1
tools_online text "רשת אופציונלית" count=1
tools_online status texts: []
ready tools_online window=1280x800
tools_offline offline=true installed=[test.netreq(granted=true,required=null,blocked=true), test.netopt(granted=true,required=null,blocked=true)]
tools_offline text "רשת חובה" count=0
tools_offline text "רשת אופציונלית" count=0
tools_offline status texts: [2 תוספים הדורשים רשת מוסתרים במצב מנותק]
ready tools_offline window=1280x800
finished
08:47:42 watching /tmp/shots_before
08:48:42 captured tools_online wid=8388611 size=1280x800
08:48:53 captured tools_offline wid=8388611 size=1280x800
08:48:58 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
tools_online offline=false installed=[test.netreq(granted=true,required=true,blocked=true), test.netopt(granted=true,required=false,blocked=false)]
tools_online text "רשת חובה" count=1
tools_online text "רשת אופציונלית" count=1
tools_online status texts: []
ready tools_online window=1280x800
tools_offline offline=true installed=[test.netreq(granted=true,required=true,blocked=true), test.netopt(granted=true,required=false,blocked=false)]
tools_offline text "רשת חובה" count=0
tools_offline text "רשת אופציונלית" count=1
tools_offline status texts: [1 תוספים הדורשים רשת מוסתרים במצב מנותק]
ready tools_offline window=1280x800
finished
08:49:01 watching /tmp/shots_after
08:50:07 captured tools_online wid=8388611 size=1280x800
08:50:18 captured tools_offline wid=8388611 size=1280x800
08:50:23 finished
```

## Test file (local only)
```dart
// Local-only helper for the #7283 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'dart:convert';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/tools/tools_launcher_controller.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}


void _log(WidgetTester tester, BuildContext ctx, String phase) {
  final offline = ctx.read<SettingsBloc>().state.isOfflineMode;
  final ps = ctx.read<PluginSystemBloc>().state;
  final installed = ps is PluginSystemLoaded
      ? [
          for (final p in ps.plugins)
            if (p.pluginId.startsWith('test.net'))
              '${p.pluginId}(granted=${p.networkAccessGranted},required=${p.manifest.toJson()['network']['required']},blocked=${p.blockedInOfflineMode})',
        ]
      : ['state=${ps.runtimeType}'];
  _note('$phase offline=$offline installed=$installed');
  for (final name in ['רשת חובה', 'רשת אופציונלית']) {
    _note('$phase text "$name" count=${find.text(name).evaluate().length}');
  }
  final texts = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('מוסתר') ||
          ((e.widget as Text).data ?? '').contains('מנותק') ||
          ((e.widget as Text).data ?? '').contains('אינדוקס') ||
          ((e.widget as Text).data ?? '').contains('הותקן'))
        (e.widget as Text).data!,
  ];
  _note('$phase status texts: $texts');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('optional-network plugin offline (#7283)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    ctx.read<TabsBloc>().add(CloseAllTabs());
    ctx.read<SettingsBloc>().add(const UpdateThemeMode(ThemeMode.light));
    ctx.read<SettingsBloc>().add(const UpdateOfflineMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final pluginCtx = tester.element(find.byType(MaterialApp).first);
    for (final v in ['req', 'opt']) {
      final dir = '/root/shots/plug_$v';
      final json = Map<String, dynamic>.from(
        jsonDecode(File('$dir/manifest.json').readAsStringSync()) as Map,
      );
      pluginCtx.read<PluginSystemBloc>().add(
        ConfirmDevPluginInstall(
          manifest: PluginManifest.fromJson(json),
          sourcePath: dir,
          sourceType: 'development',
          grantedPermissions: const {'network.access': true},
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 4));
    }
    // ההודעה על ההתקנה נעלמת לפני הצילום.
    await _pumpFor(tester, const Duration(seconds: 8));

    for (final offline in [false, true]) {
      ctx.read<SettingsBloc>().add(UpdateOfflineMode(offline));
      await _pumpFor(tester, const Duration(seconds: 2));
      ToolsLauncherController.instance.open();
      await _pumpFor(tester, const Duration(seconds: 3));
      final name = offline ? 'tools_offline' : 'tools_online';
      _log(tester, pluginCtx, name);
      await _shot(tester, name);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    ctx.read<SettingsBloc>().add(const UpdateOfflineMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
