## test/attached_libraries (attached_library_portability_test)

## מה השתנה
נקרא במלואו `test/attached_libraries/attached_library_portability_test.dart` (‏29 בדיקות, 35 הרצות עם הלולאות): העברת נתיבי המסדים המצורפים כשתיקיית הנתונים הניידת עוברת לכונן אחר. כל בדיקה הושוותה לבדיקות האחרות של אותו קוד (`test/core/attached_library_portable_drive_test.dart`, `test/core/portable_plugin_paths_test.dart`, `test/attached_libraries/attached_library_catalog_test.dart`).
- קובץ אחד השתנה, רק בתיקיית test.
- 2 בדיקות חוזקו. לא הוסרה אף בדיקה.
- כל שאר הבדיקות נשארו כמו שהן: כל אחת בודקת מסלול כשל או שחזור אחר.

שתי הבדיקות שחוזקו מריצות לולאה של תרחישים שבכל אחד מהם הנתיב **לא** אמור להשתנות. כל התרחישים רצו על אותן הגדרות. אחרי התרחיש הראשון המעבר מ-E אל F כבר נשמר כמעבר שהושלם, ולכן `recordMove` של אותו מעבר לא רשם כלום (`attached_library_portability.dart:64`–`:74`). כך שאר התרחישים עברו בלי שהקוד בכלל בדק אותם. עכשיו כל תרחיש מתחיל מהגדרות ריקות, והבדיקה מוודאת שיש מעבר ממתין לפני שהיא בודקת את התוצאה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 8a29ae870 | `attached_libraries/attached_library_portability_test.dart:680` "אימות זהות נכשל, כונן אחר או מקור קיים אינם משנים נתיבים" (11 תרחישים) | `AttachedLibraryPortability._prepare`: התאמת המסד בנתיב החדש לרשומה השמורה (`attached_library_portability.dart:422`–`:429`). נקרא דרך `AttachedLibrariesRepository.preparePortablePaths` (`attached_libraries_repository.dart:141`, `:176`), שנקרא מ-`main.dart:371`; המעבר נרשם ב-`core/portable_paths.dart:95` | (1) רק התרחיש הראשון רץ באמת (ראו למעלה). (2) ארבעת התרחישים של slug אחר, טביעה אחרת, מספר ספרים אחר ויכולות אחרות לא החזירו מקור עדכון (`updateSource`), ולכן נדחו בגלל מקור העדכון ולא בגלל השדה שכל אחד מהם בודק | אין: שום בדיקה אחרת לא בודקת דחייה לפי שדה זהות | חוזקה: כל תרחיש מתחיל מהגדרות ריקות ומוודא `hasPending`; בארבעת התרחישים יש עכשיו `updateSource: _pin`, כך שכל אחד שונה בשדה אחד בלבד. מוטציות: כל אחד מחמשת התנאים (slug, ‏fingerprint, ‏bookCount, ‏capabilities, ‏updateSource) ב-`:422`–`:429` הוחלף ב-`true`. בכל אחת מהן הבדיקה הישנה עוברת והחדשה נכשלת (`F:\Books\extra.db` במקום `E:\Books\extra.db`) |
| 2 | f6809c450 | `attached_libraries/attached_library_portability_test.dart:775` "תיקייה לא מזוהה במלואה ומועמד כפול נשארים ללא שינוי" (4 תרחישים) | אותו `_prepare`: דילוג על נתיב יעד שכבר קיים ברשימה (`:410`) ועל תיקייה שהיעד שלה כבר ברשימה (`:453`), ותיקייה שלא כל חבריה זוהו (`:449`) | רק התרחיש הראשון (תיקייה עם מסד חסר) רץ באמת. תרחישי המועמד הכפול, התיקייה שכבר ברשימה והרשומה הפגומה לא נבדקו | אין | חוזקה: כל תרחיש מתחיל מהגדרות ריקות ומוודא `hasPending`. מוטציות: ביטול הבדיקה של נתיב יעד כפול (`:410`), וביטול הבדיקה של תיקייה שכבר ברשימה (`:453`). בשתיהן הבדיקה הישנה עוברת והחדשה נכשלת |

## בדיקות
- `test/attached_libraries` כולה (כולל תתי-תיקיות), עם `tool/flutter_test_in_ram.sh --coverage`:
  - בסיס (upstream/dev 2eb9b4caa): ‏485 עברו / 13 דולגו / 0 נכשלו.
  - ענף: ‏485 / 13 / 0. לא הוסרה בדיקה, ולכן אין הפרש.
  - הקובץ ששונה לבדו: 35 / 0 / 0 בשני הצדדים.
- כיסוי: ב-`attached_library_portability.dart` ‏334 מתוך 345 שורות מכוסות בבסיס ובענף. בהרצה חוזרת נפרדת: ‏16261 שורות מכוסות בבסיס ו-16261 בענף, ואף שורה ב-lib שכוסתה בבסיס לא נעלמה בענף. בהרצה הראשונה ההפרש היה קטן (16262 מול 16265: השורה `attached_update_downloader.dart:184` ו-4 שורות ב-`pdf_book_screen.dart`). זה רעש של תזמון בקבצים שהקובץ ששונה לא מריץ: השורה ב-downloader היא מחיקת קובץ במרוץ ביטול של הורדה.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקובץ.
- בדיקה בלתי תלויה:
  - כל שבע המוטציות שבטבלה חזרו, כל אחת בנפרד. חמשת התנאים ב-`:422`–`:429` (slug, ‏fingerprint, ‏bookCount, ‏capabilities, ‏updateSource) הוחלפו כל אחד ב-`true`: הבדיקה הישנה (מ-dev) עוברת, והבדיקה החדשה "אימות זהות נכשל…" נכשלת. בדיקת נתיב היעד הכפול (`:415`) ובדיקת התיקייה שכבר ברשימה (`:455`) הוחלפו ב-`false`: הישנה עוברת, והחדשה "תיקייה לא מזוהה במלואה…" נכשלת.
  - "בדיקה מקבילה: אין" נכון. על הבסיס, עם המוטציות של slug, ‏updateSource ו-bookCount, כל 7 קובצי הבדיקה שנוגעים בקוד הזה עוברים (215 עברו / 2 דולגו): `attached_library_portability_test`, `attached_library_catalog_test`, `core/attached_library_portable_drive_test`, `core/portable_plugin_paths_test`, `migration/sync/background_db_sync_worker_test`, `navigation/main_window_attached_book_reveal_test`, `settings/services/backup_service_test`.
  - הקומיט הראשון לבדו משאיר את הקובץ ירוק (35/0/0), והפורמט נקי גם בו.
  - המשתמשים שבטבלה נבדקו ונכונים: `main.dart:371`, ‏`core/portable_paths.dart:95`, ‏`attached_libraries_repository.dart:141`.
  - אף אחד מ-68 ה-PR הפתוחים לא משנה את קובץ הבדיקה או את `attached_library_portability.dart`.

<!-- SUITE -->
