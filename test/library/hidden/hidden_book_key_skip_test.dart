import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';

/// סופר קריאות של הכותרת: מפתח ההסתרה של ספר נבנה ממנה.
class _CountingBook extends TextBook {
  _CountingBook(String title) : super(title: title, id: title.hashCode);

  static int titleReads = 0;

  @override
  String get title {
    titleReads++;
    return super.title;
  }
}

void main() {
  late List<Book> books;

  setUp(() {
    books = [for (var i = 0; i < 1000; i++) _CountingBook('ספר $i')];
    _CountingBook.titleReads = 0;
  });

  List<Book> eligible(HiddenLibrarySelection hidden) =>
      IndexingRepository.booksForIndexing(
        books,
        includePdfBooks: true,
        hidden: hidden,
      );

  test('בלי ספרים מוסתרים לא נבנה מפתח הסתרה לאף ספר', () {
    expect(eligible(const HiddenLibrarySelection()), books);
    expect(
      eligible(const HiddenLibrarySelection(categoryPaths: {'/אחר'})),
      books,
    );
    expect(_CountingBook.titleReads, 0);
  });

  test('ספר מוסתר עדיין יוצא מהאינדוקס', () {
    final hiddenBook = books[7];
    final key = PerBookSettings.bookKey(hiddenBook);
    final result = eligible(HiddenLibrarySelection(bookKeys: {key}));
    expect(result, hasLength(999));
    expect(result, isNot(contains(hiddenBook)));
  });
}
