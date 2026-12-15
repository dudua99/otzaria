## מה השתנה
בדיקות `test/find_ref/`: חוזקו 3 בדיקות חלשות בשלושה קבצים (בלי שינוי ב-lib ובלי הסרת בדיקות).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 4c0d49fa8 | reference_books_cache_race_test.dart:311 "אחרי warmUp מוצלח: getCategoryPathForBookSync…" (השם הקודם: "…לא ריק") | `ReferenceBooksCache.getCategoryPathForBookSync` — find_ref_repository.dart (3 מקומות), indexing_repository.dart | השם הבטיח נתיב מלא, אך נבדק רק `getCategoryPathForBookSync(9999) == null` | אין (הפונקציה לא נבדקת ישירות בקובץ אחר) | חוזקה: נבדק גם הנתיב של הספר הזרוע (`תנ"ך, תורה`). מוטציה: הפונקציה מחזירה תמיד null — הישנה עוברת, החדשה נכשלת |
| 2 | 197abb36c | find_ref_preference_store_test.dart:492 "ברירת המחדל פעילה…" | `FindRefPreferenceStore.isEnabled` — find_ref_bloc.dart, find_ref_repository.dart | `setUp` מדליק את המתג (`setEnabled(true)`) לפני כל בדיקה, ולכן `isEnabled == true` לא בדק את ברירת המחדל | אין | חוזקה: הבדיקה מאתחלת הגדרות ריקות לפני הקריאה. מוטציה: `defaultValue: false ?? false` — הישנה עוברת, החדשה נכשלת |
| 3 | 86367eb1a | find_ref_dibbur_test.dart:188 "שאילתה מאוגדת אחת לכל הספרים המועמדים" | `containsBookIds` בשאילתת הדיבורים — find_ref_repository.dart (מקום אחד) | `containsBookIds.length <= bookIds.length` מתקיים גם ברשימה ריקה | test/migration/seforim_repository_dibbur_location_test.dart:171 (צד המאגר בלבד) | חוזקה: נבדק שוויון לרשימת הספרים. מוטציה: `containsBookIds: const []` — הישנה עוברת, החדשה נכשלת |

## בדיקות
- `test/find_ref`: בסיס 1244 עברו / 6 דולגו / 0 נכשלו; ענף 1244 / 6 / 0 — אותם מספרים (לא הוסרו בדיקות).
- `dart analyze` ו-`dart format` נקיים; רק קבצי test/ שונו.

<!-- SUITE -->
