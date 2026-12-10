DONE

# 7067bs — real-app shots for 7067b (tab-search tooltip)

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
               total        used        free      shared  buff/cache   available
Mem:              15           0           8           0           6          15
native build (no chroot); Flutter 3.50.1; rustup toolchain from packages/super_native_extensions/rust-toolchain.toml (1.99.0); WPE SDK 2.48.7 via tool/ci/download_verified_wpe_sdk.sh (release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) in /opt/wpe-sdk/lib
Xvfb :99 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset; DPR 1; window 1280x800
library: SeforimLibrary v41-20261126162443 seforim.db (sha256 of parts verified); no search index (no indexing toast in the shots: 'indexing texts: []')
```

## Code
- BEFORE = upstream/dev 2e78cbd90
- AFTER = 7cbccfe06 + 2b2346cf8 (fix/tab-search-tooltip-shortcut-7067) cherry-picked on 2e78cbd90 → local 0b772c33c, 9f66b4d6c (not pushed)

## Method
Two books opened (בראשית, ברכות) → reading screen. The test reads TabSearchButton's rect (1143,4 32x32), then runs `xdotool mousemove --window <wid>` onto its center (real X pointer event; `binding.shouldPropagateDevicePointerEvents = true`), waits 2.5 s and logs the tooltip Text found in the tree. Light, then dark (UpdateDarkMode, keyFollowSystemTheme=false). Pixel diff before/after: 247x31+1015+44 (light), 243x29+1019+44 (dark) = the tooltip area only. Mean gray: light 0.930/0.930, dark 0.182/0.182 (theme applied).

## PNGs (qa-shots/7067-real, ea81cf04b)
- after_tooltip_dark.png 1280x800
- after_tooltip_light.png 1280x800
- before_tooltip_dark.png 1280x800
- before_tooltip_light.png 1280x800
- compare_tooltip_dark.png 400x228
- compare_tooltip_light.png 400x228
compare_* = crop 400x110+880+0, before on top, after below.

## [SHOTS] log — BEFORE
```
[SHOTS] paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] nav labels: [ספרייה, חיפוש, הגדרות]
[SHOTS] light TabSearchButton count=1
[SHOTS] light button rect=1143,4 32x32
[SHOTS] light xdotool wid=8388611 exit=0
[SHOTS] light tooltip texts: {חיפוש כרטיסיות}
[SHOTS] light indexing texts: []
[SHOTS] ready tooltip_light window=1280x800
[SHOTS] dark TabSearchButton count=1
[SHOTS] dark button rect=1143,4 32x32
[SHOTS] dark xdotool wid=8388611 exit=0
[SHOTS] dark tooltip texts: {חיפוש כרטיסיות}
[SHOTS] dark indexing texts: []
[SHOTS] ready tooltip_dark window=1280x800
[SHOTS] finished
17:21:43 watching /tmp/shots_before
17:22:38 captured tooltip_light wid=8388611 size=1280x800
17:22:49 captured tooltip_dark wid=8388611 size=1280x800
17:22:51 finished
```
## [SHOTS] log — AFTER
```
[SHOTS] paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] nav labels: [ספרייה, חיפוש, הגדרות]
[SHOTS] light TabSearchButton count=1
[SHOTS] light button rect=1143,4 32x32
[SHOTS] light xdotool wid=8388611 exit=0
[SHOTS] light tooltip texts: {חיפוש כרטיסיות (CTRL + SHIFT + A)}
[SHOTS] light indexing texts: []
[SHOTS] ready tooltip_light window=1280x800
[SHOTS] dark TabSearchButton count=1
[SHOTS] dark button rect=1143,4 32x32
[SHOTS] dark xdotool wid=8388611 exit=0
[SHOTS] dark tooltip texts: {חיפוש כרטיסיות (CTRL + SHIFT + A)}
[SHOTS] dark indexing texts: []
[SHOTS] ready tooltip_dark window=1280x800
[SHOTS] finished
17:22:56 watching /tmp/shots_after
17:23:57 captured tooltip_light wid=8388611 size=1280x800
17:24:07 captured tooltip_dark wid=8388611 size=1280x800
17:24:10 finished
```

## Not as planned
- First BEFORE run showed no tooltip: LiveTestWidgetsFlutterBinding drops device pointer events by default; fixed with shouldPropagateDevicePointerEvents = true (then xdotool hover works).
- CMakeCache from prepare_native_build_dependencies.py had no CMAKE_INSTALL_PREFIX line; appended CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle before the first build (worked).

## Test file (integration_test/shots_7067_test.dart, local only)
```dart
// Local-only helper for the #7067 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/navigation/view/tab_search_menu.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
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

/// Signals the external capture script and waits until it saved the window.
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

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 2));
}



Future<void> _hoverButton(WidgetTester tester, String phase) async {
  final btn = find.byType(TabSearchButton);
  _note('$phase TabSearchButton count=${btn.evaluate().length}');
  final rect = tester.getRect(btn.first);
  _note('$phase button rect=${rect.left.round()},${rect.top.round()} ${rect.width.round()}x${rect.height.round()}');
  final wid = (await Process.run('bash', ['-c', 'xdotool search --onlyvisible --classname otzaria | tail -1'])).stdout.toString().trim();
  // move away first, then onto the button center
  await Process.run('xdotool', ['mousemove', '--window', wid, '5', '400']);
  await _pumpFor(tester, const Duration(milliseconds: 800));
  final c = rect.center;
  final r = await Process.run('xdotool', ['mousemove', '--window', wid, '${c.dx.round()}', '${c.dy.round()}']);
  _note('$phase xdotool wid=$wid exit=${r.exitCode}');
  await _pumpFor(tester, const Duration(milliseconds: 2500));
  final tips = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').startsWith('חיפוש כרטיסיות'))
        (e.widget as Text).data!,
    for (final e in find.byType(RichText).evaluate())
      if ((e.widget as RichText).text.toPlainText().startsWith('חיפוש כרטיסיות'))
        (e.widget as RichText).text.toPlainText(),
  ];
  _note('$phase tooltip texts: ${tips.toSet()}');
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס')) (e.widget as Text).data!,
  ];
  _note('$phase indexing texts: $busy');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  // real X pointer events (xdotool) must reach the app
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('tab search tooltip (#7067)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings']) if (find.text(l).evaluate().isNotEmpty) l]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    final books = library.getAllBooks().whereType<TextBook>();
    for (final title in ['בראשית', 'ברכות']) {
      tabs.add(AddTab(TextBookTab(book: books.firstWhere((b) => b.title == title), index: 0)));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 8));
    await _hoverButton(tester, 'light');
    await _shot(tester, 'tooltip_light');
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(true));
    await _pumpFor(tester, const Duration(seconds: 3));
    await _hoverButton(tester, 'dark');
    await _shot(tester, 'tooltip_dark');
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
