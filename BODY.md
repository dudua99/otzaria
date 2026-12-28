## issue #8373 — "Queue report" בממשק האנגלי

**מה היה:** בטופס הדיווח באנגלית הכפתור "שמור בתור" נקרא "Queue report". זה ניסוח לא טבעי באנגלית, כמו שהמדווח כתב.

**הסיבה:** זה הניסוח שנבחר כשתורגם הממשק לאנגלית (`settings_en.arb`). העברית לא משתנה.

**התיקון:** רק תרגומים ב-`lib/settings/l10n/settings_en.arb`, והקטלוג נוצר מחדש ב-`dart run tool/generate_settings_l10n.dart`:

| עברית | לפני | אחרי |
|---|---|---|
| שמור בתור | Queue report | Save for later |
| שמור בתור ל{target} | Queue for {target} | Save for later sending to {target} |
| מצב מנותק: הדיווח יישמר בתור… | …you can queue the report for sending or transfer. | …you can save the report for later, to send or transfer it. |
| כדי לשלוח או לשמור בתור… | To send or queue this report… | To send or save this report for later… |
| הדיווח נשמר בתור לשליחה… (2 מחרוזות) | The report was queued… | The report was saved for later… |
| …ניתן לערוך אותו או לשמור בתור. | …can be edited or queued. | …can be edited or saved for later. |
| אין כרגע חיבור. הדיווח נשמר ויישלח… / השליחה לא הצליחה כרגע… | …The report was queued… You can manage queued reports… | …The report was saved and will be sent to {target} automatically… You can manage saved reports… |

"Save for later sending to {target}" מתאים לכפתור "Save for later sending" שכבר קיים באותו טופס דיווח טעות.
המחרוזות של מסך ניהול הדיווחים השמורים בהגדרות לא השתנו.

Fixes #8373

## צילומים מהאפליקציה

מהאפליקציה האמיתית: build של Linux על Xvfb, ממשק באנגלית, ספרייה v41, חלון 1280x800. בכל צילום למעלה dev ולמטה הענף.

**טופס "דיווח על בעיה בתוכנה", מחובר** — הכפתור המשני: "Queue report" ← "Save for later":
![טופס דיווח מחובר — לפני ואחרי](https://github.com/dudua99/otzaria/raw/0533cb9992f881d0245e4cf706eeb8126925d817/crop_app_report_online_before_after.png)

**אותו טופס במצב מנותק** — הכפתור הראשי: "Queue report" ← "Save for later":
![טופס דיווח מנותק — לפני ואחרי](https://github.com/dudua99/otzaria/raw/0533cb9992f881d0245e4cf706eeb8126925d817/crop_app_report_offline_before_after.png)

**דיווח על טעות בספר במצב מנותק** — "Queue for Otzaria" ← "Save for later sending to Otzaria":
![דיווח טעות בספר מנותק — לפני ואחרי](https://github.com/dudua99/otzaria/raw/0533cb9992f881d0245e4cf706eeb8126925d817/crop_book_report_offline_before_after.png)

כל הצילומים, במסך מלא: [qa-shots/8373-real](https://github.com/dudua99/otzaria/tree/0533cb9992f881d0245e4cf706eeb8126925d817).

## בדיקות
- `test/reports/reporting_visual_qa_test.dart` בודק עכשיו שהכפתור `app-report-queue` נקרא "Save for later", ואת ההודעות בניסוח החדש. על dev הבדיקה נכשלת, ועל הענף היא עוברת.
- 87 קבצי בדיקה קשורים (`test/reports`, `test/settings/l10n` ועוד 54 קבצי `*report*_test.dart` מחוץ ל-test/reports: טופס הדיווח על התוכנה, דיווח טעות בספר ועוד), עם `flutter test -j 1`:
  - בענף: 1189 עברו, 18 דולגו, 0 נכשלו.
  - ב-dev (6e2933a3e): 1189 עברו, 18 דולגו, 0 נכשלו. עם הבדיקה המעודכנת בלבד, על dev היא נכשלת (בדיקת האימות).
- הקטלוג `settings_catalogs.g.dart` זהה לפלט של `dart run tool/generate_settings_l10n.dart` (2193 רשומות). `dart analyze` ו-`dart format` נקיים.
- בדיקה בלתי תלויה (`flutter test -j 4`): `test/reports` + `test/settings/l10n`: בענף 312 עברו, 0 נכשלו; ב-dev עם הבדיקה המעודכנת 311 עברו ונכשלה רק היא. `test/app_report` + `test/settings`: 1973 עברו, 2 דולגו, 2 נכשלו גם בענף וגם ב-dev (אותן שתי בדיקות הרשאת כתיבה בתיקייה, שנכשלות כשמריצים כ-root; לא קשורות לשינוי).

<!-- SUITE -->
