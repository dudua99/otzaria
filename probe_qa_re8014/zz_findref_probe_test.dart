import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'test_helpers/memory_cache_provider.dart';

// Scratch QA probe (re8014), never committed: real v44, full find-ref path.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/home/user/realdb');
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '/home/user/realdb/seforim.db');
    await SqliteDataProvider.instance.initialize();
    final queries = (jsonDecode(File('/home/user/probe/queries.json').readAsStringSync()) as List).cast<String>();
    final repo = buildFindRefRepository();
    // warm-up
    await repo.findRefs('בראשית א');
    final out = <String, Object>{};
    for (var pass = 0; pass < 2; pass++) {
      for (final q in queries) {
        final sw = Stopwatch()..start();
        final r = await repo.findRefs(q);
        final us = sw.elapsedMicroseconds;
        final prev = out[q] as Map?;
        out[q] = {
          'r': [for (final x in r) '${x.title}|${x.reference}|${x.segment}|${x.isAltToc}'],
          't': [...?(prev?['t'] as List?), us],
        };
      }
    }
    File(Platform.environment['PROBE_OUT']!).writeAsStringSync(jsonEncode(out));
  }, timeout: const Timeout(Duration(minutes: 40)));
}
