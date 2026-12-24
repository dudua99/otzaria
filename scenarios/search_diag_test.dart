// btn-search diagnostics: what keeps drawing after the search dialog opens.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';

import '../support/action_probe.dart';
import 'search_test.dart' as s;

Future<void> _trace(String label, Duration after, Duration span, {bool profile = true}) async {
  await Future<void>.delayed(after);
  debugProfileBuildsEnabled = profile;
  debugProfileLayoutsEnabled = profile;
  debugProfilePaintsEnabled = profile;
  FlutterTimeline.debugCollectionEnabled = profile;
  FlutterTimeline.debugReset();
  final timings = <FrameTiming>[];
  void cb(List<FrameTiming> t) => timings.addAll(t);
  SchedulerBinding.instance.addTimingsCallback(cb);
  await Future<void>.delayed(span);
  await Future<void>.delayed(const Duration(milliseconds: 200));
  SchedulerBinding.instance.removeTimingsCallback(cb);
  final frames = timings.length;
  final build = timings.map((t) => t.buildDuration.inMicroseconds / 1000).toList()..sort();
  final raster = timings.map((t) => t.rasterDuration.inMicroseconds / 1000).toList()..sort();
  probeLog('DIAG $label frame build ms: ${build.map((v) => v.toStringAsFixed(2)).join(' ')}; raster ms: ${raster.map((v) => v.toStringAsFixed(1)).join(' ')}');
  final blocks = profile ? FlutterTimeline.debugCollect() : null;
  FlutterTimeline.debugCollectionEnabled = false;
  debugProfileBuildsEnabled = false;
  debugProfileLayoutsEnabled = false;
  debugProfilePaintsEnabled = false;
  final counts = <String, int>{};
  for (final block in blocks?.timedBlocks ?? const <TimedBlock>[]) {
    counts[block.name] = (counts[block.name] ?? 0) + 1;
  }
  final top = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  probeLog(
    'DIAG $label: frames~$frames; ${top.take(60).map((e) => '${e.key}=${e.value}').join(', ')}',
  );
}

void main() => runActionProbe([
  ProbeAction(
    'search open diag',
    setup: s.startForDiag,
    act: (c) async {
      await c.tap(s.nav('חיפוש'));
      unawaited(() async {
        await _trace('0.3-1.3s', const Duration(milliseconds: 300), const Duration(seconds: 1));
        await _trace('2-3s', const Duration(milliseconds: 700), const Duration(seconds: 1));
        await _trace('3.5-7.5s', const Duration(milliseconds: 300), const Duration(seconds: 4), profile: false);
        await _trace('9-11s', const Duration(milliseconds: 1300), const Duration(seconds: 2), profile: false);
      }());
    },
    expect: (c) => find.byType(EnhancedSearchField),
    reset: (c) async {
      await s.closeDialogsForDiag(c);
    },
  ),
]);
