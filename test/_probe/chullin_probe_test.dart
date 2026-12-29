import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('probe');
    AppPaths.debugOverrideDataRootPath(tmp.path);
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/tmp/lib44');
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    LibraryProviderManager.instance.resetForTesting();
    final p = DatabaseLibraryProvider.instance;
    await p.initialize();
    final links = await p.getLinksForBookRange('חולין', 17, 'txt', exactBookId: 132, startLineIndex: 3400, endLineIndex: 3470);
    for (final l in links.where((l) => l.path2.contains('תוספות'))) {
      print('i1=${l.index1} i2=${l.index2} ${l.path2} ${l.connectionType}');
    }
    print('total=${links.length}');
  });
}
