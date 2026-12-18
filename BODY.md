## מה השתנה

שני קבצים בתיקייה `test/user_content_import/`, ובכל אחד הוסרה בדיקה כפולה אחת. כל אחת מהשתיים בודקת קלט שבדיקה אחרת באותו קובץ כבר מריצה, ובאותן בדיקות או ביותר. אין שינוי בקוד האפליקציה.

נבדקו במלואם ארבעה קבצים: `user_import_library_test.dart`, `user_content_importer_test.dart`, `user_links_loader_test.dart` ו-`user_import_library_lifecycle_test.dart`. בסך הכול 106 בדיקות. 104 מהן נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה היא מיותרת היום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 6af8caea9 | `user_import_library_test.dart:215` "removeAll מרוקן את הספרייה ואת הנתונים" | `UserImportLibrary.removeAll` (`user_import_library.dart:359`). הקורא: `custom_folders_bloc.dart:585`, הכפתור "נקה הכל" בחלון קובצי הייבוא | מוסיפה קובץ קישורים אחד, מריצה `removeAll`, ובודקת שהרשימה ריקה ושהקישורים ריקים. הבדיקה המקבילה עושה בדיוק את זה, עם אותן שתי בדיקות. היא גם בודקת `ok`, וגם מריצה את הפעולה כשחיבור אחר מחזיק נעילת כתיבה | `user_import_library_test.dart:238` "removeAll ממתין לנעילה בלי לחסום את ה-isolate הראשי" | הוסרה — כפילות |
| 2 | b869d4fac | `user_content_importer_test.dart:246` "כתובת טקסטואלית נפתרת לשורה דרך resolveRef" | פתרון כתובת טקסטואלית ושמירתה (`_resolveRecord`, `user_content_importer.dart:911`). בייצור עוברים בו `UserImportLibrary` (דרך `ingestContentsInBackground`) ו-`user_sidecar_sync.dart:304` (דרך `importContents`) | מייבאת שורת הפניה עם הכתובת "רטו א" ב"שולחן ערוך אורח חיים", עם `fakeResolver`, ובודקת ש-`targetLineIndex` הוא 41 ו-`targetRef` הוא "רטו א". הבדיקה המקבילה מייבאת את אותה כתובת, עם אותו פותר, ובודקת את שני הערכים האלה. בנוסף היא בודקת את שורת המקור ואת סוג הקשר. רק מספר שורת המקור שונה (47 מול 12) | `user_content_importer_test.dart:65` "קולט דור וקישורים וכותב ל-DB" | הוסרה — כפילות |

### הוכחה שהבדיקות שנשארו תופסות את מה שהוסר
כל מוטציה הוחלה על עותק נפרד של הקוד, ואחריה הורצו הבדיקות שנשארו בקובץ:
- `_removeAllFiles` בלי `DELETE FROM user_import_file`: נכשלות "removeAll ממתין לנעילה…" ו"מופעי ספרייה על אותו מסד…".
- `_removeAllFiles` בלי `clearAllUserContent()`: נכשלות ארבע בדיקות, ביניהן "removeAll ממתין לנעילה…".
- `targetLineIndex = 0` במקום התוצאה של `resolveRef`: נכשלות "קולט דור וקישורים וכותב ל-DB" ו"כתובת וספר חוזרים נפתרים פעם אחת לכל קובץ".
- `targetRef: null` במקום הכתובת: נכשלת "קולט דור וקישורים וכותב ל-DB".

## קוד מת (לא שונה ב-PR הזה)
- `UserContentImporter.importFiles` (`lib/user_content_import/services/user_content_importer.dart:93`): לפי `git grep` אין לו אף קורא ב-`lib/`. קוראים לו רק הבדיקות (`user_content_importer_test.dart`, `user_sidecar_sync_test.dart`). הוא קורא את הקבצים ומעביר אותם ל-`importContents`, שבשימוש בייצור. הבדיקות שלו בודקות דרכו את הקוד המשותף, ולכן נשארו.

## בדיקות
- `test/user_content_import/` (כל התיקייה, `flutter test` עם כיסוי): בבסיס 271 עברו, 0 נכשלו, 0 דולגו. בענף 269 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק שתי הבדיקות שהוסרו.
- כיסוי (`lcov.info` של התיקייה, בסיס מול ענף): אף שורה ב-`lib/` לא איבדה כיסוי. `user_import_library.dart` 150 שורות מכוסות (מתוך 157) גם בבסיס וגם בענף, `user_content_importer.dart` 381 (מתוך 437) גם בבסיס וגם בענף.
- `dart analyze` נקי ו-`dart format --set-exit-if-changed` נקי על שני הקבצים.
- השינוי נוגע רק ב-`test/`. אין תג issue בבדיקות שהוסרו. `git merge-tree` מול dev נקי, ואף PR פתוח לא משנה את הקבצים.

<!-- SUITE -->
