## מה השתנה

בקובץ `test/data/data_providers/tantivy_data_provider_test.dart` אוחדו חמש בדיקות כמעט זהות של `isRebuildRequiredStatus` לבדיקה אחת מונחית-טבלה (שש שורות בטבלה: `compatible` ו-`legacy_compatible` מופרדות כעת). אף זוג קלט/פלט לא אבד. נבדקו שאר קבצי הבדיקה בתיקייה test/data/data_providers (קטנים ובינוניים) — נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 907023a97 | tantivy_data_provider_test.dart:9–40 — חמש בדיקות isRebuildRequiredStatus (rebuild_required / engine_too_old / תקין / missing_index / null) | `TantivyDataProvider.isRebuildRequiredStatus` (lib/data/data_providers/tantivy_data_provider.dart:660) — נקראת פעמיים באותו קובץ, בהחלטה אם לבנות אינדקס מחדש | חמישה עותקים זהים במבנה: קריאה אחת ו-`expect` אחד | אין | אוחדו לבדיקה אחת מונחית-טבלה; כל הקלטים והתוצאות נשמרו |

הוכחה שהטבלה תופסת שבירה כמו הבדיקות הקודמות (מוטציה של שורה אחת ב-`tantivy_data_provider.dart`):
- הוצאת `engine_too_old` מקבוצת הסטטוסים המחייבים בנייה מחדש — נכשלת השורה `engine_too_old` (כמו הבדיקה הקודמת).
- הוספת `legacy_compatible` לקבוצה — נכשלת השורה `legacy_compatible` (בעבר נכשלה הבדיקה המשותפת "אינדקס תקין").

## בדיקות

- test/data/data_providers: בסיס 102 עברו / 0 נכשלו / 1 דולגה; ענף 103 עברו / 0 נכשלו / 1 דולגה (ההפרש: `compatible` ו-`legacy_compatible` שהיו בבדיקה אחת הם כעת שני מקרים).
- כיסוי: 0 שורות ב-lib שכוסו בבסיס ואינן מכוסות בענף (מתוך 1895 שורות מכוסות).
- מיזוג מול upstream/dev נקי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- שינוי בקובץ אחד תחת test/ בלבד; אין בו תגיות issue.

<!-- SUITE -->
