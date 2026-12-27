// QA PROBE (load-tools) — never committed.
// OTZARIA_REAL_DB=<v44 seforim.db> [PROBE_WEAK=share] flutter test this file.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';
import 'package:path/path.dart' as p;

import '../test_helpers/memory_cache_provider.dart';

int _median(List<int> v) => (List.of(v)..sort())[v.length ~/ 2];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final realDb = Platform.environment['OTZARIA_REAL_DB'];

  test('first laaz block wait', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('lt_probe');
    final libraryPath = p.join(tmp.path, 'library');
    Directory(libraryPath).createSync();
    AppPaths.debugOverrideDataRootPath(p.join(tmp.path, 'data_root'));
    await UserBooksDatabaseHolder.instance.close();
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, libraryPath);
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    Link(p.join(libraryPath, DatabaseConstants.databaseFileName)).createSync(realDb!);
    final provider = DatabaseLibraryProvider.instance;
    await provider.initialize();
    await provider.buildLibraryCatalog({}, libraryPath);

    // equality: the map of every Rashi line is the same whichever order
    final seq = DictionaryLookupRepository();
    await seq.ensureLaazLoaded();
    await seq.ensureLaazLinksLoaded();
    final par = DictionaryLookupRepository();
    await par.ensureLaazLinksLoaded();

    final mode = Platform.environment['PROBE_WEAK'];
    final hogs = <Process>[];
    if (mode == 'share') {
      await Process.run('taskset', ['-a', '-p', '-c', '0', '$pid']);
      for (var i = 0; i < 2; i++) {
        hogs.add(await Process.start(
            'taskset', ['-c', '0', 'bash', '-c', 'while :; do :; done']));
      }
      await Future<void>.delayed(const Duration(seconds: 1));
    }
    final warm = <int>[], parallel = <int>[], sequential = <int>[];
    for (var run = 0; run < 5; run++) {
      // A: dev after the launch warm-up — entries already in memory.
      final a = DictionaryLookupRepository();
      await a.ensureLaazLoaded();
      var s = Stopwatch()..start();
      await a.ensureLaazLinksLoaded();
      warm.add(s.elapsedMilliseconds);
      // B: branch, nothing warmed — entries and links together.
      final b = DictionaryLookupRepository();
      s = Stopwatch()..start();
      await b.ensureLaazLinksLoaded();
      parallel.add(s.elapsedMilliseconds);
      // C: dev before the warm-up ran — entries, then links.
      final c = DictionaryLookupRepository();
      s = Stopwatch()..start();
      await c.ensureLaazLoaded();
      await c.ensureLaazLinksLoaded();
      sequential.add(s.elapsedMilliseconds);
    }
    for (final h in hogs) {
      h.kill();
    }
    // ignore: avoid_print
    print('PROFILE ${mode ?? 'normal'}\n'
        'A dev warmed (links only) median ${_median(warm)} ms $warm\n'
        'B branch parallel median ${_median(parallel)} ms $parallel\n'
        'C dev cold sequential median ${_median(sequential)} ms $sequential');
    // equality check of the Rashi line map on a sample of lines
    var compared = 0, nonEmpty = 0;
    for (final title in ['רש"י על שבת', 'רש"י על חולין', 'רש"י על יחזקאל', 'רש"י על פסחים', 'רש"י על תהילים']) {
      for (var line = 1; line < 20000; line++) {
        final x = seq.laazForRashiLine(rashiBookTitle: title, rashiLineIndex: line);
        final y = par.laazForRashiLine(rashiBookTitle: title, rashiLineIndex: line);
        expect(y.map((e) => e.entryNumber).toList(), x.map((e) => e.entryNumber).toList());
        compared++;
        if (x.isNotEmpty) nonEmpty++;
      }
    }
    // ignore: avoid_print
    print('EQUAL compared=$compared nonEmpty=$nonEmpty');
  }, skip: realDb == null, timeout: const Timeout(Duration(minutes: 15)));
}
