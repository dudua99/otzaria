## בדיקות: נעילות ההורדה והייבוא בתיקייה פרטית לכל בדיקה

### הבעיה
שבעה קובצי בדיקה של הורדת הספרייה וייבוא שלה תלויים בקבצים בשם קבוע בתיקיית ה-temp של המערכת. כשתהליך בדיקות אחר עושה אותה פעולה באותו רגע (`flutter test -j N`, שני worktree שרצים יחד, מחשב עמוס), חלק מהן נכשלות, עם ההודעה "הורדה של אותו קובץ כבר רצה, כנראה בחלון אחר או בעותק אחר של אוצריא". `download_verify_progress_test` לא נכשלת מיד, אלא מחכה שתי דקות עד ה-timeout. שתי בדיקות ביטול ב-`pr2066_review_repro_test` לא נכשלו, אבל עברו בלי לבדוק כלום: הן מצפות ל-`EmptyLibraryError`, ושגיאת "כבר רצה" עונה על הציפייה הזאת לפני שהביטול קורה בכלל.

### הסיבה
`EmptyLibraryBloc` לוקח נעילה בין-תהליכית (SQLite ‏`BEGIN EXCLUSIVE`) על `library-acquisition.lock` בתיקיית ה-temp, ועוד נעילה ליד כל קובץ הורדה. באפליקציה זה נכון: שני עותקים של אוצריא לא יורידו יחד. אבל בבדיקות, תיקיית ה-temp של המערכת משותפת לכל התהליכים:
- `library_release_network_message_test`, ‏`import_schema_guard_test`, ‏`import_folder_progress_test`, ‏`pr2066_review_repro_test` וקבוצת "קובצי מסייע ההורדה" ב-`library_setup_dialog_test` לא הגדירו `EmptyLibraryBloc.tempRootOverride`. ההערה על ה-setter אומרת שכל בדיקה מזריקה תיקייה משלה, ורוב הבדיקות כבר עושות את זה.
- ב-`download_verify_progress_test` וב-`library_replace_worker_busy_test` הספרייה נמצאת על אותו כונן כמו ה-temp. לכן קובצי ההורדה ונעילותיהם נכתבים ל-systemTemp בשם קבוע (`otzaria_seforim-schema7.db.zst`, ‏`otzaria_seforim.db.zst`, ‏`otzaria_otzar-HB_catalog.db.zst`).
- `library_release_network_message_test` השתמשה גם בתיקיית ספרייה קבועה, `build/issue4941-visual`.

### התיקון
רק בבדיקות. אין שינוי בקוד האפליקציה, ומה שהבדיקות בודקות לא השתנה:
- חמשת הקבצים שבלי override מזריקים `tempRootOverride` לתיקייה זמנית משלהם, ומאפסים אותו בסוף.
- `download_verify_progress_test` ו-`library_replace_worker_busy_test` מפנים את `systemTemp` לתיקיית הבדיקה עם `IOOverrides`, כמו ש-`library_release_network_failure_test` כבר עושה.
- `library_release_network_message_test` יוצרת תיקייה זמנית אחת לספרייה ול-temp, ומוחקת אותה בסוף.
- קומיט נפרד של `dart format` על `pr2066_review_repro_test.dart`: הקובץ לא היה מפורמט גם ב-dev.

Refs #5216 (ב-issue נשארו כשלים אחרים, שלא קשורים לנעילות האלה)

## בדיקות
- שחזור דטרמיניסטי: תהליך Python מחזיק `BEGIN EXCLUSIVE` על הנעילות המשותפות ב-/tmp. ב-dev ‏cc6608c2c, חמשת הקבצים הראשונים: 48 עברו, 8 נכשלו. בענף: 56 עברו, 0 נכשלו. `library_replace_worker_busy_test`: עם נעילה תפוסה הבדיקה "הורדה מחדש כשתור הבקרה מלא" נכשלת לפני התיקון ועוברת אחריו. ב-`pr2066_review_repro_test`, כשהנעילה תפוסה, שתי בדיקות הביטול הגיעו לפני התיקון ל"כבר רצה" ועברו בכל זאת. אחרי התיקון הן מגיעות ל"הייבוא בוטל. הספרייה לא שונתה."
- כל שבעת הקבצים, כשכל שבע הנעילות המשותפות תפוסות: 68 עברו, 0 נכשלו. ארבעה עותקים במקביל, כל אחד עם `-j 4`: 68/68 בכל עותק.
- אחרי ריצה של `test/empty_library` ו-`test/settings/dialogs` לא נשאר ב-/tmp אף קובץ נעילה של הבדיקות.
- `flutter test -j 1 test/empty_library test/settings/dialogs`: בענף 455 עברו / 0 דולגו / 1 נכשלה. ב-dev ‏cc6608c2c: ‏455 / 0 / 1. זו אותה בדיקה בשניהם (`library_package_import_bloc_test`, "כשל ניקוי גיבוי לאחר commit"), והיא נכשלת רק כשמריצים כ-root.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שבעת הקבצים: נקיים. המיזוג עם dev ‏1c6c0fe91 נקי, ואף PR מ-#8500 והלאה לא נוגע בקבצים האלה.

<!-- SUITE -->
