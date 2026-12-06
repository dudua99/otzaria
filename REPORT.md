DONE

# Real-app screenshots for issue #6756 — selection over a link text highlight — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6756_test.dart -d linux`), Xvfb :99 + openbox, Hebrew locale, captured by shot_watch.sh (ImageMagick import). No widget-test rendering. Images were NOT opened; verified by the widget log and by ImageMagick pixel statistics.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Native Ubuntu 24.04; WPE SDK 2.48.7 (sha verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; RUST_BACKTRACE unset; LANG=he_IL.UTF-8
```

## Code
- BEFORE = upstream/dev e786e0b11d2ae20582f8e6a66028c73191a507b0
- AFTER = local shots-after-6756 eeb17a17f5bb93a8119173ccabf0fa7f4a26cb5d = upstream/dev + clean cherry-picks of 78d84c20a (test) and 8c5707dc7 (fix) (never pushed)
- window 1280x800, DPR 1.0, light theme, DEBUG banner off, tour skipped

## Library
SeforimLibrary v41-20261126162443 (sha256 of parts and archive verified). The first BEFORE run built the search index (17 min); later runs had it.

## Scenario
שולחן ערוך, חושן משפט line 3210 (רעב, ג), opened with bookOpenCoordinatorOf(...).openBook(markText, markRange 3210:289..315, explicitIndex, navigateToPositionIfReused) = the path of dispatchOpenBookAction for an otzaria:// link with m= and offsets. Selection: the reader's SelectableRegionState.selectAll() (a synthetic mouse drag hung the integration test in the first attempt). Then the same line with markSection (whole-section highlight) for reference.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off showCompanionBookByDefault=null
books 8270
exact "שולחן ערוך, חושן משפט" matches: [שולחן ערוך, חושן משפט official=true [הלכה, שולחן ערוך]]
raw line 3210 len=753: (ג) <i data-commentator="Be'er HaGolah" data-label="ה" data-order="6"></i><i data-commentator="Beur HaGra" data-order="5"></i>וכן אם היה זקן שאין דרכו לפרוק ולטעון הואיל ואינה לפי כבודו פטור <small>(ט
markText="הכלל כל שאילו היתה שלו היה" offsets=289..315
before/text paragraph plainLen=363 mark=88..114 rect=Rect.fromLTRB(28.0, 314.0, 1177.0, 428.0)
before/text selectable regions over the paragraph: [Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0)]
before/text selections=[TextSelection(baseOffset: 0, extentOffset: 363, isDirectional: false)] backgroundSpans=["חולקין בזה כמו שנתבאר " bg=Color(alpha: 0.8000, red: 0.9843, green: 0.9294, blue: 0.5294, colorSpace: ColorSpace.sRGB), "לעיל" bg=Color(alpha: 0.8000, red: 0.9843, green: 0.9294, blue: 0.5294, colorSpace: ColorSpace.sRGB)]
before/text highlightText="הכלל כל שאילו היתה שלו היה" highlightRange=TextHighlightRange(3210, 3210, 289, 315) permanentHighlightLine=3210
before/text indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot text indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text window=1280x800 view=1280x800 dpr=1.0
before/section paragraph plainLen=363 mark=88..114 rect=Rect.fromLTRB(28.0, 131.0, 1177.0, 245.0)
before/section selectable regions over the paragraph: [Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0)]
before/section selections=[TextSelection(baseOffset: 0, extentOffset: 363, isDirectional: false)] backgroundSpans=[]
before/section highlightText="" highlightRange=null permanentHighlightLine=3210
before/section indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot section indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready section window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off showCompanionBookByDefault=null
books 8270
exact "שולחן ערוך, חושן משפט" matches: [שולחן ערוך, חושן משפט official=true [הלכה, שולחן ערוך]]
raw line 3210 len=753: (ג) <i data-commentator="Be'er HaGolah" data-label="ה" data-order="6"></i><i data-commentator="Beur HaGra" data-order="5"></i>וכן אם היה זקן שאין דרכו לפרוק ולטעון הואיל ואינה לפי כבודו פטור <small>(ט
markText="הכלל כל שאילו היתה שלו היה" offsets=289..315
after/text paragraph plainLen=363 mark=88..114 rect=Rect.fromLTRB(28.0, 314.0, 1177.0, 428.0)
after/text selectable regions over the paragraph: [Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0)]
after/text selections=[TextSelection(baseOffset: 0, extentOffset: 363, isDirectional: false)] backgroundSpans=["חולקין בזה כמו שנתבאר " bg=Color(alpha: 0.8000, red: 0.9843, green: 0.9294, blue: 0.5294, colorSpace: ColorSpace.sRGB), "לעיל" bg=Color(alpha: 0.8000, red: 0.9843, green: 0.9294, blue: 0.5294, colorSpace: ColorSpace.sRGB)]
after/text highlightText="הכלל כל שאילו היתה שלו היה" highlightRange=TextHighlightRange(3210, 3210, 289, 315) permanentHighlightLine=3210
after/text indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot text indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text window=1280x800 view=1280x800 dpr=1.0
after/section paragraph plainLen=363 mark=88..114 rect=Rect.fromLTRB(28.0, 131.0, 1177.0, 245.0)
after/section selectable regions over the paragraph: [Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0)]
after/section selections=[TextSelection(baseOffset: 0, extentOffset: 363, isDirectional: false)] backgroundSpans=[]
after/section highlightText="" highlightRange=null permanentHighlightLine=3210
after/section indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot section indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready section window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
```

## PNGs (qa-shots/6756-real, commit b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17)
```
after_section.png 1280x800 243317B
after_text.png 1280x800 241406B
before_section.png 1280x800 243317B
before_text.png 1280x800 241501B
compare_text_before_after.png 1180x280 93364B
```

## Pixel checks (ImageMagick)
```
compare -metric AE before_section after_section = 0
compare -metric AE before_text after_text = 5132, all inside 316x39+243+390 (the marked words)
marked area dominant colour: before (242,227,139) [selection hidden], after (205,182,103) [selection over the mark]; plain selected text (207,187,157) in both
```

## What did not go as planned
1. setup: zstd was not installed when the library script ran; decompressed after apt finished.
2. A synthetic mouse drag (tester.startGesture/moveTo) hung the integration test inside the real app; replaced by SelectableRegionState.selectAll().
3. The link range (raw offsets 289..315 of line 3210, raw substring "הכלל כל שאילו היתה שלו היה") was rendered on the words "חולקין בזה כמו שנתבאר לעיל" — the offsets I computed are raw-HTML offsets (the line starts with <i data-commentator> tags), probably not the coordinate the link format expects. Not related to this fix; the shot still shows a real link text highlight.

## Test file
```dart
// Local-only helper for the #6756 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6756_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/utils/text/text_highlight_range.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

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

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

String _strip(String s) => s
    .replaceAll(RegExp(r'<[^>]*>'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('selection over link text highlight (#6756) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    var nav = _navLabels();
    _note('language code=${settings.state.settingsLanguageCode} '
        'locale=${Platform.localeName} LANG=${Platform.environment['LANG']} nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
        'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
        'indexUpdateMode=${IndexUpdateMode.readStored()} '
        'showCompanionBookByDefault=${Settings.getValue<bool>('key-show-companion-book')}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('books ${library.getAllBooks().length}');
    TextBook pick(String title) {
      final m = books.where((b) => b.title == title).toList();
      _note('exact "$title" matches: ${[for (final b in m) '${b.title} official=${b.source.isOfficial} [${b.categoryPath}]']}');
      return m.firstWhere((b) => b.source.isOfficial, orElse: () => m.first);
    }

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      final view = tester.view;
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note(
        'ready $name window=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
      );
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }


    const title = 'שולחן ערוך, חושן משפט';
    const line = 3210; // רעב, ג
    final book = pick(title);

    Future<TextBookTab> open({String? markText, TextHighlightRange? range, bool section = false}) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final c = tester.element(find.byType(NavRailColumn).first);
      // The path of an otzaria:// book link (dispatchOpenBookAction).
      bookOpenCoordinatorOf(c).openBook(book, line, '',
          markSection: section, markText: markText, markRange: range,
          explicitIndex: true, navigateToPositionIfReused: true);
      await _waitUntil(tester, () => tabs.state.tabs.isNotEmpty,
          timeout: const Duration(seconds: 30));
      final tab = tabs.state.tabs.first as TextBookTab;
      await _waitUntil(tester, () => tab.blocState is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 6));
      return tab;
    }

    // 1) read the raw line to build the link's mark.
    final probeTab = await open();
    final raw = (probeTab.blocState as TextBookLoaded).content[line];
    _note('raw line $line len=${raw.length}: ${raw.length > 200 ? raw.substring(0, 200) : raw}');
    final words = <Match>[...RegExp(r'[^\s<>]+').allMatches(raw)];
    final startWord = words.length ~/ 3;
    final endWord = startWord + 5;
    final startOffset = words[startWord].start;
    final endOffset = words[endWord].end;
    final markText = raw.substring(startOffset, endOffset);
    _note('markText="$markText" offsets=$startOffset..$endOffset');

    RenderParagraph? paragraphWith(String text) {
      for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate()) {
        final p = e.renderObject;
        if (p is RenderParagraph && p.attached && p.hasSize &&
            p.text.toPlainText().contains(text)) {
          return p;
        }
      }
      return null;
    }

    Future<void> selectAcross(String label, String phrase) async {
      final p = paragraphWith(phrase);
      if (p == null) {
        _note('$label: no paragraph with the phrase');
        return;
      }
      final plain = p.text.toPlainText();
      final ms = plain.indexOf(phrase);
      final me = ms + phrase.length;
      _note('$label paragraph plainLen=${plain.length} mark=$ms..$me rect=${p.localToGlobal(Offset.zero) & p.size}');
      // The reader's own selection region (Ctrl+A path): selects the marked
      // words and the plain words around them.
      final center = p.localToGlobal(p.size.center(Offset.zero));
      final regions = [
        for (final e in find.byType(SelectableRegion).evaluate())
          if (_rectOf(e)?.contains(center) ?? false) e,
      ]..sort((a, b) => (_rectOf(a)!.width * _rectOf(a)!.height)
          .compareTo(_rectOf(b)!.width * _rectOf(b)!.height));
      _note('$label selectable regions over the paragraph: ${[for (final e in regions) _rectOf(e)]}');
      ((regions.first as StatefulElement).state as SelectableRegionState)
          .selectAll();
      await _pumpFor(tester, const Duration(seconds: 2));
      final spans = <String>[];
      p.text.visitChildren((span) {
        final st = span.style;
        final bg = st?.backgroundColor ?? st?.background?.color;
        if (span is TextSpan && bg != null) spans.add('"${span.text}" bg=$bg');
        return true;
      });
      _note('$label selections=${p.selections} backgroundSpans=$spans');
      final first = tabs.state.tabs.first;
      final st = first is TextBookTab ? first.blocState : null;
      if (st is TextBookLoaded) {
        _note('$label highlightText="${st.highlightText}" highlightRange=${st.highlightRange} permanentHighlightLine=${st.permanentHighlightLine}');
      }
      _note('$label ${_noise()}');
    }

    await open(
      markText: markText,
      range: TextHighlightRange(startLine: line, endLine: line, startOffset: startOffset, endOffset: endOffset),
    );
    final phrase = markText.replaceAll(RegExp(r'<[^>]*>'), '');
    await selectAcross('$_phase/text', phrase);
    await shot('text');

    await open(section: true);
    await selectAcross('$_phase/section', phrase);
    await shot('section');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
