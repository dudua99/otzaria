DONE

# Real-app shots for 6996v4 (nav rail toggle)

- Environment: Ubuntu 24.04.5 LTS, native (no chroot), 4 CPUs; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5)
- Xvfb :99 1920x1080x24 + openbox, LANG=he_IL.UTF-8; window 1536x864, DPR 1
- Library: SeforimLibrary v41-20261126162443 (seforim-schema7.db, sha256 of parts verified), no search index (BEFORE shows the indexing toast; AFTER did not)
- BEFORE = upstream/dev 2e0e32d56117c40462dad7cb05f9b8863308c8c1
- AFTER = 04dc8ef8e + 3cedc5d51 cherry-picked onto it (local efbbb3775)
- Images: qa-shots/6996v4-real @ f1c5e7f7c

## PNGs
```
after_dark_hidden.png 1536x864
after_dark_shown.png 1536x864
after_library_hidden.png 1536x864
after_library_shown.png 1536x864
after_light_hidden.png 1536x864
after_light_shown.png 1536x864
before_dark_shown.png 1536x864
before_library_shown.png 1536x864
before_light_shown.png 1536x864
sbs_light_before_vs_hidden.png 3072x864
```
## BEFORE log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 bereshit=בראשית
light_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=0 showBtn=0 indexingTexts=2 progress=0
ready light_shown window=1536x864
no toggle button (expected on BEFORE)
dark_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=0 showBtn=0 indexingTexts=2 progress=0
ready dark_shown window=1536x864
no toggle button (expected on BEFORE)
library_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=0 showBtn=0 indexingTexts=2 progress=0
ready library_shown window=1536x864
no toggle button (expected on BEFORE)
finished
```
## AFTER log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 bereshit=בראשית
light_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=0 progress=0
ready light_shown window=1536x864
light_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=0 progress=0
ready light_hidden window=1536x864
dark_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=0 progress=0
ready dark_shown window=1536x864
dark_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=0 progress=0
ready dark_hidden window=1536x864
library_shown: railColumns=1 railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] hideBtn=1 showBtn=0 indexingTexts=0 progress=0
ready library_shown window=1536x864
library_hidden: railColumns=0 railLabels=[] hideBtn=0 showBtn=1 indexingTexts=0 progress=0
ready library_hidden window=1536x864
finished
```
## watch.log
```
06:23:40 watching /tmp/shots_before
06:26:30 captured light_shown wid=8388611 size=1536x864
06:26:37 captured dark_shown wid=8388611 size=1536x864
06:26:44 captured library_shown wid=8388611 size=1536x864
06:26:44 finished
06:26:49 watching /tmp/shots_after
06:28:43 captured light_shown wid=8388611 size=1536x864
06:28:49 captured light_hidden wid=8388611 size=1536x864
06:28:58 captured dark_shown wid=8388611 size=1536x864
06:29:04 captured dark_hidden wid=8388611 size=1536x864
06:29:13 captured library_shown wid=8388611 size=1536x864
06:29:18 captured library_hidden wid=8388611 size=1536x864
06:29:21 finished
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

void _state(String name) {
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
  _note(
    '$name: railColumns=${rail.evaluate().length} railLabels=$labels '
    'hideBtn=$hide showBtn=$show indexingTexts=$indexing progress=$progress',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(name);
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
