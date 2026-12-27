import 'dart:io';
import 'dart:developer' as dev;

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../test_helpers/memory_cache_provider.dart';

// Local probe (never committed): wall + UI-isolate CPU of one
// getPublishedRecordsFull('calendar.event') on an empty / 3-plugin table.
void main() {
  test('cost', () async {
    final tempDir = await Directory.systemTemp.createTemp('pe_cost_');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(tempDir.path);
    final db = PluginSystemDatabase.instance..resetForTests();
    await db.getPublishedRecordsFull('calendar.event'); // open + warm
    for (final n in [10, 30]) {
      final wall = Stopwatch()..start();
      for (var i = 0; i < n; i++) {
        await db.getPublishedRecordsFull('calendar.event');
      }
      wall.stop();
      print('RESULT n=$n wall_per_read_ms=${(wall.elapsedMicroseconds / n / 1000).toStringAsFixed(2)}');
    }
    // CPU of the whole process per read
    final cpu0 = ProcessInfo.currentRss;
    final t0 = _cpuMs();
    for (var i = 0; i < 30; i++) {
      await db.getPublishedRecordsFull('calendar.event');
    }
    final t1 = _cpuMs();
    print('RESULT process_cpu_per_read_ms=${((t1 - t0) / 30).toStringAsFixed(2)} rss=${cpu0 ~/ 1024 ~/ 1024}MB');
    dev.log('done');
    db.resetForTests();
    AppPaths.debugOverrideDataRootPath(null);
  });
}

double _cpuMs() {
  final stat = File('/proc/self/stat').readAsStringSync();
  final f = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
  final ticks = int.parse(f[11]) + int.parse(f[12]);
  return ticks * 10.0;
}
