import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';

void main() {
  test('isBookHidden == bookKeys.contains(bookKey) for every book kind', () {
    final rnd = Random(7);
    final sources = <BookSource>[
      BookSource.official,
      BookSource.user,
      BookSource.attached('lib_a'),
    ];
    final books = <Book>[];
    for (var i = 0; i < 3000; i++) {
      final src = sources[i % 3];
      switch (i % 4) {
        case 0:
          books.add(TextBook(title: 'ספר $i', categoryId: i % 50, source: src));
        case 1:
          books.add(TextBook(
              title: 'ספר $i', categoryId: null, source: src,
              versionTitle: i.isEven ? 'Vilna' : null));
        case 2:
          books.add(PdfBook(title: 'פדף $i', path: '/x/$i.pdf', source: src));
        default:
          // two books with the same key (same title, category, source)
          books.add(TextBook(title: 'ספר ${i - 3}', categoryId: (i - 3) % 50, source: src));
      }
    }
    final allKeys = books.map(PerBookSettings.bookKey).toList();
    final selections = <HiddenLibrarySelection>[
      const HiddenLibrarySelection(),
      const HiddenLibrarySelection(categoryPaths: {'/תנ"ך'}),
      HiddenLibrarySelection(bookKeys: {'no-such-key'}),
      HiddenLibrarySelection(bookKeys: {allKeys.first}),
      HiddenLibrarySelection(bookKeys: Set.unmodifiable({allKeys[5]})),
      for (var s = 0; s < 20; s++)
        HiddenLibrarySelection(
            bookKeys: {for (var j = 0; j < 1 + rnd.nextInt(200); j++) allKeys[rnd.nextInt(allKeys.length)]}),
      HiddenLibrarySelection(bookKeys: allKeys.toSet()),
    ];
    var hiddenCount = 0;
    for (final sel in selections) {
      for (var i = 0; i < books.length; i++) {
        final old = sel.bookKeys.contains(allKeys[i]);
        expect(sel.isBookHidden(books[i]), old, reason: '${allKeys[i]} in ${sel.bookKeys.length}');
        expect(sel.excludesFromIndex(books[i]), old || false);
        if (old) hiddenCount++;
      }
    }
    expect(hiddenCount, greaterThan(3000));
  });
}
