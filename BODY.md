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

## בדיקות
- `test/reports/reporting_visual_qa_test.dart` בודק עכשיו שהכפתור `app-report-queue` נקרא "Save for later", ואת ההודעות בניסוח החדש. על dev הבדיקה נכשלת, ועל הענף היא עוברת.
- 38 קבצי בדיקה קשורים (טופס הדיווח על התוכנה, דיווח טעות בספר, test/reports ו-test/settings/l10n), עם `flutter test -j 1`:
  - בענף: 1164 עברו, 2 דולגו, 0 נכשלו.
  - ב-dev עם הבדיקה המעודכנת: 1163 עברו, 2 דולגו, 1 נכשלה (בדיקת האימות).
- הקטלוג `settings_catalogs.g.dart` זהה לפלט של `dart run tool/generate_settings_l10n.dart`. `dart format` נקי, וקובץ ה-ARB הוא JSON תקין.

<!-- REAL SHOTS NEEDED: English UI (keySettingsLanguage=en), report form "Report an issue" opened online: the secondary button "Save for later" (before: "Queue report"); the same with offline mode ON: the main button "Save for later"; book error report in offline mode: "Save for later sending to Otzaria" (before: "Queue for Otzaria"). -->
<!-- SUITE -->
