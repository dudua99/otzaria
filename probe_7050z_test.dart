import 'dart:async';
import 'dart:io';

import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_probe.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_registry.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../helpers/seforim_fixture_db.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;
  late AttachedLibraryRegistry registry;

  String fixture(String name) {
    final dir = Directory(p.join(tempDir.path, 'src'))..createSync(recursive: true);
    final created = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
    final path = p.join(dir.path, '$name.db');
    File(created).renameSync(path);
    return path;
  }

  AttachedLibrariesRepository build(List<String> log, {Duration delay = Duration.zero, Duration timeout = const Duration(seconds: 15)}) {
    final r = AttachedLibrariesRepository(
      registry: registry,
      probeTimeout: timeout,
      probe: (path) async {
        await Future<void>.delayed(delay);
        final res = AttachedLibraryProbe.probeSync(path);
        log.add('probe ok=${res.isOk} problem=${res.problem}');
        return res;
      },
      copyDirectory: () async => p.join(tempDir.path, 'copies'),
      copyByDefault: false,
    );
    final sub = r.changes.listen((s) => log.add('CHANGE $s'));
    addTearDown(sub.cancel);
    return r;
  }

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('p7050z');
    registry = AttachedLibraryRegistry(idleTimeout: null);
  });
  tearDown(() async {
    await registry.closeAll();
  });

  test('E1 locked db (exclusive writer) during rescan', () async {
    final path = fixture('u');
    final log = <String>[];
    final repo = build(log);
    await repo.importFile(path);
    await Future<void>.delayed(Duration.zero);
    log.add('--- start 2: writer holds EXCLUSIVE lock, file changed');
    final w = sqlite3.sqlite3.open(path);
    w.execute('PRAGMA locking_mode=EXCLUSIVE');
    w.execute('BEGIN EXCLUSIVE');
    w.execute("INSERT INTO book (id, categoryId, sourceId, title) VALUES (9, 2, 1, 'x')");
    File(path).setLastModifiedSync(DateTime(2030));
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(Duration.zero);
    w.execute('COMMIT');
    w.close();
    log.add('--- start 3: lock released');
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(Duration.zero);
    log.add('--- start 4: nothing changed');
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(Duration.zero);
    // ignore: avoid_print
    print('E1\n${log.join('\n')}');
  });

  test('E2 probe slower than probeTimeout on a changed file', () async {
    final path = fixture('u');
    final log = <String>[];
    final repo = build(log);
    await repo.importFile(path);
    registry = registry;
    final slow = build(log, delay: const Duration(milliseconds: 600), timeout: const Duration(milliseconds: 200));
    File(path).setLastModifiedSync(DateTime(2030));
    log.add('--- start 2 slow disk');
    log.add('rescan=${await slow.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(const Duration(seconds: 1));
    log.add('--- start 3 normal');
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(Duration.zero);
    log.add('--- start 4 slow again, file unchanged');
    log.add('rescan=${await slow.rescan()} status=${registry.libraries.single.status}');
    await Future<void>.delayed(const Duration(seconds: 1));
    // ignore: avoid_print
    print('E2\n${log.join('\n')}');
  });

  test('E3 WAL db: writer between starts without/with checkpoint', () async {
    final path = fixture('u');
    final c = sqlite3.sqlite3.open(path);
    c.execute('PRAGMA journal_mode=WAL');
    c.close();
    final log = <String>[];
    final repo = build(log);
    await repo.importFile(path);
    await Future<void>.delayed(Duration.zero);
    log.add('immutable=${registry.libraries.single.immutable} fp=${registry.libraries.single.fingerprint}');
    final w = sqlite3.sqlite3.open(path);
    w.execute("INSERT INTO book (id, categoryId, sourceId, title) VALUES (9, 2, 1, 'x')");
    log.add('--- start 2: writer open, row only in -wal; main mtime ${File(path).lastModifiedSync()}');
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status} books=${registry.libraries.single.bookCount}');
    await Future<void>.delayed(Duration.zero);
    w.close();
    log.add('--- start 3: writer closed (checkpoint) main mtime ${File(path).lastModifiedSync()} wal exists=${File('$path-wal').existsSync()}');
    log.add('rescan=${await repo.rescan()} status=${registry.libraries.single.status} books=${registry.libraries.single.bookCount}');
    await Future<void>.delayed(Duration.zero);
    // ignore: avoid_print
    print('E3\n${log.join('\n')}');
  });
}
