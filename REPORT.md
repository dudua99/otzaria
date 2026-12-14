DONE

# 7053r — real-app shots

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
native build (no chroot); Flutter 3.50.1; WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) in /opt/wpe-sdk/lib
Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset; DPR 1; window 1280x800 and 760x800
library v41-20261126162443 seforim.db (sha256 verified); no prebuilt index
personal folder /root/shots/personal (one .txt), set via key-custom-folders (display mode) + LoadCustomFolders
```

## Code
- BEFORE = upstream/dev aa2dcb38d
- AFTER = feat/rescan-in-add-folder-row-7053 b6351a194 (on aa2dcb38d)

## Method
Settings opened via NavigationBloc NavigateToScreen(Screen.settings) (tapping the rail label hit the library browser), tab "ספרייה", scroll until CustomFoldersPanel is built, ensureVisible. The "אינדוקס" texts in the log are labels of the indexing settings card on the same tab, not toasts.

## PNGs (qa-shots/7053r-real, 1e9424923)
- after_panel_dark_1280.png 1280x800
- after_panel_dark_760.png 760x800
- after_panel_light_1280.png 1280x800
- after_panel_light_1280_expanded.png 1280x800
- after_panel_light_760.png 760x800
- before_panel_dark_1280.png 1280x800
- before_panel_dark_760.png 760x800
- before_panel_light_1280.png 1280x800
- before_panel_light_1280_expanded.png 1280x800
- before_panel_light_760.png 760x800
- compare_panel_dark_1280.png 2560x800
- compare_panel_dark_760.png 1520x800
- compare_panel_light_1280.png 2560x800
- compare_panel_light_1280_expanded.png 2560x800
- compare_panel_light_760.png 1520x800

## [SHOTS] log — BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
settings texts: [מראה=1, כתב=1, ספרייה=3, מערכת=1, ספרים אישיים=1]
panel found=1
panel_light_1280 panel=1 rescan=0 rescanInAddFolderRow=0 folderRowVisible=0 info=0
panel_light_1280 add-folder row rect=Rect.fromLTRB(67.5, 310.1, 927.5, 374.1)
panel_light_1280  Text at Offset(275.5, 321.8) size=Size(600.0, 24.0)
panel_light_1280  Text at Offset(147.5, 332.1) size=Size(74.0, 20.0)
panel_light_1280 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_1280 window=1280x800
panel_light_760 panel=1 rescan=0 rescanInAddFolderRow=0 folderRowVisible=0 info=0
panel_light_760 add-folder row rect=Rect.fromLTRB(16.0, 322.9, 459.0, 386.9)
panel_light_760  Text at Offset(224.0, 334.6) size=Size(183.0, 24.0)
panel_light_760  Text at Offset(96.0, 344.9) size=Size(74.0, 20.0)
panel_light_760 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_760 window=760x800
panel_dark_1280 panel=1 rescan=0 rescanInAddFolderRow=0 folderRowVisible=0 info=0
panel_dark_1280 add-folder row rect=Rect.fromLTRB(67.5, 310.1, 927.5, 374.1)
panel_dark_1280  Text at Offset(275.5, 321.8) size=Size(600.0, 24.0)
panel_dark_1280  Text at Offset(147.5, 332.1) size=Size(74.0, 20.0)
panel_dark_1280 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_dark_1280 window=1280x800
panel_dark_760 panel=1 rescan=0 rescanInAddFolderRow=0 folderRowVisible=0 info=0
panel_dark_760 add-folder row rect=Rect.fromLTRB(16.0, 322.9, 459.0, 386.9)
panel_dark_760  Text at Offset(224.0, 334.6) size=Size(183.0, 24.0)
panel_dark_760  Text at Offset(96.0, 344.9) size=Size(74.0, 20.0)
panel_dark_760 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_dark_760 window=760x800
panel_light_1280_expanded panel=1 rescan=1 rescanInAddFolderRow=0 folderRowVisible=0 info=1
panel_light_1280_expanded add-folder row rect=Rect.fromLTRB(67.5, 270.3, 927.5, 334.3)
panel_light_1280_expanded  RawTooltip at Offset(839.5, 424.3) size=Size(32.0, 32.0)
panel_light_1280_expanded  Text at Offset(275.5, 282.0) size=Size(600.0, 24.0)
panel_light_1280_expanded  Text at Offset(147.5, 292.3) size=Size(74.0, 20.0)
panel_light_1280_expanded indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_1280_expanded window=1280x800
finished
08:20:56 watching /tmp/shots_before
08:21:50 captured panel_light_1280 wid=8388611 size=
08:21:50 captured panel_light_1280 wid=8388611 size=1280x800
08:21:57 captured panel_light_760 wid=8388611 size=
08:21:57 captured panel_light_760 wid=8388611 size=760x800
08:21:58 captured panel_light_760 wid=8388611 size=760x800
08:22:07 captured panel_dark_1280 wid=8388611 size=
08:22:07 captured panel_dark_1280 wid=8388611 size=1280x800
08:22:15 captured panel_dark_760 wid=8388611 size=
08:22:15 captured panel_dark_760 wid=8388611 size=760x800
08:22:27 captured panel_light_1280_expanded wid=8388611 size=1280x800
08:22:27 finished
```

## [SHOTS] log — AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
settings texts: [מראה=1, כתב=1, ספרייה=3, מערכת=1, ספרים אישיים=1]
panel found=1
panel_light_1280 panel=1 rescan=1 rescanInAddFolderRow=1 folderRowVisible=0 info=0
panel_light_1280 add-folder row rect=Rect.fromLTRB(67.5, 310.1, 927.5, 374.1)
panel_light_1280  RawTooltip at Offset(271.5, 326.1) size=Size(32.0, 32.0)
panel_light_1280  Text at Offset(315.5, 321.8) size=Size(560.0, 24.0)
panel_light_1280  Text at Offset(147.5, 332.1) size=Size(74.0, 20.0)
panel_light_1280 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_1280 window=1280x800
panel_light_760 panel=1 rescan=1 rescanInAddFolderRow=1 folderRowVisible=0 info=0
panel_light_760 add-folder row rect=Rect.fromLTRB(16.0, 322.9, 459.0, 386.9)
panel_light_760  RawTooltip at Offset(220.0, 338.9) size=Size(32.0, 32.0)
panel_light_760  Text at Offset(264.0, 334.6) size=Size(143.0, 24.0)
panel_light_760  Text at Offset(96.0, 344.9) size=Size(74.0, 20.0)
panel_light_760 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_760 window=760x800
panel_dark_1280 panel=1 rescan=1 rescanInAddFolderRow=1 folderRowVisible=0 info=0
panel_dark_1280 add-folder row rect=Rect.fromLTRB(67.5, 310.1, 927.5, 374.1)
panel_dark_1280  RawTooltip at Offset(271.5, 326.1) size=Size(32.0, 32.0)
panel_dark_1280  Text at Offset(315.5, 321.8) size=Size(560.0, 24.0)
panel_dark_1280  Text at Offset(147.5, 332.1) size=Size(74.0, 20.0)
panel_dark_1280 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_dark_1280 window=1280x800
panel_dark_760 panel=1 rescan=1 rescanInAddFolderRow=1 folderRowVisible=0 info=0
panel_dark_760 add-folder row rect=Rect.fromLTRB(16.0, 322.9, 459.0, 386.9)
panel_dark_760  RawTooltip at Offset(220.0, 338.9) size=Size(32.0, 32.0)
panel_dark_760  Text at Offset(264.0, 334.6) size=Size(143.0, 24.0)
panel_dark_760  Text at Offset(96.0, 344.9) size=Size(74.0, 20.0)
panel_dark_760 indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_dark_760 window=760x800
panel_light_1280_expanded panel=1 rescan=1 rescanInAddFolderRow=1 folderRowVisible=0 info=1
panel_light_1280_expanded add-folder row rect=Rect.fromLTRB(67.5, 270.3, 927.5, 334.3)
panel_light_1280_expanded  RawTooltip at Offset(271.5, 286.3) size=Size(32.0, 32.0)
panel_light_1280_expanded  Text at Offset(315.5, 282.0) size=Size(560.0, 24.0)
panel_light_1280_expanded  Text at Offset(147.5, 292.3) size=Size(74.0, 20.0)
panel_light_1280_expanded indexing texts: [אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס]
ready panel_light_1280_expanded window=1280x800
finished
08:22:32 watching /tmp/shots_after
08:24:20 captured panel_light_1280 wid=8388611 size=1280x800
08:24:28 captured panel_light_760 wid=8388611 size=760x800
08:24:38 captured panel_dark_1280 wid=8388611 size=1280x800
08:24:45 captured panel_dark_760 wid=8388611 size=760x800
08:24:57 captured panel_light_1280_expanded wid=8388611 size=1280x800
08:24:58 finished
```

## Not as planned
- First runs: custom_folders_event.dart is a part file (import removed); rail tap on "הגדרות" did not open settings → NavigationBloc; the panel is lazily built → drag-scroll loop. Leftover watchers from failed runs caused duplicate "captured" lines in the BEFORE watch.log (same file overwritten).

## Test file (integration_test/shots_7053_test.dart, local only)
```dart
// Local-only helper for the #7053 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/panels/custom_folders_panel.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/settings/widgets/expandable_settings_tile.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _folder = '/root/shots/personal';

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

void _logPanel(WidgetTester tester, String phase) {
  final header = find.descendant(
    of: find.byType(CustomFoldersPanel),
    matching: find.byType(ExpandableSettingsTile),
  );
  final rescan = find.byTooltip('סרוק מחדש תיקיות אישיות');
  final inHeader = find.descendant(
    of: header,
    matching: find.byTooltip('סרוק מחדש תיקיות אישיות'),
  );
  _note(
    '$phase panel=${find.byType(CustomFoldersPanel).evaluate().length} '
    'rescan=${rescan.evaluate().length} rescanInAddFolderRow=${inHeader.evaluate().length} '
    'folderRowVisible=${find.text(_folder).evaluate().length} '
    'info=${find.byTooltip('מידע נוסף').evaluate().length}',
  );
  if (header.evaluate().isNotEmpty) {
    _note('$phase add-folder row rect=${tester.getRect(header.first)}');
  }
  for (final f in [rescan, find.text('הוסף תיקייה')]) {
    for (final e in f.evaluate()) {
      final box = e.renderObject as RenderBox?;
      if (box == null || !box.hasSize) continue;
      _note('$phase  ${e.widget.runtimeType} at ${box.localToGlobal(Offset.zero)} size=${box.size}');
    }
  }
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$phase indexing texts: $busy');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('personal books rescan button (#7053)', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keyCustomFolders,
      '[{"path":"$_folder","addToDatabase":false,"addedAt":"2026-12-01T00:00:00.000"}]',
    );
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    // לשונית "ספרייה" של מסך ההגדרות (האחרונה; הראשונה היא בסרגל הניווט).
    await tester.tap(find.text('ספרייה').last);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('settings texts: ${[
      for (final l in ['מראה', 'כתב', 'ספרייה', 'מערכת', 'ספרים אישיים'])
        '$l=${find.text(l).evaluate().length}',
    ]}');
    for (var i = 0; i < 40; i++) {
      if (find.byType(CustomFoldersPanel).evaluate().isNotEmpty) break;
      await tester.dragFrom(const Offset(500, 500), const Offset(0, -250));
      await _pumpFor(tester, const Duration(milliseconds: 600));
    }
    _note('panel found=${find.byType(CustomFoldersPanel).evaluate().length}');
    tester
        .element(find.byType(CustomFoldersPanel))
        .read<CustomFoldersBloc>()
        .add(const LoadCustomFolders());
    await _pumpFor(tester, const Duration(seconds: 3));

    Future<void> showPanel() async {
      await Scrollable.ensureVisible(
        tester.element(find.byType(CustomFoldersPanel)),
        alignment: 0.2,
      );
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    for (final dark in [false, true]) {
      ctx.read<SettingsBloc>().add(
        UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      for (final width in [1280.0, 760.0]) {
        await windowManager.setSize(Size(width, 800));
        await _pumpFor(tester, const Duration(seconds: 2));
        await showPanel();
        final name = 'panel_${dark ? 'dark' : 'light'}_${width.round()}';
        _logPanel(tester, name);
        await _shot(tester, name);
      }
    }
    ctx.read<SettingsBloc>().add(const UpdateThemeMode(ThemeMode.light));
    await windowManager.setSize(const Size(1280, 800));
    await _pumpFor(tester, const Duration(seconds: 2));
    await showPanel();
    // הענף הפתוח (מה שעד עכשיו היה צריך כדי להגיע לכפתור).
    await tester.tap(
      find.descendant(
        of: find.byType(CustomFoldersPanel),
        matching: find.byType(ExpandableSettingsTile),
      ).first,
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    await showPanel();
    _logPanel(tester, 'panel_light_1280_expanded');
    await _shot(tester, 'panel_light_1280_expanded');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
