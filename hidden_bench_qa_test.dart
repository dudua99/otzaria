import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';

class _OldSel extends HiddenLibrarySelection {
  const _OldSel();
  @override
  bool isBookHidden(Book book) => bookKeys.contains(PerBookSettings.bookKey(book));
}

void main() {
  test('bench', () {
    final books = <Book>[
      for (var i = 0; i < 8372; i++)
        TextBook(title: 'חידושי הריטב"א על מסכת בבא מציעא $i', categoryId: 100 + i % 900,
            versionTitle: i % 10 == 0 ? 'Vilna Edition' : null),
    ];
    double run(HiddenLibrarySelection s) {
      final sw = Stopwatch()..start();
      final r = IndexingRepository.booksForIndexing(books, includePdfBooks: true, hidden: s);
      sw.stop();
      expect(r.length, books.length);
      return sw.elapsedMicroseconds / 1000;
    }
    for (var i = 0; i < 5; i++) { run(const _OldSel()); run(const HiddenLibrarySelection()); }
    final o = <double>[], n = <double>[];
    for (var i = 0; i < 9; i++) { o.add(run(const _OldSel())); n.add(run(const HiddenLibrarySelection())); }
    o.sort(); n.sort();
    // ignore: avoid_print
    print('QA-BENCH booksForIndexing median old=${o[4].toStringAsFixed(2)}ms new=${n[4].toStringAsFixed(2)}ms');
  });
}
