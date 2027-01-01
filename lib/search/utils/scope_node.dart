import 'package:otzaria/data/cache/acronyms_cache.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/utils/facet_helper.dart';
import 'package:otzaria/search/utils/find_match_utils.dart';

abstract class ScopeNode {
  final String facet;
  final String title;
  final String subtitle;
  final List<ScopeNode> children;

  ScopeNode({
    required this.facet,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  // העץ ממוטמן לספרייה, ו-search עובר על כל הצמתים בכל הקשה — מנרמלים פעם אחת.
  late final String normalizedTitle = normalizeFindText(title);
  late final String normalizedSubtitle = normalizeFindText(subtitle);

  bool get isBook;
}

class CategoryScopeNode extends ScopeNode {
  CategoryScopeNode({required Category category, required super.children})
    : super(
        facet: FacetHelper.categoryFacet(category),
        title: category.title,
        subtitle: category.displayPath.substring(1),
      );

  CategoryScopeNode.pruned(ScopeNode source, List<ScopeNode> children)
    : super(
        facet: source.facet,
        title: source.title,
        subtitle: source.subtitle,
        children: children,
      );

  @override
  bool get isBook => false;
}

class BookScopeNode extends ScopeNode {
  final Book book;
  int _aliasRevision = -1;
  List<String> _aliases = const [];

  BookScopeNode({required this.book, required String categoryPath})
    : super(
        facet: FacetHelper.buildBookFacet(categoryPath, book),
        title: book.title,
        subtitle: [
          if (categoryPath.isNotEmpty) categoryPath.replaceFirst('/', ''),
          if ((book.author ?? '').trim().isNotEmpty) book.author!.trim(),
        ].join(' • '),
        children: const [],
      );

  List<String> aliasesAt(int revision) {
    if (_aliasRevision != revision) {
      _aliases =
          book is ExternalLibraryBook ||
              (book.source.isOfficial && !book.isOfficialLibraryBook)
          ? const []
          : AcronymsCache.instance.aliasesFor(book.source, book.id, title);
      _aliasRevision = revision;
    }
    return _aliases;
  }

  @override
  bool get isBook => true;
}

class ScopeSearchResultItem {
  final String facet;
  final String title;
  final String subtitle;
  final bool isBook;
  final int score;
  final int lengthDelta;

  const ScopeSearchResultItem({
    required this.facet,
    required this.title,
    required this.subtitle,
    required this.isBook,
    required this.score,
    required this.lengthDelta,
  });
}
