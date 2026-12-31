## פיצול קבצים ארוכים — סבב 2, חלק ג (העברה בלבד)

שני קבצים ארוכים חולקו לקבצים ממוקדים. **העברה בלבד**: אף שורת קוד לא השתנתה, רק עברה לקובץ אחר. נוספו רק שורות `import` / `export` / `part`. הטבלה המלאה נמצאת ב-TABLE.tsv.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/search/seforim/seforim_backend.dart` | 1640 | 1252 | `book_catalog.dart` | 295 | `CatalogBook` ו-`BookCatalog`: הקטלוג של הספרים שבאינדקס (מיפוי מזהי המנוע לספרי האפליקציה, סדר התוצאות, ספרים מוסתרים, ספרים לפי תגית). קובץ רגיל עם ייבוא משלו |
| | | | `seforim_user_index_store.dart` | 107 | `_UserIndexOfBackend`: האינדקס של הספרים האישיים (עדכון, מיזוג, המתנה לסיום המיזוג). קובץ `part`, כי הוא משתמש במשתנים הפרטיים של `SeforimBackend` |
| `lib/update/signature/openpgp.dart` | 1655 | 1512 | `openpgp_armor.dart` | 150 | פענוח ASCII armor: `OpenPgpArmorBlock`, `dearmorAll`, `dearmor`, בדיקת CRC-24. קובץ רגיל |

- נתיבי הייבוא הציבוריים לא השתנו: `seforim_backend.dart` מייצא את `book_catalog.dart`, ו-`openpgp.dart` מייצא את `openpgp_armor.dart`. אף קובץ שקורא להם לא שונה.
- מה נשאר: `SeforimBackend` היא מחלקה אחת עם נושא אחד (פתיחה, בנייה וסגירה של האינדקס), ובה כ-1170 שורות. `OpenPgpKeyBundle` וחבריה חולקים קבועים ופונקציות פרטיים רבים. פיצול נוסף שלהן היה מחייב לחשוף שמות פרטיים או לפצל מחלקה באמצע, ולכן הן נשארו כמו שהן.
- כל commit עומד בפני עצמו (analyze נקי), כך שאפשר להשאיר commit אחד בחוץ.
- שימו לב: השינוי ב-`lib/update/signature` מפעיל את בדיקות החתימה ב-CI (Signing Guard ו-signing_openpgp). אם לא רוצים לגעת בתיקיית החתימה, אפשר להשאיר בחוץ את ה-commit האחרון (`openpgp_armor.dart`).

## בדיקות
- `split_check.py upstream/dev HEAD`: אף שורת קוד לא חסרה (MISSING code 0) ולא נוספה (ADDED code 0). השמות ברמה העליונה: 78 לפני ו-78 אחרי. נוספו רק 14 שורות ייבוא, ייצוא ו-part.
- ספירת ההפניות לכל שם שעבר (`CatalogBook`, `BookCatalog`, `_UserIndexOfBackend`, `OpenPgpArmorBlock`, `dearmorAll`, `dearmor`, `_crc24` וביטויי ה-armor) ב-lib, test, integration_test ו-tool: זהה לפני ואחרי.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `ui_lint`: אין הפרות חדשות (קובץ ה-baseline לא השתנה).
- הבדיקות הקשורות (`test/update`, `test/search`, `test/semantic_search`, `test/indexing`), branch מול dev: אותן תוצאות בדיוק, 3862 עברו, 23 דולגו, 4 נכשלו. 4 הכישלונות זהים בשני הצדדים ונובעים מריצה כ-root (הרשאות תיקייה).
- מטריצת GnuPG טרייה (65 מקרים, `make_openpgp_matrix.sh`) דרך `openpgp_matrix_test.dart`: 69/69 גם ב-branch וגם ב-dev.
- כל חבילת הבדיקות ב-CI של ה-fork (flutter_tests.yml, 5 רסיסים + Windows), branch מול dev באותו commit בסיס: זהה בכל רסיס. סך הכול 40519 עברו ו-195 דולגו, ללא כישלונות (7438/56, 8319/35, 8256/22, 8064/68, 8442/14). ב-Windows: 25 עברו ו-16 דולגו בשני הצדדים. גם Signing Guard עבר.
- האפליקציה עולה (Linux, Xvfb, ספרייה v41): הקטלוג נטען (8270 ספרים), פענוח ה-armor של מפתח ההפצה עובד (בלוק אחד, 2853 בתים), ומנוע החיפוש נפתח. אין FLUTTER ERROR. התוצאות זהות ל-dev.
- בדיקה עצמאית (QA): `split_check.py` הורץ שוב ונתן אותה תוצאה (MISSING code 0, ADDED code 0, שמות 78 ← 78, כל קובץ חדש בלוק רציף אחד). כל אחת מ-14 השורות שנוספו נבדקה: ייבוא, ייצוא או part בלבד. `dart analyze` נקי אחרי כל אחד משלושת ה-commits בנפרד. ספירת ההפניות לכל שם שעבר, כולל הפרטיים, זהה לפני ואחרי. יומני ה-CI של שתי הריצות נקראו מחדש: אותם מספרים בכל רסיס. 42 קבצי הבדיקה שמזכירים את הקבצים שפוצלו, יחד עם `test/update/signature`: 630 עברו, 1 דולגה ו-8 נכשלו, גם ב-branch וגם ב-dev. אותם 8 בדיוק בשני הצדדים: 4 קבצי עזר שאינם בדיקות ו-4 בדיקות הרשאה שנכשלות כשמריצים כ-root.
- dev לא שינה את הקבצים האלה מאז בסיס ה-branch. המיזוג עם dev ‏7c7efc06c נקי, ואף אחד מ-74 ה-PR הפתוחים לא נוגע בהם ולא מקבל התנגשות חדשה.
<!-- SUITE -->
