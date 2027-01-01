## בדיקות: נעילת ההורדה והייבוא בתיקייה פרטית לכל בדיקה

### הבעיה
חמישה קובצי בדיקה של הורדת הספרייה וייבוא שלה נכשלים מדי פעם, כשתהליך בדיקות אחר עושה אותה פעולה באותו רגע: `flutter test -j N` (כל קובץ רץ בתהליך משלו), שני worktree שמריצים יחד, או מחשב עמוס. ההודעה בלוג: "הורדה של אותו קובץ כבר רצה, כנראה בחלון אחר או בעותק אחר של אוצריא". `download_verify_progress_test` לא נכשלת מיד, אלא מחכה שתי דקות עד ה-timeout.

### הסיבה
`EmptyLibraryBloc` לוקח נעילה בין-תהליכית (SQLite ‏`BEGIN EXCLUSIVE`) על `library-acquisition.lock` בתיקיית ה-temp, ועוד נעילה ליד כל קובץ הורדה. זה נכון באפליקציה: שני עותקים של אוצריא לא יורידו יחד. אבל בבדיקות, תיקיית ה-temp של המערכת משותפת לכל התהליכים:
- `library_release_network_message_test`, ‏`import_schema_guard_test`, ‏`import_folder_progress_test` וקבוצת "קובצי מסייע ההורדה" ב-`library_setup_dialog_test` לא הגדירו `EmptyLibraryBloc.tempRootOverride`. ההערה על ה-setter אומרת שכל בדיקה מזריקה תיקייה משלה, ורוב הבדיקות כבר עושות את זה.
- ב-`download_verify_progress_test` הספרייה נמצאת על אותו כונן כמו ה-temp, ולכן קובץ ההורדה נכתב ל-`systemTemp/otzaria_seforim-schema7.db.zst`, בשם קבוע.
- `library_release_network_message_test` השתמשה גם בתיקיית ספרייה קבועה, `build/issue4941-visual`.

### התיקון
רק בבדיקות, בלי שינוי בקוד האפליקציה ובלי לשנות את מה שהבדיקות בודקות:
- ארבעת הקבצים מזריקים `tempRootOverride` לתיקייה זמנית משלהם ומאפסים אותו בסוף.
- `download_verify_progress_test` מפנה את `systemTemp` לתיקיית הבדיקה עם `IOOverrides`, כמו `library_release_network_failure_test` שכבר עושה את זה.
- `library_release_network_message_test` יוצרת תיקייה זמנית אחת לספרייה ול-temp, ומוחקת אותה בסוף.

Refs #5216 (מה שנשאר ב-issue הוא כשלים אחרים, שלא קשורים לנעילה הזאת)

## בדיקות
- שחזור דטרמיניסטי: תהליך Python מחזיק `BEGIN EXCLUSIVE` על `/tmp/library-acquisition.lock` ועל `/tmp/otzaria_seforim-schema7.db.zst.lock`. ב-dev ‏cc6608c2c ‏5 הקבצים נכשלים (ב-download_verify_progress: ‏"כבר רצה" ואז timeout). בענף כולם עוברים.
- עומס: 5 עותקים של `library_release_network_message_test` במקביל, עם 4 ליבות עמוסות והנעילה מוחזקת: בענף 5/5 עוברים. ב-dev, עם עומס בלבד, 2 מתוך 4 עותקים של `download_verify_progress_test` נכשלו.
- הבדיקות לא משאירות תיקיות ב-/tmp.
- `flutter test -j 1 test/empty_library test/settings/dialogs`: ענף 455 עברו / 0 דולגו / 1 נכשלה; dev ‏cc6608c2c: ‏455 / 0 / 1. הכישלון זהה בשניהם (`library_package_import_bloc_test`, "כשל ניקוי גיבוי לאחר commit"), והוא נכשל רק כשמריצים כ-root.
- `dart analyze` ו-`dart format --set-exit-if-changed` על חמשת הקבצים: נקיים. אף PR פתוח לא נוגע בקבצים האלה.

<!-- SUITE -->
