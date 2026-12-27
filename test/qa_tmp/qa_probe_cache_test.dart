import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/settings/settings_exports.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    root = await Directory.systemTemp.createTemp('qa_ll3_');
    AppPaths.debugOverrideDataRootPath(p.join(root.path, 'data'));
  });
  tearDown(() async {
    AppPaths.debugOverrideDataRootPath(null);
    await Settings.clearCache();
    if (await root.exists()) await root.delete(recursive: true);
  });

  test('QA1 folder deleted after first use, then a DB opens', () async {
    await Settings.setValue(
        SettingsRepository.keyLibraryPath, p.join(root.path, 'lib', 'books'));
    final first = await AppPaths.resolveNotesDbPath('user_state.db');
    await Directory(p.dirname(first)).delete(recursive: true);
    final second = await AppPaths.resolveNotesDbPath('personal_notes.db');
    String result;
    try {
      sqlite3.open(second).dispose();
      result = 'opened in ${p.relative(p.dirname(second), from: root.path)}';
    } catch (e) {
      result = 'open failed: ${e.runtimeType}';
    }
    // ignore: avoid_print
    print('QA1 RESULT: $result; dir exists=${Directory(p.dirname(second)).existsSync()}');
  });

  test('QA2 move A -> B -> A in one run', () async {
    final a = p.join(root.path, 'A', 'databases');
    final b = p.join(root.path, 'B', 'databases');
    await Settings.setValue(SettingsRepository.keyDatabasesPath, a);
    expect(p.dirname(await AppPaths.resolveUserBooksDbPath()), a);
    await Settings.setValue(SettingsRepository.keyDatabasesPath, b);
    expect(p.dirname(await AppPaths.resolveUserBooksDbPath()), b);
    // the move deletes A after restart, then the user moves back:
    await Directory(a).delete(recursive: true);
    await Directory(b).rename(a); // move renames the staged copy into A
    await Settings.setValue(SettingsRepository.keyDatabasesPath, a);
    final path = await AppPaths.resolveUserBooksDbPath();
    expect(p.dirname(path), a);
    expect(Directory(a).existsSync(), isTrue);
  });

  test('QA3 concurrent first calls agree', () async {
    await Settings.setValue(
        SettingsRepository.keyLibraryPath, p.join(root.path, 'lib', 'books'));
    final r = await Future.wait([
      AppPaths.resolveUserBooksDbPath(),
      AppPaths.resolveNotesDbPath('personal_notes.db'),
      AppPaths.resolvePluginsDbPath(),
    ]);
    expect(r.map(p.dirname).toSet().length, 1);
  });
}
