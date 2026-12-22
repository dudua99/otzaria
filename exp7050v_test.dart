import 'dart:async';
import 'dart:io';

import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_probe.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_registry.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_store.dart';
import 'package:path/path.dart' as p;
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/text_book/models/book_notes.dart';
import 'package:otzaria/text_book/repository/book_notes_repository.dart';
import 'package:otzaria/divine_names/models/divine_name_spans.dart';
import 'package:otzaria/divine_names/repository/divine_names_repository.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../helpers/seforim_fixture_db.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late Directory copyDir;
  late AttachedLibraryRegistry registry;
  late List<String> probed;
  late int changes;
  late StreamSubscription<void> subscription;

  AttachedLibrariesRepository build({bool copy = false}) {
    final repository = AttachedLibrariesRepository(
      registry: registry,
      probe: (path) async {
        probed.add(path);
        return AttachedLibraryProbe.probeSync(path);
      },
      copyDirectory: () async => copyDir.path,
      copyByDefault: copy,
    );
    subscription = repository.changes.listen((_) => changes++);
    addTearDown(() => subscription.cancel());
    return repository;
  }

  /// מסד מלא בשם [name] תחת [dir], ובו `library_id` = [libraryId] כשניתן.
  String fixture(Directory dir, String name, {String? libraryId}) {
    dir.createSync(recursive: true);
    final created = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
    final path = p.join(dir.path, '$name.db');
    File(created).renameSync(path);
    if (libraryId != null) {
      final db = sqlite3.sqlite3.open(path);
      db.execute("INSERT INTO schema_meta VALUES ('library_id', ?)", [
        libraryId,
      ]);
      db.close();
    }
    return path;
  }

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('otzaria_attached_repo');
    copyDir = Directory(p.join(tempDir.path, 'מסדים אישיים'));
    registry = AttachedLibraryRegistry(idleTimeout: null);
    probed = [];
    changes = 0;
  });

  tearDown(() async {
    await registry.closeAll();
    try {
      await tempDir.delete(recursive: true);
    } catch (_) {}
  });


  Future<bool> restartAndRescan() async {
    await registry.closeAll();
    registry = AttachedLibraryRegistry(idleTimeout: null);
    final repository = build();
    return repository.rescan();
  }

  for (final wal in [false, true]) {
    test('exp7050v folder=copyDir wal=$wal: unchanged file → no change on restart', () async {
      final path = fixture(copyDir, 'otzarya-unofficial-books');
      if (wal) {
        final db = sqlite3.sqlite3.open(path);
        db.execute('PRAGMA journal_mode=WAL');
        db.close();
      }
      final repository = build();
      await repository.addFolder(copyDir.path);
      print('after add: ${registry.libraries.map((l) => '${l.path} ${l.status} fp=${l.fingerprint?.toJson()} imm=${l.immutable}').toList()}');
      print('stored: ${Settings.getValue<String>(SettingsRepository.keyAttachedLibraries)}');
      for (var i = 0; i < 3; i++) {
        probed.clear();
        final changed = await restartAndRescan();
        print('restart $i changed=$changed probed=$probed files=${copyDir.listSync().map((e) => p.basename(e.path)).toList()}');
      }
    });
  }
}
