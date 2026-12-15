DONE

# 7233s — real-app shots for 7233fd (issue #7233), run 2 (15.12, daas v41)

## Environment
Ubuntu 24.04 native (cloud), 4 cores, 15 GB; Flutter 3.50.1; rustc 1.97.0; WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF, from the github release tarball); Xvfb :99 1920x1080 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset. Font: Noto Sans Hebrew.
Library: v41-20261126162443 (DB + index parts, all sha256 verified per SHOTS.md).
Smart-search data (staged in /root/.local/share/otzaria/semantic-import/ — app adopted them by name/size/sha256, no api.github.com needed: the release lookup 403 is a ClientException → "unreachable" → staged release used):
- model-daas-p256-e4l8-v2 (github.com download URLs): model.onnx/tokenizer.json/model.json/LICENSE/NOTICE.md, all sha256 = assets/semantic/catalog.json, in semantic-import/meivin-qa491-onnx/.
- vectors-daas-p256-windows-v41-20261126162443: otzaria-vectors-bda2b58a-v41-base.manifest.json (sha256 a500387b… verified) + .oxv.zst.part-000/part-001 (sha256 = manifest), in semantic-import/vectors/ (parts kept as separate files — the manifest lists them by part name; no concatenation).
BEFORE = upstream/dev 1b20b6096; AFTER = 0c7d4897c (cherry-pick of 4fc249e74 + 52971582e onto the same dev, clean).
Test-harness changes vs run 1 (local only): open the left pane with ToggleLeftPane(true) (the TextBookTab openLeftPane flag did not show it), wait up to 90 s for the smart-mode segment, and pre-load repo.loadCoveredBookFilePaths() (the segment appears only after coverage is known).

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin
vectors info: SemanticVectorsSummary(true, bda2b58a580d1122ce519806aaf63b225ee907fc56fe4bb482321d7c71a898a8, otzaria/Daas-P256-v1, 41, v41-20261126162443, 1, [SemanticSegmentSummary(d5c58fcbd785f6df3c6df6cf373253a8, base, 0, 41, 3593182384)], 3593182384, false, false)
covered books loaded in 514s: count=8270 sample=[id:1, id:10, id:100] has id:3860=true
book="משנה ברורה" id=3860 lines=18119 showLeftPane=true searchViews=1
in-book "הגדרות חיפוש" buttons=1
advanced in-book dialog open=true semanticBook="משנה ברורה"
waited for smart-mode segment: found=true
semantic mode segment found=1; tapping it
before dialog: query="קריאת שמע על המיטה" order(widget value)=relevance includeLexical=true scopeMenus=0 texts=[חיפוש חכם (ניסיוני), תארו במילים שלכם את העניין שאתם מחפשים, , , , , שלב גם התאמה מילולית, איחוד טקסטים זהים, לפי רלוונטיות, , החיפוש מדויק יותר כשמצמצמים אותו לספרים או לקטגוריות מסוימות.]
before order menu open: label counts={לפי רלוונטיות: 2, לפי סדר קטלוגי: 1, לפי סדר הדורות: 1} popupRoutes=3 selected(widget value)=relevance
  menu item value=catalogue texts=[לפי סדר קטלוגי]
  menu item value=relevance texts=[לפי רלוונטיות, ]
  menu item value=generation texts=[לפי סדר הדורות]
pre-shot order_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready order_menu window=1280x800 view=1280x800 dpr=1.0
before menu closed; dialog still open=true order=relevance
before search done in 6s status=loaded items=30 morePages=true isDebugPreview=false message=null options.order=relevance tab.options.order=relevance query="קריאת שמע על המיטה" includeLexical=true tabTitle="חיפוש חכם: קריאת שמע על המיטה"
before result books: {משנה ברורה: 30}
before result 1: reference="משנה ברורה, סימן רלט" id=28746216117955 source=semantic semantic=0.6131 fused=0.0164
before result 2: reference="משנה ברורה, סימן סא" id=28746216113783 source=semantic semantic=0.6072 fused=0.0161
before result 3: reference="משנה ברורה, סימן סא" id=28746216113793 source=semantic semantic=0.6025 fused=0.0159
before result 4: reference="משנה ברורה, סימן רלה" id=28746216117900 source=semantic semantic=0.5512 fused=0.0156
before result 5: reference="משנה ברורה, סימן עג" id=28746216114008 source=semantic semantic=0.5330 fused=0.0154
before result 6: reference="משנה ברורה, סימן רלט" id=28746216117952 source=semantic semantic=0.5212 fused=0.0152
before result 7: reference="משנה ברורה, סימן עב" id=28746216113996 source=semantic semantic=0.5190 fused=0.0149
before result 8: reference="משנה ברורה, סימן תקעד" id=28746216127889 source=semantic semantic=0.5166 fused=0.0147
before result 9: reference="משנה ברורה, סימן לח" id=28746216113205 source=semantic semantic=0.5127 fused=0.0145
before result 10: reference="משנה ברורה, סימן רלט" id=28746216117954 source=semantic semantic=0.5111 fused=0.0143
before card rank=1 titleText="משנה ברורה, סימן רלט" rect=L16 T112 R942 B432
before card rank=2 titleText="משנה ברורה, סימן סא" rect=L16 T432 R942 B638
before card rank=3 titleText="משנה ברורה, סימן סא" rect=L16 T638 R942 B765
before card rank=4 titleText="משנה ברורה, סימן רלה" rect=L16 T765 R942 B1047
before results tab: order labels on screen={לפי רלוונטיות: 0, לפי סדר קטלוגי: 0, לפי סדר הדורות: 0} tabs=[משולב: משנה ברורה | ביאור הלכה, חיפוש חכם: קריאת שמע על המיטה]
pre-shot results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready results window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
15:47:40 watching /home/user/dl/shots_before
15:57:28 captured order_menu wid=8388611 size=1280x800
15:57:45 captured results wid=8388611 size=1280x800
15:57:45 finished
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
covered books loaded in 505s: count=8270 sample=[id:1, id:10, id:100] has id:3860=true
book="משנה ברורה" id=3860 lines=18119 showLeftPane=true searchViews=1
in-book "הגדרות חיפוש" buttons=1
advanced in-book dialog open=true semanticBook="משנה ברורה"
waited for smart-mode segment: found=true
semantic mode segment found=1; tapping it
after dialog: query="קריאת שמע על המיטה" order(widget value)=catalogue includeLexical=true scopeMenus=0 texts=[חיפוש חכם (ניסיוני), תארו במילים שלכם את העניין שאתם מחפשים, , , , , שלב גם התאמה מילולית, איחוד טקסטים זהים, לפי סדר קטלוגי, , החיפוש מדויק יותר כשמצמצמים אותו לספרים או לקטגוריות מסוימות.]
after order menu open: label counts={לפי רלוונטיות: 1, לפי סדר קטלוגי: 2, לפי סדר הדורות: 1} popupRoutes=3 selected(widget value)=catalogue
  menu item value=catalogue texts=[לפי סדר קטלוגי, ]
  menu item value=relevance texts=[לפי רלוונטיות]
  menu item value=generation texts=[לפי סדר הדורות]
pre-shot order_menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready order_menu window=1280x800 view=1280x800 dpr=1.0
after menu closed; dialog still open=true order=catalogue
after search done in 21s status=loaded items=30 morePages=true isDebugPreview=false message=null options.order=catalogue tab.options.order=catalogue query="קריאת שמע על המיטה" includeLexical=true tabTitle="חיפוש חכם: קריאת שמע על המיטה"
after result books: {משנה ברורה: 30}
after result 1: reference="משנה ברורה, הקדמה" id=28746216112135 source=semantic semantic=0.2091 fused=0.0013
after result 2: reference="משנה ברורה, הקדמה" id=28746216112137 source=semantic semantic=0.1072 fused=0.0004
after result 3: reference="משנה ברורה, הקדמה להלכות שבת" id=28746216112152 source=semantic semantic=0.1015 fused=0.0004
after result 4: reference="משנה ברורה, סימן א" id=28746216112157 source=semantic semantic=0.2075 fused=0.0013
after result 5: reference="משנה ברורה, סימן א" id=28746216112158 source=semantic semantic=0.1755 fused=0.0009
after result 6: reference="משנה ברורה, סימן א" id=28746216112159 source=semantic semantic=0.1693 fused=0.0008
after result 7: reference="משנה ברורה, סימן א" id=28746216112160 source=semantic semantic=0.1526 fused=0.0007
after result 8: reference="משנה ברורה, סימן א" id=28746216112161 source=semantic semantic=0.3193 fused=0.0038
after result 9: reference="משנה ברורה, סימן א" id=28746216112164 source=semantic semantic=0.1302 fused=0.0005
after result 10: reference="משנה ברורה, סימן א" id=28746216112165 source=semantic semantic=0.2188 fused=0.0014
after card rank=1 titleText="משנה ברורה, הקדמה" rect=L16 T160 R942 B360
after card rank=2 titleText="משנה ברורה, הקדמה" rect=L16 T360 R942 B560
after card rank=3 titleText="משנה ברורה, הקדמה להלכות שבת" rect=L16 T560 R942 B842
after results tab: order labels on screen={לפי רלוונטיות: 0, לפי סדר קטלוגי: 0, לפי סדר הדורות: 0} tabs=[משולב: משנה ברורה | ביאור הלכה, חיפוש חכם: קריאת שמע על המיטה]
pre-shot results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready results window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
15:57:54 watching /home/user/dl/shots_after
16:08:53 captured order_menu wid=8388611 size=1280x800
16:09:25 captured results wid=8388611 size=1280x800
16:09:25 finished
```

## PNGs (qa-shots/7233-real @ 1e23c3aa8b2fb1cc5f7c52ad183bcde5f8c7c5e2)
- after_order_menu.png 1280x800 144520B
- after_results.png 1280x800 202850B
- before_order_menu.png 1280x800 144230B
- before_results.png 1280x800 204503B
- compare_order_menu.png 2560x800 165604B
- compare_results.png 2560x800 371384B

## Test file (integration_test/shots_7233_test.dart, never committed)
```dart
// Local-only helper for the #7233 screenshots (never committed).
// Drives the real Otzaria Linux app with a real smart (semantic) search;
// shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6660_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria_search_engine/otzaria_search_engine.dart' show ResultsOrder;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = String.fromEnvironment('QUERY', defaultValue: 'קריאת שמע על המיטה');
const _bookTitle = String.fromEnvironment('BOOK', defaultValue: 'משנה ברורה');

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

Future<void> _shot(WidgetTester tester, String name, {bool allowDialog = false}) async {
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
  for (final e in find
      .descendant(of: root, matching: find.byType(RichText))
      .evaluate())
    (e.widget as RichText).text.toPlainText(),
];


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('in-book smart search order (#7233) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}');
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
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}');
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
      _note('semantic data not ready: running the app install job (enableAndDownload)');
      final sub = repo.availabilityChanges.listen((x) {
        if (x.phase != SemanticAvailabilityPhase.downloading || (x.progress?.checking ?? false)) {
          _note('  availability ${_avail(x)}');
        }
      });
      final started = DateTime.now();
      var finished = false;
      repo.enableAndDownload().whenComplete(() => finished = true);
      await _waitUntil(tester, () => finished, timeout: const Duration(minutes: 40));
      await sub.cancel();
      a = await repo.refresh();
      _note('install job finished in ${DateTime.now().difference(started).inSeconds}s: ${_avail(a)}');
    }
    if (!a.isUsable) _abort('smart search not usable: ${_avail(a)}', 8);
    _note('semantic model: modelChoice=${repo.modelChoice.name} activeModelChoice=${repo.activeModelChoice.name}');
    _note('vectors info: ${await repo.vectorsInfo()}');

    final covT0 = DateTime.now();
    final covered = await repo.loadCoveredBookFilePaths();
    _note('covered books loaded in ${DateTime.now().difference(covT0).inSeconds}s: count=${covered?.length} sample=${covered?.take(3).toList()} has id:3860=${covered?.contains('id:3860')}');
    // ---- open the long book with its in-book search pane
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == _bookTitle,
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: 0, commentators: const [], searchText: _query, openLeftPane: true);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 6));
    if (!(tab.bloc.state as TextBookLoaded).showLeftPane) {
      tab.bloc.add(const ToggleLeftPane(true));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    if (find.byType(TextBookSearchView).evaluate().isEmpty) {
      _note('no search view after ToggleLeftPane; tabs texts=${find.text('חיפוש').evaluate().length}; sending ctrl+F');
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    final loaded = tab.bloc.state as TextBookLoaded;
    _note('book="${loaded.book.title}" id=${book.id} lines=${loaded.content.length} showLeftPane=${loaded.showLeftPane} searchViews=${find.byType(TextBookSearchView).evaluate().length}');
    final gear = find.descendant(
      of: find.byType(TextBookSearchView),
      matching: find.byTooltip('הגדרות חיפוש'),
    );
    _note('in-book "הגדרות חיפוש" buttons=${gear.evaluate().length}');
    if (gear.evaluate().isEmpty) _abort('no in-book advanced search button', 13);
    await tester.tap(gear.first);
    final up = await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20), throwOnTimeout: false);
    _note('advanced in-book dialog open=$up semanticBook="${up ? (find.byType(SearchDialog).evaluate().first.widget as SearchDialog).semanticBook?.title : '-'}"');
    if (!up) _abort('dialog did not open', 6);
    await _pumpFor(tester, const Duration(seconds: 2));
    if (find.byType(SemanticModePanel).evaluate().isEmpty) {
      final seg = find.byKey(const ValueKey('search-dialog-semantic-mode'));
      final segUp = await _waitUntil(tester, () => seg.evaluate().isNotEmpty, timeout: const Duration(seconds: 90), throwOnTimeout: false);
      _note('waited for smart-mode segment: found=$segUp');
      _note('semantic mode segment found=${seg.evaluate().length}; tapping it');
      if (seg.evaluate().isEmpty) {
        final cov = SemanticSearchRepository.instance.coveredBookFilePaths;
        _note('covered=${cov?.length} bookPath=${BookIdentity.indexedFilePath(book)} inCovered=${cov?.contains(BookIdentity.indexedFilePath(book))} avail=${_avail(await repo.refresh())}');
        _abort('no smart-search mode segment', 9);
      }
      await tester.tap(seg.first);
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    final panel = find.byType(SemanticModePanel);
    if (panel.evaluate().isEmpty) _abort('smart-search panel did not show', 9);
    final field = find.byKey(const ValueKey('semantic-query-field'));
    final fieldText = field.evaluate().isEmpty ? null : find.descendant(of: field, matching: find.byType(EditableText));
    if (fieldText != null && fieldText.evaluate().isNotEmpty) {
      final cur = (fieldText.evaluate().first.widget as EditableText).controller.text;
      if (cur != _query) {
        await tester.enterText(fieldText.first, _query);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }
    final orderField = find.byKey(const ValueKey('semantic-order'));
    ResultsOrder orderValue() => (orderField.evaluate().first.widget as AppDropdownField<ResultsOrder>).value as ResultsOrder;
    final lex = find.byKey(const ValueKey('semantic-include-lexical'));
    _note('$_phase dialog: query="${fieldText == null || fieldText.evaluate().isEmpty ? '-' : (fieldText.evaluate().first.widget as EditableText).controller.text}" '
        'order(widget value)=${orderValue().name} includeLexical=${lex.evaluate().isEmpty ? '-' : (lex.evaluate().first.widget as FilterChip).selected} '
        'scopeMenus=${find.byType(SearchScopeMenuButton).evaluate().length} texts=${_textsUnder(panel).where((t) => t.trim().isNotEmpty).take(25).toList()}');
    await tester.tap(orderField.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final labels = {'לפי רלוונטיות': 0, 'לפי סדר קטלוגי': 0, 'לפי סדר הדורות': 0};
    for (final l in labels.keys.toList()) {
      labels[l] = find.text(l).evaluate().length;
    }
    _note('$_phase order menu open: label counts=$labels popupRoutes=${find.byType(PopupMenuItem<ResultsOrder>).evaluate().length} selected(widget value)=${orderValue().name}');
    for (final e in find.byType(PopupMenuItem<ResultsOrder>).evaluate()) {
      final w = e.widget as PopupMenuItem<ResultsOrder>;
      _note('  menu item value=${w.value?.name} texts=${_textsUnder(find.byWidget(w))}');
    }
    await _shot(tester, 'order_menu', allowDialog: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('$_phase menu closed; dialog still open=${find.byType(SearchDialog).evaluate().isNotEmpty} order=${orderValue().name}');

    final submit = find.byKey(const ValueKey('search-dialog-submit'));
    final before = tabs.state.tabs.whereType<SemanticSearchTab>().length;
    final t0 = DateTime.now();
    await tester.tap(submit.first);
    await _pumpFor(tester, const Duration(seconds: 1));
    SemanticSearchTab? stab;
    await _waitUntil(tester, () {
      final s = tabs.state.tabs.whereType<SemanticSearchTab>().toList();
      if (s.length <= before) return false;
      stab = s.last;
      final st = stab!.createdResultsBloc?.state;
      return st != null &&
          (st.status == SemanticResultsStatus.loaded ||
              st.status == SemanticResultsStatus.failed ||
              st.status == SemanticResultsStatus.unavailable);
    }, timeout: const Duration(minutes: 8));
    final st = stab!.resultsBloc.state;
    _note('$_phase search done in ${DateTime.now().difference(t0).inSeconds}s status=${st.status.name} items=${st.items.length} morePages=${st.morePages} isDebugPreview=${st.isDebugPreview} message=${st.message} '
        'options.order=${st.options?.order.name} tab.options.order=${stab!.options.order.name} query="${st.options?.query}" includeLexical=${st.options?.includeLexical} tabTitle="${stab!.title}"');
    if (st.status != SemanticResultsStatus.loaded || st.items.isEmpty) _abort('smart search returned no results', 11);
    if (st.isDebugPreview) _abort('debug preview results (not real)', 12);
    final books = <String, int>{};
    for (final it in st.items) {
      books[it.title] = (books[it.title] ?? 0) + 1;
    }
    _note('$_phase result books: $books');
    for (var i = 0; i < 10 && i < st.items.length; i++) {
      final it = st.items[i];
      _note('$_phase result ${i + 1}: reference="${it.reference}" id=${it.id} source=${it.source.name} semantic=${it.semanticScore?.toStringAsFixed(4)} fused=${it.fusedScore.toStringAsFixed(4)}');
    }
    await _waitUntil(tester, () => find.byType(SemanticResultCard).evaluate().isNotEmpty, timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 5));
    final cards = find.byType(SemanticResultCard).evaluate().map((e) => e.widget as SemanticResultCard).toList()
      ..sort((x, y) => x.rank.compareTo(y.rank));
    for (final w in cards.take(6)) {
      final r = _rectOf(find.byWidget(w).evaluate().first);
      _note('$_phase card rank=${w.rank} titleText="${w.titleText}" rect=${r == null ? '-' : _r(r)}');
    }
    final orderOnScreen = {for (final l in labels.keys) l: find.text(l).evaluate().length};
    _note('$_phase results tab: order labels on screen=$orderOnScreen tabs=${[for (final t in tabs.state.tabs) t.title]}');
    await _shot(tester, 'results');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
