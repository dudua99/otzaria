DONE

# Real-app shots for 7074i (nav-rail toggle icon, #7074)

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
Native Ubuntu 24.04, WPE runtime SDK 2.48.7 (sha verified, release-URL fallback), lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (2.1.5, no SIMD) in /opt/wpe-sdk/lib
Locale he_IL.UTF-8, RUST_BACKTRACE unset, Xvfb :99 1920x1080 + openbox, window 1280x800 at (0,0)
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```

## Code
- BEFORE = feat/nav-rail-toggle-6996v4 @ 49b44b8a21b43121ace3521d04c4b3fa311f6d50 (hamburger icon)
- AFTER = 1b49d43f443bd27e46a03b4e6f78ca5162775a3d (same branch + 2 commits)
- Library SeforimLibrary v41-20261126162443 DB (parts 9ab3a8f4…, ae0cd413…, whole f768b8f8… verified), no search index (indexing toast in BEFORE only; AFTER started after indexing state was persisted).

## [SHOTS] log BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 1
light_rail_shown: rail=1 hideBtn=1 showBtn=0 icon=[U+F0765 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.light navLabels={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1
ready light_rail_shown window=1280x800
light_rail_hidden: rail=0 hideBtn=0 showBtn=1 icon=[U+F0765 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.light navLabels={ספרייה} indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1
ready light_rail_hidden window=1280x800
dark_rail_shown: rail=1 hideBtn=1 showBtn=0 icon=[U+F0765 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.dark navLabels={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1
ready dark_rail_shown window=1280x800
dark_rail_hidden: rail=0 hideBtn=0 showBtn=1 icon=[U+F0765 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.dark navLabels={ספרייה} indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1
ready dark_rail_hidden window=1280x800
finished
```
## [SHOTS] log AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
light_rail_shown: rail=1 hideBtn=1 showBtn=0 icon=[U+E8C2 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.light navLabels={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} indexing=[] progress=0
ready light_rail_shown window=1280x800
light_rail_hidden: rail=0 hideBtn=0 showBtn=1 icon=[U+E8C4 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.light navLabels={ספרייה} indexing=[] progress=0
ready light_rail_hidden window=1280x800
dark_rail_shown: rail=1 hideBtn=1 showBtn=0 icon=[U+E8C2 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.dark navLabels={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות} indexing=[] progress=0
ready dark_rail_shown window=1280x800
dark_rail_hidden: rail=0 hideBtn=0 showBtn=1 icon=[U+E8C4 FluentSystemIcons-Regular rect=Rect.fromLTRB(1227.0, 3.5, 1259.0, 35.5)] dir=TextDirection.rtl brightness=Brightness.dark navLabels={ספרייה} indexing=[] progress=0
ready dark_rail_hidden window=1280x800
finished
```
Codepoints: F0765=line_horizontal_3_24_regular, E8C2=panel_right_contract_20_regular, E8C4=panel_right_expand_20_regular.

Icon-area pixel diff (32x32 at 1227,4) BEFORE vs AFTER: 100-102 px in each state; AFTER shown vs hidden: 56 px.

## watch.log
```
11:18:44 watching /tmp/w/shots/before
11:21:53 captured light_rail_shown wid=8388611 size=1280x800
11:21:59 captured light_rail_hidden wid=8388611 size=1280x800
11:22:08 captured dark_rail_shown wid=8388611 size=1280x800
11:22:13 captured dark_rail_hidden wid=8388611 size=1280x800
11:22:18 finished
11:25:57 watching /tmp/w/shots/after
11:27:52 captured light_rail_shown wid=8388611 size=1280x800
11:27:58 captured light_rail_hidden wid=8388611 size=1280x800
11:28:06 captured dark_rail_shown wid=8388611 size=1280x800
11:28:12 captured dark_rail_hidden wid=8388611 size=1280x800
11:28:17 finished
```
## PNGs (qa-shots/7074i-real @ 96a50f96681d60690a7b1c0399e5d3cc974ffa1f)
```
after_dark_rail_hidden.png 1280x800 78618B
after_dark_rail_shown.png 1280x800 88790B
after_light_rail_hidden.png 1280x800 78062B
after_light_rail_shown.png 1280x800 87697B
before_dark_rail_hidden.png 1280x800 88084B
before_dark_rail_shown.png 1280x800 97762B
before_light_rail_hidden.png 1280x800 87671B
before_light_rail_shown.png 1280x800 97270B
crop_dark_rail_hidden_before_after.png 1328x284 7253B
crop_dark_rail_shown_before_after.png 1328x284 9347B
crop_light_rail_hidden_before_after.png 1328x284 7221B
crop_light_rail_shown_before_after.png 1328x284 9373B
```
## Harness (integration_test/shots_7074i_test.dart, local only)
```dart
// Local-only helper for the #7074 icon screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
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

final _hide = find.byTooltip('הסתר את סרגל הניווט');
final _show = find.byTooltip('הצג את סרגל הניווט');

void _state(WidgetTester tester, String phase) {
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  final indexing = texts.where((t) => t.contains('אינדוקס')).toList();
  final progress =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final btn = _hide.evaluate().isNotEmpty ? _hide : _show;
  String icon = 'none';
  if (btn.evaluate().isNotEmpty) {
    final icons = find
        .descendant(of: btn, matching: find.byType(Icon))
        .evaluate()
        .map((e) => (e.widget as Icon).icon)
        .toList();
    icon = icons
        .map((i) => 'U+${i!.codePoint.toRadixString(16).toUpperCase()} ${i.fontFamily}')
        .join(',');
    final r = tester.getRect(btn.first);
    icon += ' rect=$r';
  }
  final rail = find.byType(NavRailColumn).evaluate().length;
  final navLabels = texts
      .where((t) => const ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].contains(t))
      .toSet();
  final dark = Theme.of(tester.element(find.byType(CustomTitleBar))).brightness;
  _note(
    '$phase: rail=$rail hideBtn=${_hide.evaluate().length} showBtn=${_show.evaluate().length} '
    'icon=[$icon] dir=${Directionality.of(tester.element(find.byType(CustomTitleBar)))} '
    'brightness=$dark navLabels=$navLabels indexing=$indexing progress=$progress',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('nav rail toggle icon (#7074)', timeout: Timeout.none, (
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
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    ctx.read<TabsBloc>().add(CloseAllTabs());
    final settings = ctx.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 3));

    for (final theme in ['light', 'dark']) {
      if (theme == 'dark') {
        settings.add(const UpdateDarkMode(true));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      // Move the mouse away so no tooltip/hover shows.
      await _shot(tester, '${theme}_rail_shown');
      await tester.tap(_hide);
      await _pumpFor(tester, const Duration(seconds: 2));
      await _shot(tester, '${theme}_rail_hidden');
      await tester.tap(_show);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
