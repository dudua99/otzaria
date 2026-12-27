import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria_search/otzaria_search.dart'
    show SearchCancelledException;

import '../support/recording_search_engine.dart';

/// Lexical cancellation through the app's repository, over an engine fake
/// that behaves like the seforim engine: a cancelled id is remembered (also
/// before its search starts) and a cancelled search returns no results. The
/// cancelled count and stream against the real engine:
/// lexical_cancellation_real_engine_test.dart.
void main() {
  const book = '/cancellation/book';
  late _CancellingEngine engine;
  late SearchRepository repository;

  setUp(() {
    engine = _CancellingEngine();
    repository = SearchRepository(engineProvider: () async => engine);
  });

  group('cancellation through the repository', () {
    for (final mode in SearchMode.values) {
      test('paging and combined count carry the id in ${mode.name}', () async {
        final id = LexicalSearchRequestIds.next();
        await repository.cancelLexicalSearch(id);
        expect(engine.cancelled, contains(id));
        final request = SearchEngineRequest(
          query: 'moshe',
          facets: const [book],
          limit: 1,
          offset: 1,
          searchMode: mode,
          cancelRequestId: id,
        );
        expect(await repository.searchTexts(request), isEmpty);
        expect(engine.lastRequest!.cancelRequestId, id);
        expect(
          (await repository.searchTextsAndCount(request)).results,
          isEmpty,
        );
        expect(engine.lastRequest!.cancelRequestId, id);
        final fresh = SearchEngineRequest(
          query: 'moshe',
          facets: const [book],
          limit: 20,
          searchMode: mode,
          cancelRequestId: LexicalSearchRequestIds.next(),
        );
        expect(await repository.searchTexts(fresh), isNotEmpty);
        expect(
          (await repository.searchTextsAndCount(fresh)).results,
          isNotEmpty,
        );
      });
    }

    test('request ids are not reused', () {
      final ids = {
        for (var i = 0; i < 1000; i++) LexicalSearchRequestIds.next(),
      };
      expect(ids, hasLength(1000));
      expect(ids.every((id) => id > 0 && id <= 0xFFFFFFFF), isTrue);
    });
  });

  test('the old message form still counts as cancelled', () {
    expect(
      isSearchCancelledError(StateError('lexical search cancelled')),
      isTrue,
    );
    expect(
      isSearchCancelledError(SearchCancelledException('search cancelled')),
      isTrue,
    );
    expect(isSearchCancelledError(StateError('other failure')), isFalse);
  });
}

class _CancellingEngine extends RecordingSearchEngine {
  final cancelled = <int>{};

  bool _isCancelled(SearchEngineRequest r) =>
      r.cancelRequestId != null && cancelled.contains(r.cancelRequestId);

  static final _hit = SearchResult(
    title: 'book',
    reference: 'line 0',
    text: 'moshe',
    id: BigInt.zero,
    segment: BigInt.zero,
    isPdf: false,
    filePath: 'id:1',
    mergedCount: 1,
    merged: [],
    textStatus: TextStatus.ok,
    continuesToNextLine: false,
  );

  List<SearchResult> _results(SearchEngineRequest r) {
    lastRequest = r;
    return _isCancelled(r) ? const [] : [_hit];
  }

  @override
  Future<void> cancelLexicalSearch(int requestId) async =>
      cancelled.add(requestId);

  @override
  Future<List<SearchResult>> searchExact(SearchEngineRequest r) async =>
      _results(r);
  @override
  Future<List<SearchResult>> searchAdvanced(SearchEngineRequest r) async =>
      _results(r);
  @override
  Future<List<SearchResult>> searchFuzzy(SearchEngineRequest r) async =>
      _results(r);

  SearchPageResult _page(SearchEngineRequest r) {
    final results = _results(r);
    return SearchPageResult(
      totalCount: results.length,
      results: results,
      truncated: false,
    );
  }

  @override
  Future<SearchPageResult> searchAndCountExact(SearchEngineRequest r) async =>
      _page(r);
  @override
  Future<SearchPageResult> searchAndCountAdvanced(
    SearchEngineRequest r,
  ) async => _page(r);
  @override
  Future<SearchPageResult> searchAndCountFuzzy(SearchEngineRequest r) async =>
      _page(r);
}
