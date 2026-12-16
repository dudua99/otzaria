## מה השתנה
בקובץ `test/tzurat_hadaf/daf_selection_host_view_test.dart` חוזקה בדיקה אחת. לא נמחקו בדיקות.

נקראו במלואן כל הבדיקות בארבעה קבצים בתיקייה `test/tzurat_hadaf/` (63 מקרי בדיקה: daf_selection_actions_test, daf_selection_host_view_test, integrated_shared_fonts_test, r031_artifact_compatibility_test). 62 נשארו כמו שהן, אחת חוזקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7f582af6e | daf_selection_host_view_test.dart:380 `arrows map like the regular reader, with exact modifiers` | `_selectionMove` ב-lib/tzurat_hadaf/view/talmud_daf_view.dart (מקשי החצים בתצוגת צורת הדף, דרך `RtlSelectionShortcuts`) | אחרי Ctrl+חץ בלי Shift נבדק רק `expect(selection.end?.offset, greaterThan(5))`. השם מבטיח הזזה של מילה, כמו בקורא הרגיל, אבל גם הזזה של תו אחד (5→6) עוברת. | אין. הבדיקה 'Shift and Ctrl+Shift arrows…' (:241) בודקת הרחבה במילה, לא הזזה מכווצת. | חוזקה: נבדק הסוף המדויק 11, סוף המילה הבאה "וזחטי". מוטציה: ב-`_selectionMove` `m.word` → `m.word && !m.collapse` (הזזה מכווצת לפי תו). כל תיקיית tzurat_hadaf הישנה עוברת (438/0/8), והבדיקה החדשה נופלת (Actual: 6, Expected: 11). |

## בדיקות
- `test/tzurat_hadaf/` כולה, Flutter 3.50.1: בבסיס (upstream/dev 7ebeda0f2) 438 עברו, 0 נכשלו, 8 דולגו. בענף: 438 עברו, 0 נכשלו, 8 דולגו.
- כיסוי (`--coverage` על התיקייה): בבסיס ובענף אותן 11533 שורות lib מכוסות. אף שורה לא איבדה כיסוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/. לא הוסר אף תג issue.

<!-- SUITE -->
