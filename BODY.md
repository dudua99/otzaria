## מה השתנה
בתיקייה `test/indexing/repository/` שונו שלושה קבצים:
- `attached_library_index_test.dart`: שתי בדיקות שהריצו את אותו קלט אוחדו לבדיקה אחת חזקה יותר.
- `indexing_lifecycle_test.dart`: הוסרה בדיקה אחת, כפילות של בדיקה אחרת באותו קובץ.
- `library_batch_indexing_test.dart`: חוזקה בדיקה אחת.

נקראו במלואם ארבעה קבצים בתיקייה: attached_library_index_test, indexing_lifecycle_test, library_batch_indexing_test, load_text_book_source_test. יחד הם 70 מקרי בדיקה, ו-66 מהם נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 9bf95636a | attached_library_index_test.dart:283 `מסד שהוסר — המפתחות שלו נמחקים` ו-:289 `ספר שנמחק ממסד זמין שנטען לעץ — נמחק` | `IndexingRepository.dropOrphanedIndexEntries` ב-lib/indexing/repository/indexing_repository.dart (ניקוי האינדקס בתחילת ריצת אינדוקס) | שתיהן מריצות בדיוק את אותו קלט: `run(libraries: [_lib()])`, מצב all, המסד בעץ. כל אחת בודקת רק חלק מקבוצת המפתחות שנמחקו: הראשונה `contains('db:gone:5')` ו-`isNot(contains('db:lib-a:1'))`, השנייה `contains('db:lib-a:99')`. | זו לזו | אוחדו לבדיקה אחת: 'מסד זמין שנטען לעץ — נמחקים מפתחות מסד שהוסר וספר שנמחק, ולא ספר קיים'. היא בודקת את הקבוצה המדויקת `{'db:lib-a:99', 'db:gone:5'}`, וכך שלוש הטענות נשמרות ואף מפתח נוסף לא יכול להימחק בלי שהבדיקה תיפול. |
| 2 | c58feac06 | indexing_lifecycle_test.dart:27 `whenIdle includes preflight before the first indexed book` | `IndexingRepository.whenIdle` (ממתינים לו פינוי זיכרון ברקע ב-SqliteMemoryPressureObserver והחלפת ספרייה) | עוצרת ריצה בשער ה-preflight ובודקת ש-whenIdle עדיין לא הסתיים. הבדיקה המקבילה עושה בדיוק את זה (`expect(idle, isFalse)` בזמן ההכנה), וגם בודקת ש-idle הופך ל-true בסוף הריצה ושגם ביטול לא משחרר אותו מוקדם. | אותו קובץ:43 `פינוי רקע ממתין לריצה בהכנה וגם אחרי ביטול` | הוסרה. מוטציה: `whenIdle` מסתיים מיד. נופלות 3 בדיקות שנשארו בקובץ, וביניהן המקבילה. |
| 3 | fdac8c049 | library_batch_indexing_test.dart:797 `ספר שהמנוע לא מצא נבדק דרך Dart כמו קודם` | `textBookContentMatchesIndex` / `currentTextFingerprint` (אימות טריות האינדקס; נקרא מ-IndexFreshnessWarner) | נבדק רק `loadedTitles == ['ז']`, כלומר שהטקסט נטען. תוצאת ההשוואה לא נבדקה, וגם לא על מה חושבה הטביעה. | אין. הבדיקה הסמוכה 'ספר רשמי נחתם במנוע…' מכסה רק את מסלול המנוע. | חוזקה: טביעה תואמת מחזירה true, טביעה שונה מחזירה false, והטביעה מחושבת על הבייטים שנטענו ב-Dart (`contentFingerprint` מוחלף בטסט ומוחזר ב-addTearDown). מוטציה: `contentFingerprint(text: bytes)` → `contentFingerprint(text: const [])`. הבדיקה הישנה עוברת, החדשה נופלת. |

קומיט 3fa26ef00 הוא פורמט בלבד: `dart format` של Flutter 3.50.1 מוסיף שורות ריקות בין קבוצות ה-import של הקובץ.

## בדיקות
- `test/indexing/repository/` כולה, Flutter 3.50.1: בבסיס (upstream/dev 7ebeda0f2) 335 עברו, 0 נכשלו, 0 דולגו. בענף: 333 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק 2: מקרה אחד בגלל האיחוד ואחד בגלל ההסרה.
- כיסוי (`--coverage` על התיקייה): זהה בבסיס ובענף, 6043 שורות lib מכוסות.
- `dart analyze` על התיקייה נקי. `dart format --set-exit-if-changed` על שלושת הקבצים נקי בראש הענף.
- כל קומיט הושאר ירוק. השינוי רק ב-test/. לא הוסר תג issue.

<!-- SUITE -->
