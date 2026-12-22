// Local-only measurement for #7777 (never committed). Same file builds on 0.9.98.3 and dev.
import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('PERF_OUT', defaultValue: '/tmp/perf7777');
const _label = String.fromEnvironment('PERF_LABEL', defaultValue: 'x');
const _reps = int.fromEnvironment('PERF_REPS', defaultValue: 3);

void _note(String s) {
  // ignore: avoid_print
  print('[PERF] $s');
  File('$_out/$_label.log').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await Future<void>.delayed(const Duration(milliseconds: 4));
  }
}

/// Longest painted paragraph (chars) currently in the tree.
int _maxParagraph() {
  var best = 0;
  void visit(RenderObject o) {
    if (o is RenderParagraph && o.attached) {
      final n = o.text.toPlainText(includeSemanticsLabels: false).length;
      if (n > best) best = n;
    }
    o.visitChildren(visit);
  }

  final root = WidgetsBinding.instance.rootElement?.renderObject;
  if (root != null) visit(root);
  return best;
}

ScrollableState? _mainScrollable() {
  ScrollableState? best;
  double bestExt = -1;
  for (final e in find.byType(Scrollable).evaluate()) {
    final st = (e as StatefulElement).state as ScrollableState;
    final pos = st.position;
    if (!pos.hasContentDimensions || pos.axis != Axis.vertical) continue;
    final box = st.context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) continue;
    final area = box.size.width * box.size.height;
    if (area > bestExt) {
      bestExt = area;
      best = st;
    }
  }
  return best;
}

String _scrollInfo(ScrollableState? st) {
  if (st == null) return 'scrollable=none';
  final box = st.context.findRenderObject() as RenderBox;
  final p = st.position;
  return 'scrollable=${st.widget.runtimeType}/${st.context.widget.key} size=${box.size.width.round()}x${box.size.height.round()} px=${p.pixels.toStringAsFixed(0)} max=${p.maxScrollExtent.toStringAsFixed(0)}';
}

String _stats(String name, List<FrameTiming> t) {
  if (t.isEmpty) return '$name frames=0';
  List<double> ms(Duration Function(FrameTiming) f) =>
      t.map((e) => f(e).inMicroseconds / 1000.0).toList()..sort();
  String s(List<double> v) {
    final avg = v.reduce((a, b) => a + b) / v.length;
    final p90 = v[(v.length * 0.9).floor().clamp(0, v.length - 1)];
    return 'avg=${avg.toStringAsFixed(1)} p90=${p90.toStringAsFixed(1)} max=${v.last.toStringAsFixed(1)} sum=${v.reduce((a, b) => a + b).toStringAsFixed(0)}';
  }

  final build = ms((e) => e.buildDuration);
  final raster = ms((e) => e.rasterDuration);
  final total = ms((e) => e.totalSpan);
  final janky = total.where((v) => v > 16.7).length;
  return '$name frames=${t.length} janky>16.7=$janky build[${s(build)}] raster[${s(raster)}] total[${s(total)}]';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('perf 7777', timeout: Timeout.none, (tester) async {
   try {
    await _body(tester);
   } catch (e, st) {
    _note('EXCEPTION $e\n$st');
    exit(3);
    rethrow;
   }
  });
}

Future<void> _body(WidgetTester tester) async {
  {
    Directory(_out).createSync(recursive: true);
    final timings = <FrameTiming>[];
    SchedulerBinding.instance.addTimingsCallback(timings.addAll);
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('label=$_label lib=${await AppPaths.getLibraryPath()} mode=${kProfileMode ? 'profile' : kReleaseMode ? 'release' : 'debug'} impeller=${Platform.environment['OTZ_IMPELLER']}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 15));
    _note('after warmup');
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 3));
    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('textbooks=${books.length}');
    TextBook book(String t) => books.firstWhere((b) => b.title == t);
    final cases = <(String, String, InBookSearchOrigin)>[
      ('משכנות יעקב', '', InBookSearchOrigin.inBook),
      ('משכנות יעקב', 'יעקב', InBookSearchOrigin.globalResult),
      ('שבת', '', InBookSearchOrigin.inBook),
      ('שבת', 'שבת', InBookSearchOrigin.globalResult),
    ];
    for (var rep = 0; rep < _reps; rep++) {
      for (final (title, q, origin) in cases) {
        final b = book(title);
        final name = '$title|q=$q|rep=$rep';
        timings.clear();
        final sw = Stopwatch()..start();
        final tab = TextBookTab(
          book: b,
          index: 0,
          searchText: q,
          searchOrigin: origin,
        );
        tabs.add(AddTab(tab));
        ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
        await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
        final loaded = sw.elapsedMilliseconds;
        await _waitUntil(tester, () => _maxParagraph() > 150,
            timeout: const Duration(seconds: 60));
        final painted = sw.elapsedMilliseconds;
        await _pumpFor(tester, const Duration(seconds: 3));
        _note('OPEN $name loaded=${loaded}ms painted=${painted}ms maxPara=${_maxParagraph()} | ${_stats('open+3s', List.of(timings))}');
        timings.clear();
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('IDLE $name ${_stats('idle2s', List.of(timings))}');
        // Scroll: 80 steps of 150 px through the reader's own offset controller.
        final main = _mainScrollable();
        _note('BEFORE ${_scrollInfo(main)}');
        timings.clear();
        final sw2 = Stopwatch()..start();
        for (var i = 0; i < 80; i++) {
          await tab.lines.offsetController.animateScroll(
            offset: 150,
            duration: const Duration(milliseconds: 33),
          );
        }
        await _pumpFor(tester, const Duration(seconds: 1));
        _note('AFTER ${_scrollInfo(_mainScrollable())}');
        _note('SCROLL $name wall=${sw2.elapsedMilliseconds}ms | ${_stats('scroll', List.of(timings))}');
        tabs.add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 3));
      }
    }
    _note('finished');
    exit(0);
  }
}
