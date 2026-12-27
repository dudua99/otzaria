// Local-only helper for the laaz-empty QA screenshots (never committed).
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tools/dictionary/widgets/laaz_commentary_subblock.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log_$_phase.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 100));
  }
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];

List<String> _texts(Finder f) => [
      for (final e in find.descendant(of: f, matching: find.byType(RichText)).evaluate())
        (e.widget as RichText).text.toPlainText().replaceAll('\n', ' ').trim(),
    ];

Future<void> _shot(WidgetTester tester, String name) async {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final blocks = find.byType(LaazCommentarySubBlock);
  final visible = <String>[];
  for (final e in blocks.evaluate()) {
    final t = _texts(find.byElementPredicate((x) => x == e)).join(' | ');
    if (t.isNotEmpty) visible.add(t);
  }
  final morsa = find.textContaining('מורס', findRichText: true).evaluate().length;
  final size = await windowManager.getSize();
  _note('[$name] navRail=$he window=${size.width.round()}x${size.height.round()} '
      'laazBlocks=${blocks.evaluate().length} nonEmptyLaaz=${visible.length} '
      'textsWithמורס=$morsa');
  for (final v in visible) {
    _note('[$name] laaz: $v');
  }
  final r = await Process.run('bash', [
    '-c',
    'w=\$(xdotool search --onlyvisible --classname otzaria | tail -1); '
        'import -window "\$w" "$_dir/$name.png" && identify "$_dir/$name.png"',
  ]);
  _note('[$name] capture rc=${r.exitCode} ${r.stdout}'.trim());
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('laaz under rashi (laaz-empty qa)', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    var errors = 0;
    FlutterError.onError = (d) {
      errors++;
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    _note('phase=$_phase lib=${await AppPaths.getLibraryPath()}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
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
    _note('env LANG=${Platform.environment['LANG']} locale=${PlatformDispatcher.instance.locale}');
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>()
        .where((b) => b.title == 'רש"י על שבת').firstOrNull;
    if (book == null) {
      _note('ABORT book not found');
      exit(4);
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    tabs.add(AddTab(TextBookTab(book: book, index: 41)));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 15));
    await _shot(tester, '${_phase}_rashi_shabbat_42');
    _note('done errors=$errors');
    File('$_dir/finished_$_phase.txt').writeAsStringSync('ok');
    exit(0);
  });
}
