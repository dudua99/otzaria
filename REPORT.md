DONE

# Real-app shots for 6996v4q (after the QA fixes)

- Environment: Ubuntu 24.04.5 LTS, native, 4 CPUs; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5)
- Xvfb :99 1920x1080x24 + openbox, LANG=he_IL.UTF-8; window 1536x864, DPR 1
- Library: SeforimLibrary v41-20261126162443 (sha256 of parts + whole verified), no search index (indexing toast visible)
- AFTER = branch head 27f937d8e (base 2e0e32d56). BEFORE reused from qa-shots/6996v4-real (same base 2e0e32d56).
- Images: qa-shots/6996v4-real2 @ 500594b58
- Tour was visible at start and skipped by the test (tour visible: 1).

## PNGs
```
after_dark_hidden.png 1536x864
after_dark_shown.png 1536x864
after_library_hidden.png 1536x864
after_library_shown.png 1536x864
after_light_hidden.png 1536x864
after_light_shown.png 1536x864
corner_dark_before_shown_hidden.png 1272x244
corner_light_before_shown_hidden.png 1272x244
```
## AFTER log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 1
books 8270 bereshit=בראשית
light_shown: buttonCenter=(1499.0,20.0) railCenterX=1499.0 railTop=40.0
light_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=2 progress=0
ready light_shown window=1536x864
light_hidden: buttonCenter=(1499.0,20.0) railCenterX=null railTop=null
light_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=2 progress=0
ready light_hidden window=1536x864
dark_shown: buttonCenter=(1499.0,20.0) railCenterX=1499.0 railTop=40.0
dark_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=2 progress=0
ready dark_shown window=1536x864
dark_hidden: buttonCenter=(1499.0,20.0) railCenterX=null railTop=null
dark_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=2 progress=0
ready dark_hidden window=1536x864
library_shown: buttonCenter=(1499.0,19.5) railCenterX=1499.0 railTop=40.0
library_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=2 progress=0
ready library_shown window=1536x864
library_hidden: buttonCenter=(1499.0,19.5) railCenterX=null railTop=null
library_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=2 progress=0
ready library_hidden window=1536x864
finished
```
## watch.log
```
15:36:30 watching /tmp/shots_after
15:39:26 captured light_shown wid=8388611 size=1536x864
15:39:32 captured light_hidden wid=8388611 size=1536x864
15:39:41 captured dark_shown wid=8388611 size=1536x864
15:39:46 captured dark_hidden wid=8388611 size=1536x864
15:39:55 captured library_shown wid=8388611 size=1536x864
15:40:01 captured library_hidden wid=8388611 size=1536x864
15:40:04 finished
```
## Test file
```dart
// Local-only helper for the #6996 item 4 screenshots (never committed).
import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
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

void _state(WidgetTester tester, String name) {
  final rail = find.byType(NavRailColumn);
  final labels = [
    for (final e in find.byType(NavRailItem).evaluate())
      (e.widget as NavRailItem).label,
  ];
  final hide = find.byTooltip('הסתר את סרגל הניווט').evaluate().length;
  final show = find.byTooltip('הצג את סרגל הניווט').evaluate().length;
  final indexing = find
      .byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
      )
      .evaluate()
      .length;
  final progress = find.byType(ProgressIndicator).evaluate().length;
  final btn = find.byTooltip(
    hide > 0 ? 'הסתר את סרגל הניווט' : 'הצג את סרגל הניווט',
  );
  if (btn.evaluate().isNotEmpty) {
    final c = tester.getCenter(btn.first);
    final r = rail.evaluate().isEmpty ? null : tester.getRect(rail.first);
    _note(
      '$name: buttonCenter=(${c.dx.toStringAsFixed(1)},${c.dy.toStringAsFixed(1)}) '
      'railCenterX=${r?.center.dx.toStringAsFixed(1)} railTop=${r?.top.toStringAsFixed(1)}',
    );
  }
  _note(
    '$name: railColumns=${rail.evaluate().length} railLabels=$labels '
    'hideBtn=$hide showBtn=$show indexingTexts=$indexing progress=$progress',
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

  testWidgets('nav rail toggle (#6996 item 4)', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    final books = library.getAllBooks();
    final bereshit = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('books ${books.length} bereshit=${bereshit.title}');
    tabs.add(AddTab(TextBookTab(book: bereshit, index: 0)));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 15));

    Future<bool> toggle() async {
      final hide = find.byTooltip('הסתר את סרגל הניווט');
      final show = find.byTooltip('הצג את סרגל הניווט');
      final f = hide.evaluate().isNotEmpty ? hide : show;
      if (f.evaluate().isEmpty) {
        _note('no toggle button (expected on BEFORE)');
        return false;
      }
      await tester.tap(f.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      return true;
    }

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _shot(tester, '${theme}_shown');
      if (await toggle()) {
        await _shot(tester, '${theme}_hidden');
        await toggle();
      }
    }
    // Library screen with the rail hidden (light).
    settings.add(const UpdateDarkMode(false));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    await _shot(tester, 'library_shown');
    if (await toggle()) {
      await _shot(tester, 'library_hidden');
      await toggle();
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
