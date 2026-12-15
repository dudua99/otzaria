## מה השתנה
בדיקות `test/indexing/`: הוסרו 2 בדיקות כפולות (קובץ אחד בכל קומיט), בלי שינוי ב-lib.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 1107ebaf1 | indexing_lifecycle_test.dart:27 "whenIdle includes preflight before the first indexed book" | `IndexingRepository.whenIdle` — גיבוי (backup_service.dart), ייבוא ספרייה (library_package_importer.dart), הרפוזיטורי עצמו | הטענה היחידה: `idle == false` בזמן preflight | אותו קובץ :43 "פינוי רקע ממתין לריצה בהכנה וגם אחרי ביטול" — `idle` false בזמן הכנה ובזמן ביטול ו-true אחרי שחרור | הוסרה — כפילות. מוטציה: `whenIdle() => true` → נכשלות :43 ועוד 2 בדיקות באותו קובץ |
| 2 | f2ec1ee42 | pdf_extraction_prefetcher_test.dart:165 "takeReady מחזיר null כל עוד אף חילוץ לא הסתיים" | `PdfExtractionPrefetcher.takeReady` — נוצר ב-indexing_repository.dart | טענה אחת: `takeReady()` null כשהחילוץ רץ | אותו קובץ :179 "takeReady מחזיר את המוכנים בסדר התור ומרוקן אותו" — מסתיימת בקריאה ל-takeReady() כשנותר חילוץ שלא הסתיים ומצפה ל-null | הוסרה — כפילות. מוטציה: `takeReady` מחזיר גם חילוץ שלא הסתיים (הסרת `!slot.isReady`) → נכשלות :179 ועוד 4 בדיקות |

## בדיקות
- `test/indexing`: בסיס 540 עברו / 0 נכשלו; ענף 538 עברו / 0 נכשלו — ההפרש בדיוק 2 הבדיקות שהוסרו.
- כיסוי: אין שורת lib שהייתה מכוסה בבסיס ואינה מכוסה בענף.
- `dart analyze` ו-`dart format` נקיים; רק קבצי test/ שונו; אין תגיות issue בבדיקות שהוסרו.

<!-- SUITE -->
