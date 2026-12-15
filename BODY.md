## מה השתנה
בדיקות `test/indexing/models/indexing_resource_policy_test.dart`: הוסרה בדיקה כפולה אחת (בלי שינוי ב-lib).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0d4090cb6 | indexing_resource_policy_test.dart:67 "automatic policy considers CPU, RAM, available memory and platform" | `IndexingResourcePolicy.useEconomy` / `reason` — indexing_repository.dart, indexing_run_diagnostics.dart | כל המקרים בה (מעט מעבדים, 4096MB, זיכרון פנוי נמוך, נייד, זיכרון לא ידוע, מכונה חזקה, מצבי normal/economy) נבדקים בגבולות מדויקים ועם הסיבה בבדיקה הראשונה | אותו קובץ :5 "decision reasons preserve thresholds and explicit preference precedence" | הוסרה — כפילות. מוטציות (כולן מפילות את :5): `cpuCount <= 3`; `when mobile` כבוי; `totalRamMb <= 4096` ל-`< 4096`; `availableRamMb < 1024` ל-`< 512` |

## בדיקות
- `test/indexing`: בסיס 540 עברו / 0 נכשלו; ענף 539 / 0 — ההפרש בדיוק הבדיקה שהוסרה.
- כיסוי: אין שורת lib שהייתה מכוסה בבסיס ואינה מכוסה בענף.
- `dart analyze` ו-`dart format` נקיים; רק קבצי test/ שונו.

- בדיקת QA בלתי תלויה: הבדיקה המקבילה (:5) בודקת את אותו `reason`/`useEconomy` בגבולות המדויקים של כל ענף (נייד, 4 מעבדים, RAM לא ידוע, 4096MB, 1023/1024MB פנויים, normal), ובכל מקרה גם את ההעדפה המפורשת normal/economy — חזקה מהבדיקה שהוסרה בכל מקרה שהיא כיסתה.
- מוטציות שהורצו מול כל `test/indexing` הנותר — כולן נכשלות: `cpuCount <= 3`; `when false && mobile`; `totalRamMb! < 4096`; `availableRamMb! < 512`; `normal => true` ב-`useEconomy`.

<!-- SUITE -->
