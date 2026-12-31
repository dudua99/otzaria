DONE

# Real-app screenshots for #7948 (smart-search tree without counts), Linux

Real Otzaria Linux debug binary (flutter test integration_test/shots_7948_test.dart -d linux), Xvfb :99 + openbox, window captured by shot_watch.sh (ImageMagick import). No widget-test rendering. The smart search really ran (isDebugPreview=false).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Mem:              15           0           5           0          10          15
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
Native Ubuntu 24.04, WPE runtime SDK 2.48.7 (sha ca7e706c… verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib
Locale he_IL.UTF-8 (LANG/LC_ALL/LANGUAGE=he); window 1280x800, DPR 1.0, light theme
```

## Code
- BEFORE = upstream/dev aa70ad07f2 (also the merge-base of the branch)
- AFTER = fix/smart-search-tree-counts-7948 @ b66316a65 (9e2a8fc2c test, 8b0c04164 fix, b66316a65 comments), checked out directly

## Library and smart-search data (new vs 7686a: dev now uses the engine's keyed vectors and the bundled catalog profile daas-p256-e4l8-v2; the qa491/v41 staging is ignored)
- Library DB SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001 → books/seforim.db; index of the same tag (parts 000/001; part-002 does not exist).
- Vectors: release vectors-daas-p256-keyed-v44-20261218123905: otzaria-vectors-bda2b58a-v44-base.manifest.json, .ivf.faiss.zst.part-000/001 (sha 44c48234… / 2516ddc0…, = manifest), keys.olk, keys.oka, gates.json, validation.json → <root>/semantic-import/vectors/. Asset names found with git ls-remote --tags + HEAD requests (api.github.com and expanded_assets are 403).
- Model: model-daas-p256-e4l8-v2 model.onnx/tokenizer.json/model.json/LICENSE/NOTICE.md (sha = catalog) → <root>/semantic-import/meivin-qa491-onnx/.
- Installed by the app's own job (enableAndDownload, offline mode ON only during the job, 129 s) → phase=ready, vectors bda2b58a, otzaria/Daas-P256-v1, library 44. No catalog override (the first attempt with the 7686a override left a cached catalog without 'recommended' in books/semantic-model-catalog.json; it was deleted).
- /etc/hosts blocked raw.githubusercontent.com during the runs, restored afterwards.

## PNGs (qa-shots/7948-real @ e6ea4032c082f8a9564fb477d8c16b4f24437532)
```
after_smart_tree.png 1280x800 120984B
after_smart_tree_narrowed.png 1280x800 155094B
before_smart_tree.png 1280x800 133686B
before_smart_tree_narrowed.png 1280x800 176139B
smart_tree_before_after.png 2568x800 166719B
smart_tree_narrowed_before_after.png 2568x800 202921B
compare AE: smart_tree 54085, smart_tree_narrowed 79810
```
*_before_after.png = before | 8px grey | after.

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
semantic availability at start: phase=needsDownload consent=true usable=false installedDataUsable=false staged=true hidden=null failure=null:null progress=-
semantic data not ready: running the app install job (enableAndDownload)
offline mode ON for the install job only
  availability phase=installing consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=install 2994152959/2994152959 step=3/3 checking=false staged=true
  availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
offline mode OFF again: false
install job finished in 129s: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=דעת catalogModelInstalled=true
vectors info: SemanticVectorsSummary(true, bda2b58a580d1122ce519806aaf63b225ee907fc56fe4bb482321d7c71a898a8, otzaria/Daas-P256-v1, 5649720201833056504, 44, v44-20261218123905, 1, [], 3057988584, false, false)
before/smart search done in 5s status=loaded items=30 morePages=true isDebugPreview=false includeLexical=false query="קריאת שמע על המיטה" message=null
before/smart facet pane present=1 searchNavigationTree=1
before/smart_tree row "תנ״ך" count=1 shownNumberTexts=[(1)] visible=true
before/smart_tree row "תלמוד בבלי" count=4 shownNumberTexts=[(4)] visible=true
before/smart_tree row "הלכה" count=15 shownNumberTexts=[(15)] visible=true
before/smart_tree row "שו״ת" count=1 shownNumberTexts=[(1)] visible=true
before/smart_tree row "קבלה" count=3 shownNumberTexts=[(3)] visible=true
before/smart_tree row "סדר התפילה" count=1 shownNumberTexts=[(1)] visible=true
before/smart_tree row "מחשבת ישראל" count=2 shownNumberTexts=[(2)] visible=true
before/smart_tree row "חסידות" count=1 shownNumberTexts=[(1)] visible=true
before/smart_tree row "ספרות עזר" count=2 shownNumberTexts=[(2)] visible=true
pre-shot smart_tree navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready smart_tree window=1280x800 view=1280x800 dpr=1.0
before/narrow items=30 visibleTileCounts={תנ״ך: 1, תלמוד בבלי: 4, הלכה: 15, שו״ת: 1, קבלה: 3, סדר התפילה: 1, מחשבת ישראל: 2, חסידות: 1, ספרות עזר: 2} wanted="" picked="תנ״ך"
before/narrowed status=loaded items=30 facets=[/תנ״ך]
before/narrowed_tree row "תנ״ך" count=30 shownNumberTexts=[(30)] visible=true
pre-shot smart_tree_narrowed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready smart_tree_narrowed window=1280x800 view=1280x800 dpr=1.0
finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=דעת catalogModelInstalled=true
vectors info: SemanticVectorsSummary(true, bda2b58a580d1122ce519806aaf63b225ee907fc56fe4bb482321d7c71a898a8, otzaria/Daas-P256-v1, 5649720201833056504, 44, v44-20261218123905, 1, [], 3057988584, false, false)
after/smart search done in 4s status=loaded items=30 morePages=true isDebugPreview=false includeLexical=false query="קריאת שמע על המיטה" message=null
after/smart facet pane present=1 searchNavigationTree=1
after/smart_tree row "תנ״ך" count=null shownNumberTexts=[] visible=true
after/smart_tree row "תלמוד בבלי" count=null shownNumberTexts=[] visible=true
after/smart_tree row "הלכה" count=null shownNumberTexts=[] visible=true
after/smart_tree row "שו״ת" count=null shownNumberTexts=[] visible=true
after/smart_tree row "קבלה" count=null shownNumberTexts=[] visible=true
after/smart_tree row "סדר התפילה" count=null shownNumberTexts=[] visible=true
after/smart_tree row "מחשבת ישראל" count=null shownNumberTexts=[] visible=true
after/smart_tree row "חסידות" count=null shownNumberTexts=[] visible=true
after/smart_tree row "ספרות עזר" count=null shownNumberTexts=[] visible=true
pre-shot smart_tree navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready smart_tree window=1280x800 view=1280x800 dpr=1.0
after/narrow items=30 visibleTileCounts={תנ״ך: -1, תלמוד בבלי: -1, הלכה: -1, שו״ת: -1, קבלה: -1, סדר התפילה: -1, מחשבת ישראל: -1, חסידות: -1, ספרות עזר: -1} wanted="תנ״ך" picked="תנ״ך"
after/narrowed status=loaded items=30 facets=[/תנ״ך]
after/narrowed_tree row "תנ״ך" count=null shownNumberTexts=[] visible=true
pre-shot smart_tree_narrowed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready smart_tree_narrowed window=1280x800 view=1280x800 dpr=1.0
finished
```
(BEFORE: the install job's download-progress lines are left out: 'availability phase=downloading … staged=true', step 1/3 model, 2/3 vectors.)

## Test file used (local only)
```dart
// Local-only helper for the #7948 screenshots (never committed).
// Drives the real Otzaria Linux app: real smart search -> open a result in a
// covered book -> in-book advanced search dialog; shot_watch.sh captures.
// Run: flutter test integration_test/shots_7686_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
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
import 'package:otzaria/search/view/search_history_menu.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/bloc/semantic_results_state.dart';
import 'package:otzaria/semantic_search/models/semantic_availability.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/semantic_search/view/semantic_mode_panel.dart';
import 'package:otzaria/semantic_search/view/widgets/semantic_result_card.dart';
import 'package:otzaria/semantic_search/view/widgets/semantic_facet_filtering.dart';
import 'package:otzaria/semantic_search/models/semantic_result_item.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/semantic_search_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/result_card_frame.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/navigation/search_pane_base.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'קריאת שמע על המיטה';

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
  // The indexing toast of the new engine is accepted by the owner (SHOTS.md); it is logged.
  return heOk &&
      !enAny &&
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
  if (!ok) _abort('UI not clean before shot $name', 5);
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

  testWidgets('smart-search tree counts (#7948) $_phase', timeout: Timeout.none, (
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
    final idxPath = await AppPaths.getIndexPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    _note('blocs ok');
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'tabs closed; dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
      'searchShowPreview=${settings.state.searchShowPreview}',
    );

    // ---- smart search data: installed by the app's own job from <root>/semantic-import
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
        if (x.progress?.step != null || x.phase != SemanticAvailabilityPhase.downloading) {
          _note('  availability ${_avail(x)}');
        }
      });
      // api.github.com is 403 here: in offline mode the app's job adopts the
      // staged set without the online release lookup (semantic_staged_import.dart locate()).
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
      _note('offline mode ON for the install job only');
      final started = DateTime.now();
      final job = repo.enableAndDownload();
      var finished = false;
      job.whenComplete(() => finished = true);
      await _waitUntil(
        tester,
        () => finished,
        timeout: const Duration(minutes: 40),
      );
      await sub.cancel();
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      a = await repo.refresh();
      _note('offline mode OFF again: ${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)}');
      _note(
        'install job finished in ${DateTime.now().difference(started).inSeconds}s: ${_avail(a)}',
      );
    }
    if (!a.isUsable) _abort('smart search not usable: ${_avail(a)}', 8);
    _note(
      'semantic model: modelChoice=${repo.modelChoice.name} activeModelChoice=${repo.activeModelChoice.name} '
      'catalogLabel=${repo.preferredCatalogLabel} catalogModelInstalled=${repo.hasCatalogModelInstalled}',
    );
    final vi = await repo.vectorsInfo();
    _note('vectors info: $vi');


    List<String> treeRows() {
      final pane = find.byType(SemanticFacetFiltering);
      final out = <String>[];
      for (final e in find.descendant(of: pane, matching: find.byType(NavTreeTile)).evaluate()) {
        final t = e.widget as NavTreeTile;
        final shownNums = _textsUnder(find.byWidget(t)).where((s) => RegExp(r'^\(\d+\)$').hasMatch(s.trim())).toList();
        final r = _rectOf(e);
        out.add('"${t.title}" count=${t.count} shownNumberTexts=$shownNums visible=${r != null && r.top < 800}');
      }
      return out;
    }

    Future<SemanticSearchTab> runSmart() async {
      await _closeMenus(tester);
      final before = tabs.state.tabs.whereType<SemanticSearchTab>().length;
      final tab = SemanticSearchTab(
        runOnFirstShow: true,
        options: SemanticQueryOptions(query: _query, includeLexical: false),
      );
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.search));
      final t0 = DateTime.now();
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
      _note('$_phase/smart search done in ${DateTime.now().difference(t0).inSeconds}s status=${st.status.name} '
          'items=${st.items.length} morePages=${st.morePages} isDebugPreview=${st.isDebugPreview} '
          'includeLexical=${st.options?.includeLexical} query="${st.options?.query}" message=${st.message}');
      if (st.status != SemanticResultsStatus.loaded || st.items.isEmpty) _abort('smart search returned no results', 11);
      if (st.isDebugPreview) _abort('debug preview results (not real)', 12);
      await _waitUntil(tester, () => find.byType(SemanticResultCard).evaluate().isNotEmpty,
          timeout: const Duration(seconds: 60));
      await _pumpFor(tester, const Duration(seconds: 5));
      return stab!;
    }

    final stab = await runSmart();
    _note('$_phase/smart facet pane present=${find.byType(SemanticFacetFiltering).evaluate().length} '
        'searchNavigationTree=${find.byType(SearchNavigationTree).evaluate().length}');
    var rows = treeRows();
    for (final r in rows) {
      _note('$_phase/smart_tree row $r');
    }
    if (rows.isEmpty) _abort('no tree rows in the smart-search facet pane', 13);
    await _shot(tester, 'smart_tree');

    // Narrow: tap the first top-level category row whose count is smallest (the "1 -> 30" case).
    final pane = find.byType(SemanticFacetFiltering);
    final tiles = find.descendant(of: pane, matching: find.byType(NavTreeTile)).evaluate().toList();
    final cmap = stab.resultsBloc.state.items.length;
    Element? pick;
    var best = 1 << 30;
    final counts = <String, int>{};
    // counts come from the widget: in BEFORE NavTreeTile.count is set; in AFTER it is null,
    // so read the same counts from the tile order of BEFORE via the facet titles logged above.
    for (final e in tiles) {
      final t = e.widget as NavTreeTile;
      final r = _rectOf(e);
      if (r == null || r.top > 760) continue;
      counts[t.title] = t.count ?? -1;
    }
    const wanted = String.fromEnvironment('NARROW_TITLE');
    for (final e in tiles) {
      final t = e.widget as NavTreeTile;
      if (wanted.isNotEmpty ? t.title == wanted : ((t.count ?? 1 << 29) < best)) {
        best = t.count ?? best;
        pick = e;
        if (wanted.isNotEmpty) break;
      }
    }
    _note('$_phase/narrow items=$cmap visibleTileCounts=$counts wanted="$wanted" picked="${pick == null ? null : (pick.widget as NavTreeTile).title}"');
    if (pick == null) _abort('no row to narrow', 14);
    (pick.widget as NavTreeTile).onTap!();
    await _pumpFor(tester, const Duration(seconds: 1));
    await _waitUntil(tester, () {
      final st = stab.resultsBloc.state;
      return st.status == SemanticResultsStatus.loaded || st.status == SemanticResultsStatus.failed;
    }, timeout: const Duration(minutes: 5));
    await _pumpFor(tester, const Duration(seconds: 5));
    final st2 = stab.resultsBloc.state;
    _note('$_phase/narrowed status=${st2.status.name} items=${st2.items.length} facets=${st2.options?.facets}');
    rows = treeRows();
    for (final r in rows) {
      _note('$_phase/narrowed_tree row $r');
    }
    await _shot(tester, 'smart_tree_narrowed');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
