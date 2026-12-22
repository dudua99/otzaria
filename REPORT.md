DONE

# Real-app shots #4394n — the seif letter: clearly larger (x1.3), fixed font, same line height

Env: Ubuntu 24.04 native, 4 CPU, Flutter 3.50.1, Rust (preinstalled rustup), WPE runtime SDK 2.48.7 (sha-verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), clang-14, openjdk-17, he_IL.UTF-8, Xvfb :99 1920x1080x24 + openbox, RUST_BACKTRACE unset. DPR 1, light theme, font 25, justify.
Library v44 (v44-20261218123905): seforim-schema7.db.zst parts 896855774120baf6… / dfbd9a0eb8bec6d4…, joined 13ba97ef931718a2… (same as 4394m). Search index: v41 (sha-verified), auto-update off; no indexing text in any shot.
BEFORE = 1e6481a85 (PR #7669 head). AFTER = 2842e61d7 (401ab4eee test, 13d09a184 fix, 2842e61d7 test update). Candidates: AFTER with kTurSeifLetterScale changed locally to 1.2 and 1.4 (never committed). Same worktree, same data root.
Book "טור" TextBookTab index 12 (או"ח סימן א), no commentators. User fonts FrankRuhlCLM (default) and KeterYG via UpdateFontFamily. Windows 800x800 and 924x800, the tag scrolled to y≈250.
Measurements from the render tree (letter span style, paragraph line tops). Ink heights by ImageMagick crop of the logged letter/word rects + '-fuzz 30% -trim' (images were never opened).

## Ink (crop+trim, WxH px)
```
before FrankRuhlCLM w800 letter_ink(wxh)=11 15 word_ink(wxh)=66 16
before FrankRuhlCLM w924 letter_ink(wxh)=10 15 word_ink(wxh)=35 14
before KeterYG w800 letter_ink(wxh)=11 15 word_ink(wxh)=69 15
before KeterYG w924 letter_ink(wxh)=11 15 word_ink(wxh)=37 14
after FrankRuhlCLM w800 letter_ink(wxh)=13 17 word_ink(wxh)=66 16
after FrankRuhlCLM w924 letter_ink(wxh)=13 17 word_ink(wxh)=35 14
after KeterYG w800 letter_ink(wxh)=13 17 word_ink(wxh)=70 16
after KeterYG w924 letter_ink(wxh)=12 17 word_ink(wxh)=36 14
cand1.2 letter_ink=12 16 word_ink=35 14
cand1.4 letter_ink=14 19 word_ink=35 14
```
## log b4394_log.txt
```
phase=before candidate= lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=0
before/FrankRuhlCLM/w800 letter="ד" fontFamily=FrankRuhlCLM fontSize=27.50 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
before/FrankRuhlCLM/w800 LETTER_RECT 103 250 13 38 WORD_RECT 125 250 69 38
before/FrankRuhlCLM/w800 line spacing (px) in the paragraph: distinct={38} lines=44
before/FrankRuhlCLM/w800 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w800 window=800x800
before/FrankRuhlCLM/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=27.50 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
before/FrankRuhlCLM/w924 LETTER_RECT 791 250 13 38 WORD_RECT 44 212 37 38
before/FrankRuhlCLM/w924 line spacing (px) in the paragraph: distinct={38} lines=36
before/FrankRuhlCLM/w924 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w924 window=924x800
before/KeterYG/w800 letter="ד" fontFamily=FrankRuhlCLM fontSize=27.50 weight=FontWeight.w700 | body fontFamily=KeterYG fontSize=25.00
before/KeterYG/w800 LETTER_RECT 477 288 13 38 WORD_RECT 508 288 73 38
before/KeterYG/w800 line spacing (px) in the paragraph: distinct={38} lines=44
before/KeterYG/w800 userFont=KeterYG indexing=0 dialogs=0
ready KeterYG_w800 window=800x800
before/KeterYG/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=27.50 weight=FontWeight.w700 | body fontFamily=KeterYG fontSize=25.00
before/KeterYG/w924 LETTER_RECT 650 212 13 38 WORD_RECT 679 212 39 38
before/KeterYG/w924 line spacing (px) in the paragraph: distinct={38} lines=37
before/KeterYG/w924 userFont=KeterYG indexing=0 dialogs=0
ready KeterYG_w924 window=924x800
finished
```
## log a4394_log.txt
```
phase=after candidate= lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=0
after/FrankRuhlCLM/w800 letter="ד" fontFamily=FrankRuhlCLM fontSize=32.50 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
after/FrankRuhlCLM/w800 LETTER_RECT 103 250 15 38 WORD_RECT 127 250 69 38
after/FrankRuhlCLM/w800 line spacing (px) in the paragraph: distinct={38} lines=44
after/FrankRuhlCLM/w800 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w800 window=800x800
after/FrankRuhlCLM/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=32.50 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
after/FrankRuhlCLM/w924 LETTER_RECT 788 250 15 38 WORD_RECT 44 212 37 38
after/FrankRuhlCLM/w924 line spacing (px) in the paragraph: distinct={38} lines=36
after/FrankRuhlCLM/w924 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w924 window=924x800
after/KeterYG/w800 letter="ד" fontFamily=FrankRuhlCLM fontSize=32.50 weight=FontWeight.w700 | body fontFamily=KeterYG fontSize=25.00
after/KeterYG/w800 LETTER_RECT 475 288 15 38 WORD_RECT 509 288 73 38
after/KeterYG/w800 line spacing (px) in the paragraph: distinct={38} lines=44
after/KeterYG/w800 userFont=KeterYG indexing=0 dialogs=0
ready KeterYG_w800 window=800x800
after/KeterYG/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=32.50 weight=FontWeight.w700 | body fontFamily=KeterYG fontSize=25.00
after/KeterYG/w924 LETTER_RECT 648 212 15 38 WORD_RECT 680 212 39 38
after/KeterYG/w924 line spacing (px) in the paragraph: distinct={38} lines=37
after/KeterYG/w924 userFont=KeterYG indexing=0 dialogs=0
ready KeterYG_w924 window=924x800
finished
```
## log cand12_log.txt
```
phase=cand12 candidate=1.2 lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=0
cand12/FrankRuhlCLM/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=30.00 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
cand12/FrankRuhlCLM/w924 LETTER_RECT 790 250 14 38 WORD_RECT 44 212 37 38
cand12/FrankRuhlCLM/w924 line spacing (px) in the paragraph: distinct={38} lines=36
cand12/FrankRuhlCLM/w924 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w924_c1.2 window=924x800
finished
```
## log cand14_log.txt
```
phase=cand14 candidate=1.4 lib=/root/.local/share/otzaria/books
navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing=0
cand14/FrankRuhlCLM/w924 letter="ב" fontFamily=FrankRuhlCLM fontSize=35.00 weight=FontWeight.w700 | body fontFamily=FrankRuhlCLM fontSize=25.00
cand14/FrankRuhlCLM/w924 LETTER_RECT 787 250 16 38 WORD_RECT 44 212 37 38
cand14/FrankRuhlCLM/w924 line spacing (px) in the paragraph: distinct={38} lines=36
cand14/FrankRuhlCLM/w924 userFont=FrankRuhlCLM indexing=0 dialogs=0
ready FrankRuhlCLM_w924_c1.4 window=924x800
finished
```
## watch.log
```
09:38:42 watching /tmp/shots_before
09:41:21 captured FrankRuhlCLM_w800 wid=8388611 size=800x800
09:41:29 captured FrankRuhlCLM_w924 wid=8388611 size=924x800
09:41:39 captured KeterYG_w800 wid=8388611 size=800x800
09:41:47 captured KeterYG_w924 wid=8388611 size=924x800
09:41:48 finished
09:42:14 watching /tmp/shots_after
09:44:29 captured FrankRuhlCLM_w800 wid=8388611 size=800x800
09:44:37 captured FrankRuhlCLM_w924 wid=8388611 size=924x800
09:44:48 captured KeterYG_w800 wid=8388611 size=800x800
09:44:56 captured KeterYG_w924 wid=8388611 size=924x800
09:44:57 finished
09:45:12 watching /tmp/shots_cand12
09:47:25 captured FrankRuhlCLM_w924_c1.2 wid=8388611 size=924x800
09:47:27 finished
09:47:27 watching /tmp/shots_cand14
09:49:50 captured FrankRuhlCLM_w924_c1.4 wid=8388611 size=924x800
09:49:52 finished
```
## PNGs (qa-shots/4394n-real @ d21c42cdf0b9218aa6cad28992385ea9db4719d9)
```
after_FrankRuhlCLM_w800.png 800x800 164540BB
after_FrankRuhlCLM_w924.png 924x800 195831BB
after_KeterYG_w800.png 800x800 184817BB
after_KeterYG_w924.png 924x800 204463BB
before_FrankRuhlCLM_w800.png 800x800 167274BB
before_FrankRuhlCLM_w924.png 924x800 194418BB
before_KeterYG_w800.png 800x800 185780BB
before_KeterYG_w924.png 924x800 203603BB
cand12_FrankRuhlCLM_w924_c1.2.png 924x800 194857BB
cand14_FrankRuhlCLM_w924_c1.4.png 924x800 193089BB
candidates_1.2_1.3_1.4_w924.png 924x618 169839BB
cmp_FrankRuhlCLM_w800.png 800x343 88806BB
cmp_FrankRuhlCLM_w924.png 924x343 102247BB
cmp_KeterYG_w800.png 800x343 94210BB
cmp_KeterYG_w924.png 924x343 109851BB
```
cmp_* = 170px band around the letter, BEFORE above the red line, AFTER below. candidates_* = 1.2 / 1.3 / 1.4 bands (Frank, w924).

## What did not go as planned
- Nothing failed. flutter test rewrote pubspec.lock in the capture worktree only (never committed).

## shots_4394n_test.dart (local only; run: run_4394.sh <phase> [candidate])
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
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


/// The tag after [word]: scroll it to ~250px from the top, log letter style, rects and line spacing.
Future<void> _measure(WidgetTester tester, String word, String label) async {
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
      final global = boxes.first.toRect().shift(p.localToGlobal(Offset.zero));
      final position = Scrollable.maybeOf(e)?.position;
      if (attempt < 2 && position != null && (global.top < 150 || global.top > 450)) {
        position.jumpTo((position.pixels + global.top - 250).clamp(position.minScrollExtent, position.maxScrollExtent));
        await _pumpFor(tester, const Duration(seconds: 2));
        break;
      }
      // style of the letter span and of the word before the tag
      TextStyle? styleAt(int offset) {
        TextStyle? found;
        var pos = 0;
        void visit(InlineSpan s, TextStyle inh) {
          if (found != null || s is! TextSpan) return;
          final st = s.style == null ? inh : inh.merge(s.style);
          final t = s.text ?? '';
          if (offset >= pos && offset < pos + t.length) { found = st; return; }
          pos += t.length;
          for (final c in s.children ?? const <InlineSpan>[]) { visit(c, st); }
        }
        visit(p.text, const TextStyle());
        return found;
      }
      final ls = styleAt(letter);
      final ws = styleAt(i);
      // word box (the word before the tag)
      final wb = p.getBoxesForSelection(TextSelection(baseOffset: i, extentOffset: i + word.length)).first.toRect().shift(p.localToGlobal(Offset.zero));
      // line tops in this paragraph
      final all = p.getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: text.length));
      final tops = all.map((b) => b.top.roundToDouble()).toSet().toList()..sort();
      final diffs = [for (var k = 1; k < tops.length; k++) (tops[k] - tops[k - 1]).toStringAsFixed(0)];
      _note('$label letter="${text[letter]}" fontFamily=${ls?.fontFamily} fontSize=${ls?.fontSize?.toStringAsFixed(2)} weight=${ls?.fontWeight} | body fontFamily=${ws?.fontFamily} fontSize=${ws?.fontSize?.toStringAsFixed(2)}');
      _note('$label LETTER_RECT ${global.left.round()} ${global.top.round()} ${global.width.ceil()} ${global.height.ceil()} WORD_RECT ${wb.left.round()} ${wb.top.round()} ${wb.width.ceil()} ${wb.height.ceil()}');
      _note('$label line spacing (px) in the paragraph: distinct=${diffs.toSet()} lines=${tops.length}');
      return;
    }
  }
  _note('$label tag after "$word" NOT FOUND');
}

const _candidate = String.fromEnvironment('CANDIDATE');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tur seif letter size #4394n', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase candidate=$_candidate lib=$libPath');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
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
    settings.add(const UpdateFontFamily('FrankRuhlCLM'));
    settings.add(const UpdateFontSize(25));
    await _pumpFor(tester, const Duration(seconds: 2));
    final nav = {
      for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות']) l: find.text(l).evaluate().length,
    };
    _note('navRail he=$nav indexing=${find.textContaining('אינדוקס').evaluate().length}');
    final tur = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'טור').first;
    await windowManager.setSize(const Size(924, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: tur, index: 12, commentators: const [], splitedView: false);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 8));
    final fonts = _candidate.isEmpty ? const ['FrankRuhlCLM', 'KeterYG'] : const ['FrankRuhlCLM'];
    final widths = _candidate.isEmpty ? const [(800.0, 'הממעיט'), (924.0, 'טובו')] : const [(924.0, 'טובו')];
    for (final font in fonts) {
      settings.add(UpdateFontFamily(font));
      await _pumpFor(tester, const Duration(seconds: 3));
      for (final (w, word) in widths) {
        await windowManager.setSize(Size(w, 800));
        await _pumpFor(tester, const Duration(seconds: 4));
        final label = '$_phase/$font/w${w.round()}';
        await _measure(tester, word, label);
        _note('$label userFont=${settings.state.fontFamily} indexing=${find.textContaining('אינדוקס').evaluate().length} dialogs=${find.byType(Dialog).evaluate().length}');
        await _shot(tester, '${font}_w${w.round()}${_candidate.isEmpty ? '' : '_c$_candidate'}');
      }
    }
    settings.add(const UpdateFontFamily('FrankRuhlCLM'));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
