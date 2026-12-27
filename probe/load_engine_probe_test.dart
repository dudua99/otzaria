// PROBE ONLY (load-engine) — never committed.
// OTZARIA_REAL_DB=<seforim.db v44> flutter test test/perf/load_engine_probe_test.dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:path/path.dart' as p;

import '../helpers/memory_settings_cache.dart';

void _log(String s) {
  // ignore: avoid_print
  print('PROBE $s');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final realDb = Platform.environment['OTZARIA_REAL_DB']!;
  final runs = int.parse(Platform.environment['PROBE_RUNS'] ?? '5');

  test('engine open on v44, empty index', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final tmp = await Directory.systemTemp.createTemp('le_probe');
    final libraryPath = p.join(tmp.path, 'library');
    Directory(libraryPath).createSync();
    AppPaths.configureDataRootPathForProcess(p.join(tmp.path, 'data_root'));
    await UserBooksDatabaseHolder.instance.close();
    for (final e in {
      SettingsRepository.keyLibraryPath: libraryPath,
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyIndexPath: p.join(tmp.path, 'index'),
      SettingsRepository.keyDatabasesPath: p.join(tmp.path, 'databases'),
      SettingsRepository.keyDbEffectivePath: '',
    }.entries) {
      await Settings.setValue<String>(e.key, e.value);
    }
    Link(
      p.join(libraryPath, DatabaseConstants.databaseFileName),
    ).createSync(realDb);
    final provider = DatabaseLibraryProvider.instance;
    await provider.initialize();
    var sw = Stopwatch()..start();
    final library = await provider.buildLibraryCatalog({}, libraryPath);
    _log('catalog ${sw.elapsedMilliseconds} ms');
    DataRepository.instance.library = Future.value(library);
    final backend = SeforimBackend.instance;
    for (var i = 0; i < runs; i++) {
      IndexingRepository.invalidateBookOrder();
      sw = Stopwatch()..start();
      await backend.indexWriter();
      final ms = sw.elapsedMilliseconds;
      final load = backend.collectDiagnostics()['load'];
      _log('open#$i $ms ms ${jsonEncode(load)}');
      sw = Stopwatch()..start();
      await backend.operations();
      _log('operations#$i ${sw.elapsedMicroseconds} us');
      sw = Stopwatch()..start();
      await backend.lostLibraryIndex();
      _log('lost#$i ${sw.elapsedMicroseconds} us');
      _log('diag ${jsonEncode(backend.collectDiagnostics()..remove('load'))}');
      await backend.close();
    }
  }, timeout: const Timeout(Duration(minutes: 30)));
}
