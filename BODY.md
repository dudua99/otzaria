## איכות קוד: פירוק ארבע מתודות ארוכות (func45)

העברה בלבד, בלי שינוי התנהגות. כל מתודה בקומיט משלה, וכל החלקים שהוצאו הם מתודות או פונקציות פרטיות באותו קובץ, באותו סדר פעולות.

| מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|
| `_extractAsset` (פריסת נכסי הספרייה הגולמיים) | 109 | 28 | `_extractPlain`, `_extractZstd`, `_extractTarZstd` |
| `cleanRawText` (תיקון קוראים) | 110 | 39 | `_markChapters`, `_applyTraditionNotes`, `_markLetterSizes`, `_markKetivQere` |
| `TabBackgroundPainter.paint` | 113 | 34 | `_bodyPath`, `_flareOutlinePath`, `_borderPath` |
| `SearchResultsExportAction._open` | 123 | 51 | `_exportFormatter`, `_printBuilder`, `_reservedPrintText` |

ב-raw_asset_extractor.dart יש לפני כן קומיט פורמט נפרד: `dart format` שינה שם רק את שני ה-typedef (RawAssetProgress, RawAssetRunner).

## בדיקות
- בדיקות קשורות (test/tools/tikkun_korim, test/empty_library, test/navigation, כל בדיקות הייצוא וההדפסה של תוצאות החיפוש, סרגל החיפוש, library_setup_dialog), כמשתמש רגיל (לא root): בענף 1,853 עברו, 1 דולגה, 0 נכשלו. בבסיס 1,852 עברו, 1 דולגה, 1 נכשלה: empty_library_access_gate_test "כשל ביצירת גיבוי..." נכשלה פעם אחת בניקוי התיקייה הזמנית, ועברה 3 מתוך 3 בהרצה חוזרת גם בבסיס וגם בענף. הקובץ לא נוגע בשינוי.
- אותה תוצאה בדיוק לפני ואחרי: הפלט של cleanRawText על 9 ספרי הבדיקה האמיתיים, בלי מסורת ובכל מסורת (27 פלטים), והפיקסלים של TabBackgroundPainter ב-48 צירופים של גודל, גובה גוף, מסגרת וקו כנפיים.
- flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אין הפרות חדשות.
- אין שם ציבורי שנעלם או נוסף.

<!-- SUITE -->
