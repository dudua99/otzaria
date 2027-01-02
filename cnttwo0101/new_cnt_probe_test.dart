// cnttwo0101: a local measurement only, never in a PR.
// The request is built from a default SearchState exactly as SearchBloc
// builds it for a new search; the time until the first results and until the
// count is final is taken from searchTextsStreamWithCounts.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_query_builder.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('cnt probe', () async {
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final env = Platform.environment;
    final out = File(env['CNT_OUT']!).openWrite(mode: FileMode.append);
    void note(String s) {
      // ignore: avoid_print
      print('[CNT] $s');
      out.writeln(s);
    }

    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(env['CNT_DATA']!);
    for (final MapEntry(:key, :value) in {
      SettingsRepository.keyLibraryPath: env['CNT_LIB']!,
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyDbEffectivePath: '',
      SettingsRepository.keyIndexPath: env['CNT_INDEX']!,
      SettingsRepository.keyDatabasesPath: '${env['CNT_DATA']!}/databases',
    }.entries) {
      await Settings.setValue<String>(key, value);
    }
    LibraryProviderManager.instance.resetRuntimeState();
    await SqliteDataProvider.instance.initialize();
    final library = await LibraryProviderManager.instance.buildLibraryCatalog(
      {},
      env['CNT_LIB']!,
    );
    DataRepository.instance.library = Future.value(library);
    IndexingRepository.invalidateBookOrder();
    note('books=${library.getAllBooks().length}');

    if (env['CNT_BUILD'] == '1') {
      final sw = Stopwatch()..start();
      var last = -1000;
      await SeforimBackend.instance.buildLibraryIndex(
        onProgress: (p) {
          if (p.done - last >= 500 || p.done + 1 >= p.total) {
            note('build ${sw.elapsedMilliseconds}ms ${p.stage.name} ${p.done}/${p.total}');
            last = p.done;
          }
        },
      );
      note('build done ${sw.elapsedMilliseconds}ms');
    }
    LibraryIndexJob? bg;
    final bgMode = env['CNT_BG'] ?? '';
    if (bgMode.isNotEmpty) {
      // a second build of the same library, in this process, as a running
      // index job of the app would be
      final dir = env['CNT_BG_DIR']!;
      Directory(dir).createSync(recursive: true);
      final order = File(env['CNT_BG_ORDER']!)
          .readAsLinesSync()
          .where((l) => l.trim().isNotEmpty)
          .map(int.parse)
          .toList();
      final db = '${env['CNT_LIB']!}/seforim.db';
      await prepareLibraryIndex(db, dir, SeforimBackend.indexOptions, order);
      var lastDone = 0;
      bg = LibraryIndexJob.start(
        dbPath: db,
        dir: dir,
        options: SeforimBackend.indexOptions,
        order: order,
        build: true,
        economy: bgMode == 'econ',
        onProgress: (p) => lastDone = p.done,
      );
      unawaited(bg.done.then((_) => note('bg done'), onError: (Object e) => note('bg end $e')));
      await Future<void>.delayed(
        Duration(seconds: int.parse(env['CNT_BG_WAIT_S'] ?? '20')),
      );
      note('bg=$bgMode running, books so far=$lastDone');
    }
    // test/flutter_test_config.dart puts a recording fake here
    SearchRepository.debugEngine = null;
    const repository = SearchRepository();
    const state = SearchState();
    note(
      'defaults facets=${state.currentFacets} limit=${state.numResults} '
      'distance=${state.distance} scope=${state.proximityScope} '
      'mode=${state.configuration.searchMode} order=${state.sortBy} '
      'grouping=${state.configuration.resultGrouping} '
      'wordMatch=${state.wordMatchMode}/${state.wordMatchCount}',
    );
    final queries = env['CNT_QUERIES']!.split('|');
    final rounds = int.parse(env['CNT_ROUNDS'] ?? '2');
    for (final query in queries) {
      for (var round = 1; round <= rounds; round++) {
        final request = SearchEngineRequest(
          query: SearchQueryBuilder.engineQuery(query),
          facets: List.unmodifiable(state.currentFacets),
          limit: state.numResults,
          distance: state.distance,
          negativeQuery: SearchQueryBuilder.sanitizeQuery(''),
          negativeDistance: state.distance,
          scope: state.proximityScope,
          negativeScope: state.proximityScope,
          searchMode: state.configuration.searchMode,
          order: state.sortBy,
          grouping: state.configuration.resultGrouping.engineGrouping,
          wordMatchMode: state.wordMatchMode,
          wordMatchCount: state.wordMatchCount,
          anyOrder: state.configuration.appliesAnyOrder(
            customSpacing: const {},
            query: query,
          ),
          cancelRequestId: LexicalSearchRequestIds.next(),
        );
        final restartMs = int.parse(env['CNT_RESTART_MS'] ?? '0');
        if (restartMs > 0) {
          // as speed93's probe did: the tab runs the query when it is shown,
          // then the same query is sent again; the bloc cancels the first
          final first = request.copyWith(
            cancelRequestId: LexicalSearchRequestIds.next(),
          );
          final sub = repository
              .searchTextsStreamWithCounts(first, chunkSize: 50)
              .listen((_) {});
          await Future<void>.delayed(Duration(milliseconds: restartMs));
          await repository.cancelLexicalSearch(first.cancelRequestId!);
          await sub.cancel();
        }
        final sw = Stopwatch()..start();
        int? firstCountMs;
        int? firstResultsMs;
        int? finalCountMs;
        int? total;
        var progress = 0;
        var shown = 0;
        final limit = Duration(
          seconds: int.parse(env['CNT_LIMIT_S'] ?? '180'),
        );
        var timedOut = false;
        await for (final u in repository
            .searchTextsStreamWithCounts(request, chunkSize: 50)
            .timeout(limit, onTimeout: (sink) {
              timedOut = true;
              sink.close();
            })) {
          if (u.totalCount != null) {
            firstCountMs ??= sw.elapsedMilliseconds;
            total = u.totalCount;
            if (u is SearchCountProgress) {
              progress++;
            } else {
              finalCountMs ??= sw.elapsedMilliseconds;
            }
          }
          if (u.results.isNotEmpty) {
            firstResultsMs ??= sw.elapsedMilliseconds;
            shown += u.results.length;
          }
        }
        note(
          'query="$query" round=$round restartMs=$restartMs firstCountMs=$firstCountMs '
          'firstResultsMs=$firstResultsMs finalCountMs=$finalCountMs '
          'streamEndMs=${sw.elapsedMilliseconds} total=$total '
          'progressEvents=$progress shown=$shown timedOut=$timedOut',
        );
        if (timedOut) {
          await SearchRepository.cancelEngineSearch(request.cancelRequestId!);
        }
      }
    }
    bg?.cancel();
    await out.flush();
    await out.close();
  }, timeout: Timeout.none);
}
