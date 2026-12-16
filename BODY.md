## מה השתנה
שני קבצי בדיקה בתיקייה `test/plugins/services/` (קומיט אחד לכל קובץ): בדיקה כפולה אחת הוסרה ובדיקה חלשה אחת חוזקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | efbf75d62 | `text_source_map_engine_test.dart:56` "האורכים על המפה זהים לסריקה מלאה" | `sourceGraphemeLength`/`renderedGraphemeLength` של `TextSourceMapService.build` — נבנים במקום אחד (`text_source_map_service.dart:183-184`); נקראים למשל ב-`plugin_section_text_map_service.dart:41` (תקרת גודל קטע) | בונה מפה ל-`'אָב 😀 גד'` ובודקת שהאורכים שווים ל-`characters.length`. הבדיקה המקבילה בונה מפה באותו מסלול (build עם הסרת ניקוד) על קלט קשה יותר (אימוג'י מורכבים ודגל) ובודקת ערכים מדויקים | `text_source_map_service_test.dart:28` "ניקוד ורצפי אימוג׳י נשארים גרפמות שלמות במיפוי דו־כיווני" | הוסרה — כפילות. מוטציות: `sourceGraphemeLength: sourceText.length` ו-`renderedGraphemeLength: renderedText.length` (UTF-16 במקום גרפמות) — הבדיקה המקבילה נכשלת בשתיהן |
| 2 | 60c067abf | `webview2_creation_diagnostics_test.dart:103` "missing parent and reused parent pid are reported as exited" | `WebView2CreationDiagnostics.parse` (`lib/plugins/services/webview2_creation_diagnostics.dart:327`) — אבחון כשל יצירת WebView2 שנכתב ל-errors.txt (`plugin_webview_failure_log.dart`) | `everyElement(contains('parent=exited'))` מתקיים גם על רשימה ריקה או חסרה — מחזיק שנשמט מהדוח לא היה מכשיל אותה | אין (`'runs at most once per process and lists the holder'` מכסה רק אב שלא קיים) | חוזקה: נבדק גם שיש בדיוק שני מחזיקים. מוטציה: אחרי `_liveParent` בשורה 347 — `if (parent == null && parents[process['ppid']] != null) continue;` (מחזיק שה-pid של אביו מוחזר נשמט) — הישנה עוברת, החדשה נכשלת |

## בדיקות
- `test/plugins/services` (כל התיקייה), בסיס (upstream/dev 7ebeda0f2): 2264 עברו, 12 דולגו, 0 נכשלו. ענף, אחרי ההסרה (efbf75d62): 2263 עברו, 12 דולגו, 0 נכשלו — ההפרש (1) הוא הבדיקה שהוסרה. אחרי החיזוק (60c067abf): 2262 עברו, 12 דולגו, 1 נכשלה — 'record logged folder conflict adds a holders entry after it' ב-`webview2_creation_diagnostics_test.dart`, בדיקה שלא שונתה כאן ותלויה בתזמון: על dev בלי שינוי היא נכשלה ב-2 מתוך 4 הרצות של הקובץ, ובענף הקובץ עבר 3 מתוך 5. זה לא נגרם מה-PR (השינוי בקובץ הוא שורת expect אחת בקבוצה 'parse').
- כל המוטציות שבטבלה הורצו: לחיזוקים — הישנה עוברת והחדשה נכשלת; להסרה — הבדיקה המקבילה נכשלת.
- כיסוי (`--coverage test/plugins/services`): אין שורת lib שכוסתה בבסיס ולא בענף, בהשוואה להרצה שנייה של הבסיס (21991 שורות בבסיס, 22025 בענף). שתי הרצות של הבסיס עצמו נבדלות בכ-170 שורות ב-`lib/search/` ו-`tantivy_data_provider.dart` (עבודת רקע שתלויה בסדר הריצה); אף אחד מהקבצים שהשתנו אינו מגיע לקוד הזה.
- `dart analyze` נקי; `dart format --set-exit-if-changed` על שני הקבצים — ללא שינוי.
- שינוי רק ב-`test/`; אין תג issue בשורות שהוסרו; הענף מתמזג נקי ב-dev העדכני.

<!-- SUITE -->
