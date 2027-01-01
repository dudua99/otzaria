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
- 7 תיקיות וקבצי בדיקה קשורים (test/tools/tikkun_korim, test/empty_library, test/navigation, בדיקות הייצוא וההדפסה של תוצאות החיפוש, library_setup_dialog): בענף 1,833 עברו, 1 דולגה, 2 נכשלו. בבסיס בדיוק אותו דבר, ואותן שתי בדיקות נכשלות (בדיקות הרשאת קבצים, כשהבדיקות רצות כ-root).
- flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אין הפרות חדשות.
- אין שם ציבורי שנעלם או נוסף.

<!-- SUITE -->
