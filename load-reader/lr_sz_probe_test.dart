// LOCAL probe (never committed): cost of ShamorZachorDataProvider.loadAllData on real v44.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart';
import 'package:otzaria/tools/shamor_zachor/services/shamor_zachor_bootstrap_worker.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('sz', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(
        Directory.systemTemp.createTempSync('lr-').path);
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath,
        Platform.environment['P_DB']!);
    await SqliteDataProvider.instance.initialize();
    for (var run = 0; run < 6; run++) {
      var workerUs = 0;
      var keys = 0;
      final p = ShamorZachorDataProvider(categoryTreeLoader: (
          {required String dbPath, required List<int> trackedBookIds}) async {
        final sw = Stopwatch()..start();
        final r = await ShamorZachorBootstrapWorker.loadCategoryTree(
            dbPath: dbPath, trackedBookIds: trackedBookIds);
        workerUs = sw.elapsedMicroseconds;
        return r;
      });
      final sw = Stopwatch()..start();
      await p.loadAllData();
      final total = sw.elapsedMicroseconds;
      keys = p.allBookData.length;
      // ignore: avoid_print
      print('RUN $run total=${total ~/ 1000} ms worker=${workerUs ~/ 1000} ms '
          'mainAfterWorker=${(total - workerUs) ~/ 1000} ms top=$keys');
      p.dispose();
    }
  }, timeout: const Timeout(Duration(minutes: 5)));
}
