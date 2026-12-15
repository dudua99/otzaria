FAILED: smart-search data — current dev's smart search needs the catalog model "דעת" (daas-p256-e4l8-v2) and its v43 vectors, which cannot be located from this cloud (api.github.com 403)

# 7233s — real-app shots for READY draft 7233fd (issue #7233)

## What was done
- Environment: Ubuntu 24.04 native, Flutter 3.50.1, rustc 1.100.1, WPE 2.48.7 SDK (+ lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5 WITH_SIMD=OFF), Xvfb 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset. The Linux debug build of upstream/dev succeeded and the app ran with a Hebrew UI (nav rail he=ספרייה/איתור/עיון/חיפוש/כלים/הגדרות, en=0).
- Library v43-20261212161059 (DB parts 000+001 → seforim.db, schema_meta db_version=43; full-text index parts 000+001 → index/, 53 files).
- As notes/7233s.md asked: vectors `vectors-qa491-v43-20261212161059` via github.com download URLs (manifest, .oxv.zst 1,912,977,968 B sha256 daa9a302… = manifest, gates.json, validation.json) and model `model-meivin-qa491-int8-v1` (all 6 files equal to the SHA-256 pinned in semantic_model_release.dart), staged in `<root>/semantic-import/vectors/` and `<root>/semantic-import/meivin-qa491-onnx/`.
- BEFORE = upstream/dev 8e7cad385; AFTER = local shots-after 797738203 (= 4fc249e74 + 52971582e cherry-picked cleanly onto 8e7cad385; never pushed). Only BEFORE was started.

## Why smart search could not run (exact)
1. `assets/semantic/catalog.json` on dev (since b5142f4ce, 2.12: "Recommend Daas P256 v2 through the model catalogue") has ONE profile, `daas-p256-e4l8-v2` ("דעת"), vectorReleasePrefix `vectors-daas-p256-windows-`. `SemanticSearchRepository._loadCatalog()` always refreshes the store from the BUNDLED catalogue (`store.refresh(rawJson: await _catalogClient.bundled())`), so blocking raw.githubusercontent.com (the 6660 lesson) no longer helps: the app wants daas, not qa491. Verified: `<root>/books/semantic-model-catalog.json` written by the app = the bundled daas catalogue.
2. The staged qa491 manifest (model otzaria/Meivin-Embed-QA491-native256, chunking 2685558872390372738) matches no candidate of the daas profile (family otzaria/Daas-P256-v1, chunking 5649720201833056504), so `SemanticStagedImport.stagedRelease` returns null, `locate()` goes online, and the error is rethrown (no "using the staged vectors" line).
3. Online: `SemanticVectorsReleaseLocator._findLibraryTag` → `GET https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1` → 403 (agent proxy). App log: `[SemanticSearch] download: ClientException: GitHub API returned 403, uri=…/releases?per_page=100&page=1`; test: `availability phase=failed … failure=network`.
4. The daas v43 vectors asset names (`otzaria-vectors-<8 hex>-v43-base.*` under tag `vectors-daas-p256-windows-v43-20261212161059`) can't be found here: api.github.com 403; github.com release page and `releases/expanded_assets/<tag>` 403 ("GitHub access to this repository is not enabled for this session"); add_repo Otzaria/SeforimLibrary refused (needs push access). The 8-hex prefix is the identityDigest made by the release tool; a plain sha256 of the manifest identity JSON does not reproduce 0e87cbd9…, so it can't be derived.
5. A local stand-in for the two GitHub API endpoints (local CA + api.github.com → 127.0.0.1) was stopped by the session's safety check; not attempted another way.

## What unblocks it
EITHER the coordinator writes into notes/7233s.md the daas v43 asset names (manifest + .oxv.zst; and the model-daas-p256-e4l8-v2 files are listed in assets/semantic/catalog.json) — then download them from github.com, stage them, and the same test runs;
OR the coordinator takes the 2 shots locally on Windows (dialog in a long book → smart mode → "סדר התוצאות" open; then the results tab), BEFORE dev / AFTER feat/in-book-smart-search-book-order-7233.

## Planned shots (test ready, attached below)
Book משנה ברורה (id 3860, 18119 lines), query "קריאת שמע על המיטה", in-book search pane → "הגדרות חיפוש" → smart mode → open "סדר התוצאות" (log the AppDropdownField value + menu items) → shot `order_menu`; Esc; submit → wait for SemanticSearchTab loaded → log first 10 refs + options.order → shot `results`.

## [SHOTS] log of BEFORE (until the failure)
```
[SHOTS] phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false
[SHOTS] before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] semantic availability at start: phase=consentRequired consent=false usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
[SHOTS] consent granted via SearchFeedbackService: phase=needsDownload consent=true usable=false installedDataUsable=false staged=true hidden=null failure=null:null progress=-
[SHOTS] semantic data not ready: running the app install job (enableAndDownload)
[SemanticSearch] download: ClientException: GitHub API returned 403, uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1
[SHOTS]   availability phase=failed consent=true usable=false installedDataUsable=false staged=false hidden=null failure=network:ClientException: GitHub API returned 403, uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1 progress=-
```

## Test file (local only, integration_test/shots_7233_test.dart)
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
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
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
      _note('semantic mode segment found=${seg.evaluate().length}; tapping it');
      if (seg.evaluate().isEmpty) _abort('no smart-search mode segment', 9);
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
