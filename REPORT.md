DONE

# 7312s17 — real-app shots (issue #7312)

- Ubuntu 24.04 native (cloud), 4 CPU, Flutter 3.50.1, rustc 1.99.0 (b940084d7 2026-09-28), WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 built from libjpeg-turbo 2.1.5 (release asset URL). Lunar debs: libavif15/libdav1d6 are under pool/universe (main 404).
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1100x760, DPR 1; Noto Sans Hebrew; library grid view; light + dark
- BEFORE upstream/dev 7ebeda0f25c1033acf315e418bab87676ed42c2d; AFTER local shots-after 73f35a17739311c5ff37d32e500f043bfe65060b = b196d13ed + c76f6dcc7 cherry-picked cleanly
- Library v41-20261126162443 (sha256 of parts and archive verified), no search index; auto index off; no indexing toast in the final runs
- Shots: qa-shots/7312-real @ ff7bc4f37fa0822dca2578f3b9b8b50743c0c267
- Hover = real mouse gesture (tester.createGesture kind mouse) over the truncated path link 'תלמוד ירושלמי' of the result card; library search typed into the real search TextField.
- Not as planned: first BEFORE run had an indexing toast (indexText=2) → re-ran; the 'tooltipBubble' log line is unreliable (Tooltip uses OverlayPortal, so the bubble element sits under the card and was filtered out) — the proof is fullPathVisible (0 before / 1 after) + OCR below.

## before log
```
paths lib=/root/.local/share/otzaria/books
book: ככר לאדן על תלמוד ירושלמי מכות path=תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין
library text fields=1
w=1100.0 dark=false truncated link="תלמוד ירושלמי" tooltips=[תלמוד ירושלמי, מפרשים, ככר לאדן על תלמוד ירושלמי, סדר נזיקין]
hover dark=false fullPathVisible=0 tooltipBubble=[תלמוד ירושלמי]
ready 1_light window=1100x760 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
w=1100.0 dark=true truncated link="תלמוד ירושלמי" tooltips=[תלמוד ירושלמי, מפרשים, ככר לאדן על תלמוד ירושלמי, סדר נזיקין]
hover dark=true fullPathVisible=0 tooltipBubble=[תלמוד ירושלמי]
ready 2_dark window=1100x760 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished

07:47:08 watching /tmp/shots_before
07:48:03 captured 1_light wid=8388611 size=1100x760
07:48:12 captured 2_dark wid=8388611 size=1100x760
07:48:15 finished
```
## after log
```
paths lib=/root/.local/share/otzaria/books
book: ככר לאדן על תלמוד ירושלמי מכות path=תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין
library text fields=1
w=1100.0 dark=false truncated link="תלמוד ירושלמי" tooltips=[תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין]
hover dark=false fullPathVisible=1 tooltipBubble=[תלמוד ירושלמי]
ready 1_light window=1100x760 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
w=1100.0 dark=true truncated link="תלמוד ירושלמי" tooltips=[תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין, תלמוד ירושלמי › מפרשים › ככר לאדן על תלמוד ירושלמי › סדר נזיקין]
hover dark=true fullPathVisible=1 tooltipBubble=[תלמוד ירושלמי]
ready 2_dark window=1100x760 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished

07:48:18 watching /tmp/shots_after
07:50:19 captured 1_light wid=8388611 size=1100x760
07:50:28 captured 2_dark wid=8388611 size=1100x760
07:50:30 finished
```
## pixel / OCR checks
```
1_light AE=25281 bbox=428x72+666+312; 2_dark AE=22317 bbox=421x68+670+314
OCR bubble before dark: 'תלמוד ירושלמי'
OCR bubble after light/dark: 'תלמוד ירושלמי > מפרשים > ככר לאדן על תלמוד ירושלמי > סדר נזיקין'
```
## PNGs
```
after_1_light.png 1100x760
after_2_dark.png 1100x760
before_1_light.png 1100x760
before_2_dark.png 1100x760
before_left_after_right_1_light.png 1000x220
before_left_after_right_2_dark.png 1000x220
crop_after_1_light.png 500x220
crop_after_2_dark.png 500x220
crop_before_1_light.png 500x220
crop_before_2_dark.png 500x220
```
## shots_7312_test.dart (local only)
```dart
// Local-only real-app shots for #7312 (never committed).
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
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_browser.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 300));
  final size = await windowManager.getSize();
  final busy =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  final rail = [
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות',
        'Library', 'Settings'])
      if (find.text(l).evaluate().isNotEmpty) l,
  ];
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'progress=$busy indexText=$idx snackbars=$snacks rail=$rail',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

List<Category> _path(Book b) {
  final out = <Category>[];
  for (var c = b.category;
      c != null && c.parent != null && !identical(c, c.parent);
      c = c.parent) {
    out.insert(0, c);
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('library search path tooltip (#7312)', timeout: Timeout.none, (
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
    _note('paths lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: wrong library path');
      exit(3);
    }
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
    settings.add(const UpdateLibraryViewMode('grid'));
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setPosition(Offset.zero);

    // ספר עם נתיב עמוק (4+ קטגוריות) ושם ייחודי.
    final books = library.getAllBooks().whereType<TextBook>().toList();
    final counts = <String, int>{};
    for (final b in books) {
      counts[b.title] = (counts[b.title] ?? 0) + 1;
    }
    final deep = books
        .where((b) => counts[b.title] == 1 && _path(b).length >= 4)
        .toList()
      ..sort(
        (a, b) => _path(b)
            .map((c) => c.title)
            .join()
            .length
            .compareTo(_path(a).map((c) => c.title).join().length),
      );
    final book = deep.firstWhere(
      (b) => b.title.length >= 8 && b.title.length <= 30,
    );
    final full = _path(book).map((c) => c.title).join(' › ');
    _note('book: ${book.title} path=$full');

    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    final field = find.descendant(
      of: find.byType(LibraryBrowser),
      matching: find.byType(TextField),
    );
    _note('library text fields=${field.evaluate().length}');
    await tester.enterText(field.first, book.title);
    await _pumpFor(tester, const Duration(seconds: 4));

    Finder card() => find.ancestor(
      of: find.text(book.title),
      matching: find.byType(BookGridItem),
    );

    for (final dark in [false, true]) {
      settings.add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      Finder? target;
      for (final w in [1100.0, 960.0, 840.0, 760.0, 680.0]) {
        await windowManager.setSize(Size(w, 760));
        await _pumpFor(tester, const Duration(seconds: 2));
        if (card().evaluate().isEmpty) {
          _note('w=$w card not found');
          continue;
        }
        final rows = find.descendant(
          of: card().first,
          matching: find.byType(LibraryRowLinks),
        );
        final pathRow = rows.evaluate().isEmpty ? null : rows.last;
        if (pathRow == null) continue;
        final texts = find.descendant(
          of: pathRow,
          matching: find.byType(RichText),
        );
        for (final e in texts.evaluate()) {
          final p = e.renderObject as RenderParagraph;
          if (p.didExceedMaxLines) {
            target = find.byElementPredicate((x) => identical(x, e));
            _note(
              'w=$w dark=$dark truncated link="${p.text.toPlainText()}" '
              'tooltips=${tester.widgetList<Tooltip>(find.descendant(of: pathRow, matching: find.byType(Tooltip))).map((t) => t.message).toList()}',
            );
            break;
          }
        }
        if (target != null) break;
        _note('w=$w no truncated path link');
      }
      if (target == null) {
        _note('ABORT: no truncated path link');
        break;
      }
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(tester.getCenter(target));
      await _pumpFor(tester, const Duration(seconds: 3));
      // הטקסט שמוצג בבועת ה-Tooltip (מחוץ לכרטיס).
      final cardEl = card().evaluate().first;
      final bubble = <String>[];
      for (final e in find.byType(RichText).evaluate()) {
        var inCard = false;
        e.visitAncestorElements((a) {
          if (identical(a, cardEl)) inCard = true;
          return !inCard;
        });
        if (inCard) continue;
        final t = (e.renderObject as RenderParagraph).text.toPlainText();
        if (t.contains('›') || _path(book).any((c) => c.title == t)) {
          bubble.add(t);
        }
      }
      _note(
        'hover dark=$dark fullPathVisible=${find.text(full).evaluate().length} '
        'tooltipBubble=$bubble',
      );
      await _shot(tester, dark ? '2_dark' : '1_light');
      await mouse.removePointer();
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
