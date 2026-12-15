## מה השתנה
בדיקות `test/indexing/`: הוסרו 2 בדיקות כפולות (קובץ אחד בכל קומיט), בלי שינוי ב-lib.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 1107ebaf1 | indexing_lifecycle_test.dart:27 "whenIdle includes preflight before the first indexed book" | `IndexingRepository.whenIdle` — גיבוי (backup_service.dart), ייבוא ספרייה (library_package_importer.dart), הרפוזיטורי עצמו | הטענה היחידה: `idle == false` בזמן preflight. `_runStarted()` נקרא באופן סינכרוני בתחילת `runIndexing`, לפני ה-preflight, כך שאין הבדל אם `whenIdle` נרשם לפני הכניסה ל-preflight או בתוכו | אותו קובץ :43 "פינוי רקע ממתין לריצה בהכנה וגם אחרי ביטול" — `idle` false בזמן הכנה ובזמן ביטול ו-true אחרי שחרור | הוסרה — כפילות. מוטציה: `whenIdle()` שמסתיים מיד → 3 בדיקות שנשארו בקובץ נכשלות, כולל :43 |
| 2 | f2ec1ee42 | pdf_extraction_prefetcher_test.dart:165 "takeReady מחזיר null כל עוד אף חילוץ לא הסתיים" | `PdfExtractionPrefetcher.takeReady` / `readyCount` — נוצר ב-indexing_repository.dart | `takeReady()` null ו-`readyCount == 0` כשהחילוץ רץ | אותו קובץ :179 "takeReady מחזיר את המוכנים בסדר התור ומרוקן אותו" — `readyCount == 2` כשאחד משלושה עוד רץ, ובסוף `takeReady()` null כשנשאר חילוץ שלא הסתיים | הוסרה — כפילות. מוטציות: `takeReady` מחזיר גם חילוץ שלא הסתיים (הסרת `!slot.isReady`) → :179 נכשלת; `readyCount` שסופר גם חילוצים שרצים → :179 נכשלת |

## בדיקות
- `test/indexing`: בסיס 540 עברו / 0 נכשלו; ענף 538 עברו / 0 נכשלו — ההפרש בדיוק 2 הבדיקות שהוסרו.
- שני הקבצים שנגעו: בסיס 30 עברו, ענף 28 עברו.
- כיסוי (`--coverage` על `test/indexing`, מול בסיס הענף): אין שורת lib שהייתה מכוסה ואינה מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים; רק קבצי test/ שונו; אין תגיות issue בבדיקות שהוסרו.

<!-- SUITE -->
