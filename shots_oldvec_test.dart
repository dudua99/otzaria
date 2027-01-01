// Local-only harness for oldvecshots0101 (never committed to the app).
// Real app (Linux, Xvfb, library v44).
// PART=vec: an OXV set of the earlier format in <root>/vectors; the smart
//   search data card in the settings and the smart search panel, he + en.
// PART=en: English interface; the text display panel (per-book on) and the
//   columns view settings panel (scope "this sefer" and "workspace sefer").
// Run: flutter test integration_test/shots_oldvec_test.dart -d linux
//   --dart-define=OUT=<dir> --dart-define=SHOTS_DIR=<dir>
//   --dart-define=PART=vec|en --dart-define=PHASE=before|after

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/search/search_defaults.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/view/semantic_mode_panel.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/panels/semantic_data_panel.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_display/view/text_display_bar_button.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria_search/semantic_search.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _dir = String.fromEnvironment('SHOTS_DIR');
const _part = String.fromEnvironment('PART');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

int _count(String text) => find.text(text).evaluate().length;

String _textOf(Widget w) {
  if (w is Text) return w.data ?? w.textSpan?.toPlainText() ?? '';
  if (w is RichText) return w.text.toPlainText();
  return '';
}

List<String> _textsContaining(String part) => {
  for (final e in find.byWidgetPredicate((w) => w is Text || w is RichText)
      .evaluate())
    if (_textOf(e.widget).contains(part)) _textOf(e.widget),
}.toList();

String _overlays() =>
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'indexing=${_textsContaining('אינדוקס') + _textsContaining('ndexing')} '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length}';

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('pre-shot ${_phase}_$name ${_overlays()} '
      'rail he=${_count('ספרייה')}/${_count('הגדרות')} en=${_count('Library')}/${_count('Settings')}');
  _note('ready ${_phase}_$name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_${_phase}_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_${_phase}_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

Future<void> _language(WidgetTester tester, BuildContext ctx, String code) async {
  ctx.read<SettingsBloc>().add(UpdateSettingsLanguageCode(code));
  await _pumpFor(tester, const Duration(seconds: 3));
  _note('language=${ctx.read<SettingsBloc>().state.settingsLanguageCode}');
}

const _heOld =
    'נתוני {name} הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו.';

Future<void> _vecPart(WidgetTester tester, BuildContext ctx) async {
  final home = Platform.environment['HOME'];
  final vectors = '$home/.local/share/otzaria/vectors';
  final format = await Isolate.run(() => SemanticEngine.vectorsFormat(vectors));
  _note('vectors=$vectors exists=${Directory(vectors).existsSync()} '
      'engine.vectorsFormat=$format');
  await SearchFeedbackService.instance.grant();
  _note('consent granted');

  for (final lang in ['he', 'en']) {
    await _language(tester, ctx, lang);
    // settings -> system tab -> smart search data card
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    final tabLabel = lang == 'he' ? 'מערכת' : 'System';
    final tab = find.text(tabLabel);
    _note('$lang settings tab "$tabLabel" found=${tab.evaluate().length}');
    if (tab.evaluate().isNotEmpty) {
      await tester.tap(tab.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    final panel = find.byType(SemanticDataPanel);
    final found = await _waitUntil(tester, () => panel.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20));
    if (found) {
      await tester.ensureVisible(panel.first);
      await _pumpFor(tester, const Duration(seconds: 4));
    }
    final card = found
        ? [
            for (final e in find
                .descendant(
                  of: panel.first,
                  matching: find.byWidgetPredicate(
                      (w) => w is Text || w is RichText),
                )
                .evaluate())
              _textOf(e.widget),
          ].where((s) => s.trim().isNotEmpty).toList()
        : const <String>[];
    _note('$lang card found=$found texts=$card');
    await _shot(tester, 'settings_$lang');

    // the smart search panel
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 2));
    SearchDefaults.rememberSessionSemantic(true);
    final anchor = tester.element(find.byType(Scaffold).first);
    SidePanelsController.of(anchor).openSearch();
    final notices = find.byType(SemanticModeNotices);
    final shown = await _waitUntil(tester, () => notices.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 3));
    final noticeTexts = shown
        ? [
            for (final e in find
                .descendant(
                  of: notices.first,
                  matching: find.byWidgetPredicate(
                      (w) => w is Text || w is RichText),
                )
                .evaluate())
              _textOf(e.widget),
          ].where((s) => s.trim().isNotEmpty).toList()
        : const <String>[];
    _note('$lang search panel notices shown=$shown texts=$noticeTexts');
    await _shot(tester, 'panel_$lang');
    SidePanelsController.of(anchor).close();
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  await _language(tester, ctx, 'he');
}

Future<void> _enPart(WidgetTester tester, BuildContext ctx) async {
  ctx.read<SettingsBloc>().add(const UpdateEnablePerBookSettings(true));
  await _language(tester, ctx, 'en');
  _note('perBook=${ctx.read<SettingsBloc>().state.enablePerBookSettings}');
  final library = await DataRepository.instance.library;
  final book = library.getAllBooks().whereType<TextBook>().firstWhere(
    (b) => b.title == 'בראשית',
  );
  final tabs = ctx.read<TabsBloc>();
  final tab = TextBookTab(book: book, index: 0);
  tabs.add(AddTab(tab));
  ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
  final shown = await _waitUntil(
    tester,
    () => find.byType(TextDisplayBarButton).evaluate().isNotEmpty,
    timeout: const Duration(minutes: 2),
  );
  await _pumpFor(tester, const Duration(seconds: 4));
  _note('book=${book.title} displayButton=$shown');

  final buttonFinder = find.byType(TextDisplayBarButton);
  if (buttonFinder.evaluate().isNotEmpty) {
    final button = tester.widget<TextDisplayBarButton>(buttonFinder.first);
    final anchor = tester.element(buttonFinder.first);
    unawaited(showTextDisplayPopup(
      anchor,
      anchorContext: anchor,
      panelBuilder: button.panelBuilder,
    ));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('display panel: footer en=${_count('Changes are saved for this sefer')} '
        'he=${_count('השינויים נשמרים לספר זה')} '
        'view en=${_count('Regular View')} he=${_count('תצוגה רגילה')}');
    await _shot(tester, 'display_en');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 2));
  } else {
    _note('display panel: NO BUTTON');
  }

  tab.bloc.add(const TogglePageShapeView(true, remember: false));
  final columns = await _waitUntil(
    tester,
    () => find.byType(PageShapeScreen).evaluate().isNotEmpty,
    timeout: const Duration(minutes: 1),
  );
  await _pumpFor(tester, const Duration(seconds: 5));
  if (!columns) {
    _note('columns panel: NO PageShapeScreen');
    return;
  }
  final screen =
      tester.widget<PageShapeScreen>(find.byType(PageShapeScreen).first);
  final notifier = screen.openSettingsNotifier;
  if (notifier != null) notifier.value = notifier.value + 1;
  await _pumpFor(tester, const Duration(seconds: 3));
  const enAll =
      'The hidden commentaries and columns will apply to "בראשית" in every workspace';
  const heAll = 'המפרשים והטורים המוסתרים יחולו על "בראשית" בכל שולחנות העבודה';
  const enWs =
      'The hidden commentaries and columns will apply to "בראשית" in the current workspace only';
  const heWs =
      'המפרשים והטורים המוסתרים יחולו על "בראשית" בשולחן העבודה הנוכחי בלבד';
  Future<void> reveal(String a, String b) async {
    final t = find.text(a).evaluate().isNotEmpty ? find.text(a) : find.text(b);
    if (t.evaluate().isNotEmpty) {
      await tester.ensureVisible(t.first);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
  }

  await reveal(enAll, heAll);
  _note('columns panel (This Sefer): en=${_count(enAll)} he=${_count(heAll)} '
      'scope-line=${_textsContaining('will apply') + _textsContaining('יחולו')}');
  await _shot(tester, 'columns_book_en');
  final ws = find.text('Workspace Sefer').evaluate().isNotEmpty
      ? find.text('Workspace Sefer')
      : find.text('ספר זה בשולחן');
  _note('workspace option found=${ws.evaluate().length}');
  if (ws.evaluate().isNotEmpty) {
    await tester.ensureVisible(ws.first);
    await tester.tap(ws.first, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 2));
    await reveal(enWs, heWs);
    _note('columns panel (Workspace Sefer): en=${_count(enWs)} he=${_count(heWs)} '
        'scope-line=${_textsContaining('will apply') + _textsContaining('יחולו')}');
    await _shot(tester, 'columns_workspace_en');
    final back = find.text('This Sefer').evaluate().isNotEmpty
        ? find.text('This Sefer')
        : find.text('ספר זה');
    if (back.evaluate().isNotEmpty) {
      await tester.tap(back.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
  }
  if (notifier != null) notifier.value = notifier.value + 1;
  await _pumpFor(tester, const Duration(seconds: 1));
  tab.bloc.add(const TogglePageShapeView(false, remember: false));
  await _pumpFor(tester, const Duration(seconds: 2));
  ctx.read<SettingsBloc>().add(const UpdateEnablePerBookSettings(false));
  await _language(tester, ctx, 'he');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('oldvecshots', timeout: Timeout.none, (tester) async {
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
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('phase=$_phase part=$_part lib=$libPath env LANG=${Platform.environment['LANG']}');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 1));
    if (_part == 'vec') {
      await _vecPart(tester, ctx);
    } else {
      await _enPart(tester, ctx);
    }
    final errEnd = errFile.existsSync() ? errFile.lengthSync() : 0;
    final added = errEnd > errStart
        ? utf8.decode(errFile.readAsBytesSync().sublist(errStart),
            allowMalformed: true)
        : '';
    _note('errors.txt added ${errEnd - errStart} bytes: ${added.replaceAll('\n', ' | ')}');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
