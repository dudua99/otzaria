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
- `test/reports/reporting_visual_qa_test.dart` עכשיו בודק שהכפתור `app-report-queue` נקרא "Save for later", ואת שתי ההודעות החדשות. על dev הבדיקה נכשלת (18 עברו, 1 נכשלה), ועל הענף היא עוברת.
- `test/reports/reporting_visual_qa_test.dart`, `test/settings/l10n`, `test/text_book/view/text_correction_editor_test.dart`, `test/reports/app_report_draft_lifecycle_test.dart`, `test/reports/link_target_report_dialog_test.dart`: בענף 268 עברו, 0 נכשלו. ב-dev 268 עברו, 0 נכשלו.
- `test/settings/l10n`: 155 עברו. `dart format`, `dart analyze` ו-`dart tool/ui_lint_cli.dart` נקיים.

<!-- REAL SHOTS NEEDED: English UI (keySettingsLanguage=en), report form "Report an issue" opened online: the secondary button "Save for later" (before: "Queue report"); the same with offline mode ON: the main button "Save for later"; book error report in offline mode: "Save for later sending to Otzaria" (before: "Queue for Otzaria"). -->
<!-- SUITE -->
