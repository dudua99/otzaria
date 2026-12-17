// Local-only helper for the #7663 real-app screenshots (never committed).
// Run: flutter test integration_test/shots_7663b_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';

import 'package:flutter/material.dart';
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
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_display/view/text_display_bar_button.dart';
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

List<String> _texts(RegExp re) => [
  for (final e in find.byType(Text).evaluate())
    if (re.hasMatch((e.widget as Text).data ?? '')) (e.widget as Text).data!,
];

void _preShot(String name) {
  final he = {
    for (final t in ['ספרייה', 'חיפוש', 'הגדרות']) t: find.text(t).evaluate().length,
  };
  _note(
    'pre-shot $name navRail he=$he indexingTexts=${_texts(RegExp('אינדוקס'))} '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _preShot(name);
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('markers toggle remembered (#7663)', timeout: Timeout.none, (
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (!libPath.endsWith('.local/share/otzaria/books')) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    _note(
      'perBookSettings=${Settings.getValue<bool>(SettingsRepository.keyEnablePerBookSettings)}',
    );
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1500, 900));
    await windowManager.setPosition(Offset.zero);

    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'משנה ברכות',
    );
    // A clean start for this book: no per-book file from earlier runs.
    final perBookDir = Directory('${await AppPaths.getDataRootPath()}/per_book_settings');
    _note('per_book_settings files before: ${perBookDir.existsSync() ? perBookDir.listSync().length : 0}');

    Future<TextBookTab> open() async {
      final tab = TextBookTab(book: book, index: 0);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      final s = tab.bloc.state as TextBookLoaded;
      _note(
        'opened ${s.book.title} showAnchorMarkers=${s.bodyDisplayProfile.showAnchorMarkers} '
        'overrides=${s.displayOverrides.patches} bookLayer=${s.bookDisplayLayer.patches} '
        'active=${s.activeCommentators}',
      );
      return tab;
    }

    var tab = await open();
    await _shot(tester, '1_opened');

    final arrow = find.byTooltip(textDisplayMenuTooltip);
    _note('panel arrow found=${arrow.evaluate().length}');
    await tester.tap(arrow.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final row = find
        .ancestor(of: find.text('ציוני המפרשים').first, matching: find.byType(Row))
        .first;
    await tester.tap(find.descendant(of: row, matching: find.byType(Switch)));
    await _pumpFor(tester, const Duration(seconds: 2));
    final s = tab.bloc.state as TextBookLoaded;
    _note(
      'after toggle showAnchorMarkers=${s.bodyDisplayProfile.showAnchorMarkers} '
      'footer=${_texts(RegExp('השינויים'))}',
    );
    await _shot(tester, '2_panel_markers_off');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 3));

    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('tab closed; reopening');
    tab = await open();
    await _shot(tester, '3_reopened');

    // Clean up: back to the default for the next phase.
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    if (perBookDir.existsSync()) perBookDir.deleteSync(recursive: true);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
