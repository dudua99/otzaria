DONE

# 7282d — real-app shots

Environment: same as prbody/7251d-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs, Xvfb 1920x1080 + openbox, he_IL.UTF-8, DPR 1, window 1280x800, library v41-20261126162443).
BEFORE = upstream/dev 46dd7454f; AFTER = 825d91535 (fix commit; the later 03e4cdd54 only changes the 'כותרות' tab).

## PNGs (qa-shots/7282-real 82e148b5e)
- after_nav_after_tap.png 1280x800
- after_nav_open_row.png 1280x800
- before_nav_after_tap.png 1280x800
- before_nav_open_row.png 1280x800
- compare_nav_after_tap.png 2560x800
- compare_nav_open_row.png 2560x800

## [SHOTS] BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
בראשית רבה roots=1 level1=100 parents=100
book=בראשית רבה A=פרק א@1 B=פרק ב@17
nav tab found=1
rows: פרק א[open] A found=1
B row found=1
before tap rows: פרק א[closed], פרק ב[open], פרק ג[open] line=3
nav_open_row indexing texts: [] progress=0
ready nav_open_row window=1280x800
after tap rows: פרק א[closed], פרק ב[open]*, פרק ג[open] line=17 B.index=17
nav_after_tap indexing texts: [] progress=0
ready nav_after_tap window=1280x800
finished
19:18:35 watching /tmp/shots_before7282
19:19:36 captured nav_open_row wid=8388611 size=1280x800
19:19:43 captured nav_after_tap wid=8388611 size=1280x800
19:19:46 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
בראשית רבה roots=1 level1=100 parents=100
book=בראשית רבה A=פרק א@1 B=פרק ב@17
nav tab found=1
rows: פרק א[open] A found=1
B row found=1
before tap rows: פרק א[closed], פרק ב[open], פרק ג[open] line=3
nav_open_row indexing texts: [] progress=0
ready nav_open_row window=1280x800
after tap rows: פרק א[closed], פרק ב[closed]*, פרק ג[open], פרק ד[open] line=17 B.index=17
nav_after_tap indexing texts: [] progress=0
ready nav_after_tap window=1280x800
finished
19:20:00 watching /tmp/shots_after7282
19:22:31 captured nav_open_row wid=8388611 size=1280x800
19:22:37 captured nav_after_tap wid=8388611 size=1280x800
19:22:40 finished
```
## Test file (local only)
```dart
// Local-only helper for the #7282 screenshots (never committed).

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/misc/expanding_chevron.dart';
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

  testWidgets('previous locations menu (#7282)', timeout: Timeout.none, (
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

    final all = library.getAllBooks().whereType<TextBook>().toList();
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    TextBookTab? tab;
    TocEntry? a, b;
    for (final title in [
      'בראשית רבה',
      'ברכות',
      'זוהר',
      'אמונות ודעות',
      'חובות הלבבות',
      'אורחות צדיקים',
    ]) {
      final book = all.where((x) => x.title == title).firstOrNull;
      if (book == null) {
        _note('no book $title');
        continue;
      }
      final t = TextBookTab(book: book, index: 0, commentators: const []);
      tabs.add(AddTab(t));
      await _waitUntil(
        tester,
        () =>
            t.bloc.state is TextBookLoaded &&
            (t.bloc.state as TextBookLoaded).tableOfContents.isNotEmpty,
        timeout: const Duration(seconds: 60),
      );
      final toc = (t.bloc.state as TextBookLoaded).tableOfContents;
      final level1 = toc.length == 1 ? toc.first.children : toc;
      final parents = level1.where((e) => e.children.length >= 2).toList();
      _note('$title roots=${toc.length} level1=${level1.length} parents=${parents.length}');
      if (parents.length >= 2) {
        tab = t;
        a = parents[0];
        b = parents[1];
        break;
      }
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('book=${tab?.book.title} A=${a?.text}@${a?.index} B=${b?.text}@${b?.index}');
    // קוראים בתוך A, ופותחים את חלונית הניווט.
    await tab!.lines.jumpToLine(a!.children[1].index);
    await _pumpFor(tester, const Duration(seconds: 3));
    tab.bloc.add(const ToggleLeftPane(true));
    await _pumpFor(tester, const Duration(seconds: 3));
    final navTab = find.text('ניווט');
    _note('nav tab found=${navTab.evaluate().length}');
    if (navTab.evaluate().isNotEmpty) {
      await tester.tap(navTab.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    String rows() => [
      for (final t in tester.widgetList<NavTreeTile>(find.byType(NavTreeTile)))
        if (t.hasChildren) '${t.title}${t.isExpanded ? "[open]" : "[closed]"}${t.isSelected ? "*" : ""}',
    ].take(8).join(', ');
    final aRow = find.widgetWithText(NavTreeTile, a.text.trim());
    _note('rows: ${rows()} A found=${aRow.evaluate().length}');
    if (aRow.evaluate().isNotEmpty &&
        tester.widget<NavTreeTile>(aRow.first).isExpanded) {
      await tester.tap(
        find.descendant(of: aRow.first, matching: find.byType(ExpandingChevron)),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    final bRow = find.widgetWithText(NavTreeTile, b!.text.trim());
    _note('B row found=${bRow.evaluate().length}');
    final bTile = tester.widget<NavTreeTile>(bRow.first);
    if (!bTile.isExpanded) {
      await tester.tap(
        find.descendant(of: bRow.first, matching: find.byType(ExpandingChevron)),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('before tap rows: ${rows()} line=${tab.lines.captureAnchor()?.line}');
    await _shot(tester, 'nav_open_row');
    await tester.tap(find.descendant(of: bRow.first, matching: find.text(b.text.trim())));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('after tap rows: ${rows()} line=${tab.lines.captureAnchor()?.line} B.index=${b.index}');
    await _shot(tester, 'nav_after_tap');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
