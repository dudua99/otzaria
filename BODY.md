## מה השתנה

קובץ אחד: `test/release/release_manifest_test.dart` (מחולל מניפסט השחרור, `tool/release/generate_release_manifest.dart`). המחולל רץ בתהליך השחרור ב-CI. נעשו שלושה שינויים:
- הוסרה בדיקה אחת, כפילות.
- שלוש בדיקות כמעט זהות אוחדו לבדיקה אחת שרצה בלולאה.
- אותן שלוש בדיקות חוזקו. קודם הן עברו גם כשהבדיקה שבשמן כובתה.

מספר הבדיקות בקובץ ירד מ-48 ל-47.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק: מי משתמש בו היום | למה היא מיותרת או לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 5c18b7d9f | `release_manifest_test.dart:214` (ב-dev), "the download assistant is a tool, never a component" | `buildReleaseManifest`: התאמת שמות הקבצים לתבניות הרכיבים (`RegExp(assetSpec.pattern)`, שורה 529) | היא כותבת רק את `Otzaria-Download-Assistant-windows.exe` ומוודאת שהשם לא מופיע במניפסט. הבדיקה המקבילה כותבת את אותו קובץ ועוד שלושה, ובודקת את אותו דבר | `release_manifest_test.dart:214` (בענף), "the assistants of every platform are tools, never components" | הוסרה. מוטציה: `RegExp(assetSpec.pattern, caseSensitive: false)`. הבדיקה המקבילה נכשלת |
| 2 | 2f20583c8 | שלוש בדיקות ב-"malformed input is rejected": "a split manifest of an unknown schema version", "a malformed hash in the split manifest", "an unsafe part name never becomes a path" | קריאת המניפסט המפוצל ב-`generate_release_manifest.dart` (שורות 748–781) | שלוש העתקות של אותה בדיקה. ההבדל ביניהן הוא רק שלושה ערכים | אין | אוחדו לבדיקה אחת בלולאה. שלושת הקלטים נשמרו כמו שהם |
| 3 | ead626021 | אותן שלוש הבדיקות | כמו בשורה 2 | בכל אחד משלושת הקלטים החלק חסר בתיקייה, ולכן הקלט נדחה גם בהמשך הקריאה. הבדיקה בדקה רק שנזרקה `ReleaseManifestException`, ולכן עברה גם כשהבדיקה שבשמה כובתה | אין | חוזקו: כל מקרה בודק את הודעת החריגה שלו. מוטציות: (א) `schemaVersion != 1` → `false` (ב) כיבוי בדיקת ה-sha256 של הארכיון (ג) הסרת `name != _basename(name)` בשורה 780. לפני החיזוק הבדיקות עוברות בכל אחת מהן. אחרי החיזוק בכל מוטציה נכשל בדיוק המקרה המתאים |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- `test/release` עם `-j 1`:
  - בענף: 296 עברו, 15 דולגו, 1 נכשלה.
  - ב-dev 04dd3bb51: 297 עברו, 15 דולגו, 1 נכשלה.
  - ההפרש הוא בדיוק הבדיקה שהוסרה.
  - הכישלון זהה בשני הצדדים: `release_draft_upload_test.dart` "upload_release_assets.sh macOS hashes and uploads without GNU timeout". הוא תלוי בסביבת ההרצה.
- כיסוי (`--coverage` על `test/release`): אין שורה ב-`lib/` שמכוסה ב-dev ולא בענף. `tool/release/generate_release_manifest.dart` נמצא מחוץ ל-`lib/` ולכן אינו נכלל ב-lcov. הוא נבדק במוטציות שבטבלה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי הוא רק בקובץ בדיקה אחד תחת `test/`.

<!-- SUITE -->
