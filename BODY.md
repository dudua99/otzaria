## מה השתנה

בקובץ `test/attached_libraries/attached_external_links_test.dart` הוסרה בדיקה אחת שהייתה גרסה חלשה של בדיקה אחרת באותו קובץ. שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ הוכחה) |
|---|---|---|---|---|---|---|
| 1 | 818023e50 | attached_external_links_test.dart:2023 — שינוי הקובץ בין העצירה להמשך — בנייה מאפס | `resumeDecision` ב-`ExternalLinkRepository` (lib/attached_libraries/repository/external_link_repository.dart:1210) — מחליט אם בנייה שנעצרה ממשיכה או מתחילה מאפס | אותו זרם (עצירה, touch, rescan, requestResume, sync) אך הבדיקה רק בודקת `indexRows == 5` ו-`incompleteSlugs` ריק — מה שמתקיים גם אם ההמשך לא התחיל מאפס | attached_external_links_test.dart:2105 — טביעת אצבע שונה — המשך בונה מאפס: בודקת גם `firstDone == 0` ושהאינדקס שווה לבנייה רציפה | הוסרה — כפילות. הוכחה: הוסרה בדיקת טביעת האצבע ב-`resumeDecision` — הבדיקה שנשארה (2105) נכשלת |

## בדיקות

- test/attached_libraries: בסיס 481 עברו / 0 נכשלו / 13 דולגו; ענף 480 עברו / 0 נכשלו / 13 דולגו (ההפרש: הבדיקה שהוסרה).
- כיסוי: בהרצה חוזרת 0 שורות ב-lib שכוסו בבסיס ואינן מכוסות בענף (בהרצה ראשונה נעדרו 4 שורות ב-pdf_book_screen.dart שאינן קשורות — כיסוי לא דטרמיניסטי; הרצה שנייה זהה לבסיס).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- שינוי בקובץ אחד תחת test/ בלבד; אין בו תגיות issue.

<!-- SUITE -->
