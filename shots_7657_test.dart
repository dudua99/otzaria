// Local-only helper for the #7657 screenshots (never committed).
// Opens the calendar in the real app and captures the day-times cards.
// Run: flutter test integration_test/shots_7657_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  final busy = find.byWidgetPredicate(
    (w) =>
        (w is Text && (w.data ?? '').contains('אינדוקס')) ||
        w is ProgressIndicator,
  );
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'indexing/progress widgets=${busy.evaluate().length}',
  );
  for (final e in busy.evaluate()) {
    final w = e.widget;
    _note('  busy: ${w.runtimeType} ${w is Text ? w.data : ''} '
        'rect=${tester.getRect(find.byWidget(w).first)}');
  }
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 3));
}

/// Logs, for every two-time card half, the horizontal centre of the sub-label
/// glyphs and of the HH:MM digits (real fonts), and their difference.
void _logAlignment(WidgetTester tester, String phase) {
  final paragraphs = tester
      .renderObjectList<RenderParagraph>(find.byType(RichText))
      .toList();
  double centre(RenderParagraph p, int from, int to) {
    final boxes = p.getBoxesForSelection(
      TextSelection(baseOffset: from, extentOffset: to),
    );
    final l = boxes.map((b) => b.left).reduce((a, b) => a < b ? a : b);
    final r = boxes.map((b) => b.right).reduce((a, b) => a > b ? a : b);
    return (p.localToGlobal(Offset(l, 0)).dx +
            p.localToGlobal(Offset(r, 0)).dx) /
        2;
  }

  final digits = RegExp(r'\d{1,2}:\d{2}');
  for (final label in [
    '72 דק׳ (מעלות)',
    '90 דק׳ (מעלות)',
    'מג"א',
    'גר"א',
  ]) {
    final labels = paragraphs
        .where((p) => p.text.toPlainText() == label)
        .toList();
    for (final lp in labels) {
      final lx = centre(lp, 0, label.length);
      // the time paragraph is the one directly below, same segment
      final lRect = lp.localToGlobal(Offset.zero) & lp.size;
      RenderParagraph? tp;
      double best = double.infinity;
      for (final p in paragraphs) {
        final m = digits.firstMatch(p.text.toPlainText());
        if (m == null || p.text.toPlainText().length > 14) continue;
        final r = p.localToGlobal(Offset.zero) & p.size;
        final dy = r.top - lRect.bottom;
        if (dy < -2 || dy > 40) continue;
        final dx = (r.center.dx - lRect.center.dx).abs();
        if (dx < best) {
          best = dx;
          tp = p;
        }
      }
      if (tp == null) continue;
      final m = digits.firstMatch(tp.text.toPlainText())!;
      final dx = centre(tp, m.start, m.end);
      _note(
        '$phase align "$label" time="${tp.text.toPlainText().replaceAll('\u2066', '').replaceAll('\u2069', '')}" '
        'labelX=${lx.toStringAsFixed(1)} digitsX=${dx.toStringAsFixed(1)} '
        'offset=${(dx - lx).toStringAsFixed(2)}',
      );
    }
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('calendar day-times cards (#7657)', timeout: Timeout.none, (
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
    await _pumpFor(tester, const Duration(seconds: 2));
    final rail = <String>[
      for (final e in find.byType(Text).evaluate())
        if (RegExp(r'^(ספרייה|ספריה|חיפוש|עיון|כלים|הגדרות|איתור|לימוד)$')
            .hasMatch((e.widget as Text).data ?? ''))
          (e.widget as Text).data!,
    ];
    _note('nav labels: $rail');

    await _resize(tester, 1600, 1000);
    openToolTabById(ctx, 'builtin.calendar');
    await _pumpFor(tester, const Duration(seconds: 8));
    final names = [
      for (final n in ['עלות השחר', 'סוף זמן ק"ש', 'סוף זמן תפילה'])
        '$n=${find.text(n).evaluate().length}',
    ];
    _note('calendar open, cards: $names');

    for (final (dark, theme) in [(false, 'light'), (true, 'dark')]) {
      ctx.read<SettingsBloc>().add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      for (final (w, h, width) in [
        (1600.0, 1000.0, 'wide'),
        (1280.0, 900.0, 'narrow'),
        (560.0, 1000.0, 'mobile'),
      ]) {
        await _resize(tester, w, h);
        _logAlignment(tester, '${theme}_$width');
        await _shot(tester, '${theme}_$width');
      }
    }
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
