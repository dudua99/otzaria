DONE

# 2445s — real-app shots for 2445s14b-qa (issue #2445), 16.12

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); Xvfb :99 1920x1080 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset; font Noto Sans Hebrew.
Library v41-20261126162443 (DB + index, sha256 verified). Smart search: model-daas-p256-e4l8-v2 (5 files, sha256 = catalog.json) in semantic-import/meivin-qa491-onnx/, vectors-daas-p256-windows-v41-20261126162443 manifest (a500387b…) + 2 parts (sha256 = manifest) in semantic-import/vectors/; the app adopted them via enableAndDownload (staged=true) and installed them in the first run.
BEFORE = upstream/dev 1b20b6096; AFTER = 18bc553fc (branch head; its merge-base with dev is 1b20b6096, so no cherry-pick needed). Window 1280x800, DPR 1.
Book changed from the note: משנה ברורה is not among the all-library results for the query, so it is not in the tree; used שולחן ערוך, אורח חיים (id:382) and heading סימן רלט.
Not as planned: run 1 picked the text field as the book row (find.text matches EditableText) and enterText('') did not clear the book finder; fixed by matching Text widgets only and clearing with Esc in the focused field (the field's own handler).

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin
vectors info: SemanticVectorsSummary(true, bda2b58a580d1122ce519806aaf63b225ee907fc56fe4bb482321d7c71a898a8, otzaria/Daas-P256-v1, 41, v41-20261126162443, 1, [SemanticSegmentSummary(d5c58fcbd785f6df3c6df6cf373253a8, base, 0, 41, 3593182384)], 3593182384, false, false)
before/all-library search settled=true in 6s status=loaded items=30 hasMore=true facets=[/] lineRange=null
before/all-library result books: {דור המלקטים על יורה דעה: 1, סידור חב"ד לימות החול: 1, מנורת המאור: 1, חברותא על ברכות: 2, אספקלריה אותיות נ - ת: 1, בלבבי משכן אבנה - ד: 1, דור המלקטים על אורח חיים: 3, קיצור ש״ע ילקוט יוסף החדש - אורח חיים: 1, ליקוטי הלכות: 1, שולחן ערוך, אורח חיים: 1, כל בו: 1, חברותא על פסחים: 1, דרך החיים: 1, נתינת הדורות על סדר הדורות: 1, פרי עץ חיים: 2, דברי יואל על המועדים: 2, פסקי הסידור: 1, ירושלמי מבואר ומפורש על מועד קטן: 1, קובץ שיטות קמאי על ברכות: 3, פירושים והערות מהרב יהושע הרטמן על נצח ישראל: 1, כתבי רבי אברהם אזולאי: 1, התעוררות תשובה חלק ג: 1, פירושים והערות מהרב יהושע הרטמן על אור חדש: 1}
before/all-library result 1: reference="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" line(segment)=117927 file=id:8042 source=both
before/all-library result 2: reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" line(segment)=682 file=id:1398 source=both
before/all-library result 3: reference="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" line(segment)=529 file=id:3749 source=both
before/all-library result 4: reference="חברותא על ברכות, פרק ראשון - מאימתי, דף ד:" line(segment)=256 file=id:6794 source=both
before/all-library result 5: reference="חברותא על ברכות, פרק ראשון - מאימתי, דף ח:" line(segment)=567 file=id:6794 source=both
facet tree panels=1 trees=1
book finder fields=1
filtered list rows matching "שולחן ערוך, אורח חיים"=1 texts=[איתור ספר…, , , , שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף], (1)]
before/book search settled=true in 0s status=loaded items=30 hasMore=true facets=[/הלכה/שולחן ערוך/id:382] lineRange=null
before/book result books: {שולחן ערוך, אורח חיים: 30}
before/book result 1: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1912 file=id:382 source=semantic
before/book result 2: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1911 file=id:382 source=semantic
before/book result 3: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1913 file=id:382 source=semantic
before/book result 4: reference="שולחן ערוך, אורח חיים, סימן פח" line(segment)=728 file=id:382 source=semantic
before/book result 5: reference="שולחן ערוך, אורח חיים, סימן נח" line(segment)=520 file=id:382 source=semantic
finder text before clearing="שולחן ערוך, אורח חיים"
finder text after clearing=""
before tree after choosing book: rows=19 bookAt=16 around=[(30), , , שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף], (30)]
before headings under book visible: הקדמה=0 סימן א=0 סימן ב=0
book row rect=L1033 T344 R1116 B364 filter rect=L970 T96 R1205 B800
pre-shot book_selected navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready book_selected window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
03:50:54 watching /home/user/dl/shots_before
03:52:03 captured book_selected wid=8388611 size=1280x800
03:52:04 finished
```

## [SHOTS] log AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin
vectors info: SemanticVectorsSummary(true, bda2b58a580d1122ce519806aaf63b225ee907fc56fe4bb482321d7c71a898a8, otzaria/Daas-P256-v1, 41, v41-20261126162443, 1, [SemanticSegmentSummary(d5c58fcbd785f6df3c6df6cf373253a8, base, 0, 41, 3593182384)], 3593182384, false, false)
after/all-library search settled=true in 6s status=loaded items=30 hasMore=true facets=[/] lineRange=null
after/all-library result books: {דור המלקטים על יורה דעה: 1, סידור חב"ד לימות החול: 1, מנורת המאור: 1, חברותא על ברכות: 2, אספקלריה אותיות נ - ת: 1, בלבבי משכן אבנה - ד: 1, דור המלקטים על אורח חיים: 3, קיצור ש״ע ילקוט יוסף החדש - אורח חיים: 1, ליקוטי הלכות: 1, שולחן ערוך, אורח חיים: 1, כל בו: 1, חברותא על פסחים: 1, דרך החיים: 1, נתינת הדורות על סדר הדורות: 1, פרי עץ חיים: 2, דברי יואל על המועדים: 2, פסקי הסידור: 1, ירושלמי מבואר ומפורש על מועד קטן: 1, קובץ שיטות קמאי על ברכות: 3, פירושים והערות מהרב יהושע הרטמן על נצח ישראל: 1, כתבי רבי אברהם אזולאי: 1, התעוררות תשובה חלק ג: 1, פירושים והערות מהרב יהושע הרטמן על אור חדש: 1}
after/all-library result 1: reference="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" line(segment)=117927 file=id:8042 source=both
after/all-library result 2: reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" line(segment)=682 file=id:1398 source=both
after/all-library result 3: reference="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" line(segment)=529 file=id:3749 source=both
after/all-library result 4: reference="חברותא על ברכות, פרק ראשון - מאימתי, דף ד:" line(segment)=256 file=id:6794 source=both
after/all-library result 5: reference="חברותא על ברכות, פרק ראשון - מאימתי, דף ח:" line(segment)=567 file=id:6794 source=both
facet tree panels=1 trees=1
book finder fields=1
filtered list rows matching "שולחן ערוך, אורח חיים"=1 texts=[איתור ספר…, , , , שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף], (1)]
after/book search settled=true in 0s status=loaded items=30 hasMore=true facets=[/הלכה/שולחן ערוך/id:382] lineRange=null
after/book result books: {שולחן ערוך, אורח חיים: 30}
after/book result 1: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1912 file=id:382 source=semantic
after/book result 2: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1911 file=id:382 source=semantic
after/book result 3: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1913 file=id:382 source=semantic
after/book result 4: reference="שולחן ערוך, אורח חיים, סימן פח" line(segment)=728 file=id:382 source=semantic
after/book result 5: reference="שולחן ערוך, אורח חיים, סימן נח" line(segment)=520 file=id:382 source=semantic
finder text before clearing="שולחן ערוך, אורח חיים"
finder text after clearing=""
after tree after choosing book: rows=29 bookAt=16 around=[(30), , , שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף], (30), סימן א, סימן ב, סימן ג, סימן ד, סימן ה, סימן ו, סימן ז, סימן ח, סימן ט]
after headings under book visible: הקדמה=0 סימן א=1 סימן ב=1
book row rect=L1033 T344 R1104 B364 filter rect=L970 T96 R1205 B800
pre-shot book_selected navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready book_selected window=1280x800 view=1280x800 dpr=1.0
scrollables in tree=2
scrollable axis=AxisDirection.right rect=L1018 T116 R1143 B140
scrollable axis=AxisDirection.down rect=L970 T156 R1205 B800
drags=43
heading "סימן רלט" rows=1
after/heading search settled=true in 0s status=loaded items=4 hasMore=false facets=[/הלכה/שולחן ערוך/id:382] lineRange=id:382 1911-1915
after/heading result books: {שולחן ערוך, אורח חיים: 4}
after/heading result 1: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1912 file=id:382 source=semantic
after/heading result 2: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1911 file=id:382 source=semantic
after/heading result 3: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1913 file=id:382 source=semantic
after/heading result 4: reference="שולחן ערוך, אורח חיים, סימן רלט" line(segment)=1914 file=id:382 source=semantic
after/heading range check: 4 items, outside range [1911, 1915) = 0 []
heading row rect=L1004 T236 R1131 B256
pre-shot heading_selected navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready heading_selected window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
03:46:16 watching /home/user/dl/shots_after
03:47:25 captured book_selected wid=8388611 size=1280x800
03:47:50 captured heading_selected wid=8388611 size=1280x800
03:47:51 finished
```

## PNGs (qa-shots/2445-real @ a4eb594f28ac80fe9b27153b7db91a62519c15e9)
- after_book_selected.png 1280x800 200364B
- after_heading_selected.png 1280x800 199237B
- before_book_selected.png 1280x800 196081B
- compare_tree_panel.png 520x720 24137B

## Test file (integration_test/shots_2445_test.dart, never committed)
```dart
// Local-only helper for the #2445 screenshots (never committed).
// Drives the real Otzaria Linux app with a real smart (semantic) search;
// shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_2445_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/semantic_search/view/semantic_search_results_screen.dart';
import 'package:otzaria/semantic_search/view/widgets/semantic_facet_filtering.dart';
import 'package:otzaria/semantic_search/models/semantic_result_item.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/bloc/semantic_results_state.dart';
import 'package:otzaria/semantic_search/models/semantic_availability.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/semantic_search/view/semantic_mode_panel.dart';
import 'package:otzaria/semantic_search/view/widgets/semantic_result_card.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/semantic_search_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/result_card_frame.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart'
    show ResultsOrder;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = String.fromEnvironment(
  'QUERY',
  defaultValue: 'קריאת שמע על המיטה',
);
const _bookTitle = String.fromEnvironment(
  'BOOK',
  defaultValue: 'שולחן ערוך, אורח חיים',
);
const _heading = String.fromEnvironment('HEADING', defaultValue: 'סימן רלט');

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

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label, {bool allowDialog = false}) {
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
  return heOk &&
      !enAny &&
      busy.isEmpty &&
      prog == 0 &&
      snacks == 0 &&
      (allowDialog || dialogs == 0);
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  bool allowDialog = false,
}) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name', allowDialog: allowDialog);
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)', allowDialog: allowDialog);
  }
  if (!ok) _note('WARNING: UI not clean before shot $name (continuing)');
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
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

String _avail(SemanticAvailability a) =>
    'phase=${a.phase.name} consent=${a.consentGranted} usable=${a.isUsable} '
    'installedDataUsable=${a.installedDataUsable} staged=${a.stagedDataFound} '
    'hidden=${a.hiddenReason?.name} failure=${a.failure?.kind.name}:${a.failure?.message} '
    'progress=${a.progress == null ? '-' : '${a.progress!.item.name} ${a.progress!.receivedBytes}/${a.progress!.totalBytes} step=${a.progress!.step}/${a.progress!.stepCount} checking=${a.progress!.checking} staged=${a.progress!.staged}'}';

/// Texts of every Text/RichText under [root].
List<String> _textsUnder(Finder root) => [
  for (final e
      in find.descendant(of: root, matching: find.byType(RichText)).evaluate())
    (e.widget as RichText).text.toPlainText(),
];

dynamic _lineRangeOf(Object? options) {
  try {
    return (options as dynamic).lineRange;
  } catch (_) {
    return null;
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smart search heading filter (#2445) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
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
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _uiCheck('$_phase/startup');

    final repo = SemanticSearchRepository.instance;
    var a = await repo.refresh();
    _note('semantic availability at start: ${_avail(a)}');
    if (!a.consentGranted) {
      await SearchFeedbackService.instance.grant();
      a = await repo.refresh();
      _note('consent granted via SearchFeedbackService: ${_avail(a)}');
    }
    if (!a.isUsable) {
      _note(
        'semantic data not ready: running the app install job (enableAndDownload)',
      );
      final sub = repo.availabilityChanges.listen((x) {
        if (x.phase != SemanticAvailabilityPhase.downloading ||
            (x.progress?.checking ?? false)) {
          _note('  availability ${_avail(x)}');
        }
      });
      final started = DateTime.now();
      var finished = false;
      repo.enableAndDownload().whenComplete(() => finished = true);
      await _waitUntil(
        tester,
        () => finished,
        timeout: const Duration(minutes: 40),
      );
      await sub.cancel();
      a = await repo.refresh();
      _note(
        'install job finished in ${DateTime.now().difference(started).inSeconds}s: ${_avail(a)}',
      );
    }
    if (!a.isUsable) _abort('smart search not usable: ${_avail(a)}', 8);
    _note(
      'semantic model: modelChoice=${repo.modelChoice.name} activeModelChoice=${repo.activeModelChoice.name}',
    );
    _note('vectors info: ${await repo.vectorsInfo()}');

    // ---- global smart search
    final nav = ctx.read<NavigationBloc>();
    final tab = SemanticSearchTab(
      runOnFirstShow: true,
      options: const SemanticQueryOptions(query: _query),
    );
    tabs.add(AddTab(tab));
    nav.add(const NavigateToScreen(Screen.search));
    bool settled() {
      final s = tab.resultsBloc.state.status;
      return s == SemanticResultsStatus.loaded ||
          s == SemanticResultsStatus.failed ||
          s == SemanticResultsStatus.cancelled;
    }

    Future<void> waitSearch(String label) async {
      await _pumpFor(tester, const Duration(seconds: 1));
      final t0 = DateTime.now();
      final ok = await _waitUntil(
        tester,
        settled,
        timeout: const Duration(minutes: 6),
        throwOnTimeout: false,
      );
      final s = tab.resultsBloc.state;
      final lr = _lineRangeOf(s.options);
      _note(
        '$label search settled=$ok in ${DateTime.now().difference(t0).inSeconds}s '
        'status=${s.status.name} items=${s.items.length} hasMore=${s.hasMore} '
        'facets=${s.options?.facets} '
        'lineRange=${lr == null ? null : '${lr.filePath} ${lr.start}-${lr.end}'}',
      );
      final books = <String, int>{};
      for (final it in s.items) {
        books[it.title] = (books[it.title] ?? 0) + 1;
      }
      _note('$label result books: $books');
      for (var i = 0; i < s.items.length && i < 5; i++) {
        final it = s.items[i];
        _note(
          '$label result ${i + 1}: reference="${it.reference}" line(segment)=${it.segment} file=${it.filePath} source=${it.source.name}',
        );
      }
    }

    await _waitUntil(
      tester,
      () => find.byType(SemanticSearchResultsScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await waitSearch('$_phase/all-library');
    await _pumpFor(tester, const Duration(seconds: 3));
    final filtering = find.byType(SemanticFacetFiltering);
    _note(
      'facet tree panels=${filtering.evaluate().length} trees=${find.byType(SearchNavigationTree).evaluate().length}',
    );
    if (filtering.evaluate().isEmpty) _abort('no facet filter panel', 20);

    List<String> treeTexts() => [
      for (final t in _textsUnder(filtering))
        if (t.trim().isNotEmpty) t.trim(),
    ];

    // ---- choose the one text book via the tree's book finder
    final finder = find.descendant(
      of: filtering,
      matching: find.byType(EditableText),
    );
    _note('book finder fields=${finder.evaluate().length}');
    if (finder.evaluate().isEmpty) _abort('no book finder field', 21);
    await tester.tap(finder.first);
    await tester.enterText(finder.first, _bookTitle);
    await _pumpFor(tester, const Duration(seconds: 2));
    final bookRow = find.descendant(
      of: filtering,
      matching: find.byWidgetPredicate(
        (w) => w is Text && w.data == _bookTitle,
      ),
    );
    _note(
      'filtered list rows matching "$_bookTitle"=${bookRow.evaluate().length} texts=${treeTexts().take(20).toList()}',
    );
    if (bookRow.evaluate().isEmpty) _abort('book not in filter list', 22);
    await tester.tap(bookRow.first);
    await waitSearch('$_phase/book');
    String fieldText() =>
        (finder.evaluate().first.widget as EditableText).controller.text;
    _note('finder text before clearing="${fieldText()}"');
    await tester.tap(finder.first);
    await _pumpFor(tester, const Duration(milliseconds: 600));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    if (fieldText().isNotEmpty) {
      final c = (finder.evaluate().first.widget as EditableText).controller;
      c.clear();
      await tester.enterText(finder.first, '');
      _note('escape did not clear; cleared controller directly');
    }
    // move focus away from the field so its caret is not in the shot
    FocusManager.instance.primaryFocus?.unfocus();
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('finder text after clearing="${fieldText()}"');
    final tt = treeTexts();
    final bi = tt.indexOf(_bookTitle);
    _note(
      '$_phase tree after choosing book: rows=${tt.length} bookAt=$bi '
      'around=${bi < 0 ? tt.take(30).toList() : tt.sublist(bi > 3 ? bi - 3 : 0, (bi + 12).clamp(0, tt.length))}',
    );
    _note(
      '$_phase headings under book visible: הקדמה=${find.descendant(of: filtering, matching: find.text('הקדמה')).evaluate().length} '
      'סימן א=${find.descendant(of: filtering, matching: find.text('סימן א')).evaluate().length} '
      'סימן ב=${find.descendant(of: filtering, matching: find.text('סימן ב')).evaluate().length}',
    );
    final bookRect = bookRow.evaluate().isEmpty
        ? null
        : _rectOf(bookRow.evaluate().first);
    _note(
      'book row rect=${bookRect == null ? '-' : _r(bookRect)} filter rect=${_r(_rectOf(filtering.evaluate().first)!)}',
    );
    await _shot(tester, 'book_selected');

    if (_phase == 'after') {
      final target = find.descendant(
        of: filtering,
        matching: find.byWidgetPredicate(
          (w) => w is Text && w.data == _heading,
        ),
      );
      final scrollable = find.descendant(
        of: filtering,
        matching: find.byType(Scrollable),
      );
      _note('scrollables in tree=${scrollable.evaluate().length}');
      Rect? treeRect;
      for (final e in scrollable.evaluate()) {
        final w = e.widget as Scrollable;
        final r = _rectOf(e);
        _note(
          'scrollable axis=${w.axisDirection} rect=${r == null ? '-' : _r(r)}',
        );
        if (r != null &&
            (w.axisDirection == AxisDirection.down ||
                w.axisDirection == AxisDirection.up) &&
            r.height > 200 &&
            (treeRect == null || r.height > treeRect.height)) {
          treeRect = r;
        }
      }
      if (treeRect == null) _abort('no vertical tree scrollable', 24);
      var drags = 0;
      while (target.evaluate().isEmpty && drags < 300) {
        await tester.dragFrom(treeRect.center, const Offset(0, -250));
        await _pumpFor(tester, const Duration(milliseconds: 250));
        drags++;
      }
      _note('drags=$drags');
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('heading "$_heading" rows=${target.evaluate().length}');
      if (target.evaluate().isEmpty) _abort('heading row not found', 23);
      await tester.ensureVisible(target.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(target.first);
      await waitSearch('after/heading');
      final s = tab.resultsBloc.state;
      final range = _lineRangeOf(s.options);
      if (range != null) {
        final outside = [
          for (final it in s.items)
            if (it.segment < range.start ||
                (range.end != null && it.segment >= range.end!))
              '${it.reference}@${it.segment}',
        ];
        _note(
          'after/heading range check: ${s.items.length} items, outside range [${range.start}, ${range.end}) = ${outside.length} $outside',
        );
      } else {
        _note('after/heading: NO lineRange in state');
      }
      await _pumpFor(tester, const Duration(seconds: 2));
      final hr = target.evaluate().isEmpty
          ? null
          : _rectOf(target.evaluate().first);
      _note('heading row rect=${hr == null ? '-' : _r(hr)}');
      await _shot(tester, 'heading_selected');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
