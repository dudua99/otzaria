DONE

# Real-app shots 7923 (personal folder scan errors)

Env: as prbody/7074i-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7, he_IL, Xvfb + openbox, 1280x800, library v41 DB).
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434; AFTER = fix/group-import-errors-7923 @ f8e49134cd4d3c2d6a82c57e352df8d294e60824.
Flow: AddCustomFolder($HOME/shots7923/ספרים אישיים) with א.txt, ב.txt, כותרות.csv (90 rows for missing 'נתיבות שלום'), then F5 in the library (ShortcutValidator.refreshBookKey → _refreshWithPersonalFolders, same as the 'טעינה מחדש' button which only appears with a HebrewBooks path), shot right after the error snack appears and 8 s later.
BEFORE run 1 failed (no 'טעינה מחדש' button without HebrewBooks path) — no shots; run 2 used F5 and took both shots, then the harness tapped the first 'סגור' tooltip = the window close button, which closed the app ('did not complete'); harness fixed for AFTER (tap removed).

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
folder added: error=null lines
focus: FocusNode#6b73a([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS)
errors_shown: errorTexts(1)=[שגיאות בסריקת התיקיות האישיות: ⏎ כותרות.csv שורה 3: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 4: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 5: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 6: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 7: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 8: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 9: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 10: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 11: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ כותרות.csv שורה 12: הספר "נתיבות שלום" לא נמצא בספרייה האישית ⏎ ועוד 80…]
errors_shown: closeButton=1
ready errors_shown window=1280x800
errors_after_8s: errorTexts(0)=[]
errors_after_8s: closeButton=1
ready errors_after_8s window=1280x800
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
folder added: error=null lines
focus: FocusNode#ff01f([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS)
errors_shown: errorTexts(1)=[שגיאות בסריקת התיקיות האישיות: ⏎ כותרות.csv: הספר "נתיבות שלום" לא נמצא בספרייה האישית — 90 כותרות לא נקלטו]
errors_shown: closeTooltips=2 (1 = window close button in the title bar)
ready errors_shown window=1280x800
errors_after_8s: errorTexts(1)=[שגיאות בסריקת התיקיות האישיות: ⏎ כותרות.csv: הספר "נתיבות שלום" לא נמצא בספרייה האישית — 90 כותרות לא נקלטו]
errors_after_8s: closeTooltips=2 (1 = window close button in the title bar)
ready errors_after_8s window=1280x800
finished
```
## watch.log
```
13:02:09 watching /tmp/w/shots/before7923
13:02:58 captured errors_shown wid=8388611 size=1280x800
13:03:07 captured errors_after_8s wid=8388611 size=1280x800
13:03:08 finished
13:07:00 watching /tmp/w/shots/after7923
13:08:58 captured errors_shown wid=8388611 size=1280x800
13:09:06 captured errors_after_8s wid=8388611 size=1280x800
13:09:10 finished
```
## PNGs (qa-shots/7923-real @ 06558d64f4a686bca0e6448c2439805855cbc468)
```
after_errors_after_8s.png 1280x800 101047B
after_errors_shown.png 1280x800 101047B
before_errors_after_8s.png 1280x800 90436B
before_errors_shown.png 1280x800 154299B
```
## Harness (integration_test/shots_7923_test.dart, local only; AFTER version)
```dart
// Local-only helper for the #7923 screenshots (never committed).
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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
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


List<String> _errorTexts() => [
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').contains('לא נמצא') ||
        ((e.widget as Text).data ?? '').contains('שגיאות'))
      (e.widget as Text).data!,
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('שגיאות בסריקת'))
      (e.widget as RichText).text.toPlainText(),
];

Future<void> _shot(WidgetTester tester, String name) async {
  final errs = _errorTexts().toSet().toList();
  _note('$name: errorTexts(${errs.length})=${errs.map((t) => t.replaceAll('\n', ' ⏎ ')).toList()}');
  _note('$name: closeTooltips=${find.byTooltip('סגור').evaluate().length} (1 = window close button in the title bar)');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('scan errors (#7923)', timeout: Timeout.none, (tester) async {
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
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));

    // The reporter's shape: two books + כותרות.csv with 90 headings of a book
    // that is not in the personal library.
    final folder = Directory('$home/shots7923/ספרים אישיים');
    if (folder.existsSync()) folder.deleteSync(recursive: true);
    folder.createSync(recursive: true);
    File('${folder.path}/א.txt').writeAsStringSync('שורה ראשונה\nשורה שנייה');
    File('${folder.path}/ב.txt').writeAsStringSync('שורה ראשונה\nשורה שנייה');
    File('${folder.path}/כותרות.csv').writeAsStringSync([
      'ספר,כותרת,שורה',
      'א,ראשון,1',
      for (var i = 1; i <= 90; i++) 'נתיבות שלום,כותרת $i,$i',
      'ב,שני,2',
    ].join('\n'));
    final folders = ctx.read<CustomFoldersBloc>();
    folders.add(AddCustomFolder(folder.path));
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(tester, () => !folders.state.isSyncing);
    _note('folder added: error=${folders.state.error?.split('\n').length} lines');
    await _pumpFor(tester, const Duration(seconds: 6));
    // F5 = "טעינה מחדש" של הספרייה (ShortcutValidator.refreshBookKey), אותו
    // _refreshWithPersonalFolders של כפתור הטעינה מחדש.
    _note('focus: ${FocusManager.instance.primaryFocus}');
    await tester.sendKeyEvent(LogicalKeyboardKey.f5);
    // The scan runs; wait for the error snack.
    await _waitUntil(
      tester,
      () => _errorTexts().any((t) => t.contains('שגיאות בסריקת')),
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(milliseconds: 800));
    await _shot(tester, 'errors_shown');
    await _pumpFor(tester, const Duration(seconds: 8));
    await _shot(tester, 'errors_after_8s');
    // Clean up: remove the folder from the app settings again.
    final added = folders.state.folders.where((f) => f.path == folder.path);
    for (final f in added) {
      folders.add(RemoveCustomFolder(f, deleteFromDb: true));
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
