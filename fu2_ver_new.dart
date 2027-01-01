import 'package:otzaria/semantic_search/models/semantic_search_request.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';

Future<String> smartSearch(String q) async {
  final out = await SemanticSearchRepository.instance.search(
    SemanticSearchRequest(query: q, facets: const [], limit: 20),
  );
  if (out == null) return 'null outcome';
  final r = (out as dynamic).response;
  return 'total=${r.totalCount} results=${r.results.length} executed=${r.executedMode} semanticAvailable=${r.semanticAvailable} fallback=${(out as dynamic).fallbackKind}';
}
