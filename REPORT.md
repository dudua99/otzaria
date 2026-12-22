DONE

# Real-app shots #4394m — the seif letter never alone at a line end

Env: Ubuntu 24.04 native (no chroot), 4 CPU, 15 GB, Flutter 3.50.1, rustup 1.99.0 (super_native_extensions), clang-14, WPE runtime SDK 2.48.7 (sha-verified script) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), he_IL.UTF-8, Xvfb :99 1920x1200x24 + openbox, RUST_BACKTRACE unset. DPR 1, light theme, font 25, justify.
Library v44 (v44-20261218123905): seforim-schema7.db.zst parts 896855774120… / dfbd9a0e…, joined 13ba97ef… — all sha256 verified. No search index (an indexing text was present at BEFORE start (indexing=2 in the log), none in AFTER; no dialogs in any shot).
BEFORE = 79794952a (head of round ז after the rebase onto dev f25feaa3b; same tree as 88312a65c merged with dev). AFTER = 1e6481a85 (test cbe3b4d66 + fix). Same worktree, same data root, same window sizes. No app code changed for the capture.
Book "טור" TextBookTab index 12 (או"ח סימן א), no commentators, split off. Measurements from the render tree (RenderParagraph boxes), not from images. Images were never opened; checked only with identify/compare (AE before vs after: w800 79081, w860 144591, w924 86353).

Images: qa-shots/4394m-real @ 5b036b3549c32cde5c49705c3c44f568058a4aa2 (before_*/after_* full windows, cmp_* = 170px band around the tag, BEFORE above a red line, AFTER below).

## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=2
tur candidates=[טור]
book="טור" fontSize=25.0
before sweep w=800 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=804 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=812 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך" | "ופיו ומה טובו [סעיף~ב] וטוב למי"
before sweep w=832 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=836 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=840 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=852 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=856 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=860 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי" | "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=864 ALONE "ופיו ומה טובו [סעיף~ב] וטוב למי"
before sweep w=876 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך"
before sweep w=880 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך" | "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=924 ALONE "ופיו ומה טובו [סעיף~ב] וטוב למי" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=928 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=940 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=948 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=952 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=972 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=976 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי"
before sweep w=1000 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1004 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1008 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1024 ALONE "ופיו ומה טובו [סעיף~ב] וטוב למי"
before sweep w=1028 ALONE "ופיו ומה טובו [סעיף~ב] וטוב למי"
before sweep w=1068 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1072 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1076 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1116 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1120 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי"
before sweep w=1148 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1156 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=1172 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי"
before sweep w=1196 ALONE "ופיו ומה טובו [סעיף~ב] וטוב למי"
before sweep w=1200 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך"
before sweep w=1204 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך"
before sweep w=1208 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך"
before sweep w=1240 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1252 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1256 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1260 ALONE "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before sweep w=1280 ALONE "נהו לפניו כלל [סעיף~א] לכן צריך"
before sweep w=1292 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1316 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1344 ALONE "ב' וא' הממעיט [סעיף~ד] ובלבד שי"
before sweep w=1352 ALONE "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before sweep w=1376 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1380 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep w=1384 ALONE "ים וחטאת ואשם [סעיף~ו] אמנם פרש"
before sweep 800..1400 step 4: widths with a letter alone at line end = 48 of 151
before/w800 alone=2 "ב' וא' הממעיט [סעיף~ד] ובלבד שי" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before/w800 tag after "הממעיט" global=44.5,250.0 12.2x37.5 scroll=4478.5
before/w800 indexing=2 dialogs=0
ready 1_reader_w800 window=800x800
before/w860 alone=2 "ב' וא' הממעיט [סעיף~ד] ובלבד שי" | "הם שלא בכוונה [סעיף~ה] וטוב לו'"
before/w860 tag after "הממעיט" global=44.5,288.0 12.2x37.5 scroll=4098.5
before/w860 indexing=2 dialogs=0
ready 2_reader_w860 window=860x800
before/w924 alone=2 "ופיו ומה טובו [סעיף~ב] וטוב למי" | "בן שזמנו ביום [סעיף~ז] וכשיסיים"
before/w924 tag after "טובו" global=44.5,212.0 12.3x37.5 scroll=3718.5
before/w924 indexing=2 dialogs=0
ready 3_reader_w924 window=924x800
finished
```
watch.log:
```
05:57:11 watching /tmp/shots_before
06:03:46 captured 1_reader_w800 wid=8388611 size=800x800
06:03:53 captured 2_reader_w860 wid=8388611 size=860x800
06:04:02 captured 3_reader_w924 wid=8388611 size=924x800
06:04:02 finished
```
## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=0
tur candidates=[טור]
book="טור" fontSize=25.0
after sweep 800..1400 step 4: widths with a letter alone at line end = 0 of 151
after/w800 alone=0 
after/w800 tag after "הממעיט" global=102.5,250.0 12.2x37.5 scroll=4478.5
after/w800 indexing=0 dialogs=0
ready 1_reader_w800 window=800x800
after/w860 alone=0 
after/w860 tag after "הממעיט" global=102.5,326.0 12.2x37.5 scroll=4060.5
after/w860 indexing=0 dialogs=0
ready 2_reader_w860 window=860x800
after/w924 alone=0 
after/w924 tag after "טובו" global=790.8,250.0 12.3x37.5 scroll=3718.5
after/w924 indexing=0 dialogs=0
ready 3_reader_w924 window=924x800
finished
```
```
06:06:27 watching /tmp/shots_after
06:13:27 captured 1_reader_w800 wid=8388611 size=800x800
06:13:35 captured 2_reader_w860 wid=8388611 size=860x800
06:13:43 captured 3_reader_w924 wid=8388611 size=924x800
06:13:43 finished
```
## What did not go as planned
- First BEFORE attempt did not compile (a newline escape in the harness); fixed and re-run. Only the second BEFORE run is used.
- flutter test rewrote pubspec.lock in the capture worktree only (never committed).

## shots_4394m_test.dart (adapted from the prbody/4394l-shots harness)
```dart
// Local-only helper for the #4394m real-app shots and render-tree measurement (never committed to the PR).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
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
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

final _tag = RegExp('\\[(סעיפים|סעיף)[\u00A0 ]');
bool _space(int c) => c == 0x20 || c == 0xA0;

/// Tags whose letter is on another line than the first word after the tag.
List<({String word, String context})> _alone(WidgetTester tester) {
  final out = <({String word, String context})>[];
  final paragraphs = tester
      .renderObjectList<RenderParagraph>(find.byWidgetPredicate((w) => w is RichText))
      .where((p) => p.attached && p.hasSize && _tag.hasMatch(p.text.toPlainText()));
  for (final p in paragraphs) {
    final text = p.text.toPlainText();
    Rect? box(int i) {
      if (i < 0 || i >= text.length) return null;
      final b = p.getBoxesForSelection(TextSelection(baseOffset: i, extentOffset: i + 1));
      return b.isEmpty ? null : b.first.toRect();
    }
    for (final m in _tag.allMatches(text)) {
      final letter = m.end;
      final close = text.indexOf(']', letter);
      var next = close + 1;
      while (next < text.length && _space(text.codeUnitAt(next))) {
        next++;
      }
      var prevEnd = m.start - 1;
      while (prevEnd >= 0 && _space(text.codeUnitAt(prevEnd))) {
        prevEnd--;
      }
      var prevStart = prevEnd;
      while (prevStart > 0 && !_space(text.codeUnitAt(prevStart - 1))) {
        prevStart--;
      }
      final lb = box(letter), nb = box(next);
      if (lb == null || nb == null || prevEnd < 0) continue;
      if (nb.top > lb.top + 1) {
        final word = text.substring(prevStart, prevEnd + 1);
        final ctx = text.substring((m.start - 14).clamp(0, text.length), (next + 8).clamp(0, text.length)).replaceAll(' ', '~');
        out.add((word: word, context: ctx));
      }
    }
  }
  return out;
}

/// Scrolls the reader so the tag after [word] is ~250px from the top; logs its global rect.
Future<Rect?> _scrollToTag(WidgetTester tester, String word, String label) async {
  for (var attempt = 0; attempt < 3; attempt++) {
    final elements = find.byWidgetPredicate((w) => w is RichText).evaluate().toList();
    for (final e in elements) {
      final p = e.renderObject;
      if (p is! RenderParagraph || !p.attached || !p.hasSize) continue;
      final text = p.text.toPlainText();
      final i = text.indexOf('$word [סעיף');
      if (i < 0) continue;
      final letter = text.indexOf('[', i) + 6;
      final boxes = p.getBoxesForSelection(TextSelection(baseOffset: letter, extentOffset: letter + 1));
      if (boxes.isEmpty) continue;
      final local = boxes.first.toRect();
      final global = local.shift(p.localToGlobal(Offset.zero));
      final position = Scrollable.maybeOf(e)?.position;
      if (attempt < 2 && position != null && (global.top < 150 || global.top > 450)) {
        position.jumpTo((position.pixels + global.top - 250).clamp(position.minScrollExtent, position.maxScrollExtent));
        await _pumpFor(tester, const Duration(seconds: 2));
        break;
      }
      _note('$label tag after "$word" global=${global.left.toStringAsFixed(1)},${global.top.toStringAsFixed(1)} ${global.width.toStringAsFixed(1)}x${global.height.toStringAsFixed(1)} scroll=${position?.pixels.toStringAsFixed(1)}');
      return global;
    }
  }
  _note('$label tag after "$word" NOT FOUND');
  return null;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tur seif glue #4394m', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase lib=$libPath');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final nav = {
      for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות']) l: find.text(l).evaluate().length,
    };
    _note('navRail he=$nav indexing=${find.textContaining('אינדוקס').evaluate().length}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    final turs = books.where((b) => b.title == 'טור').toList();
    _note('tur candidates=${turs.map((b) => b.title).toList()}');
    final tur = turs.first;
    await windowManager.setSize(const Size(1200, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: tur, index: 12, commentators: const [], splitedView: false);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 8));
    final st = tab.bloc.state as TextBookLoaded;
    _note('book="${st.book.title}" fontSize=${st.fontSize}');
    final widthsFile = File('/tmp/shots/widths.txt');
    final chosen = <(double, String)>[];
    if (_phase == 'before') {
      var aloneWidths = 0;
      for (var w = 800.0; w <= 1400; w += 4) {
        await windowManager.setSize(Size(w, 800));
        await _pumpFor(tester, const Duration(milliseconds: 1500));
        final a = _alone(tester);
        if (a.isNotEmpty) {
          aloneWidths++;
          _note('$_phase sweep w=${w.round()} ALONE ${a.map((x) => '"${x.context}"').join(' | ')}');
          if (chosen.length < 3 && (chosen.isEmpty || w - chosen.last.$1 >= 60)) chosen.add((w, a.first.word));
        }
      }
      _note('$_phase sweep 800..1400 step 4: widths with a letter alone at line end = $aloneWidths of 151');
      widthsFile.writeAsStringSync(chosen.map((c) => '${c.$1.round()}|${c.$2}').join('\n'));
    } else {
      for (final line in widthsFile.readAsLinesSync()) {
        final parts = line.split('|');
        chosen.add((double.parse(parts[0]), parts[1]));
      }
      var aloneWidths = 0;
      for (var w = 800.0; w <= 1400; w += 4) {
        await windowManager.setSize(Size(w, 800));
        await _pumpFor(tester, const Duration(milliseconds: 1500));
        final a = _alone(tester);
        if (a.isNotEmpty) {
          aloneWidths++;
          _note('$_phase sweep w=${w.round()} ALONE ${a.map((x) => '"${x.context}"').join(' | ')}');
        }
      }
      _note('$_phase sweep 800..1400 step 4: widths with a letter alone at line end = $aloneWidths of 151');
    }
    var i = 0;
    for (final (w, word) in chosen) {
      i++;
      await windowManager.setSize(Size(w, 800));
      await _pumpFor(tester, const Duration(seconds: 4));
      final a = _alone(tester);
      _note('$_phase/w${w.round()} alone=${a.length} ${a.map((x) => '"${x.context}"').join(' | ')}');
      await _scrollToTag(tester, word, '$_phase/w${w.round()}');
      _note('$_phase/w${w.round()} indexing=${find.textContaining('אינדוקס').evaluate().length} dialogs=${find.byType(Dialog).evaluate().length}');
      await _shot(tester, '${i}_reader_w${w.round()}');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}```
