// Local-only harness for #8237 screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/find_ref/view/find_ref_panel.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _folder = '/tmp/w/pbooks';
const _query = 'סיכומי בדיקה סימן קכח';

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
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  final busy = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  _note('ready $name window=${size.width.round()}x${size.height.round()} indexing=$busy progress=$prog');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

String _txt(Element e) {
  final w = e.widget;
  if (w is Text) return w.data ?? w.textSpan?.toPlainText() ?? '';
  if (w is RichText) return w.text.toPlainText();
  return '';
}

List<String> _panelTexts() {
  final panel = find.byType(FindRefPanel);
  if (panel.evaluate().isEmpty) return const [];
  final out = <String>[];
  for (final f in [
    find.descendant(of: panel, matching: find.byType(Text)),
    find.descendant(of: panel, matching: find.byType(RichText)),
  ]) {
    for (final e in f.evaluate()) {
      final t = _txt(e).trim();
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
    }
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref personal PDF outline (#8237)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 2));

    // הספר האישי: תיקייה מותאמת עם PDF אחד עם סימניות.
    final folders = tester.element(find.byType(FindRefPanel).evaluate().isEmpty
        ? find.byType(App)
        : find.byType(FindRefPanel));
    final bloc = folders.read<CustomFoldersBloc>();
    _note('folders before: ${bloc.state.folders.map((f) => f.path).toList()}');
    for (final dir in const [_folder, '/tmp/w/pbooks2', '/tmp/w/pbooks3']) {
      if (bloc.state.folders.any((f) => f.path == dir)) continue;
      bloc.add(AddCustomFolder(dir));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _waitUntil(tester, () => !bloc.state.isSyncing);
      _note('folder added $dir: msg=${bloc.state.message} err=${bloc.state.error}');
    }
    await _pumpFor(tester, const Duration(seconds: 5));

    final rail = <String>[
      for (final e in find.byType(Text).evaluate())
        if (const ['ספרייה', 'איתור', 'חיפוש', 'עיון', 'הגדרות']
            .contains(_txt(e)))
          _txt(e),
    ];
    _note('rail labels: $rail');

    SidePanelsController.current.open(SidePanel.findRef);
    await _pumpFor(tester, const Duration(seconds: 3));
    final field = find.descendant(
      of: find.byType(FindRefPanel),
      matching: find.byType(TextField),
    );
    _note('find-ref panel=${find.byType(FindRefPanel).evaluate().length} fields=${field.evaluate().length}');
    await tester.tap(field.first);
    await tester.enterText(field.first, _query);
    await _pumpFor(tester, const Duration(seconds: 8));
    final texts = _panelTexts();
    _note('panel texts: $texts');
    final hits = texts.where((t) => t.contains('סיכומי בדיקה')).toList();
    _note('rows with personal book: $hits');
    await _shot(tester, 'findref');

    final row = find.descendant(
      of: find.byType(ListTile),
      matching: find.textContaining('סימן קכח', findRichText: true),
    );
    _note('clickable rows with "סימן קכח": ${row.evaluate().length}');
    if (row.evaluate().isNotEmpty) {
      await tester.tap(row.first);
      await _pumpFor(tester, const Duration(seconds: 8));
      final st = tabs.state;
      final cur = st.tabs.isEmpty ? null : st.tabs[st.currentTabIndex];
      _note('tabs=${st.tabs.length} current=${cur.runtimeType} '
          'title=${cur?.title} page=${cur is PdfBookTab ? cur.pageNumber : '-'}');
      await _shot(tester, 'opened');
    }
    // מטריצה: אותן שאילתות ב-dev ובענף; שורות הספרים האישיים וזמן.
    final repo = buildFindRefRepository();
    const queries = [
      'סיכומי בדיקה סימן קכח', 'סיכומי בדיקה סימן קכ', 'סיכומי בדיקה קכח',
      'סיכומי בדיקה סימן ק', 'סיכומי בדיקה ס', 'סיכומי בדיקה ב',
      'סיכומי בדיקה הקדמה', 'סיכומי בדיקה סימן קכח סעיף', 'סיכומי בדיקה דף ב',
      'ספר מקונן סימן רנג', 'ספר מקונן סימן רנג סעיף א', 'ספר מקונן סעיף א',
      'ספר מקונן הלכות שבת', 'ספר מקונן שסו', 'ספר מקונן ס',
      'ספר ישן סימן קכח', 'ספר ישן קכח', 'ספר ישן סימן ק', 'ספר ישן הקדמה',
      'ספר ישן',
    ];
    const personal = {'סיכומי בדיקה', 'ספר מקונן', 'ספר ישן'};
    for (final q in queries) {
      final times = <int>[];
      List<String> rows = const [];
      for (var run = 0; run < 3; run++) {
        final sw = Stopwatch()..start();
        final r = await repo.findRefs(q, includePersonalBooks: true);
        times.add(sw.elapsedMilliseconds);
        rows = [
          for (final x in r)
            if (personal.contains(x.title)) '${x.reference}@${x.segment}',
        ];
      }
      _note('ROWS q="$q" ms=$times rows=$rows');
    }
    for (final on in [false, true]) {
      final times = <int>[];
      for (var run = 0; run < 3; run++) {
        final sw = Stopwatch()..start();
        await repo.findRefs('בראשית פרק א', includePersonalBooks: on);
        times.add(sw.elapsedMilliseconds);
      }
      _note('TIME q="בראשית פרק א" personal=$on ms=$times');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
