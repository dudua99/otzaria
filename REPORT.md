DONE

# 7251d — real-app shots

Environment: Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), Xvfb 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset, DPR 1, window 1280x800, library v41-20261126162443 (sha256 verified), no prebuilt index (indexing ran in background; no indexing text/progress on screen at capture).
Note: prepare_native_build_dependencies.py now writes a 2-line CMakeCache without CMAKE_INSTALL_PREFIX; appended CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle.

BEFORE = upstream/dev 46dd7454f; AFTER = fix/back-history-bump-same-heading-7251 adbb2b47d.

## PNGs (qa-shots/7251-real 8b8d49bd7)
- before_back_menu.png 1280x800
- after_back_menu.png 1280x800
- compare_back_menu.png 2560x800

## [SHOTS] BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
toc roots: [בראשית@0/L0 children=50]
toc: [פרק א@1/L1, פרק ב@33/L1, פרק ג@59/L1, פרק ד@84/L1, פרק ה@111/L1, פרק ו@144/L1]
chapters a=1 next=33 c=59 e=111
visited 4 (פרק א)
visited 13 (פרק א)
visited 63 (פרק ג)
visited 115 (פרק ה)
back rows: [63 פרק ג, 13 פרק א, 4 פרק א, 0 ]
arrow found=1
menu texts: [פרק ג=1, פרק א=2, פרק א=2, =0]
back_menu indexing texts: [] progress=0
ready back_menu window=1280x800
finished
18:36:04 watching /tmp/shots_before
18:37:03 captured back_menu wid=8388611 size=1280x800
18:37:07 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
toc roots: [בראשית@0/L0 children=50]
toc: [פרק א@1/L1, פרק ב@33/L1, פרק ג@59/L1, פרק ד@84/L1, פרק ה@111/L1, פרק ו@144/L1]
chapters a=1 next=33 c=59 e=111
visited 4 (פרק א)
visited 13 (פרק א)
visited 63 (פרק ג)
visited 115 (פרק ה)
back rows: [63 פרק ג, 13 פרק א, 0 ]
arrow found=1
menu texts: [פרק ג=1, פרק א=1, =0]
back_menu indexing texts: [] progress=0
ready back_menu window=1280x800
finished
18:37:12 watching /tmp/shots_after
18:39:33 captured back_menu wid=8388611 size=1280x800
18:39:37 finished
```
## Test file (local only)
```dart
// Local-only helper for the #7251 screenshots (never committed).

import 'dart:io';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/text/ref_helper.dart';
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
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$name indexing texts: $busy progress=${find.byType(LinearProgressIndicator).evaluate().length}');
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

  testWidgets('previous locations menu (#7251)', timeout: Timeout.none, (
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
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    ctx.read<SettingsBloc>().add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: 0, commentators: const []);
    tabs.add(AddTab(tab));
    await _waitUntil(
      tester,
      () =>
          tab.bloc.state is TextBookLoaded &&
          (tab.bloc.state as TextBookLoaded).tableOfContents.isNotEmpty,
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    final toc = (tab.bloc.state as TextBookLoaded).tableOfContents;
    _note('toc roots: ${[for (final e in toc.take(3)) '${e.text}@${e.index}/L${e.level} children=${e.children.length}']}');
    final flat = flattenToc(toc).where((e) => e.children.isEmpty).toList();
    _note('toc: ${[for (final e in flat.take(6)) '${e.text}@${e.index}/L${e.level}']}');
    final deepest = flat.map((e) => e.level).reduce((x, y) => x > y ? x : y);
    final ch = [for (final e in flat) if (e.level == deepest) e.index];
    final a = ch[0], c = ch[2], e = ch[4];
    _note('chapters a=$a next=${ch[1]} c=$c e=$e');
    String label(int line) => refFromTocList(line, toc);
    // קורא בפרק א, עובר בתוכו, ואז קופץ לפרק ג ולפרק ה.
    for (final line in [a + 3, a + 12, c + 4, e + 4]) {
      await tab.lines.jumpToLine(line);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('visited $line (${label(line)})');
    }
    _note('back rows: ${[for (final r in tab.lines.backHistory.anchors) '${r.line} ${label(r.line)}']}');
    final arrow = find.descendant(
      of: find.byKey(const ValueKey('reader-back-location')),
      matching: find.byIcon(FluentIcons.chevron_down_16_regular),
    );
    _note('arrow found=${arrow.evaluate().length}');
    await tester.tap(arrow.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('menu texts: ${[
      for (final r in tab.lines.backHistory.anchors)
        '${label(r.line)}=${find.text(label(r.line)).evaluate().length}',
    ]}');
    await _shot(tester, 'back_menu');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
