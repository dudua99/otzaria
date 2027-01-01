READY
QA בלתי תלוי (T1, 01.01) של prbody/ta4g-g-fix — ענף test/audit-ta4g @ 38093ab60 (קומיט אחד של T3 על upstream/dev 23f98fdfd). אין קומיטי תיקון.
כותרת הקטע: בדיקות tools: כרטיס הביוגרפיה בודק שוב שקישור המקור לא נחתך
1. החיזוק: בקובץ של dev פסקת 'מקור מפורט…' לא קיימת בזמן הלולאה (המקורות מקופלים, הכפתור 'הצג מקורות' נלחץ רק אחרי הלולאה) — החלק של המקור בבדיקת הרוחב/החיתוך לא נבדק. בענף הפתיחה עברה לפני הלולאה ו-expect(sourcesChecked, 1) מוודא שהפסקה נמדדה. שום assertion לא הוסר (לחיצת הקישור ו-launcher נשארו).
2. המוטציה חוזרת בדיוק: maxLines: 1 + overflow: TextOverflow.ellipsis ב-AppInlineLink של המקור (biography_card.dart:467) ב-worktree נפרד — הקובץ של dev: ‏8/8 עוברות; הקובץ בענף: 2 עוברות, 6 נכשלות (כל ששת מקרי "full linked details fit"); biography_sources_label_test ‏30/30 עוברות. הקוד שוחזר.
3. "מי משתמש היום" נכון: BiographyCard נבנה ב-biographies_screen.dart; AppInlineLink תומך ב-maxLines/overflow (app_inline_link.dart:21-22).
4. ספירות: 28 קובצי test/tools ברמה העליונה — בסיס 23f98fdfd ‏444/6/0 = ענף 444/6/0, שוחזר. כיסוי 9,955 = 9,955; biography_card.dart ‏187 = 187; אף שורה לא אבדה.
5. analyze/format נקיים; רק test/ (+8 −3); merge-tree מול upstream/dev 1c6c0fe91 נקי (הקובץ וה-lib לא השתנו מאז 23f98fdfd). PR-ים פתוחים (71 refs/pull/*/merge, 01.01 03:40Z): רק #3925/#5515/#6540 נוגעים בקובץ — ענפים ישנים מבסיס 08.2026 שמתנגשים עם dev ב-~2,200 קבצים; merge-tree: אין קונפליקט חדש מול הענף לעומת dev.
BODY.md: זהה ל-prbody/ta4g-g-fix.
