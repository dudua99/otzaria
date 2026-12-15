## מה השתנה
`test/app_report/app_hang_report_test.dart`: הוסרה בדיקה כפולה אחת.

| # | בדיקה | הקוד הנבדק | למה | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|
| 1 | always: אותה חתימה פעם שנייה נחסמת במגבלה | `CrashReportFlow.handle` + `CrashReportDecision.throttleKeyFor` (מסלול אחד לקריסה ולתקיעה) | אותו קלט (מועמד תקיעה, מצב always, שליחה כפולה) ואותן קביעות (throttled, דיווח אחד) | crash_report_flow_test.dart — "תקיעת קוד" (נייד=false/true) | הוסרה. מוטציה: מפתח מגבלה ייחודי לתקיעה ב-crash_report_decision.dart:88 — בדיקות "תקיעת קוד" נכשלות |

## בדיקות
- ענף: `flutter test test/app_report` — 496 עברו (בסיס צפוי 497; ההפרש = הבדיקה שהוסרה).
- dart analyze ו-dart format נקיים.
<!-- SUITE -->
