DONE

# 7500sh — real-app shots for 7500s16 (issue #7500), 16.12 (worker 00-C)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores, 15 GB; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 (libavif/dav1d are under pool/universe, not main) + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset; font NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library v41-20261126162443, DB only (combined .zst sha256 f768b8f8… verified). No search index: the app indexes in the background; the shot waits until no indexing text/progress is on screen (pre-shot log: indexingTexts=[] progressIndicators=0).
BEFORE = upstream/dev 7ebeda0f2. AFTER = 16eca6a1f + 53a49fd6b cherry-picked onto 7ebeda0f2 (local branch, clean, not pushed) = b2b0a48f5. Branch head fix/popup-scrollbar-gutter-7500 @ 53a49fd6b8 unchanged. Window 1920x1080, DPR 1, light theme, platform linux (EdgeScrollbarBehavior right).
Book: חברותא על מנחות (line 4220; the longest note in the book, 2159 chars). The popup is opened by a REAL mouse hover (TestGesture mouse moveTo over the marker span's glyph box) — marker "(1)" opened a short note (no scroll), so the test took the next one, "(2)" (maxScrollExtent ≈1300). Then a wheel scroll of 60 px inside the panel, and the pointer is moved onto the scrollbar thumb so the thumb stays visible during the capture.

Not as planned: (1) the first run crashed silently right after creating the mouse pointer at (5,5) (no log line); with the pointer added at (960,5) it never recurred. (2) RichText finder found no hover spans (the reader paragraphs are custom SelectionFillText); the test walks all RenderParagraphs instead. (3) The first AFTER capture failed because the watcher was started without DISPLAY (import: unable to open X server); AFTER was re-run, all numbers identical. (4) qa-shots/7500-real already existed (04:33Z, by another run), so these shots are on qa-shots/7500-real2.

## Pixel check (from the PNGs, never viewed; PIL row y=822)
- panel background f3e6da up to x=427, outside from x=428.
- BEFORE: thumb (898177) columns 402–409 → 18 px from the panel edge; text glyphs end at ~398.
- AFTER: thumb columns 418–425 → 2 px from the panel edge; text glyphs end at ~410 (text 16 px from the edge per render log).

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false platform=TargetPlatform.linux
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "חברותא על מנחות" lines=8869 pageShape=false bookNotes=BookNotes visible=[4220, 4221, 4222, 4223, 4224, 4225]
visible SmartTextWidgets with book-note links: 4
creating mouse
add pointer
pointer added
collecting spans
render paragraphs in tree: 168
hoverable spans on screen: 5 "(11)"@L1381.9 T183.5 R1386.7 B221.0, "(12)"@L1527.0 T263.5 R1531.8 B301.0, "(13)"@L559.9 T263.5 R564.7 B301.0, "(1)"@L1536.8 T722.5 R1541.6 B760.0, "(2)"@L262.6 T764.5 R267.4 B802.0
hover "(1)" @L1536.8 T722.5 R1541.6 B760.0 -> note popup, maxScrollExtent=0.0
hover "(2)" @L262.6 T764.5 R267.4 B802.0 -> note popup, maxScrollExtent=1364.0
panel L8.0 T793.2 R428.0 B1037.2
scrollbar area L24.0 T805.2 R412.0 B1025.2 thickness=8.0 crossAxisMargin=2.0
note text L24.0 T745.2 R400.0 B2329.2 pixels=60.0 max=1364.0
MEASURE panel.right-thumbRight=18.0 thumbLeft-text.right=2.0 panel.right-text.right=28.0 text.left-panel.left=16.0
popup still open: true
pre-shot note_popup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready note_popup window=1920x1080 view=1920x1080 dpr=1.0
popup still open after shot: true
finished
```
watch.log:
```
07:15:48 watching /home/user/dl/shots_before
07:16:45 captured note_popup wid=8388611 size=1920x1080
07:16:47 finished
```

## [SHOTS] log AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false platform=TargetPlatform.linux
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "חברותא על מנחות" lines=8869 pageShape=false bookNotes=BookNotes visible=[4220, 4221, 4222, 4223, 4224, 4225]
visible SmartTextWidgets with book-note links: 4
creating mouse
add pointer
pointer added
collecting spans
render paragraphs in tree: 201
hoverable spans on screen: 5 "(11)"@L1381.9 T183.5 R1386.7 B221.0, "(12)"@L1527.0 T263.5 R1531.8 B301.0, "(13)"@L559.9 T263.5 R564.7 B301.0, "(1)"@L1536.8 T722.5 R1541.6 B760.0, "(2)"@L262.6 T764.5 R267.4 B802.0
hover "(1)" @L1536.8 T722.5 R1541.6 B760.0 -> note popup, maxScrollExtent=0.0
hover "(2)" @L262.6 T764.5 R267.4 B802.0 -> note popup, maxScrollExtent=1298.0
panel L8.0 T793.2 R428.0 B1037.2
scrollbar area L24.0 T805.2 R428.0 B1025.2 thickness=8.0 crossAxisMargin=2.0
note text L24.0 T745.2 R412.0 B2263.2 pixels=60.0 max=1298.0
MEASURE panel.right-thumbRight=2.0 thumbLeft-text.right=6.0 panel.right-text.right=16.0 text.left-panel.left=16.0
popup still open: true
pre-shot note_popup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready note_popup window=1920x1080 view=1920x1080 dpr=1.0
popup still open after shot: true
finished
```
watch.log:
```
07:19:39 watching /home/user/dl/shots_after
07:20:28 captured note_popup wid=8388611 size=1920x1080
07:20:31 finished
```

## PNGs (qa-shots/7500-real2 @ 089d64835e726a32fc976f8530987287eb4320de, raw URLs return 200)
- after_note_popup.png 1920x1080 372530B
- before_note_popup.png 1920x1080 370635B
- compare_popup_edge.png 900x294 92175B

## Test file (integration_test/shots_7500_test.dart, never committed)
```dart
// Local-only helper for the #7500 screenshots (never committed).
// Drives the real Otzaria Linux app: opens "חברותא על מנחות", hovers a real
// embedded-note marker with the mouse, scrolls the note popup and hovers its
// scrollbar thumb so it is visible; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_7500_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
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
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _bookTitle = 'חברותא על מנחות';
const _line = int.fromEnvironment('LINE', defaultValue: 4220);

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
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
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 &&
      dialogs == 0;
}

/// The shot is taken while the pointer stays where it is (on the thumb).
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 600));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOfRender(RenderObject? box) {
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Every hoverable link span (InlineSpan with onEnter) in visible
/// paragraphs, with the global rect of its first glyph box.
List<(String, Rect)> _hoverSpans(Rect screen) {
  final out = <(String, Rect)>[];
  final paragraphs = <RenderParagraph>[];
  void collect(RenderObject r) {
    if (r is RenderParagraph) paragraphs.add(r);
    r.visitChildren(collect);
  }
  final root = WidgetsBinding.instance.rootElement?.renderObject;
  if (root != null) collect(root);
  _note('render paragraphs in tree: ${paragraphs.length}');
  for (final ro in paragraphs) {
    if (!ro.hasSize || !ro.attached) continue;
    final pr = _rectOfRender(ro);
    if (pr == null || !pr.overlaps(screen)) continue;
    var offset = 0;
    void walk(InlineSpan span) {
      if (span is PlaceholderSpan) {
        offset += 1;
        return;
      }
      if (span is! TextSpan) return;
      final start = offset;
      final len = span.toPlainText(includePlaceholders: true).length;
      if (span.onEnter != null && len > 0) {
        final boxes = ro.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: start + len),
        );
        if (boxes.isNotEmpty) {
          final b = boxes.first.toRect();
          final g = ro.localToGlobal(b.topLeft) & b.size;
          if (screen.contains(g.center)) {
            out.add((span.toPlainText(), g));
          }
        }
      }
      offset += span.text?.length ?? 0;
      for (final c in span.children ?? const <InlineSpan>[]) {
        walk(c);
      }
    }
    walk(ro.text);
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('note popup scrollbar (#7500) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} platform=$defaultTargetPlatform',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _uiCheck('$_phase/startup');

    final library = await DataRepository.instance.library;
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == _bookTitle);
    final tab = TextBookTab(
      book: book,
      index: _line,
      commentators: const [],
      splitedView: false,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state as TextBookLoaded;
    _note(
      'book "${st.book.title}" lines=${st.content.length} pageShape=${st.showPageShapeView} '
      'bookNotes=${st.bookNotes.runtimeType} visible=${st.visibleIndices.take(6).toList()}',
    );

    final viewSize = tester.view.physicalSize / tester.view.devicePixelRatio;
    final screen = Offset.zero & viewSize;
    final smart = find.byType(SmartTextWidget).evaluate().where((e) {
      final w = e.widget as SmartTextWidget;
      final r = _rectOfRender(e.renderObject);
      return w.text.contains('otzaria://book-note') &&
          r != null &&
          r.overlaps(screen);
    }).toList();
    _note('visible SmartTextWidgets with book-note links: ${smart.length}');

    _note('creating mouse');
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    _note('add pointer');
    await mouse.addPointer(location: const Offset(960, 5));
    _note('pointer added');
    await _pumpFor(tester, const Duration(milliseconds: 600));

    final content = find.byType(InlineBookNotePreviewContent);
    _note('collecting spans');
    final spans = _hoverSpans(screen);
    _note('hoverable spans on screen: ${spans.length} '
        '${spans.take(12).map((s) => '"${s.$1}"@${_r(s.$2)}').join(', ')}');
    (String, Rect)? hit;
    // Short texts first: note markers are one or two letters.
    final ordered = [...spans]..sort((a, b) => a.$1.length.compareTo(b.$1.length));
    for (final s in ordered) {
      await mouse.moveTo(const Offset(960, 5));
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await mouse.moveTo(s.$2.center);
      await _pumpFor(tester, const Duration(milliseconds: 1200));
      if (content.evaluate().isNotEmpty) {
        final pos = tester
            .state<ScrollableState>(
              find.descendant(of: content, matching: find.byType(Scrollable)),
            )
            .position;
        _note('hover "${s.$1}" @${_r(s.$2)} -> note popup, maxScrollExtent=${pos.maxScrollExtent.toStringAsFixed(1)}');
        if (pos.maxScrollExtent > 40) {
          hit = s;
          break;
        }
      }
    }
    if (hit == null) _abort('no long embedded-note popup opened by hover', 5);

    Rect panelRect() => tester.getRect(
      find
          .descendant(
            of: find.byKey(const ValueKey('link-preview-panel')),
            matching: find.byType(Material),
          )
          .first,
    );
    RenderCustomPaint bar() => tester
        .renderObjectList<RenderCustomPaint>(
          find.descendant(of: content, matching: find.byType(CustomPaint)),
        )
        .firstWhere((r) => r.foregroundPainter is ScrollbarPainter);

    // Move into the panel body (keeps the popup open), scroll a little.
    final p0 = panelRect();
    await mouse.moveTo(Offset(p0.center.dx, p0.top + 60));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.sendEventToBinding(
      PointerScrollEvent(
        position: Offset(p0.center.dx, p0.top + 60),
        scrollDelta: const Offset(0, 60),
        kind: PointerDeviceKind.mouse,
      ),
    );
    await _pumpFor(tester, const Duration(milliseconds: 500));

    final panel = panelRect();
    final b = bar();
    final painter = b.foregroundPainter! as ScrollbarPainter;
    final barRect = _rectOfRender(b)!;
    final thumbRight = barRect.right - painter.crossAxisMargin;
    final thumbLeft = thumbRight - painter.thickness;
    final body = tester.getRect(
      find.descendant(of: content, matching: find.byType(SmartTextWidget)).first,
    );
    final pos = tester
        .state<ScrollableState>(
          find.descendant(of: content, matching: find.byType(Scrollable)),
        )
        .position;
    _note('panel ${_r(panel)}');
    _note('scrollbar area ${_r(barRect)} thickness=${painter.thickness} crossAxisMargin=${painter.crossAxisMargin}');
    _note('note text ${_r(body)} pixels=${pos.pixels.toStringAsFixed(1)} max=${pos.maxScrollExtent.toStringAsFixed(1)}');
    _note('MEASURE panel.right-thumbRight=${(panel.right - thumbRight).toStringAsFixed(1)} '
        'thumbLeft-text.right=${(thumbLeft - body.right).toStringAsFixed(1)} '
        'panel.right-text.right=${(panel.right - body.right).toStringAsFixed(1)} '
        'text.left-panel.left=${(body.left - panel.left).toStringAsFixed(1)}');
    File('$_dir/panel_rect.txt').writeAsStringSync(
      '${panel.left.round()} ${panel.top.round()} ${panel.width.round()} ${panel.height.round()}',
    );
    // Hover the thumb so it stays visible for the capture.
    final thumbY = panel.top + panel.height * 0.3;
    await mouse.moveTo(Offset((thumbLeft + thumbRight) / 2, thumbY));
    await _pumpFor(tester, const Duration(milliseconds: 800));
    _note('popup still open: ${content.evaluate().isNotEmpty}');
    await _shot(tester, 'note_popup');
    _note('popup still open after shot: ${content.evaluate().isNotEmpty}');
    await mouse.moveTo(const Offset(960, 5));
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
