// Local-only helper for the src8433 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/biographies/widgets/biography_card.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tools/tool_query.dart';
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

int _count(Finder f) => f.evaluate().length;

String _texts(Finder within) {
  final out = <String>[];
  for (final e in find
      .descendant(of: within, matching: find.byType(RichText))
      .evaluate()) {
    final t = (e.widget as RichText).text.toPlainText();
    if (t.trim().isNotEmpty && t.length < 80) out.add(t);
  }
  return out.join(' | ');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  final idx = find.textContaining('אינדוקס', findRichText: true);
  final busy = 'indexingText=${_count(idx)} '
      'circular=${_count(find.byType(CircularProgressIndicator))} '
      'linear=${_count(find.byType(LinearProgressIndicator))} '
      'idxRects=${[for (final e in idx.evaluate()) (e.renderObject as RenderBox?)?.localToGlobal(Offset.zero)]} '
      'button=${[for (final t in ['הצג מקורות', 'הסתר מקורות', 'ויקיפדיה העברית']) for (final e in find.text(t).evaluate()) '$t@${(e.renderObject as RenderBox?)?.localToGlobal(Offset.zero)}']}';
  _note('ready $name window=${size.width.round()}x${size.height.round()} busy=$busy');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('biography sources fold (src8433)', timeout: Timeout.none, (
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
    _note('lib=$libPath bio=${await AppPaths.getBiographiesPath()} '
        'exists=${File(await AppPaths.getBiographiesPath()).existsSync()}');
    if (!libPath.endsWith('.local/share/otzaria/books')) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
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
    final ctx = tester.element(find.byType(App));
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('rail [ספרייה=${_count(find.text('ספרייה'))}, חיפוש=${_count(find.text('חיפוש'))}, הגדרות=${_count(find.text('הגדרות'))}]');

    Future<Finder> open(String id, String name) async {
      ctx.read<TabsBloc>().add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      openToolTabById(tester.element(find.byType(App)), 'builtin.biographies',
          query: ToolQuery.biography(id));
      final card = find.ancestor(
        of: find.textContaining(name, findRichText: true),
        matching: find.byType(BiographyCard),
      );
      try {
        await _waitUntil(tester, () => card.evaluate().isNotEmpty,
            timeout: const Duration(seconds: 60));
      } on StateError {
        _note('timeout $id; screen: ${_texts(find.byType(App))}');
        rethrow;
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('$id cards=${_count(find.byType(BiographyCard))} card=${_count(card)}');
      return card.first;
    }

    Future<void> showSources(Finder card) async {
      final button = find.descendant(
        of: card,
        matching: find.text('הצג מקורות'),
      );
      await Scrollable.ensureVisible(tester.element(button), alignment: 0.5);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(button);
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    void state(String tag, Finder card) {
      _note('$tag show=${_count(find.descendant(of: card, matching: find.text('הצג מקורות')))} '
          'hide=${_count(find.descendant(of: card, matching: find.text('הסתר מקורות')))} '
          'ויקיפדיה=${_count(find.descendant(of: card, matching: find.text('ויקיפדיה העברית')))} '
          'ויקינתונים=${_count(find.descendant(of: card, matching: find.text('ויקינתונים')))}');
      _note('$tag texts: ${_texts(card)}');
    }

    var card = await open('Q7222748', 'רבי שלמה זלמן ליפשיץ');
    final btn = find.descendant(of: card, matching: find.text('הצג מקורות'));
    if (btn.evaluate().isNotEmpty) {
      await Scrollable.ensureVisible(tester.element(btn), alignment: 0.5);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    state('lifshitz closed', card);
    await _shot(tester, 'lifshitz_closed');
    await showSources(card);
    state('lifshitz open', card);
    await _shot(tester, 'lifshitz_open');

    card = await open('Q1397565', 'רבי יוחנן');
    await showSources(card);
    state('yochanan open', card);
    await _shot(tester, 'yochanan_open');

    ctx.read<TabsBloc>().add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
