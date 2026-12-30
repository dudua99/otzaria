// LOCAL MEASUREMENT ONLY (min30) - lives only on a tmp/* branch, never in a PR.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show FrameTiming, PlatformDispatcher;

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

final Map<String, int> _fires = {};
int _rasterFrames = 0;
int _builtFrames = 0;
final List<String> _lifecycle = [];
final Stopwatch _clock = Stopwatch()..start();

String _site() {
  final lines = StackTrace.current.toString().split('\n');
  for (final l in lines) {
    if (l.contains('idle_counters') || l.contains('dart:async')) continue;
    if (l.contains('package:')) {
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

class _LifecycleProbe with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycle.add('${_clock.elapsed.inSeconds}s:${state.name}');
  }
}

void startIdleCounterDump() {
  final binding = WidgetsBinding.instance;
  binding.addObserver(_LifecycleProbe());
  SchedulerBinding.instance.addTimingsCallback((List<FrameTiming> t) {
    _rasterFrames += t.length;
  });
  SchedulerBinding.instance.addPersistentFrameCallback((_) => _builtFrames++);
  final env = Platform.environment;
  if (env['PROBE_TICKER'] == '1') {
    // מדמה אנימציה גלויה אחת (למשל מחוון התקדמות) שרצה בלי סוף.
    Ticker((_) {}).start();
  }
  final path = env['PROBE_OUT'] ?? '${Directory.systemTemp.path}/idle_counters.jsonl';
  Zone.root.createPeriodicTimer(const Duration(seconds: 30), (_) {
    final views = PlatformDispatcher.instance.views
        .map((v) => '${v.physicalSize.width.round()}x${v.physicalSize.height.round()}')
        .toList();
    File(path).writeAsStringSync(
      '${jsonEncode({'t': _clock.elapsed.inSeconds, 'raster': _rasterFrames, 'built': _builtFrames, 'framesEnabled': SchedulerBinding.instance.framesEnabled, 'lifecycle': SchedulerBinding.instance.lifecycleState?.name, 'changes': _lifecycle, 'views': views, 'fires': _fires})}\n',
      mode: FileMode.append,
    );
  });
}
