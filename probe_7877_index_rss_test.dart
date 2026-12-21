// Local probe for #7877 — NOT for commit.
import 'dart:async';
import 'dart:io';

import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:path/path.dart' as p;

final _log = File(Platform.environment['PROBE_LOG'] ?? '/root/probe7877.log');
final _t0 = DateTime.now();

String _status() {
  final s = File('/proc/self/status').readAsStringSync();
  String f(String k) =>
      RegExp('^$k:\\s+(\\d+) kB', multiLine: true).firstMatch(s)?.group(1) ??
      '?';
  int mb(String k) => (int.tryParse(f(k)) ?? 0) >> 10;
  return 'rssMb=${mb('VmRSS')} hwmMb=${mb('VmHWM')} anonMb=${mb('RssAnon')} fileMb=${mb('RssFile')} threads=${f('Threads')}';
}

void note(String what) {
  final line =
      '[${DateTime.now().difference(_t0).inSeconds}s] $what | ${_status()}';
  _log.writeAsStringSync('$line\n', mode: FileMode.append, flush: true);
  // ignore: avoid_print
  print(line);
}

class _Mem extends CacheProvider {
  final Map<String, Object?> v;
  _Mem(this.v);
  @override
  Future<void> init() async {}
  @override
  bool containsKey(String key) => v.containsKey(key);
  @override
  bool? getBool(String key, {bool? defaultValue}) =>
      v[key] as bool? ?? defaultValue;
  @override
  double? getDouble(String key, {double? defaultValue}) =>
      v[key] as double? ?? defaultValue;
  @override
  int? getInt(String key, {int? defaultValue}) =>
      v[key] as int? ?? defaultValue;
  @override
  String? getString(String key, {String? defaultValue}) =>
      v[key] as String? ?? defaultValue;
  @override
  Set getKeys() => v.keys.toSet();
  @override
  T? getValue<T>(String key, {T? defaultValue}) => v[key] as T? ?? defaultValue;
  @override
  Future<void> remove(String key) async => v.remove(key);
  @override
  Future<void> removeAll() async => v.clear();
  @override
  Future<void> setBool(String key, bool? value) async => v[key] = value;
  @override
  Future<void> setDouble(String key, double? value) async => v[key] = value;
  @override
  Future<void> setInt(String key, int? value) async => v[key] = value;
  @override
  Future<void> setObject<T>(String key, T? value) async => v[key] = value;
  @override
  Future<void> setString(String key, String? value) async => v[key] = value;
}

void main() {
  testWidgets('7877 rss probe', (tester) async {
    await tester.runAsync(() async {
      final lib = Platform.environment['PROBE_LIB'] ?? '/root/libdir';
      final idx = Platform.environment['PROBE_INDEX'] ?? '/root/probe_index';
      final data = Platform.environment['PROBE_DATA'] ?? '/root/probe_data';
      final limit = int.tryParse(Platform.environment['PROBE_LIMIT'] ?? '');
      Directory(idx).createSync(recursive: true);
      Directory(data).createSync(recursive: true);
      AppPaths.configureDataRootPathForProcess(data);
      await Settings.init(
        cacheProvider: _Mem({
          SettingsRepository.keyLibraryPath: lib,
          SettingsRepository.keyLibraryFolderName: '',
          SettingsRepository.keyIndexPath: idx,
          SettingsRepository.keyDatabasesPath: p.join(data, 'databases'),
        }),
      );
      note('start');
      try { await RustLib.init(); } catch (_) {}
      final provider = DatabaseLibraryProvider.instance;
      await provider.initialize();
      final library = await provider.buildLibraryCatalog(const {}, lib);
      var books = library.getAllBooks();
      note('catalog books=${books.length}');
      final repo = IndexingRepository(TantivyDataProvider.instance);
      await TantivyDataProvider.instance.engine;
      note('engine open');
      final sampler = Timer.periodic(
        const Duration(seconds: 15),
        (_) => note('sample'),
      );
      final sw = Stopwatch()..start();
      var last = 0;
      final result = await repo.runIndexing(
        library,
        books: limit == null ? null : books.take(limit).toList(),
        onProgress: (done, total) {
          if (done - last >= 500 || done == total) {
            last = done;
            note('progress $done/$total');
          }
        },
        onFinalizing: () => note('finalizing'),
      );
      sampler.cancel();
      note(
        'indexing done in ${sw.elapsed.inSeconds}s completed=${result.completed} clean=${result.isClean} indexed=${result.indexedBooks}',
      );
      for (final s in [5, 30, 60]) {
        await Future<void>.delayed(Duration(seconds: s == 5 ? 5 : s - 5));
        note('idle after run +${s}s (writer still open, as in the app)');
      }
      final engine = await TantivyDataProvider.instance.engine;
      final c = Stopwatch()..start();
      await engine.closeIndexWriter();
      note('closeIndexWriter took ${c.elapsedMilliseconds}ms');
      await Future<void>.delayed(const Duration(seconds: 20));
      note('+20s after closeIndexWriter');
      final d = Stopwatch()..start();
      await TantivyDataProvider.instance.dispose();
      note('engine dispose took ${d.elapsedMilliseconds}ms');
      await Future<void>.delayed(const Duration(seconds: 20));
      note('+20s after dispose');
    });
  }, timeout: const Timeout(Duration(hours: 2)));
}
