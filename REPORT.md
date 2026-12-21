DONE

# Real-app shots 7847 (hide 'פתח כרטיסיית מפרשים' in a book with no commentaries)

Env: Ubuntu 24.04 native (no chroot), Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git, rustc 1.97.0 (+1.99.0 for super_native_extensions), WPE runtime SDK 2.48.7 (sha ca7e706c…4bcaf verified, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; he_IL.UTF-8; Xvfb :99 1920x1080 + openbox; window 1280x800 at (0,0), DPR 1.0. RUST_BACKTRACE unset.
Library v41-20261126162443: DB parts 9ab3a8f4…/ae0cd413…, whole f768b8f8… verified; index parts 7420c6d0…/bcaaf635…, whole 2f5dbbec… verified, extracted to ~/.local/share/otzaria/index.
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/hide-open-commentators-tab-7847 @ 16edfcc33c0792680019ec47af318cc346586305 (child of the same dev; no cherry-pick needed). No app code changed for the shots.
Books: יסוד היראה (id 3746 — no row in link as source or target, 0 commentators) and בראשית (id 1, 115 commentators). Each opened at index 0, then the view-mode dropdown (tooltip 'בחר תצוגה', in the bar at 1280 px) tapped.

## Result
- nocomm_menu: BEFORE entry 'פתח כרטיסיית מפרשים' shown=1, AFTER shown=0. Pixel difference only in a 232x168 box at +180+91 (the menu).
- withcomm_menu: shown=1 in both; compare -metric AE = 0 (identical).
- No 'אינדוקס' text and no progress indicator in any shot; nav labels Hebrew; no FLUTTER ERROR lines.

Note: a first BEFORE run without the index showed the indexing toast; the index was installed and BOTH phases re-run; only the final runs are used.

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nocomm: book "יסוד היראה" id=3746
nocomm: loaded commentatorsLoaded=true available=0 split=true pageShape=false
nocomm: view-mode button in bar=1
nocomm_menu: open-tab entry shown=1
nocomm_menu: menu has תצוגת טורים=true מפרשים בצד=true מפרשים מתחת=true
nocomm_menu: indexing=[] progress=0
nocomm_menu: nav labels [ספרייה, איתור, עיון, חיפוש, הגדרות]
ready nocomm_menu window=1280x800
withcomm: book "בראשית" id=1
withcomm: loaded commentatorsLoaded=true available=115 split=true pageShape=false
withcomm: view-mode button in bar=1
withcomm_menu: open-tab entry shown=1
withcomm_menu: menu has תצוגת טורים=true מפרשים בצד=true מפרשים מתחת=true
withcomm_menu: indexing=[] progress=0
withcomm_menu: nav labels [ספרייה, איתור, עיון, חיפוש, הגדרות]
ready withcomm_menu window=1280x800
finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nocomm: book "יסוד היראה" id=3746
nocomm: loaded commentatorsLoaded=true available=0 split=true pageShape=false
nocomm: view-mode button in bar=1
nocomm_menu: open-tab entry shown=0
nocomm_menu: menu has תצוגת טורים=true מפרשים בצד=true מפרשים מתחת=true
nocomm_menu: indexing=[] progress=0
nocomm_menu: nav labels [ספרייה, איתור, עיון, חיפוש, הגדרות]
ready nocomm_menu window=1280x800
withcomm: book "בראשית" id=1
withcomm: loaded commentatorsLoaded=true available=115 split=true pageShape=false
withcomm: view-mode button in bar=1
withcomm_menu: open-tab entry shown=1
withcomm_menu: menu has תצוגת טורים=true מפרשים בצד=true מפרשים מתחת=true
withcomm_menu: indexing=[] progress=0
withcomm_menu: nav labels [ספרייה, איתור, עיון, חיפוש, הגדרות]
ready withcomm_menu window=1280x800
finished
```
## watch.log
```
16:36:10 watching /tmp/shots_before
16:37:33 captured nocomm_menu wid=8388611 size=1280x800
16:37:46 captured withcomm_menu wid=8388611 size=1280x800
16:37:50 finished
16:37:53 watching /tmp/shots_after
16:39:09 captured nocomm_menu wid=8388611 size=1280x800
16:39:23 captured withcomm_menu wid=8388611 size=1280x800
16:39:27 finished
```
## PNGs (qa-shots/7847-real @ 69e2de71b23708532f6901b842c778fe6e81f53c)
```
after_nocomm_menu.png 1280x800 139775BB
after_withcomm_menu.png 1280x800 158952BB
before_nocomm_menu.png 1280x800 142592BB
before_withcomm_menu.png 1280x800 158952BB
nocomm_menu_before_after_crop.png 660x230 17259BB
```
nocomm_menu_before_after_crop.png = crop 320x230+150+70 of before (left) and after (right).

## Harness (integration_test/shots_7847_test.dart, local only; run: flutter test integration_test/shots_7847_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=NOCOMM_TITLE='יסוד היראה' --dart-define=WITHCOMM_TITLE='בראשית')
```dart
// Local-only helper for the #7847 screenshots (never committed).
import 'dart:io';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _noCommTitle = String.fromEnvironment('NOCOMM_TITLE');
const _withCommTitle = String.fromEnvironment('WITHCOMM_TITLE');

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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$name: open-tab entry shown='
      '${find.text('פתח כרטיסיית מפרשים').evaluate().length}');
  _note('$name: menu has תצוגת טורים=${texts.contains('תצוגת טורים')} '
      'מפרשים בצד=${texts.contains('מפרשים בצד')} מפרשים מתחת=${texts.contains('מפרשים מתחת')}');
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'progress=${find.byType(LinearProgressIndicator).evaluate().length}');
  _note('$name: nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'הגדרות', 'Library', 'Search'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('open commentators tab entry (#7847)', timeout: Timeout.none, (tester) async {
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
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final library = await DataRepository.instance.library;
    for (final (name, title) in [
      ('nocomm', _noCommTitle),
      ('withcomm', _withCommTitle),
    ]) {
      final book = library.getAllBooks().whereType<TextBook>().firstWhere(
        (b) => b.title == title,
      );
      _note('$name: book "${book.title}" id=${book.id}');
      final tab = TextBookTab(book: book, index: 0);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      for (var i = 0; i < 80; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 500));
        final s = tab.bloc.state;
        if (s is TextBookLoaded && s.commentatorsLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      final s = tab.bloc.state;
      if (s is TextBookLoaded) {
        _note('$name: loaded commentatorsLoaded=${s.commentatorsLoaded} '
            'available=${s.availableCommentators.length} '
            'split=${s.showSplitView} pageShape=${s.showPageShapeView}');
      } else {
        _note('$name: state=${s.runtimeType}');
      }
      final viewMenu = find.byTooltip('בחר תצוגה');
      _note('$name: view-mode button in bar=${viewMenu.evaluate().length}');
      if (viewMenu.evaluate().isNotEmpty) {
        await tester.tap(viewMenu.first);
      } else {
        await tester.tap(find.byIcon(FluentIcons.more_vertical_24_regular).first);
        await _pumpFor(tester, const Duration(seconds: 1));
        final sub = find.textContaining('מפרשים');
        _note('$name: overflow entries with מפרשים=${sub.evaluate().map((e) => (e.widget as Text).data).toList()}');
        await tester.tap(sub.last);
      }
      await _pumpFor(tester, const Duration(seconds: 1));
      await _shot(tester, '${name}_menu');
      for (var i = 0; i < 3; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
