// LOCAL MEASUREMENT ONLY (perf29-idle) - never committed.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show FrameTiming;

import 'package:flutter/scheduler.dart';

final Map<String, int> _fires = {};
int _frames = 0;
final Stopwatch _clock = Stopwatch()..start();

String _site() {
  final lines = StackTrace.current.toString().split('\n');
  for (final l in lines) {
    if (l.contains('idle_counters.dart') || l.contains('dart:async')) continue;
    if (l.contains('package:otzaria/') || l.contains('package:')) {
      final m = RegExp(r'\((package:[^)]+)\)').firstMatch(l);
      if (m != null) return m.group(1)!.replaceAll(RegExp(r':\d+$'), '');
    }
  }
  return lines.length > 3 ? lines[3].trim() : '?';
}

ZoneSpecification idleCounterZone() => ZoneSpecification(
  createTimer: (self, parent, zone, duration, f) {
    final site = 'once ${_site()} ${duration.inMilliseconds}ms';
    return parent.createTimer(zone, duration, () {
      _fires[site] = (_fires[site] ?? 0) + 1;
      f();
    });
  },
  createPeriodicTimer: (self, parent, zone, period, f) {
    final site = 'periodic ${_site()} ${period.inMilliseconds}ms';
    return parent.createPeriodicTimer(zone, period, (t) {
      _fires[site] = (_fires[site] ?? 0) + 1;
      f(t);
    });
  },
);

void startIdleCounterDump() {
  SchedulerBinding.instance.addTimingsCallback((List<FrameTiming> t) {
    _frames += t.length;
  });
  final path = '${Platform.environment['HOME']}/idle_counters.jsonl';
  Zone.root.createPeriodicTimer(const Duration(seconds: 30), (_) {
    File(path).writeAsStringSync(
      '${jsonEncode({'t': _clock.elapsed.inSeconds, 'frames': _frames, 'fires': _fires})}\n',
      mode: FileMode.append,
    );
  });
}
