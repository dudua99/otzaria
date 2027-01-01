// Local-only helper for the #8669 screenshots (never committed).
// Real app: calendar tool -> "צור אירוע" -> the "מועד ההתראה" menu.
// Run: flutter test integration_test/shots_8669_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

String _plain(RenderParagraph p) => p.text
    .toPlainText()
    .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
    .trim();

List<String> _texts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.renderObject as RenderParagraph?)?.attached ?? false)
      _plain(e.renderObject! as RenderParagraph),
];

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'indexing=${find.textContaining('אינדוקס').evaluate().length} '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void _logNotif(String label) {
  final tile = find.byWidgetPredicate(
    (w) => w is SettingsDropdownTile<int> && w.title == 'מועד ההתראה',
  );
  _note('$label notif tiles=${tile.evaluate().length}');
  for (final e in tile.evaluate()) {
    final w = e.widget as SettingsDropdownTile<int>;
    _note(
      '  $label value=${w.value} subtitle="${w.subtitle}" '
      'entries=${w.entries.map((x) => '${x.value}:${x.label}').toList()}',
    );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('shots8669 $_phase', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    _note('autoIndex stored=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    await _pumpFor(tester, const Duration(seconds: 8));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('after cancel: indexing texts=${find.textContaining('אינדוקס').evaluate().length}');
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 1));
    final mq = MediaQuery.of(tester.element(find.byType(App)));
    _note('dpr=${mq.devicePixelRatio} textScale=${mq.textScaler.scale(10) / 10}');
    _note(
      'rail ${[for (final l in ['ספרייה', 'חיפוש', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}']}',
    );

    // Open the calendar tool the way the tools launcher does.
    final scaffoldCtx = tester.element(find.byType(Scaffold).first);
    openToolTabById(scaffoldCtx, 'builtin.calendar');
    await _pumpFor(tester, const Duration(seconds: 5));
    var create = find.text('צור אירוע');
    _note('create buttons=${create.evaluate().length}');
    if (create.evaluate().isEmpty) {
      final events = find.byTooltip('אירועים');
      _note('events button=${events.evaluate().length}');
      if (events.evaluate().isNotEmpty) {
        await tester.tap(events.first);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      create = find.text('צור אירוע');
      _note('create buttons after events panel=${create.evaluate().length}');
    }
    await tester.tap(create.first);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dialog title=${find.text('צור אירוע חדש').evaluate().length}');
    _logNotif('$_phase dialog');

    final tile = find.byWidgetPredicate(
      (w) => w is SettingsDropdownTile<int> && w.title == 'מועד ההתראה',
    );
    await tester.ensureVisible(tile.first);
    await _pumpFor(tester, const Duration(seconds: 1));
    await _shot(tester, 'dialog');

    final field = find.descendant(
      of: tile.first,
      matching: find.byWidgetPredicate((w) => w is AppDropdownField<int>),
    );
    _note('dropdown fields=${field.evaluate().length}');
    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final t = _texts();
    _note(
      '$_phase menu open: "ללא התראה"=${find.text('ללא התראה').evaluate().length} '
      'texts=${t.where((s) => s.contains('התראה') || s.contains('לפני') || s.contains('בזמן') || s.contains('התאמה')).toList()}',
    );
    await _shot(tester, 'menu');

    if (find.text('ללא התראה').evaluate().isNotEmpty) {
      await tester.tap(find.text('ללא התראה').last);
      await _pumpFor(tester, const Duration(seconds: 2));
      _logNotif('$_phase after choosing');
      _note(
        'subtitle shown=${find.text('לא תופיע התראה לאירוע הזה').evaluate().length}',
      );
      await _shot(tester, 'off');
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
