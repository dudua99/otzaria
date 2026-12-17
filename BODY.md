## הבעיה

#7549 חוסם בכונן FAT32 רק הורדה מלאה שגודלה ידוע. החלת דלתא שמגדילה את `seforim.db` מעבר ל-4GiB−1 עדיין נכשלת באמצע הכתיבה. שחזרתי את זה עם `RLIMIT_FSIZE` ב-Linux (הפרטים ב-#7057):
- **מסלול WAL** (ברירת המחדל מאז c04a853b6): ה-`COMMIT` מצליח, וה-checkpoint כותב את הקובץ הראשי רק עד המגבלה. אחר כך `wal_checkpoint(TRUNCATE)` ו-`journal_mode=DELETE` נכשלים ב-`disk I/O error`, והעדכון בכל זאת נרשם כהצלחה. הנתונים החדשים נמצאים רק ב-‎`-wal`, וכל פתיחה מנסה את ה-checkpoint שוב ונכשלת.
- **מסלול journal DELETE**: נשאר hot journal שמתגלגל בפתיחה הבאה. זה המנגנון של 282 השניות בדוח המקורי.

## התיקון (אפשרות א, לפי palmoni5)

- ב-updater (‏otzaria_library_updater): פרמטר חדש `PatchApplier.apply(maxDatabaseBytes:)`. הוא קובע `PRAGMA max_page_count` על חיבור ההחלה לפני ה-`BEGIN`. כך החלה שהייתה עוברת את המגבלה נעצרת ב-`SQLITE_FULL` בתוך ה-transaction, לפני שנכתב משהו מעבר למגבלה, ומתגלגלת אחורה. הכשל נזרק כ-`PatchApplyDatabaseSizeLimitException`. זה PR נפרד ב-updater.
- באפליקציה (‏`_applyStepInQueue`): כש-`diskSpaceProvider` מדווח שכונן הספרייה אינו תומך בקבצים גדולים (`supportsLargeFiles == false`, מ-#7549), ההחלה מקבלת `maxDatabaseBytes = fat32MaxFileBytes`. בכל כונן אחר אין מגבלה, וההתנהגות לא משתנה.
- `PatchApplyDatabaseSizeLimitException` ממופה ל-`LibraryUpdateFileSizeLimitException` עם אותה הודעה של #7549. ההודעה עברה לבנאי משותף `LibraryUpdateFileSizeLimitException.fat32()`. המיפוי נעשה בריפוזיטורי, לפני שהשגיאה מגיעה ל-bloc. `PatchApplyDatabaseSizeLimitException` עצמה יורשת מ-`PatchApplyException`, אבל `LibraryUpdateFileSizeLimitException` לא, ולכן לא מוצעת הורדה מלאה (גם היא הייתה חורגת). בלי המיפוי ה-bloc היה רואה SQLITE_FULL ב-cause ומציג הודעה על חוסר מקום בדיסק. המשתמש רואה "שגיאה בהחלת העדכון" ואת ההודעה על FAT32 כפרט השגיאה.
- אין הגדרה חדשה.

Refs #7057

## להחלטת המתחזקים

- ה-PR תלוי בשינוי ב-otzaria_library_updater, שעוד לא מוזג. בלי הפין החדש הקוד לא מתקמפל. אחרי המיזוג שם צריך לעדכן ב-`pubspec.yaml` את ה-ref של `seforim_library_updater` (וגם את `pubspec.lock`) לקומיט שכולל את השינוי. כל הבדיקות למטה רצו עם `pubspec_overrides.yaml` מקומי שמצביע על הפין הנוכחי 1ad7567a3 עם השינוי מעליו, והקובץ הזה לא נכלל ב-PR.
- השינוי ב-updater מוסיף פרמטר ל-`PatchApplier.apply`, ולכן מחלקה שדורסת את `apply` חייבת לקבל אותו. שני ה-test doubles של האפליקציה (`_BusyApplier`, `_RecordingApplier`) מעודכנים ב-PR הזה. לכן עדכון הפין וה-PR הזה צריכים להיכנס יחד: עם הפין החדש, הבדיקות של dev בלי ה-PR הזה לא מתקמפלות.
- הפין הנוכחי 1ad7567a3 נמצא על הענף codex/schema8-page-layouts-palmoni5 של ה-updater ולא על main. השינוי בנוי על main (94e1bf1) וחל בלי התנגשות גם על 1ad7567a3.

## בדיקות

- בדיקה חדשה ב-`library_update_repository_test.dart` (קבוצה "כונן FAT32 בהחלת דלתא (issue #7057)"):
  - FAT32: ה-applier מקבל `maxDatabaseBytes = 4294967295`, החריגה מוצגת כ-`LibraryUpdateFileSizeLimitException` עם ההודעה של #7549, והמסד נשאר בגרסה 1 ובתוכן המקורי.
  - NTFS: ה-applier מקבל `null` וההחלה מסתיימת.
  - על dev: מקרה ה-FAT32 נכשל (ההחלה מסתיימת בלי חריגה), ומקרה ה-NTFS עובר.
- `_BusyApplier` ו-`_RecordingApplier` מקבלים את הפרמטר החדש ומעבירים אותו הלאה.
- `flutter test -j 1 test/library_update test/empty_library`:
  - ענף (עם ה-updater המתוקן): 971 עברו, 4 דולגו, 5 נכשלו.
  - בסיס upstream/dev ‏389c137e4 (הפין המקורי): 969 עברו, 4 דולגו, 5 נכשלו.
  - אותן 5 בדיקות נכשלות בשניהם, כי הסביבה רצה כ-root (בדיקות הרשאות כתיבה): שתי בדיקות SQLITE_READONLY (#2346), "תיקייה חסומה עוצרת דלתא/מלאה לפני הורדה", ו-"כשל ניקוי גיבוי לאחר commit" ב-library_package_import_bloc_test.
- ב-updater: 3 בדיקות חדשות. ב-WAL וב-DELETE חריגה נעצרת, וה-hash, גודל הקובץ, ‎`-journal` ו-‎`-wal` נשארים כמו שהיו. מגבלה שהתוצאה נכנסת בה לא משנה את ההחלה. כל החבילה: 1071 עברו, 10 דולגו ו-2 נכשלו מול 1068/10/2 ב-main. אותן 2 נכשלות בשניהם בגלל root.
- `flutter analyze` (כל הפרויקט, עם ה-updater המתוקן): אין בעיות. `dart format` נקי, ו-`dart tool/ui_lint_cli.dart --check` נקי.
- `git merge-tree`: נקי מול upstream/dev, ואין התנגשות חדשה מול אף PR פתוח (כולל #7375).
- לא נבדק על כונן FAT32 אמיתי וגם לא ב-Windows. החסימה קורית ב-SQLite לפני הכתיבה לקובץ, ולכן היא לא תלויה בקוד השגיאה של מערכת ההפעלה.

<!-- SUITE -->
