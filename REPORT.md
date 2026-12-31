DONE

# Real-app screenshots for #8605 (hover on a personal note in the fixed page shape), Linux

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
Native Ubuntu 24.04, WPE runtime SDK 2.48.7 (sha ca7e706c... verified by the script) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib
Xvfb :99 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; window 1600x1000, DPR 1.0, light theme
```

## Library
SeforimLibrary pre-release v45-20261229144852, assets seforim-schema8.db.zst.part-000 (1992294400 B) + part-001 (232658415 B) (no seforim-schema7 assets in this release), sha256:
```
faacebbd30210a2767d47cec2e08a91b5320d0c03bfb3fa4946c508e71abfae3  seforim-schema8.db.zst.part-000
6b79e0c17ba87a6d4b6a3b7289f762fc22f4e5cf52bc349a3058119c5b006767  seforim-schema8.db.zst.part-001
```
fixed_page_edition rows: mikra-genesis-complete, mikra-exodus-complete, mikra-leviticus-complete, mikra-numbers-complete, mikra-deuteronomy-complete. No Talmud edition: Berakhot (book 103) has no fixed_page_source_book row -> TalmudDafAvailability.supports=false -> it opens in the legacy columns page shape. Shots are on Genesis 1 instead (same reader). No search index (not needed). Library deleted at the end.

## Code
- BEFORE = upstream/dev aa70ad07f2 (= merge-base of the branch)
- AFTER = fix/daf-note-hover-8605 @ bb4abae50 (7f27986ed test, bb4abae50 fix), checked out directly

## PNGs (qa-shots/8605-real @ e26ef668b0225c61e302056194e01e1353b74dae)
```
after_mouse_on_note.png 1600x1000 330687BB
after_mouse_outside.png 1600x1000 330727BB
before_mouse_on_note.png 1600x1000 330727BB
before_mouse_outside.png 1600x1000 330727BB
mouse_on_note_before_after.png 3208x1000 382583BB
mouse_outside_before_after.png 3208x1000 375864BB
note_popup_crop_before_after.png 1528x300 78349BB
compare AE: mouse_outside 0, mouse_on_note 30985 (diff box 390x80+916+403)
```
*_before_after.png = before | 8px grey | after. note_popup_crop = crop 760x300+740+320 of both.

## [SHOTS] log, before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
books named בראשית: [בראשית|תנ״ך, תורה|BookSource(o)]
book id=1 path=תנ״ך, תורה
bookId=בראשית lines=1584 line=31 plainStart="(כט) ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה"
anchor words="ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה"
notes now 1: [line=31 anchor="ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה" wordAnchored=true]
fixed page availability supports=true candidate=true id=1
loaded fixed=true columns=false
fixed page ok=true pages=1 labels=[בראשית, פרק א · נד]
note underline boxes=20 rows=3 [L1247 T356 R1361 B432, L1088 T356 R1247 B432, L980 T356 R1088 B432, L860 T356 R980 B432, L749 T356 R860 B432, L481 T356 R749 B432, L1409 T425 R1426 B501, L1316 T425 R1409 B501, L1223 T425 R1316 B501, L1108 T425 R1223 B501, L958 T425 R1108 B501, L751 T425 R958 B501, L481 T425 R751 B501, L1274 T494 R1426 B570, L1104 T494 R1274 B570, L1002 T494 R1104 B570, L899 T494 R1002 B570, L786 T494 R899 B570, L666 T494 R786 B570, L481 T494 R666 B570]
page rect L38 T134 R1487 B2183
pre-shot mouse_outside navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
state mouse_outside popupNoteText=0 popupTitle=0
ready mouse_outside window=1600x1000 view=1600x1000 dpr=1.0
hover at 1304,394
pre-shot mouse_on_note navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
state mouse_on_note popupNoteText=0 popupTitle=0
ready mouse_on_note window=1600x1000 view=1600x1000 dpr=1.0
finished
```
## [SHOTS] log, after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
books named בראשית: [בראשית|תנ״ך, תורה|BookSource(o)]
book id=1 path=תנ״ך, תורה
bookId=בראשית lines=1584 line=31 plainStart="(כט) ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה"
anchor words="ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה"
notes now 1: [line=31 anchor="ויאמר אלהים הנה נתתי לכם את כל עשב זרע זרע אשר על פני כל הארץ ואת כל העץ אשר בו פרי עץ זרע זרע לכם יהיה לאכלה" wordAnchored=true]
fixed page availability supports=true candidate=true id=1
loaded fixed=true columns=false
fixed page ok=true pages=1 labels=[בראשית, פרק א · נד]
note underline boxes=20 rows=3 [L1247 T356 R1361 B432, L1088 T356 R1247 B432, L980 T356 R1088 B432, L860 T356 R980 B432, L749 T356 R860 B432, L481 T356 R749 B432, L1409 T425 R1426 B501, L1316 T425 R1409 B501, L1223 T425 R1316 B501, L1108 T425 R1223 B501, L958 T425 R1108 B501, L751 T425 R958 B501, L481 T425 R751 B501, L1274 T494 R1426 B570, L1104 T494 R1274 B570, L1002 T494 R1104 B570, L899 T494 R1002 B570, L786 T494 R899 B570, L666 T494 R786 B570, L481 T494 R666 B570]
page rect L38 T134 R1487 B2183
pre-shot mouse_outside navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
state mouse_outside popupNoteText=0 popupTitle=0
ready mouse_outside window=1600x1000 view=1600x1000 dpr=1.0
hover at 1304,394
pre-shot mouse_on_note navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
state mouse_on_note popupNoteText=1 popupTitle=1
ready mouse_on_note window=1600x1000 view=1600x1000 dpr=1.0
finished
```
## watch.log
```
13:49:20 watching /root/work/shots_before_134920
13:51:11 captured mouse_outside wid=8388611 size=1600x1000
13:51:14 captured mouse_on_note wid=8388611 size=1600x1000
13:51:16 finished
13:51:23 watching /root/work/shots_after_135123
13:53:21 captured mouse_outside wid=8388611 size=1600x1000
13:53:23 captured mouse_on_note wid=8388611 size=1600x1000
13:53:26 finished
```

## Not as planned
- Berakhot 2a is not available in the fixed page shape in v45 (see Library). First runs on Berakhot fell back to columns; then Genesis 1:2 and 1:7 notes fitted one row; 1:29 (23 words) spans 3 rows and was used. One run on 1:29 made a line note (no word anchor) because the line has &thinsp;; the harness now strips HTML entities from the anchor words. Only the last BEFORE run and the single AFTER run are used.
- The automatic heartbeat loop was not allowed in this environment; heartbeats were made by hand.

## Test file used (local only)
```dart
// Local-only helper for the #8605 screenshots (never committed).
// Real Otzaria Linux app: Genesis 1 (Mikraot Gedolot) in the fixed page shape, a personal
// note on verse 1:29 (over two lines), mouse outside / on the note.
// Run: flutter test integration_test/shots_8605_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_changes.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tzurat_hadaf/repository/fixed_page_preferences.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_availability.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _noteText = 'הערה לדוגמה: מכאן שלאדם הראשון לא הותר לאכול בשר.';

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

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _texts(bool Function(String) test) => [
  for (final e in find.byType(RichText).evaluate())
    if (test((e.widget as RichText).text.toPlainText()))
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
  final busy = _texts((t) => t.contains('אינדוקס'));
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && snacks == 0 && dialogs == 0 && busy.isEmpty;
}

Future<void> _shot(WidgetTester tester, String name, {Duration settle = const Duration(seconds: 2)}) async {
  await _pumpFor(tester, settle);
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 2));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 3));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final popup = _texts((t) => t.contains(_noteText.substring(0, 12)));
  final popupTitle = _texts((t) => t.trim() == 'הערה אישית');
  _note('state $name popupNoteText=${popup.length} popupTitle=${popupTitle.length}');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

/// The rows (page coordinates converted to global) of every note underline.
List<Rect> _noteRects() {
  final rects = <Rect>[];
  for (final e in find.byType(DafSelectablePage).evaluate()) {
    final w = e.widget as DafSelectablePage;
    final box = e.renderObject;
    if (box is! RenderBox || !box.hasSize || !box.attached) continue;
    for (final d in w.decorations) {
      if (d.style != DafDecorationStyle.underline) continue;
      for (final r in w.page.boxesForRange(d.range.element, d.range.start, d.range.end)) {
        final tl = box.localToGlobal(w.page.fromPage(r.topLeft, box.size));
        final br = box.localToGlobal(w.page.fromPage(r.bottomRight, box.size));
        rects.add(Rect.fromPoints(tl, br));
      }
    }
  }
  return rects;
}

String _r(Rect r) => 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('daf note hover (#8605) $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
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
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath');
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    _uiCheck('$_phase/startup');
    await windowManager.setSize(const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'בראשית').toList();
    _note('books named בראשית: ${[for (final b in books) '${b.title}|${b.categoryPath}|${b.source}']}');
    final book = books.firstWhere((b) => b.categoryPath?.contains('תורה') ?? false, orElse: () => books.first);
    _note('book id=${book.id} path=${book.categoryPath}');
    final bookId = personalNotesBookKey(book);

    // Same starting state in both phases: no notes on the book, then one note.
    final repo = PersonalNotesRepository();
    for (final n in await repo.loadStoredNotes(bookId)) {
      await repo.removeNote(noteId: n.id);
    }
    final content = await repo.loadBookContent(bookId);
    final lines = content.split('\n');
    String strip(String t) => t
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll(RegExp(r'&[a-zA-Z#0-9]+;'), ' ')
        .replaceAll('\u05BE', ' ')
        .replaceAll(RegExp('[\u0591-\u05C7]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    for (var i = 0; i < 8 && i < lines.length; i++) {
      final t = strip(lines[i]);
      _note('line ${i + 1}: "${t.substring(0, t.length.clamp(0, 120))}"');
    }
    final lineIdx = lines.indexWhere((l) => strip(l).contains('הנה נתתי לכם את כל עשב'));
    if (lineIdx < 0) _abort('no line with הנה נתתי לכם', 6);
    final plain = strip(lines[lineIdx]);
    _note('bookId=$bookId lines=${lines.length} line=${lineIdx + 1} plainStart="${plain.substring(0, plain.length.clamp(0, 140))}"');
    final words = plain.split(' ');
    final start = words.indexWhere((w) => w.contains('ויאמר'));
    final from = start < 0 ? 0 : start;
    final selected = words.sublist(from, words.length).join(' ');
    _note('anchor words="$selected"');
    final added = await repo.addNote(
      bookId: bookId,
      lineNumber: lineIdx + 1,
      content: _noteText,
      contentPlain: _noteText,
      contentFormat: PersonalNoteContentFormat.plain,
      selectedText: selected,
    );
    PersonalNotesChanges.notify(bookId);
    _note('notes now ${added.length}: ${[for (final n in added) 'line=${n.lineNumber} anchor="${n.anchorText}" wordAnchored=${n.isWordAnchored}']}');

    await FixedPagePreferences.save(book, true);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: book,
      index: lineIdx,
      commentators: const [],
      splitedView: false,
      showFixedPageView: true,
    );
    await TalmudDafAvailability.ensureLoaded();
    _note('fixed page availability supports=${TalmudDafAvailability.supports(book)} candidate=${TalmudDafAvailability.isCandidate(book)} id=${book.id}');
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 3));
    var st = tab.bloc.state as TextBookLoaded;
    _note('loaded fixed=${st.showFixedPageView} columns=${st.showPageShapeView}');
    if (!st.showFixedPageView) {
      tab.bloc.add(const ToggleFixedPageView(true));
      await _pumpFor(tester, const Duration(seconds: 3));
      st = tab.bloc.state as TextBookLoaded;
      _note('after toggle fixed=${st.showFixedPageView} columns=${st.showPageShapeView}');
    }
    final ok = await _waitUntil(
      tester,
      () => _noteRects().isNotEmpty,
      timeout: const Duration(minutes: 4),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    final pages = find.byType(DafSelectablePage).evaluate().toList();
    _note('fixed page ok=$ok pages=${pages.length} labels=${[for (final e in pages) (e.widget as DafSelectablePage).semanticsLabel]}');
    if (!ok) {
      _note('texts on screen: ${_texts((t) => t.length > 3 && t.length < 120).take(60).toList()}');
      _abort('fixed page with the note underline did not appear', 7);
    }
    final rects = _noteRects();
    final rows = <int>{for (final r in rects) r.center.dy.round()};
    _note('note underline boxes=${rects.length} rows=${rows.length} ${[for (final r in rects) _r(r)]}');

    // Shot 1: mouse outside the note (top-left of the window, over the page margin).
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final pageBox = pages.first.renderObject! as RenderBox;
    final pageRect = pageBox.localToGlobal(Offset.zero) & pageBox.size;
    _note('page rect ${_r(pageRect)}');
    final outside = Offset(pageRect.center.dx, (pageRect.bottom - 40).clamp(0, 940).toDouble());
    await mouse.addPointer(location: outside);
    await mouse.moveTo(outside);
    await _shot(tester, 'mouse_outside');

    // Shot 2: mouse on the note, ~1 s.
    final target = rects.first.center;
    _note('hover at ${target.dx.round()},${target.dy.round()}');
    await mouse.moveTo(target - const Offset(2, 0));
    await tester.pump(const Duration(milliseconds: 50));
    await mouse.moveTo(target);
    await _shot(tester, 'mouse_on_note', settle: const Duration(milliseconds: 1200));

    // Clean up so the next phase starts the same.
    await mouse.moveTo(outside);
    await mouse.removePointer();
    for (final n in await repo.loadStoredNotes(bookId)) {
      await repo.removeNote(noteId: n.id);
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
