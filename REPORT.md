DONE

# Real-app shots 7861b (edition hides sections without edition text)

Env: same machine/setup as prbody/7074i-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs, he_IL locale, Xvfb 1920x1080 + openbox, window 1280x800, library v41 DB only, no index).
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434; AFTER = fix/edition-hide-empty-sections-7861 @ 4d4cc5f0f3c45e36cf72515ccf11e4f98b7dffc7 (child of the same dev).
Book: תשובות הרמב"ם - מהדורת בלאו (id 5732, cat 1152), opened as TextBookTab(book.copyWith(versionTitle, heVersionTitle), index) — blau index 0, blau_end index 9, vol2 index 0.

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
book id=5732 cat=1152
blau: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב, 11:תשובה רסג] hidden=n/a (no field)
blau: shownLines=[0, 1, 2, 3, 4, 5, 6, 7]
blau: headings=[2:תשובה קלב] emptyShown=[]
blau: indexing=[]
ready blau window=1280x800
blau_end: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב, 11:תשובה רסג] hidden=n/a (no field)
blau_end: shownLines=[4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]
blau_end: headings=[11:תשובה רסג] emptyShown=[12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]
blau_end: indexing=[]
ready blau_end window=1280x800
vol2: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot haRambam Vol 2 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב, 11:תשובה רסג] hidden=n/a (no field)
vol2: shownLines=[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
vol2: headings=[2:תשובה קלב, 11:תשובה רסג] emptyShown=[3, 4, 5, 6, 7, 8, 9, 10]
vol2: indexing=[]
ready vol2 window=1280x800
finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
book id=5732 cat=1152
blau: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב] hidden=11..31 (21)
blau: shownLines=[0, 1, 2, 3, 4, 5, 6, 7]
blau: headings=[2:תשובה קלב] emptyShown=[]
blau: indexing=[]
ready blau window=1280x800
blau_end: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב] hidden=11..31 (21)
blau_end: shownLines=[4, 5, 6, 7, 8, 9, 10]
blau_end: headings=[] emptyShown=[]
blau_end: indexing=[]
ready blau_end window=1280x800
vol2: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot haRambam Vol 2 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 11:תשובה רסג] hidden=2..10 (9)
vol2: shownLines=[0, 1, 11, 12, 13, 14, 15, 16, 17]
vol2: headings=[11:תשובה רסג] emptyShown=[]
vol2: indexing=[]
ready vol2 window=1280x800
finished
```
## watch.log
```
12:05:46 watching /tmp/w/shots/before7861
12:06:36 captured blau wid=8388611 size=1280x800
12:06:47 captured blau_end wid=8388611 size=1280x800
12:06:57 captured vol2 wid=8388611 size=1280x800
12:07:00 finished
12:07:04 watching /tmp/w/shots/after7861
12:09:06 captured blau wid=8388611 size=1280x800
12:09:16 captured blau_end wid=8388611 size=1280x800
12:09:27 captured vol2 wid=8388611 size=1280x800
12:09:29 finished
```
## PNGs (qa-shots/7861b-real @ df07a4aa8c079a32ff651ce4aa70cffb64ce92c0)
```
after_blau.png 1280x800 176717B
after_blau_end.png 1280x800 216138B
after_vol2.png 1280x800 184916B
before_blau.png 1280x800 176667B
before_blau_end.png 1280x800 178182B
before_vol2.png 1280x800 165770B
```
BEFORE ran twice (first without blau_end); only the second run's PNGs/log are used.

## Harness (integration_test/shots_7861b_test.dart, local only)
```dart
// Local-only helper for the #7861 screenshots (never committed).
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
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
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


Future<void> _shot(WidgetTester tester, String name, TextBookTab tab) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final st = tab.bloc.state;
  final shown = <int, String>{
    for (final e in find.byType(SmartTextWidget).evaluate())
      (e.widget as SmartTextWidget).highlightSectionIndex ?? -1:
          (e.widget as SmartTextWidget).text.replaceAll(RegExp('<[^>]*>'), '').trim(),
  };
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  if (st is TextBookLoaded) {
    _note('$name: book=${st.book.title} version=${st.book.versionTitle} '
        'contentLen=${st.content.length} toc=${flattenToc(st.tableOfContents).map((e) => '${e.index}:${e.text}').toList()} '
        'hidden=${_hiddenOf(st)}');
  } else {
    _note('$name: state=${st.runtimeType}');
  }
  final keys = shown.keys.toList()..sort();
  _note('$name: shownLines=$keys');
  _note('$name: headings=${[for (final k in keys) if (shown[k]!.startsWith('תשובה')) '$k:${shown[k]}']} emptyShown=${[for (final k in keys) if (shown[k]!.isEmpty) k]}');
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

String _hiddenOf(TextBookLoaded st) {
  try {
    final dynamic d = st;
    final Set<int> h = d.editionHiddenLines as Set<int>;
    final l = h.toList()..sort();
    return l.isEmpty ? '{}' : '${l.first}..${l.last} (${l.length})';
  } catch (_) {
    return 'n/a (no field)';
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('edition hidden sections (#7861)', timeout: Timeout.none, (tester) async {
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
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'תשובות הרמב"ם - מהדורת בלאו',
    );
    _note('book id=${book.id} cat=${book.categoryId}');
    for (final (name, version, he, at) in [
      ('blau', 'Teshuvot HaRambam, Blau edition, 1961', 'מהדורת בלאו 1961', 0),
      ('blau_end', 'Teshuvot HaRambam, Blau edition, 1961', 'מהדורת בלאו 1961', 9),
      ('vol2', 'Teshuvot haRambam Vol 2', 'כרך ב', 0),
    ]) {
      final target = book.copyWith(versionTitle: version, heVersionTitle: he);
      final tab = TextBookTab(book: target, index: at);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      for (var i = 0; i < 60; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 500));
        if (tab.bloc.state is TextBookLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, name, tab);
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
