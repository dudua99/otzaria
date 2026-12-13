DONE

# 7117s — real-app shots for 7117s13 (search scope menu rows)

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
native build (no chroot); Flutter 3.50.1; WPE SDK 2.48.7 (download_verified_wpe_sdk.sh) + lunar libicu72 (pool/main), libavif15 0.11.1-1ubuntu2 and libdav1d6 1.0.0-2 (both under pool/UNIVERSE on old-releases, not pool/main as SHOTS.md says) + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) in /opt/wpe-sdk/lib
Xvfb :99 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8; RUST_BACKTRACE unset; DPR 1; window 1280x800
library: v41-20261126162443 seforim.db (parts + archive sha256 verified); no prebuilt index (the first, failed run started indexing; no indexing text in any shot)
```

## Code
- BEFORE = upstream/dev 6f0668b34
- AFTER = 975df7310 + c4e997ab9 cherry-picked on 6f0668b34 → local a2a173bec, 13eabfd27 (not pushed)

## Method
Search dialog opened through MainWindowScreenState.openSearchDialog(SearchingTab.newSearch) (the app path used by find-ref; tapping the rail label "חיפוש" in the first attempt did not open a dialog with the scope button). Tap on the SearchScopeMenuButton field opens the menu (root view) → shot 1; tap on the checkbox of the "חז\"ל" row → shot 2. Row positions are logged from the 44-px InkWell rows of the menu.

## PNGs (qa-shots/7117-real, 515eb2dcf)
- after_scope_menu_checked.png 1280x800
- after_scope_menu_open.png 1280x800
- before_scope_menu_checked.png 1280x800
- before_scope_menu_open.png 1280x800
- compare_scope_menu_checked.png 2560x800
- compare_scope_menu_open.png 2560x800
compare_* = before | after (+append).

## [SHOTS] log — BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
SearchDialog count=1
SearchScopeMenuButton count=1
open row "נקה הכל": absent
open row "כל הספרים": top=298 h=44 enabled=true check=true
open row "חז"ל": top=415 h=44 enabled=true check=false
open indexing texts: []
ready scope_menu_open window=1280x800
checked row "נקה הכל": top=298 h=44 enabled=true check=-
checked row "כל הספרים": top=342 h=44 enabled=true check=true
checked row "חז"ל": top=459 h=44 enabled=true check=true
checked indexing texts: []
ready scope_menu_checked window=1280x800
finished
10:12:20 watching /tmp/shots_before
10:13:04 captured scope_menu_open wid=8388611 size=1280x800
10:13:10 captured scope_menu_checked wid=8388611 size=1280x800
```

## [SHOTS] log — AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
SearchDialog count=1
SearchScopeMenuButton count=1
open row "נקה הכל": top=298 h=44 enabled=false check=-
open row "כל הספרים": top=342 h=44 enabled=true check=true
open row "חז"ל": top=459 h=44 enabled=true check=false
open indexing texts: []
ready scope_menu_open window=1280x800
checked row "נקה הכל": top=298 h=44 enabled=true check=-
checked row "כל הספרים": top=342 h=44 enabled=true check=true
checked row "חז"ל": top=459 h=44 enabled=true check=true
checked indexing texts: []
ready scope_menu_checked window=1280x800
finished
10:13:14 watching /tmp/shots_after
10:14:51 captured scope_menu_open wid=8388611 size=1280x800
10:14:57 captured scope_menu_checked wid=8388611 size=1280x800
10:15:00 finished
```

## Not as planned
- lunar libavif15/libdav1d6 are under pool/universe (404 under pool/main). The first configure cached WEBKIT_HAS_WPE_PLATFORM_API as false; removed that line from CMakeCache.txt and rebuilt.
- First capture attempt tapped the rail label "חיפוש" — no SearchScopeMenuButton appeared; switched to openSearchDialog.

## Test file (integration_test/shots_7117_test.dart, local only)
```dart
// Local-only helper for the #7117 screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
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
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

Finder _rowOf(String label) => find.ancestor(
      of: find.text(label),
      matching: find.byType(InkWell),
    );

Finder _checkboxOf(String label) =>
    find.descendant(of: _rowOf(label), matching: find.byType(Checkbox));

void _logMenu(WidgetTester tester, String phase) {
  for (final label in ['נקה הכל', 'כל הספרים', 'חז"ל']) {
    // שורת התפריט (גובה 44), ולא תווית הסיכום שבשדה.
    final row = find.byWidgetPredicate(
      (w) =>
          w is InkWell &&
          find
              .descendant(of: find.byWidget(w), matching: find.text(label))
              .evaluate()
              .isNotEmpty,
    ).evaluate().where((e) {
      final box = e.renderObject as RenderBox?;
      return box != null && box.hasSize && box.size.height >= 40 && box.size.height <= 48;
    }).map((e) => find.byWidget(e.widget));
    if (row.isEmpty) {
      _note('$phase row "$label": absent');
      continue;
    }
    final ink = tester.widget<InkWell>(row.first);
    final r = tester.getRect(row.first);
    final cb = find.descendant(of: row.first, matching: find.byType(Checkbox));
    final value = cb.evaluate().isEmpty
        ? '-'
        : tester.widget<Checkbox>(cb.first).value;
    _note('$phase row "$label": top=${r.top.round()} h=${r.height.round()} '
        'enabled=${ink.onTap != null} check=$value');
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

  testWidgets('search scope menu rows (#7117)', timeout: Timeout.none, (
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // דיאלוג החיפוש, במסלול של האפליקציה (MainWindowScreenState.openSearchDialog).
    tester
        .state<MainWindowScreenState>(find.byType(MainWindowScreen))
        .openSearchDialog(SearchingTab.newSearch('חיפוש', ''));
    await _waitUntil(
      tester,
      () => find.byType(SearchScopeMenuButton).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('SearchDialog count=${find.byType(SearchDialog).evaluate().length}');
    final button = find.byType(SearchScopeMenuButton);
    _note('SearchScopeMenuButton count=${button.evaluate().length}');
    await tester.tap(
      find.descendant(of: button.first, matching: find.byType(TextField)),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _logMenu(tester, 'open');
    await _shot(tester, 'scope_menu_open');

    await tester.tap(_checkboxOf('חז"ל').first);
    await _pumpFor(tester, const Duration(seconds: 2));
    _logMenu(tester, 'checked');
    await _shot(tester, 'scope_menu_checked');

    // ניקוי: הורדת הסימון וסגירה.
    await tester.tap(_checkboxOf('חז"ל').first);
    await _pumpFor(tester, const Duration(seconds: 1));
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
