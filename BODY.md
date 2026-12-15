## מה השתנה

שני קבצי בדיקה בתיקייה `test/core/diagnostics/`: שתי בדיקות ב-`process_tree_coverage_test.dart` שכפלו בדיקות ב-`process_tree_sampler_test.dart` הוסרו, והטענות הייחודיות שלהן הועברו לבדיקות הקיימות (שני קומיטים: 64a9e1e98 איחוד, c723351a9 הסרה). נקראו במלואם כל 9 קבצי הבדיקה שבתיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | c723351a9 | `process_tree_coverage_test.dart:12` "failed reads remain observed and the sum has partial coverage" | `buildProcessTreeSample` — אוסף דוח זיכרון ה-WebView של חלון האבחון (`developer_diagnostics.dart`, `frame_stats_overlay.dart`) | אותו קלט (קריאות שנכשלו) ואותן טענות: observed/measured/unavailable, `memoryCoverage=partial`, `webviewPrivMb` | `process_tree_sampler_test.dart:13` "sums all readable observations and retains unreadable counts" | הוסרה — כפילות; הטענה הייחודית (`observedCount` של GPU) הועברה לבדיקה המקבילה (64a9e1e98) |
| 2 | c723351a9 | `process_tree_coverage_test.dart:31` "unreadable processes never become a zero memory measurement" | אותו קוד | אותו קלט כמו הבדיקה המקבילה (מדידה אחת שנכשלה, בלי מדידת host) | `process_tree_sampler_test.dart:140` "missing measurements are not serialized as zero" | הוסרה — כפילות; הספירות וה-`memoryCoverage` הועברו לבדיקה המקבילה (64a9e1e98). מוטציה על הבדיקה שהורחבה: הסרת התנאי `measured == 0` ב-`_memoryCoverage` — הגרסה הישנה עוברת, החדשה נכשלת |

הוכחת ההסרה: `unavailableProcessCount` שגוי ב-1, `measuredProcessCount` שסופר גם קריאות שנכשלו, וביטול התנאי `measured == 0` — כל אחת מהן מפילה בדיקות שנשארו.

## קוד מת (לא שונה ב-PR הזה)

אין.

## בדיקות

כל 9 קבצי `test/core/diagnostics/*_test.dart`:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| לפני (`dev`) | 111 | 3 | 0 |
| אחרי (הענף) | 109 | 3 | 0 |

ההפרש — שתי הבדיקות שהוסרו. כיסוי (`--coverage` לפני ואחרי): אף שורה ב-1758 קבצי `lib/` לא איבדה כיסוי. `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. ההפרש מול `dev` כולל רק שני קבצים תחת `test/`.

<!-- SUITE -->
