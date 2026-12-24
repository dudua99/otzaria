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

Future<void> _trace(String label, Duration after, Duration span) async {
  await Future<void>.delayed(after);
  debugProfileBuildsEnabled = true;
  debugProfileLayoutsEnabled = true;
  debugProfilePaintsEnabled = true;
  FlutterTimeline.debugCollectionEnabled = true;
  FlutterTimeline.debugReset();
  var frames = 0;
  void cb(Duration _) => frames++;
  final id = SchedulerBinding.instance;
  id.addPersistentFrameCallback(cb);
  await Future<void>.delayed(span);
  final timings = FlutterTimeline.debugCollect();
  FlutterTimeline.debugCollectionEnabled = false;
  debugProfileBuildsEnabled = false;
  debugProfileLayoutsEnabled = false;
  debugProfilePaintsEnabled = false;
  final counts = <String, int>{};
  for (final block in timings.timedBlocks) {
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
        await _trace('5-6s', const Duration(seconds: 2), const Duration(seconds: 1));
        await _trace('9-10s', const Duration(seconds: 3), const Duration(seconds: 1));
      }());
    },
    expect: (c) => find.byType(EnhancedSearchField),
    reset: (c) async {
      await s.closeDialogsForDiag(c);
    },
  ),
]);
