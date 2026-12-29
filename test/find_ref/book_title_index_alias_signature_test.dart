import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/cache/books_cache.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';

/// כינוי שאינו יכול להכיל אף צורה של השאילתה אינו מושווה אליה כמחרוזת
/// (perf29-find): חתימת הביגרמים שלו פוסלת אותו מראש, והתוצאות זהות.
void main() {
  const otherId = 1;
  const titleId = 2;
  // עשרים כינויים שאינם קשורים לשאילתה, ואחריהם הכינוי שמתאים לה.
  final unrelated = [for (var i = 0; i < 20; i++) 'שלחן ערוך חלק $i'];
  final index = BookTitleIndex(
    books: const [
      BookCacheEntry(
        id: otherId,
        title: 'משנה תורה',
        filePath: '',
        fileType: 'txt',
        categoryId: 0,
        orderIndex: 0,
      ),
      BookCacheEntry(
        id: titleId,
        title: 'הלכות רמבם',
        filePath: '',
        fileType: 'txt',
        categoryId: 0,
        orderIndex: 1,
      ),
    ],
    normalizedTitles: const {otherId: 'משנה תורה', titleId: 'הלכות רמבם'},
    acronymsOf: (id) => [...unrelated, 'רמבם'],
  );

  test('ענף הכינויים משווה רק את הכינוי שעשוי להכיל את השאילתה', () {
    BookTitleIndex.debugAliasTermChecks = 0;
    final hits = index.search('רמבם');
    final byAlias = hits.singleWhere((h) => h.bookId == otherId);
    expect(byAlias.matchRank, 3);
    expect(byAlias.matchedTerm, 'רמבם');
    // כינוי אחד בענף הכינויים, ואחד בבדיקת הכינוי המדויק של התאמת הכותרת.
    // בלי החתימה: 21 + 21.
    expect(BookTitleIndex.debugAliasTermChecks, 2);
  });

  test('שאילתה שאינה בשום כינוי — אף כינוי אינו מושווה', () {
    BookTitleIndex.debugAliasTermChecks = 0;
    final hits = index.search('הלכות רמ');
    expect(hits.map((h) => h.bookId), [titleId]);
    expect(BookTitleIndex.debugAliasTermChecks, 0);
  });
}
