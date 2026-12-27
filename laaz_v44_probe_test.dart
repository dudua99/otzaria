// SCOUT PROBE (laaz-empty) — never committed.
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final realDb = Platform.environment['OTZARIA_REAL_DB'];

  test('laaz map on real db', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('laaz_probe');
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

    final repo = DictionaryLookupRepository();
    await repo.ensureLaazLinksLoaded();
    var lines = 0, entries = 0;
    final books = <String, int>{};
    final samples = <String>[];
    // ספירה דרך ה-API הציבורי בלבד: כל שורה 0..20000 של כל ספר רש"י שבקישורים.
    for (final title in const [
      'רש"י על שבת', 'רש"י על חולין', 'רש"י על יחזקאל', 'רש"י על בראשית',
      'רש"י על מנחות', 'רש"י על ברכות', 'רש"י על ראש השנה', 'רש"י על כתובות',
      'רש"י על בבא מציעא', 'רש"י על ישעיהו', 'רש"י על תהילים', 'רש"י על שמות',
    ]) {
      for (var i = 0; i < 20000; i++) {
        final e = repo.laazForRashiLine(rashiBookTitle: title, rashiLineIndex: i);
        if (e.isEmpty) continue;
        lines++;
        entries += e.length;
        books[title] = (books[title] ?? 0) + 1;
        if (samples.length < 6 && i % 7 == 0) {
          samples.add('$title #$i: ${e.first.lemma} = ${e.first.laazHebrew} / ${e.first.meaning}');
        }
      }
    }
    // ignore: avoid_print
    print('LAAZ lines=$lines entries=$entries books=$books\n${samples.join('\n')}');
  }, skip: realDb == null, timeout: const Timeout(Duration(minutes: 5)));
}
