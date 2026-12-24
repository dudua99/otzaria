// Local-only harness for QA 8038h (never committed). Real Linux app, library v41.
// Run: flutter test integration_test/shots_8038_test.dart -d linux --dart-define=SHOTS_DIR=<dir>
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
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
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _ctrlO(WidgetTester tester) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyO);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
}

String _frame(WidgetTester tester, FindRefBloc bloc) {
  final dialog = find.byType(FindRefDialog);
  if (dialog.evaluate().isEmpty) return 'no-dialog';
  final tiles = find
      .descendant(of: dialog, matching: find.byType(ListTile))
      .evaluate()
      .map((e) => e.widget as ListTile)
      .toList();
  final interactive = tiles.where((t) => t.onTap != null).length;
  final spinners = find
      .descendant(of: dialog, matching: find.byType(CircularProgressIndicator))
      .evaluate()
      .map((e) => tester.getSize(find.byWidget(e.widget)).width.round())
      .toList();
  return '${bloc.state.runtimeType} rows=${tiles.length} '
      'interactive=$interactive spinners=$spinners';
}

Future<void> _recordReopen(
  WidgetTester tester,
  FindRefBloc bloc,
  String label,
) async {
  await _ctrlO(tester);
  final frames = <String>[];
  final end = DateTime.now().add(const Duration(seconds: 4));
  while (DateTime.now().isBefore(end)) {
    await tester.pump();
    final f = _frame(tester, bloc);
    if (frames.isEmpty || frames.last.split(' x')[0] != f) {
      frames.add('$f x1');
    } else {
      final parts = frames.last.split(' x');
      frames[frames.length - 1] = '${parts[0]} x${int.parse(parts[1]) + 1}';
    }
  }
  _note('$label frames (consecutive identical frames collapsed):');
  for (final f in frames) {
    _note('  $f');
  }
  final s = bloc.state;
  if (s is FindRefSuccess) {
    _note('$label final refs=${s.refs.length} first=${s.refs.isEmpty ? '-' : s.refs.first.reference}');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref reopen frames (#8038)', timeout: Timeout.none, (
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
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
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
    await windowManager.setSize(const Size(1280, 960));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('rail labels ${[for (final l in ['ספרייה', 'חיפוש', 'הגדרות']) '$l=${find.text(l).evaluate().length}']}');

    final bloc = tester.element(find.byType(App)).read<FindRefBloc>();
    await _ctrlO(tester);
    await _waitUntil(
      tester,
      () => find.byType(FindRefDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
    );
    final field = find.descendant(
      of: find.byType(FindRefDialog),
      matching: find.byType(EditableText),
    );
    await tester.enterText(field.first, 'בראשית א');
    await _waitUntil(
      tester,
      () => bloc.state is FindRefSuccess &&
          (bloc.state as FindRefSuccess).refs.isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('first search: ${_frame(tester, bloc)}');

    for (var round = 1; round <= 2; round++) {
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await _pumpFor(tester, const Duration(seconds: 2));
      if (find.byType(FindRefDialog).evaluate().isNotEmpty) {
        _note('round $round: Enter did not close; tapping first row');
        final tile = find.descendant(
          of: find.byType(FindRefDialog),
          matching: find.byType(ListTile),
        );
        await tester.tap(tile.first);
      }
      await _waitUntil(
        tester,
        () => find.byType(FindRefDialog).evaluate().isEmpty,
        timeout: const Duration(seconds: 20),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('round $round: result opened, dialog closed');
      await _recordReopen(tester, bloc, 'round $round reopen');
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
  });
}
