DONE

# icons11s — nav rail real-app shots (otzaria_icons#11)

- Ubuntu 24.04 native, 4 CPU, Flutter 3.50.1, rustc 1.100.1, WPE 2.48.7 + lunar libs + libjpeg62 (SHOTS.md recipe, nothing new); Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1280x800 DPR 1
- BEFORE upstream/dev 46dd7454f46c2e1db107a53734b96e4177ead349 (otzaria_icons 252787989c)
- AFTER same sha + LOCAL uncommitted pubspec pin otzaria_icons -> dudua99/otzaria_icons f4ac69ca7792fec84aae20279bf44e754cea5430 (reverted after the run; nothing committed). Compiled cleanly, no app code change.
- Font in the AFTER bundle: sha256 5af2211f9e92384f… = f4ac69 otzaria_icons.otf (BEFORE b06c054f… = 2527879)
- Library v41-20261126162443, no search index
- Shots: qa-shots/icons-nav-real @ ecaeeae79efa1020f7c71d65cb9c3afa191b129f (see REPORT.md there for the file list)
- Crop diff (changed pixels, before vs after rail crop): library 2212, reading 2472/2464, search 2596/2588 (light/dark) — only the rail glyph area changes

## before log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 1
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
search_light: screen=Screen.search brightness=Brightness.light railLabels=[ספרייה, איתור, עיון, חיפוש*, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready search_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
search_dark: screen=Screen.search brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון, חיפוש*, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready search_dark window=1280x800
finished
17:09:33 watching /tmp/shots_before
17:12:43 captured library_light wid=8388611 size=1280x800
17:12:55 captured reading_light wid=8388611 size=1280x800
17:13:03 captured search_light wid=8388611 size=1280x800
17:13:11 captured library_dark wid=8388611 size=1280x800
17:13:22 captured reading_dark wid=8388611 size=1280x800
17:13:30 captured search_dark wid=8388611 size=1280x800
17:13:30 finished
```
## after log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
search_light: screen=Screen.search brightness=Brightness.light railLabels=[ספרייה, איתור, עיון, חיפוש*, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready search_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
search_dark: screen=Screen.search brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון, חיפוש*, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready search_dark window=1280x800
finished
17:13:46 watching /tmp/shots_after
17:15:33 captured library_light wid=8388611 size=1280x800
17:15:44 captured reading_light wid=8388611 size=1280x800
17:15:52 captured search_light wid=8388611 size=1280x800
17:16:00 captured library_dark wid=8388611 size=1280x800
17:16:10 captured reading_dark wid=8388611 size=1280x800
17:16:17 captured search_dark wid=8388611 size=1280x800
17:16:18 finished
```
## PNGs
```
after_library_dark.png 1280x800
after_library_light.png 1280x800
after_reading_dark.png 1280x800
after_reading_light.png 1280x800
after_search_dark.png 1280x800
after_search_light.png 1280x800
before_library_dark.png 1280x800
before_library_light.png 1280x800
before_reading_dark.png 1280x800
before_reading_light.png 1280x800
before_search_dark.png 1280x800
before_search_light.png 1280x800
crop_after_library_dark.png 148x660
crop_after_library_light.png 148x660
crop_after_reading_dark.png 148x660
crop_after_reading_light.png 148x660
crop_after_search_dark.png 148x660
crop_after_search_light.png 148x660
crop_before_library_dark.png 148x660
crop_before_library_light.png 148x660
crop_before_reading_dark.png 148x660
crop_before_reading_light.png 148x660
crop_before_search_dark.png 148x660
crop_before_search_light.png 148x660
nav_before_after_library_dark.png 296x660
nav_before_after_library_light.png 296x660
nav_before_after_reading_dark.png 296x660
nav_before_after_reading_light.png 296x660
nav_before_after_search_dark.png 296x660
nav_before_after_search_light.png 296x660
```
## Not as planned
- BEFORE was the app's first start: an 'אינדוקס' note (indexingTexts=2) was on screen in the BEFORE full shots (no index installed; accepted by the owner per SHOTS.md); 0 in AFTER. It is outside the nav rail.
- Crop region is y=40..370 of the rail (the 6 nav items), not the whole 760px rail height.

## Test file (shots_icons11_test.dart, local only)
```dart
// Local-only helper for the otzaria_icons#11 real-app screenshots (never committed).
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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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

String _r(Rect r) =>
    '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}';

void _state(WidgetTester tester, String name) {
  final items = find.byType(NavRailItem).evaluate().toList();
  final labels = [
    for (final e in items)
      '${(e.widget as NavRailItem).label}${(e.widget as NavRailItem).isSelected ? '*' : ''}',
  ];
  Rect? union;
  for (final e in items) {
    final ro = e.renderObject;
    if (ro is RenderBox && ro.hasSize) {
      final r = ro.localToGlobal(Offset.zero) & ro.size;
      union = union == null ? r : union.expandToInclude(r);
    }
  }
  final dests = find.byType(NavigationDestination).evaluate().length;
  final indexing = find
      .byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
      )
      .evaluate()
      .length;
  final progress = find.byType(ProgressIndicator).evaluate().length;
  final snack = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  final nav = tester.element(find.byType(App)).read<NavigationBloc>().state;
  final dark = Theme.of(tester.element(find.byType(NavRailItem).first)).brightness;
  _note(
    '$name: screen=${nav.currentScreen} brightness=$dark railLabels=$labels '
    'navDestinations=$dests navRect=${union == null ? 'none' : _r(union)} '
    'indexingTexts=$indexing progress=$progress snackbars=$snack dialogs=$dialogs',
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

  testWidgets('nav rail icons (otzaria_icons#11)', timeout: Timeout.none, (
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
    final navBloc = ctx.read<NavigationBloc>();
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));

    final books = library.getAllBooks();
    final book = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('books ${books.length} book=${book.title}');

    for (final dark in [false, true]) {
      final t = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      tabs.add(CloseAllTabs());
      navBloc.add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'library_$t');

      final tab = TextBookTab(book: book, index: 0);
      tabs.add(AddTab(tab));
      navBloc.add(const NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.blocState is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('reading tab loaded book=${book.title}');
      await _shot(tester, 'reading_$t');

      navBloc.add(const NavigateToScreen(Screen.search));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'search_$t');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
