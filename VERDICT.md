READY
QA עצמאי לענף test/audit-tzurat-hadaf-ta7-16, ראש 7f582af6e (קומיט אחד על upstream/dev 7ebeda0f2). לא נוספו קומיטים.
כותרת PR: בדיקות tzurat_hadaf: חיזוק בדיקת הזזת מילה ב-Ctrl+חץ
- המוטציה שוחזרה ב-worktree של upstream/dev: talmud_daf_view.dart:1122 `m.word ?` → `m.word && !m.collapse ?`. כל test/tzurat_hadaf הישנה עוברת (438/0/8); הקובץ החדש נופל: Expected <11>, Actual <6>. בלי מוטציה הקובץ החדש עובר (16/16).
- "מי משתמש": `_selectionMove` נקרא מ-talmud_daf_view.dart:1064 (טיפול המקשים של צורת הדף) — נכון.
- בדיקה מקבילה "אין": הבדיקה ב-:241 בודקת Shift/Ctrl+Shift (הרחבה), לא הזזה מכווצת — נכון.
- test/tzurat_hadaf/ כולה, Flutter 3.50.1: בסיס 438 עברו/0 נכשלו/8 דולגו; ענף 438/0/8 — משוחזר.
- כיסוי: השינוי הוא רק החלפת ערך בהשוואה (greaterThan(5) → 11), אותו מסלול קוד רץ; אין שינוי כיסוי אפשרי (לא הורץ מחדש).
- dart analyze ו-dart format --set-exit-if-changed על הקובץ: נקיים. רק test/ השתנה; הקובץ אינו ברשימת הקבצים של PR פתוחים; אין תגי issue שהוסרו.
- git merge-tree מול upstream/dev: נקי.
BODY.md: גוף ה-PR של המתקן, בלי שינוי — תקין, בלי מונחים פנימיים.
