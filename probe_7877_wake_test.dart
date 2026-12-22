// Local probe for #7877 — NOT for commit.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:path/path.dart' as p;

final _env = Platform.environment;
final _log = File(_env['PROBE_LOG'] ?? '/root/probe7877w.log');
final _t0 = DateTime.now();
final _mono = Stopwatch()..start();

String _status() {
  final s = File('/proc/self/status').readAsStringSync();
  int mb(String k) =>
      (int.tryParse(RegExp('^$k:\\s+(\\d+) kB', multiLine: true)
                  .firstMatch(s)
                  ?.group(1) ??
              '0') ??
          0) >>
      10;
  return 'rss=${mb('VmRSS')} anon=${mb('RssAnon')} file=${mb('RssFile')}';
}

void note(String what) {
  final line =
      '[wall ${DateTime.now().difference(_t0).inMilliseconds}ms mono ${_mono.elapsedMilliseconds}ms] $what | ${_status()}';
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

const _queries = ['משנה ברורה', 'שו"ע', 'רמב"ם הלכות שבת', 'סוכה', 'בית יוסף'];

Future<int> _search(String label, String q) async {
  final sw = Stopwatch()..start();
  final r = await DataRepository.instance.findBooksAndCategories(
    q,
    null,
    includeOtzar: true,
    includeHebrewBooks: true,
    supersedeKey: 'probe',
    reuseCatalog: true,
  );
  final ms = sw.elapsedMilliseconds;
  note('$label search "$q" ${ms}ms books=${r.books.length}');
  return ms;
}

Future<void> _waitFile(String path) async {
  File(path).deleteSync(recursive: false);
}

Future<void> _handshake(String name) async {
  final dir = _env['PROBE_SYNC'] ?? '/root/probe_sync';
  Directory(dir).createSync(recursive: true);
  File(p.join(dir, 'ready_$name')).writeAsStringSync('$pid');
  note('READY $name (pid $pid) — waiting for go_$name');
  final go = File(p.join(dir, 'go_$name'));
  while (!go.existsSync()) {
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  note('GO $name');
  await _waitFile(go.path);
}

void main() {
  testWidgets('7877 wake probe', (tester) async {
    await tester.runAsync(() async {
      final lib = _env['PROBE_LIB'] ?? '/root/libdir';
      final idx = _env['PROBE_INDEX'] ?? '/root/probe_index';
      final data = _env['PROBE_DATA'] ?? '/root/probe_data';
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
      final provider = DatabaseLibraryProvider.instance;
      await provider.initialize();
      final library = provider.buildLibraryCatalog(const {}, lib);
      DataRepository.instance.library = library;
      note('catalog books=${(await library).getAllBooks().length}');
      for (final q in _queries) {
        await _search('cold', q);
      }
      for (final q in _queries) {
        await _search('warm', q);
      }
      for (final cycle in (_env['PROBE_CYCLES'] ?? 'a,b').split(',').where((c) => c.isNotEmpty)) {
        await _handshake(cycle);
        for (final q in _queries) {
          await _search('after-$cycle', q);
        }
      }
      if (_env['PROBE_INDEXING'] == '1') {
        try {
          await RustLib.init();
        } catch (_) {}
        await TantivyDataProvider.instance.engine;
        final repo = IndexingRepository(TantivyDataProvider.instance);
        var running = true;
        final worst = <int>[];
        final searcher = () async {
          var i = 0;
          while (running) {
            worst.add(
              await _search('during-indexing', _queries[i++ % _queries.length]),
            );
            await Future<void>.delayed(const Duration(seconds: 5));
          }
        }();
        final lim = int.tryParse(_env['PROBE_LIMIT'] ?? '');
        final books = (await library).getAllBooks();
        final res = await repo.runIndexing(
          await library,
          books: lim == null ? null : books.take(lim).toList(),
          onProgress: (d, t) {
            if (d % 500 == 0 || d == t) note('progress $d/$t');
          },
        );
        running = false;
        await searcher;
        worst.sort();
        note(
          'indexing done completed=${res.completed} searches=${worst.length} median=${worst[worst.length ~/ 2]}ms max=${worst.last}ms',
        );
      }
      note('end');
    });
  }, timeout: const Timeout(Duration(hours: 2)));
}
