// Local-only probe for 6996v5 (never committed): measures how long the
// library / reading settings overlay takes to open in the real app.
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

void _note(String s) {
  // ignore: avoid_print
  print('[PROBE] $s');
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Finder _byTypeName(String name) =>
    find.byWidgetPredicate((w) => w.runtimeType.toString() == name);

Future<void> _baseline(WidgetTester tester, String label) async {
  final timings = <FrameTiming>[];
  void cb(List<FrameTiming> t) => timings.addAll(t);
  SchedulerBinding.instance.addTimingsCallback(cb);
  final end = DateTime.now().add(const Duration(milliseconds: 1500));
  while (DateTime.now().isBefore(end)) {
    SchedulerBinding.instance.scheduleForcedFrame();
    await tester.pump(const Duration(milliseconds: 16));
  }
  SchedulerBinding.instance.removeTimingsCallback(cb);
  final totals = timings.map((t) => t.totalSpan.inMicroseconds).toList()..sort();
  final raster = timings.map((t) => t.rasterDuration.inMicroseconds).toList()..sort();
  int med(List<int> l) => l.isEmpty ? 0 : l[l.length ~/ 2];
  _note('$label BASELINE idle frames=${timings.length} medTotal=${(med(totals) / 1000).toStringAsFixed(1)}ms medRaster=${(med(raster) / 1000).toStringAsFixed(1)}ms');
}

Future<void> _measure(WidgetTester tester, String label, String tooltip,
    String panelType, String closeTooltip) async {
  await _baseline(tester, label);
  for (var round = 1; round <= 3; round++) {
    final timings = <FrameTiming>[];
    void cb(List<FrameTiming> t) => timings.addAll(t);
    SchedulerBinding.instance.addTimingsCallback(cb);
    final button = find.byTooltip(tooltip);
    try {
      await _waitUntil(tester, () => button.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 30));
    } catch (_) {}
    if (button.evaluate().isEmpty) {
      final tips = <String>{
        for (final e in find.byType(Tooltip).evaluate())
          (e.widget as Tooltip).message ?? '',
      };
      _note('$label: button "$tooltip" not found; tooltips=$tips');
      return;
    }
    final sw = Stopwatch()..start();
    await tester.tap(button.first, warnIfMissed: false);
    await _waitUntil(tester, () => _byTypeName(panelType).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30));
    final childMs = sw.elapsedMilliseconds;
    if (round == 1) {
      await tester.pump();
      final counts = <String, int>{};
      var total = 0;
      void visit(Element e) {
        total++;
        final n = e.widget.runtimeType.toString();
        counts[n] = (counts[n] ?? 0) + 1;
        e.visitChildren(visit);
      }
      for (final e in _byTypeName(panelType).evaluate()) {
        visit(e);
      }
      final top = counts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      _note('$label elements=$total top=${top.take(25).map((e) => '${e.key}:${e.value}').join(', ')}');
    }
    await _pumpFor(tester, const Duration(milliseconds: 1500));
    SchedulerBinding.instance.removeTimingsCallback(cb);
    final builds = timings.map((t) => t.buildDuration.inMicroseconds).toList();
    final totals = timings.map((t) => t.totalSpan.inMicroseconds).toList();
    int mx(List<int> l) => l.isEmpty ? 0 : l.reduce((a, b) => a > b ? a : b);
    final slow = totals.where((t) => t > 16667).length;
    final rs = timings.map((t) => t.rasterDuration.inMicroseconds).toList()..sort();
    _note('$label round=$round medRaster=${rs.isEmpty ? 0 : (rs[rs.length ~/ 2] / 1000).toStringAsFixed(1)}ms tap->child=${childMs}ms frames=${timings.length} '
        'maxBuild=${(mx(builds) / 1000).toStringAsFixed(1)}ms '
        'maxTotal=${(mx(totals) / 1000).toStringAsFixed(1)}ms '
        'sumBuild=${(builds.fold<int>(0, (a, b) => a + b) / 1000).toStringAsFixed(1)}ms '
        'janky(>16.7ms)=$slow');
    // close
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('settings overlay open time (6996v5)', timeout: Timeout.none,
      (tester) async {
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>('key-auto-index-update', false);
    final ctx = tester.element(find.byType(App));
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 5));
    _note('books=${library.getAllBooks().length}');
    await _measure(tester, 'LIBRARY', 'הגדרות ספרייה', 'LibrarySettingsPanel',
        'סגור');

    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'ברכות');
    tabs.add(AddTab(TextBookTab(book: book, index: 0, commentators: const [])));
    await _pumpFor(tester, const Duration(seconds: 3));
    for (var i = 0; i < 10; i++) {
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('nav try $i screen=${ctx.read<NavigationBloc>().state.currentScreen} tabs=${tabs.state.tabs.length}');
      if (ctx.read<NavigationBloc>().state.currentScreen == Screen.reading) break;
    }
    await _pumpFor(tester, const Duration(seconds: 5));
    await _measure(tester, 'READING', 'הגדרות תצוגת הספרים',
        'ReadingSettingsPanel', 'סגור');
    _note('finished');
  });
}
