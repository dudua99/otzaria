// Local-only measurement for re8253b (never committed).
// Profile build: flutter drive --profile -d linux --driver test_driver/integration_test.dart
//   --target integration_test/re8253b_perf_test.dart --dart-define=OUT=<dir> --dart-define=PHASE=<p>
// Opens שולחן ערוך אורח חיים in page-shape view (index 250) N times and logs:
//  - textOnScreenMs: raster-finish of the first frame whose tree has the main
//    page-shape text painted (any marks),
//  - markedOnScreenMs: same, with the commentary markers in the text,
//  - commentaryOnScreenMs: first frame where every commentary column shows text,
//  - longest gap between pumps (UI thread blocked) + CPU samples in that gap.
import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/utils/view_mode_preferences.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:vm_service/vm_service.dart' as vm;
import 'package:vm_service/vm_service_io.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT', defaultValue: '/tmp/w/out');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'x');
const _runs = int.fromEnvironment('RUNS', defaultValue: 6);
const _cpu = bool.fromEnvironment('CPU', defaultValue: true);

void _note(String s) {
  // ignore: avoid_print
  print('[PERF] $s');
  File('$_out/log_$_phase.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 50));
  }
}

({bool painted, int n, bool marked}) _viewerInfo(Element v) {
  var painted = true;
  v.visitAncestorElements((a) {
    final w = a.widget;
    if (w is Visibility && !w.visible) painted = false;
    if (w is Opacity && w.opacity == 0) painted = false;
    if (w is Offstage && w.offstage) painted = false;
    return true;
  });
  final box = v.renderObject;
  if (box is! RenderBox || !box.attached || !box.hasSize) {
    return (painted: false, n: 0, marked: false);
  }
  final top0 = box.localToGlobal(Offset.zero).dy;
  final h = box.size.height;
  var n = 0;
  var marked = false;
  void walk(RenderObject r) {
    if (r is RenderParagraph && r.attached && r.hasSize) {
      final y = r.localToGlobal(Offset.zero).dy - top0;
      final plain = r.text.toPlainText();
      if (y >= 0 && y < h && plain.trim().length >= 20) {
        n++;
        // "(ב) ג אסור" — a marker letter right after the seif number.
        if (RegExp(r'^\(ב\)\s*:?\s*ג\s').hasMatch(plain.trim())) {
          marked = true;
        }
      }
      return;
    }
    r.visitChildren(walk);
  }
  walk(box);
  return (painted: painted, n: n, marked: marked);
}

final _frames = <FrameTiming>[];

int _buildEpochUs(FrameTiming f) =>
    f.timestampInMicroseconds(FramePhase.rasterFinishWallTime) -
    (f.timestampInMicroseconds(FramePhase.rasterFinish) -
        f.timestampInMicroseconds(FramePhase.buildStart));
int _rasterEpochUs(FrameTiming f) =>
    f.timestampInMicroseconds(FramePhase.rasterFinishWallTime);

/// Raster-finish (epoch us) of the latest frame that began building at or
/// before [observedUs] (the pump that let us observe the tree).
int? _screenTime(int observedUs) {
  int? best;
  int? bestBuild;
  for (final f in _frames) {
    final b = _buildEpochUs(f);
    if (b <= observedUs && (bestBuild == null || b > bestBuild)) {
      bestBuild = b;
      best = _rasterEpochUs(f);
    }
  }
  return best;
}

vm.VmService? _service;
String? _isolateId;

Future<void> _connect() async {
  if (!_cpu) return;
  try {
    final info = await developer.Service.getInfo();
    final uri = info.serverWebSocketUri;
    if (uri == null) {
      _note('no vm service');
      return;
    }
    _service = await vmServiceConnectUri(uri.toString());
    _isolateId = developer.Service.getIsolateId(Isolate.current);
    _note('vm service connected isolate=$_isolateId');
  } catch (e) {
    _note('vm service failed: $e');
  }
}

Future<void> _cpuReport(String name, int fromMicros, int toMicros) async {
  final s = _service;
  final id = _isolateId;
  if (s == null || id == null) return;
  try {
    final samples = await s.getCpuSamples(id, fromMicros, toMicros - fromMicros);
    final fns = samples.functions ?? const [];
    String nameOf(int i) {
      final f = fns[i].function;
      String n;
      String url = '';
      if (f is vm.FuncRef) {
        n = f.name ?? '?';
        var o = f.owner;
        while (o is vm.FuncRef) {
          n = '${o.name}.$n';
          o = o.owner;
        }
        if (o is vm.ClassRef) n = '${o.name}.$n';
        url = fns[i].resolvedUrl ?? '';
      } else if (f is vm.NativeFunction) {
        n = 'native:${f.name}';
      } else {
        n = '${(f as dynamic)?.name ?? f}';
      }
      final short = url.replaceFirst(RegExp(r'^.*?/lib/'), '');
      return '$n ($short)';
    }

    final incl = <int, int>{};
    final excl = <int, int>{};
    final list = samples.samples ?? const [];
    for (final sm in list) {
      final st = sm.stack ?? const [];
      if (st.isEmpty) continue;
      excl[st.first] = (excl[st.first] ?? 0) + 1;
      for (final i in st.toSet()) {
        incl[i] = (incl[i] ?? 0) + 1;
      }
    }
    _note('[$name] CPU samples=${list.length} period=${samples.samplePeriod}us '
        'window=${(toMicros - fromMicros) ~/ 1000}ms');
    final ie = incl.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final ee = excl.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final buf = StringBuffer();
    buf.writeln('== $name inclusive (top 70)');
    for (final e in ie.take(70)) {
      buf.writeln('${e.value}\t${nameOf(e.key)}');
    }
    buf.writeln('== $name exclusive (top 40)');
    for (final e in ee.take(40)) {
      buf.writeln('${e.value}\t${nameOf(e.key)}');
    }
    File('$_out/cpu_${_phase}_$name.txt').writeAsStringSync(buf.toString());
    File('$_out/stacks_${_phase}_$name.json').writeAsStringSync(jsonEncode([
      for (final sm in list)
        [for (final i in (sm.stack ?? const <int>[])) nameOf(i)],
    ]));
  } catch (e) {
    _note('[$name] cpu failed: $e');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('re8253b perf $_phase', timeout: Timeout.none, (tester) async {
    try {
      await _body(tester, binding);
    } catch (e, st) {
      _note('EXC $e\n$st');
      rethrow;
    }
    _note('body returned');
  });
}

Future<void> _body(WidgetTester tester, IntegrationTestWidgetsFlutterBinding binding) async {
  {
    Directory(_out).createSync(recursive: true);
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase mode=${kProfileMode ? 'profile' : kReleaseMode ? 'release' : 'debug'} lib=$libPath');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    _note('step: pump 8s');
    await _pumpFor(tester, const Duration(seconds: 8));
    _note('step: after pump');
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('step: skip=${skip.evaluate().length}');
    _note('step: settings');
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('step: window');
    await windowManager.setSize(const Size(1280, 1000));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    _note('step: library');
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
          (b) => b.title == 'שולחן ערוך, אורח חיים',
        );
    ViewModePreferences.rememberKind(book, ReaderViewKind.columns);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('step: connect');
    await _connect();
    binding.addTimingsCallback(_frames.addAll);

    final results = <Map<String, Object?>>[];
    for (var run = 0; run < _runs; run++) {
      final name = run == 0 ? 'cold' : 'warm$run';
      _frames.clear();
      await _pumpFor(tester, const Duration(milliseconds: 600));
      final t0 = DateTime.now().microsecondsSinceEpoch;
      final tl0 = developer.Timeline.now;
      openBook(ctx, book, 250, '', explicitIndex: true, ignoreHistory: run == 0);
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await tester.pump();
      final tab = tabs.state.tabs.whereType<TextBookTab>().last;
      _note('[$name] t0epochMs=${t0 ~/ 1000}');
      int? textObs, markedObs, commObs, revealObs;
      var prevUs = DateTime.now().microsecondsSinceEpoch;
      var prevTl = developer.Timeline.now;
      var maxGap = 0, maxGapAt = 0, maxGapTl = 0;
      final end = DateTime.now().add(const Duration(seconds: 12));
      while (DateTime.now().isBefore(end)) {
        await tester.pump(const Duration(milliseconds: 16));
        final now = DateTime.now().microsecondsSinceEpoch;
        final nowTl = developer.Timeline.now;
        if (now - prevUs > maxGap) {
          maxGap = now - prevUs;
          maxGapAt = prevUs - t0;
          maxGapTl = prevTl;
        }
        prevUs = now;
        prevTl = nowTl;
        final s = tab.bloc.state;
        if (revealObs == null && s is TextBookLoaded && !s.awaitingInitialLinks) {
          revealObs = now;
        }
        final viewers = find.byType(SimpleTextViewer).evaluate().toList();
        Element? main;
        final comm = <Element>[];
        for (final v in viewers) {
          if ((v.widget as SimpleTextViewer).isMainText) {
            main = v;
          } else {
            comm.add(v);
          }
        }
        if (main != null) {
          final i = _viewerInfo(main);
          if (textObs == null && i.painted && i.n > 0) textObs = now;
          if (markedObs == null && i.painted && i.n > 0 && i.marked) {
            markedObs = now;
          }
        }
        if (commObs == null && comm.length >= 2 &&
            comm.every((c) => _viewerInfo(c).n > 0)) {
          commObs = now;
        }
        if (textObs != null && markedObs != null && commObs != null &&
            now - t0 > 7000000) {
          break;
        }
      }
      // Let late raster timings arrive.
      await _pumpFor(tester, const Duration(milliseconds: 500));
      double? ms(int? obs) {
        if (obs == null) return null;
        final r = _screenTime(obs);
        return r == null ? null : (r - t0) / 1000;
      }

      final r = <String, Object?>{
        'phase': _phase,
        'run': name,
        'textOnScreenMs': ms(textObs),
        'markedOnScreenMs': ms(markedObs),
        'commentaryOnScreenMs': ms(commObs),
        'revealObservedMs': revealObs == null ? null : (revealObs - t0) / 1000,
        'maxGapMs': maxGap / 1000,
        'maxGapAtMs': maxGapAt / 1000,
        'frames': _frames.length,
        'maxBuildMs': _frames.isEmpty
            ? null
            : _frames
                    .map((f) => f.buildDuration.inMicroseconds)
                    .reduce((a, b) => a > b ? a : b) /
                1000,
        'maxRasterMs': _frames.isEmpty
            ? null
            : _frames
                    .map((f) => f.rasterDuration.inMicroseconds)
                    .reduce((a, b) => a > b ? a : b) /
                1000,
      };
      results.add(r);
      _note(jsonEncode(r));
      if (maxGap > 150000) {
        await _cpuReport(name, maxGapTl, maxGapTl + maxGap);
      }
      await _cpuReport('${name}_all', tl0, tl0 + 7000000);
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    File('$_out/results_$_phase.json').writeAsStringSync(jsonEncode(results));
    _note('finished');
    await _service?.dispose();
  }
}
