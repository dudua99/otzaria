import re, sys
root = sys.argv[1]
# (file, regex of the signature line, key)
SITES = [
 ('lib/data/data_providers/sqlite_data_provider.dart', r'^  Future<void> initialize\(\) async \{', 'sqlite.initialize'),
 ('lib/data/repository/data_repository.dart', r'^  Future<Library> _getLibrary\(\) async \{', 'data.getLibrary'),
 ('lib/library/bloc/library_bloc.dart', r'^  Future<Library> _visibleLibrary\(\) async \{', 'libbloc.visibleLibrary'),
 ('lib/library/bloc/library_bloc.dart', r'^  Future<void> _runRefresh\(', 'libbloc.runRefresh'),
 ('lib/data/data_providers/tantivy_data_provider.dart', r'^  Future<bool> reopenIndex\(\{bool force = false\}\) \{', 'tantivy.reopenIndex'),
 ('lib/search/seforim/seforim_backend.dart', r'^  Future<void> _follow\(_OpenIndex open\) async \{', 'seforim.follow'),
 ('lib/search/seforim/seforim_backend.dart', r'^  Future<void> _syncNow\(', 'seforim.syncNow'),
 ('lib/search/seforim/seforim_backend.dart', r'^  Future<void> refresh\(Library library\) async \{', 'seforim.catalog.refresh'),
 ('lib/search/seforim/library_index_job.dart', r'^Future<LibraryIndexNeeds> prepareLibraryIndex\(', 'seforim.prepareLibraryIndex'),
 ('lib/search/seforim/library_index_job.dart', r'^Future<LibraryIndexNeeds\?> openLibraryIndexNeeds\(', 'seforim.openLibraryIndexNeeds'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  static Future<List<BookOrderEntry>> _buildBookOrder\(Library library\) async \{', 'idx.buildBookOrder.real'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  static Future<List<BookOrderEntry>> buildBookOrder\(Library library\) async \{', 'idx.buildBookOrder.call'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  Future<void> syncBookOrder\(Library library\) async \{', 'idx.syncBookOrder'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  static void invalidateBookOrder\(\) \{', 'idx.invalidateBookOrder'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  Future<bool> dropHiddenIndexEntries\(Library library\) async \{', 'idx.dropHidden'),
 ('lib/indexing/repository/indexing_repository.dart', r'^  Future<int> dropOrphanedIndexEntries\(', 'idx.dropOrphaned'),
 ('lib/text_book/view/text_book_screen.dart', r'^  Future<void> _resolveCompanionPdf\(\) async \{', 'text.resolveCompanionPdf'),
 ('lib/text_book/bloc/text_book_bloc.dart', r'^  Future<void> _onLoadContent\(', 'text.loadContent'),
 ('lib/search/bloc/search_bloc.dart', r'^  Future<void> _onUpdateSearchQuery\(', 'search.updateQuery'),
 ('lib/tabs/bloc/tabs_bloc.dart', r'^  void _onRefreshCatalogTitles\(', 'tabs.refreshCatalogTitles'),
 ('lib/indexing/utils/book_facet_metadata_cache.dart', r'^  Future<void> _loadInternal\(int generation\) async \{', 'cache.facetMetadata.load'),
 ('lib/data/cache/generation_cache.dart', r'^  Future<void> _loadInternal\(\) async \{', 'cache.generation.load'),
 ('lib/find_ref/repository/reference_books_cache.dart', r'^  Future<void> _loadInternal\(\) async \{', 'cache.referenceBooks.load'),
 ('lib/data/cache/books_cache.dart', r'^  Future<void> _loadInternal\(\) async \{', 'cache.books.load'),
 ('lib/data/cache/acronyms_cache.dart', r'^  Future<void> _loadInternal\(\) async \{', 'cache.acronyms.load'),
 ('lib/library_update/services/library_runtime_refresh_service.dart', r'^  Future<void> refreshAfterDbUpdate\(\) async \{', 'upd.refreshAfterDbUpdate'),
]
import collections
byfile = collections.defaultdict(list)
for f, rx, k in SITES: byfile[f].append((rx, k))
for f, sites in byfile.items():
    path = f'{root}/{f}'
    lines = open(path, encoding='utf-8').read().split('\n')
    for rx, k in sites:
        idx = [i for i, l in enumerate(lines) if re.search(rx, l)]
        if len(idx) != 1:
            print('MISS', f, rx, len(idx)); continue
        i = idx[0]
        j = i
        while not lines[j].rstrip().endswith('{'):
            j += 1
        lines.insert(j + 1, f"    p89('{k}');")
        print('ok', k, f'{f}:{j+2}')
    # import
    for n, l in enumerate(lines):
        if l.startswith('import ') or l.startswith('part of'):
            if l.startswith('part of'):
                print('PART-OF', f); break
            lines.insert(n, "import 'package:otzaria/probe89.dart';")
            break
    open(path, 'w', encoding='utf-8').write('\n'.join(lines))
