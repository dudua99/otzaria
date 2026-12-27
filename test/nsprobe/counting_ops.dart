// load-newsearch probe (not for a PR): counts every call the app makes into
// the engine operations, with the creator taken from the stack.
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/models/search_match_policy.dart';
import 'package:otzaria/search/search_engine_gateway.dart';

final calls = <String, int>{};
final callers = <String, Map<String, int>>{};
final callLog = <String>[];

void _hit(String name) {
  calls[name] = (calls[name] ?? 0) + 1;
  final frames = StackTrace.current
      .toString()
      .split('\n')
      .where((l) => l.contains('package:otzaria/') && !l.contains('nsprobe'))
      .take(3)
      .map((l) => l.replaceAll(RegExp(r'^#\d+\s+'), '').trim())
      .join(' <- ');
  final m = callers.putIfAbsent(name, () => {});
  m[frames] = (m[frames] ?? 0) + 1;
  callLog.add(name);
}

void resetCalls() {
  calls.clear();
  callers.clear();
  callLog.clear();
}

class CountingOps extends SearchEngineOperations
    implements SearchSnapshotEngineOperations {
  CountingOps(this.d);
  final SearchEngineOperations d;

  @override
  Future<String> searchSnapshot() {
    _hit('searchSnapshot');
    return (d as SearchSnapshotEngineOperations).searchSnapshot();
  }

  @override
  Future<List<SearchResult>> searchExact(SearchEngineRequest r) {
    _hit('searchExact');
    return d.searchExact(r);
  }

  @override
  Future<List<SearchResult>> searchInlineExact(SearchEngineRequest r) {
    _hit('searchInlineExact');
    return d.searchInlineExact(r);
  }

  @override
  Future<List<SearchResult>> searchAdvanced(SearchEngineRequest r) {
    _hit('searchAdvanced');
    return d.searchAdvanced(r);
  }

  @override
  Future<List<SearchResult>> searchFuzzy(SearchEngineRequest r) {
    _hit('searchFuzzy');
    return d.searchFuzzy(r);
  }

  @override
  Future<List<SearchResult>> searchSmartLexical(SearchEngineRequest r) {
    _hit('searchSmartLexical');
    return d.searchSmartLexical(r);
  }

  @override
  Future<SearchPageResult> searchAndCountExact(SearchEngineRequest r) {
    _hit('searchAndCountExact');
    return d.searchAndCountExact(r);
  }

  @override
  Future<SearchPageResult> searchAndCountAdvanced(SearchEngineRequest r) {
    _hit('searchAndCountAdvanced');
    return d.searchAndCountAdvanced(r);
  }

  @override
  Future<SearchPageResult> searchAndCountFuzzy(SearchEngineRequest r) {
    _hit('searchAndCountFuzzy');
    return d.searchAndCountFuzzy(r);
  }

  @override
  Stream<List<SearchResult>> searchExactStream(
    SearchEngineRequest r, {
    required int chunkSize,
  }) {
    _hit('searchExactStream');
    return d.searchExactStream(r, chunkSize: chunkSize);
  }

  @override
  Stream<List<SearchResult>> searchAdvancedStream(
    SearchEngineRequest r, {
    required int chunkSize,
  }) {
    _hit('searchAdvancedStream');
    return d.searchAdvancedStream(r, chunkSize: chunkSize);
  }

  @override
  Stream<List<SearchResult>> searchFuzzyStream(
    SearchEngineRequest r, {
    required int chunkSize,
  }) {
    _hit('searchFuzzyStream');
    return d.searchFuzzyStream(r, chunkSize: chunkSize);
  }

  @override
  Future<int> countExact(SearchEngineRequest r) {
    _hit('countExact');
    return d.countExact(r);
  }

  @override
  Future<int> countAdvanced(SearchEngineRequest r) {
    _hit('countAdvanced');
    return d.countAdvanced(r);
  }

  @override
  Future<int> countFuzzy(SearchEngineRequest r) {
    _hit('countFuzzy');
    return d.countFuzzy(r);
  }

  @override
  Future<Map<String, int>> countByBookExact(SearchEngineRequest r) {
    _hit('countByBookExact');
    return d.countByBookExact(r);
  }

  @override
  Future<Map<String, int>> countByBookAdvanced(SearchEngineRequest r) {
    _hit('countByBookAdvanced');
    return d.countByBookAdvanced(r);
  }

  @override
  Future<Map<String, int>> countByBookFuzzy(SearchEngineRequest r) {
    _hit('countByBookFuzzy');
    return d.countByBookFuzzy(r);
  }

  @override
  Future<List<FacetCount>> getFacetCountsExact(
    SearchEngineRequest r, {
    required String facetPrefix,
  }) {
    _hit('getFacetCountsExact');
    return d.getFacetCountsExact(r, facetPrefix: facetPrefix);
  }

  @override
  Future<List<FacetCount>> getFacetCountsAdvanced(
    SearchEngineRequest r, {
    required String facetPrefix,
  }) {
    _hit('getFacetCountsAdvanced');
    return d.getFacetCountsAdvanced(r, facetPrefix: facetPrefix);
  }

  @override
  Future<List<FacetCount>> getFacetCountsFuzzy(
    SearchEngineRequest r, {
    required String facetPrefix,
  }) {
    _hit('getFacetCountsFuzzy');
    return d.getFacetCountsFuzzy(r, facetPrefix: facetPrefix);
  }

  @override
  Future<void> cancelLexicalSearch(int requestId) {
    _hit('cancelLexicalSearch');
    return d.cancelLexicalSearch(requestId);
  }

  @override
  Stream<UserRegexStreamUpdate> searchUserRegexStream(
    SearchEngineRequest r, {
    required int chunkSize,
  }) {
    _hit('searchUserRegexStream');
    return d.searchUserRegexStream(r, chunkSize: chunkSize);
  }

  @override
  Future<CountResult> countUserRegex(SearchEngineRequest r) {
    _hit('countUserRegex');
    return d.countUserRegex(r);
  }

  @override
  Future<BookCountResult> countByBookUserRegex(SearchEngineRequest r) {
    _hit('countByBookUserRegex');
    return d.countByBookUserRegex(r);
  }

  @override
  Future<FacetCountsResult> getFacetCountsUserRegex(
    SearchEngineRequest r, {
    required String facetPrefix,
  }) {
    _hit('getFacetCountsUserRegex');
    return d.getFacetCountsUserRegex(r, facetPrefix: facetPrefix);
  }

  @override
  void primeHighlightPattern(SearchEngineRequest r) {
    _hit('primeHighlightPattern');
    d.primeHighlightPattern(r);
  }

  @override
  void primeSmartHighlightPattern(SearchEngineRequest r) {
    _hit('primeSmartHighlightPattern');
    d.primeSmartHighlightPattern(r);
  }

  @override
  Future<bool> primeReaderHighlightPattern(
    SearchEngineRequest r,
    SearchQuerySemantics semantics, {
    bool Function()? isVisible,
  }) {
    _hit('primeReaderHighlightPattern');
    return d.primeReaderHighlightPattern(r, semantics, isVisible: isVisible);
  }

  @override
  Future<HighlightPattern?> preparePdfWordHighlightPattern(
    SearchEngineRequest r, {
    required String indexedFilePath,
  }) {
    _hit('preparePdfWordHighlightPattern');
    return d.preparePdfWordHighlightPattern(
      r,
      indexedFilePath: indexedFilePath,
    );
  }

  @override
  Stream<SearchStreamUpdate> searchStreamWithCounts(
    SearchEngineRequest r, {
    required int chunkSize,
  }) {
    _hit('searchStreamWithCounts');
    return d.searchStreamWithCounts(r, chunkSize: chunkSize);
  }
}
