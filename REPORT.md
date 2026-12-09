DONE

# Real-app screenshots for #7013 (feat/gematria-live-value-7013) — Linux

Same environment as prbody/7003s-fix REPORT.md (Ubuntu 24.04, Flutter 3.50.1, native build with WPE SDK 2.48.7 + lunar libs, Xvfb :99 + openbox, he_IL.UTF-8, library v41 DB + index).

## Code
- before ea86a4da06db67a4069b173c30a8f0d9d0a2db33
- after b10b80e248cdd5d93d92bd8afb63a2471a042d64
- Window 1280x800, DPR 1.0, light theme. Gematria settings reset to regular/no kolel. Text typed with enterText (no submit), then submitted with TextInputAction.search.

## [SHOTS] log — before
```
phase=before root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false indexUpdateMode=IndexUpdateMode.off
gematria screen open; fields=1 tabs=1
typed field=L60 T48 R1189 B88 live=- text="שלום"
typed screen texts: [חפש גימטריה..., הזן ערך לחיפוש גימטריה]
pre-shot typed indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready typed window=1280x800 view=1280x800 dpr=1.0
typed2 field=L60 T48 R1189 B88 live=- text="שלום עולם"
typed2 screen texts: [חפש גימטריה..., הזן ערך לחיפוש גימטריה]
pre-shot typed2 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready typed2 window=1280x800 view=1280x800 dpr=1.0
searched field=L60 T48 R1189 B88 live=- text="שלום עולם"
searched screen texts: [חפש גימטריה..., ערך גימטריה, 522, הוגבל ל-100 תוצאות, גימטריה רגילה, 1, בראשית, פרק ב, פסוק ט, 2, בראשית, פרק ב, פסוק כ, 3, בראשית, פרק ג, פסוק ט, 4, בראשית, פרק ג, פסוק כ, 5, בראשית, פרק ד, פסוק ט, 6, בראשית, פרק ד, פסוק כ]
pre-shot searched indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready searched window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
19:01:38 watching /tmp/w/g_before
19:03:11 captured typed wid=8388611 size=1280x800
19:03:14 captured typed2 wid=8388611 size=1280x800
19:03:21 captured searched wid=8388611 size=1280x800
19:03:21 finished
```
## [SHOTS] log — after
```
phase=after root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false indexUpdateMode=IndexUpdateMode.off
gematria screen open; fields=1 tabs=1
typed field=L60 T48 R1189 B88 live="376" L100 T58 R126 B78 text="שלום"
typed screen texts: [חפש גימטריה..., 376, הזן ערך לחיפוש גימטריה]
pre-shot typed indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready typed window=1280x800 view=1280x800 dpr=1.0
typed2 field=L60 T48 R1189 B88 live="522" L100 T58 R127 B78 text="שלום עולם"
typed2 screen texts: [חפש גימטריה..., 522, הזן ערך לחיפוש גימטריה]
pre-shot typed2 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready typed2 window=1280x800 view=1280x800 dpr=1.0
searched field=L60 T48 R1189 B88 live="522" L100 T58 R127 B78 text="שלום עולם"
searched screen texts: [חפש גימטריה..., 522, ערך גימטריה, 522, הוגבל ל-100 תוצאות, גימטריה רגילה, 1, בראשית, פרק ב, פסוק ט, 2, בראשית, פרק ב, פסוק כ, 3, בראשית, פרק ג, פסוק ט, 4, בראשית, פרק ג, פסוק כ, 5, בראשית, פרק ד, פסוק ט, 6, בראשית, פרק ד, פסוק כ]
pre-shot searched indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready searched window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
19:03:23 watching /tmp/w/g_after
19:04:50 captured typed wid=8388611 size=1280x800
19:04:53 captured typed2 wid=8388611 size=1280x800
19:05:00 captured searched wid=8388611 size=1280x800
19:05:01 finished
```
## PNGs (qa-shots/7013-real e9bc90ba15fda1a8cd97f0dafd3b526c37032bdd)
```
after_searched.png 1280x800
after_typed.png 1280x800
after_typed2.png 1280x800
before_searched.png 1280x800
before_typed.png 1280x800
before_typed2.png 1280x800
field_typed2_before_after.png 1200x152
field_typed_before_after.png 1200x152
```
field_*_before_after.png = crop 1200x70+40+33 of before (top) and after (bottom), -append.

## Test file (local only, never committed)
```dart
// Local-only helper for the #7013 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_7013_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tools/gematria/gematria_search_screen.dart';
import 'package:flutter/services.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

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

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog =
      find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}


String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

List<String> _screenTexts() {
  final s = find.byType(GematriaSearchScreen);
  if (s.evaluate().isEmpty) return const ['<no GematriaSearchScreen>'];
  final out = <String>[];
  for (final e in find
      .descendant(of: s.first, matching: find.byType(Text))
      .evaluate()) {
    final t = ((e.widget as Text).data ?? '').trim();
    if (_letters.hasMatch(t)) out.add(t);
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('gematria live value (#7013) $_phase', timeout: Timeout.none, (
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
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    var nav = _navLabels();
    _note('nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('forced language he; nav rail labels: ${_navLabels()}');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await Settings.setValue<bool>('key-gematria-use-small', false);
    await Settings.setValue<bool>('key-gematria-use-final-letters', false);
    await Settings.setValue<bool>('key-gematria-use-with-kolel', false);
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; dark=${settings.state.isDarkMode} '
        'indexUpdateMode=${IndexUpdateMode.readStored()}');

    tabs.add(AddTab(ToolTab(toolId: 'builtin.gematria', title: 'גימטריה')));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => find.byType(GematriaSearchScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    final field = find.descendant(
      of: find.byType(GematriaSearchScreen),
      matching: find.byType(TextField),
    );
    _note('gematria screen open; fields=${field.evaluate().length} tabs=${tabs.state.tabs.length}');

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      final view = tester.view;
      final live = find.byKey(const ValueKey('gematria-live-value'));
      _note('$name field=${_r(tester.getRect(field.first))} '
          'live=${live.evaluate().isEmpty ? '-' : '"${(tester.widget(live) as Text).data}" ${_r(tester.getRect(live))}'} '
          'text="${tester.widget<TextField>(field.first).controller!.text}"');
      _note('$name screen texts: ${_screenTexts()}');
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note(
        'ready $name window=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
      );
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    // Typed, not submitted.
    await tester.enterText(field.first, 'שלום');
    await shot('typed');
    await tester.enterText(field.first, 'שלום עולם');
    await shot('typed2');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await _waitUntil(
      tester,
      () => find.text('ערך גימטריה').evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    await shot('searched');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
