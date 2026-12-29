DONE

selmark8484 (#8484) real-app captures, made during the QA. Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib. Debug build, Xvfb :99 + openbox, window 1280x860, DPR 1, LANG=he_IL.UTF-8, nav rail Hebrew.

BEFORE: bcaafd11b (upstream/dev). AFTER: 4c44674d4 = fix/selection-over-book-background-8484 (3 commits directly on bcaafd11b).
Library v41-20261126162443 DB (sha256 verified), no index (indexing={} in every pre-shot line). Personal book: /tmp/shotdocs/Docx8484/מרקר8484.docx made by a script (3 paragraphs, w:highlight yellow/green/cyan), added through AddCustomFolder, opened via ConvertibleDocumentBook.toTextBook().

Pixel facts (ImageMagick, pure #ffff00 count over the whole window): before_*_no_selection 10838, before_*_selected 10838, after_*_no_selection 10838, after_*_selected 0 (light and dark). compare -metric AE before vs after no_selection = 0 in both themes.
BEFORE was run several times while building the harness (wrong finder for SelectionFillRichText, mouse pointer assert, leftover app processes); the final BEFORE run is used, its PNGs equal the earlier complete run (AE 0). AFTER ran once. No FLUTTER ERROR lines in the final runs.

Captures: qa-shots/selmark8484-real @ 83191d65e4b68f3faed21635b183e745451747e0

## [SHOTS] log BEFORE
```
paths lib=/root/.local/share/otzaria/books
personal book: מרקר8484 folders=1
tabs=1 current=TextBookTab
pre-shot light_no_selection nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.light
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ffffff00}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ff008000, #ff00ffff}
ready light_no_selection window=1280x860
drag 6..51 from Offset(1110.0, 216.3) to Offset(644.6, 216.3) (plain length 75)
pre-shot light_selected nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.light
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[6-52] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ffffff00}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ff008000, #ff00ffff}
ready light_selected window=1280x860
pre-shot dark_no_selection nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.dark
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ffffff00}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ff008000, #ff00ffff}
ready dark_no_selection window=1280x860
drag 6..51 from Offset(1110.0, 216.3) to Offset(644.6, 216.3) (plain length 75)
pre-shot dark_selected nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.dark
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[6-52] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ffffff00}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#ff008000, #ff00ffff}
ready dark_selected window=1280x860
finished
```
## [SHOTS] log AFTER
```
paths lib=/root/.local/share/otzaria/books
personal book: מרקר8484 folders=1
tabs=1 current=TextBookTab
pre-shot light_no_selection nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.light
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
ready light_no_selection window=1280x860
drag 6..51 from Offset(1110.0, 216.3) to Offset(644.6, 216.3) (plain length 75)
pre-shot light_selected nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.light
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[6-52] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
ready light_selected window=1280x860
pre-shot dark_no_selection nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.dark
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
ready dark_no_selection window=1280x860
drag 6..51 from Offset(1110.0, 216.3) to Offset(644.6, 216.3) (plain length 75)
pre-shot dark_selected nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0
  brightness=Brightness.dark
  paragraph "המשפט הזה " _RenderSelectionFillParagraph selections=[6-52] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
  paragraph "מרקר ירוק" _RenderSelectionFillParagraph selections=[] spanBackgrounds(after the fix the mark layer keeps the original color; the main paragraph has them transparent)={#0}
ready dark_selected window=1280x860
finished
```
## watch.log
```
23:11:20 watching /tmp/shots_before
23:12:20 captured light_no_selection wid=8388611 size=1280x860
23:12:28 captured light_selected wid=8388611 size=1280x860
23:12:37 captured dark_no_selection wid=8388611 size=1280x860
23:12:45 captured dark_selected wid=8388611 size=1280x860
23:12:48 finished
23:05:59 watching /tmp/shots_after
23:08:16 captured light_no_selection wid=8388611 size=1280x860
23:08:24 captured light_selected wid=8388611 size=1280x860
23:08:33 captured dark_no_selection wid=8388611 size=1280x860
23:08:41 captured dark_selected wid=8388611 size=1280x860
23:08:44 finished
```
## Harness integration_test/shots_8484_test.dart (local only)
```dart
// Local-only helper for the #8484 screenshots (never committed).
// A personal book from a DOCX with Word highlight (w:highlight), drag
// selection over a sentence that is partly highlighted, light and dark.
// Run: flutter test integration_test/shots_8484_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _folder = '/tmp/shotdocs/Docx8484';
var _pointer = 900;
const _hl = 'המשפט הזה מסומן במרקר צהוב של וורד';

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

RenderParagraph? _paragraphWith(String s) {
  for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate()) {
    final rt = e.widget as RichText;
    if (rt.text.toPlainText().contains(s)) {
      return e.renderObject as RenderParagraph?;
    }
  }
  return null;
}

void _state(String name) {
  final nav = <String, int>{
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  final indexing = <String>{
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  };
  _note(
    'pre-shot $name nav=$nav indexing=$indexing '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
  final ctx = find.byType(Scaffold).evaluate().first;
  _note('  brightness=${Theme.of(ctx).brightness}');
  for (final s in [_hl, 'מרקר ירוק']) {
    final par = _paragraphWith(s);
    if (par == null) {
      _note('  paragraph "$s": not found');
      continue;
    }
    final bgs = <String>{};
    par.text.visitChildren((span) {
      if (span is TextSpan) {
        final c = span.style?.backgroundColor ?? span.style?.background?.color;
        if (c != null) bgs.add('#${c.toARGB32().toRadixString(16)}');
      }
      return true;
    });
    _note(
      '  paragraph "${s.length > 10 ? s.substring(0, 10) : s}" ${par.runtimeType} '
      'selections=${par.selections.map((r) => '${r.start}-${r.end}').toList()} '
      'spanBackgrounds(after the fix the mark layer keeps the original color; '
      'the main paragraph has them transparent)=$bgs',
    );
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(name);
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

/// Drag with the mouse from the start of "סימון:" to the middle of "ואחריו"
/// (RTL: first character's right edge to the last character's left edge).
Future<void> _dragSelect(WidgetTester tester) async {
  final par = _paragraphWith(_hl)!;
  final plain = par.text.toPlainText();
  final start = plain.indexOf('סימון');
  final end = plain.indexOf('ואחריו') + 3;
  Rect box(int i) => par
      .getBoxesForSelection(TextSelection(baseOffset: i, extentOffset: i + 1))
      .first
      .toRect();
  final a = par.localToGlobal(
    Offset(box(start).right - 1, box(start).center.dy),
  );
  final b = par.localToGlobal(Offset(box(end).left + 1, box(end).center.dy));
  _note('drag $start..$end from $a to $b (plain length ${plain.length})');
  final g = await tester.createGesture(
    kind: PointerDeviceKind.mouse,
    pointer: _pointer++,
  );
  await g.addPointer(location: a);
  await g.down(a);
  await _pumpFor(tester, const Duration(milliseconds: 300));
  for (var i = 1; i <= 20; i++) {
    await g.moveTo(Offset.lerp(a, b, i / 20)!);
    await tester.pump(const Duration(milliseconds: 30));
  }
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _clearSelection(WidgetTester tester) async {
  final par = _paragraphWith('שורה שלישית') ?? _paragraphWith(_hl);
  if (par == null) {
    final texts = [
      for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate())
        (e.widget as RichText).text.toPlainText(),
    ].where((t) => t.trim().isNotEmpty).map(
      (t) => t.length > 50 ? t.substring(0, 50) : t,
    );
    _note('richTexts: ${texts.toList()}');
    throw StateError('no paragraph');
  }
  // A click below the last line of the text clears the selection.
  final p = par.localToGlobal(Offset(par.size.width / 2, par.size.height + 120));
  final g = await tester.createGesture(
    kind: PointerDeviceKind.mouse,
    pointer: _pointer++,
  );
  await g.addPointer(location: p);
  await g.down(p);
  await tester.pump(const Duration(milliseconds: 50));
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(seconds: 1));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('selection over a Word highlight (#8484)', timeout: Timeout.none,
      (tester) async {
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
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await windowManager.setSize(const Size(1280, 860));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final cf = ctx.read<CustomFoldersBloc>();
    if (!cf.state.folders.any((f) => f.path == _folder)) {
      cf.add(const AddCustomFolder(_folder));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _waitUntil(tester, () => !cf.state.isSyncing);
    }
    TextBook? book;
    for (var i = 0; i < 60 && book == null; i++) {
      await _pumpFor(tester, const Duration(seconds: 2));
      DataRepository.instance.invalidateLibraryCache();
      final library = await DataRepository.instance.library;
      book = library
          .getAllBooks()
          .whereType<ConvertibleDocumentBook>()
          .where((b) => b.title.contains('8484'))
          .firstOrNull
          ?.toTextBook();
    }
    _note('personal book: ${book?.title} folders=${cf.state.folders.length}');
    tabs.add(AddTab(TextBookTab(book: book!, index: 0)));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 30 && _paragraphWith(_hl) == null; i++) {
      await _pumpFor(tester, const Duration(seconds: 3));
      if (i % 5 == 4) {
        final tab = tabs.state.currentTab! as TextBookTab;
        final texts = [
          for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate())
            (e.widget as RichText).text.toPlainText(),
        ].where((t) => t.trim().length > 12).map(
          (t) => t.length > 60 ? t.substring(0, 60) : t,
        );
        _note('wait $i bloc=${tab.bloc.state.runtimeType} texts=${texts.toList()}');
      }
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('tabs=${tabs.state.tabs.length} current=${tabs.state.currentTab?.runtimeType}');

    for (final dark in [false, true]) {
      settings.add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      final t = dark ? 'dark' : 'light';
      await _clearSelection(tester);
      await _shot(tester, '${t}_no_selection');
      await _dragSelect(tester);
      await _shot(tester, '${t}_selected');
      await _clearSelection(tester);
    }

    settings.add(const UpdateDarkMode(false));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
