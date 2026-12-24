// QA size-growth (99-U1): the app's startup cleanup after a killed compaction.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/empty_library/bloc/empty_library_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../helpers/memory_settings_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('startup removes the .new left by a killed compaction', () async {
    final dir = Platform.environment['SG_LIBDIR']!;
    await Settings.init(cacheProvider: MemorySettingsCache());
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, dir);
    final db = p.join(dir, 'seforim.db');
    final before = File('$db.new').existsSync() ? File('$db.new').lengthSync() : -1;
    final size = File(db).lengthSync();
    await EmptyLibraryBloc.recoverOrphanedDbBackup(dir, onlyIfDbMissing: true);
    final c = sqlite3.sqlite3.open(db, mode: sqlite3.OpenMode.readOnly);
    final ok = c.select('PRAGMA quick_check').first.values.first;
    final books = c.select('select count(*) n from book').first['n'];
    c.close();
    File(Platform.environment['SG_OUT']!).writeAsStringSync(
      '.new before $before after ${File('$db.new').existsSync()}; seforim.db $size -> ${File(db).lengthSync()}; quick_check $ok; books $books\n');
    expect(File('$db.new').existsSync(), isFalse);
    expect(File(db).lengthSync(), size);
    expect(ok, 'ok');
  }, timeout: const Timeout(Duration(minutes: 30)));
}
