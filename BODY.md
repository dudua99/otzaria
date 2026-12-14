## מה השתנה

בקובץ `test/core/external_uri_router_test.dart` הוסרו 6 בדיקות שהן מקרה פרטי של בדיקות "Property" באותה קבוצה (אותו קוד, קלט חלקי, אותן קביעות), ובנוסף קומיט נפרד של `dart format` על הקובץ (הקובץ ב-dev לא מפורמט). נבדקו בתיקייה `test/core/`: הקובץ הזה (194 בדיקות) וקבצים נוספים נקראו ונשארו כפי שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | ce8fa6289 | external_uri_router_test.dart:944 — ?index=5&mark | ExternalUriRouter.parseUri — 4 קריאות ב-lib, הראשית ב-external_activation_service | הקלט index=5 עם mark הוא ערך אחד מתוך 0..99 | שם: Property 1: mark שומר index | הוסרה — כפילות |
| 2 | ce8fa6289 | :977 — ?m=בראשית | אותו קוד | 'בראשית' מופיע ברשימת Property 2 | Property 2: m param decoded correctly | הוסרה — כפילות |
| 3 | ce8fa6289 | :989 — ?m= (ריק) | אותו קוד | '' ברשימת Property 3 | Property 3: blank m is ignored | הוסרה — כפילות |
| 4 | ce8fa6289 | :999 — ?m=%20%20 | אותו קוד | '  ' ברשימת Property 3 | Property 3: blank m is ignored | הוסרה — כפילות |
| 5 | ce8fa6289 | :955 — ?mark&q=תורה | אותו קוד | 'תורה' ברשימת Property 4 | Property 4: mark גובר על q | הוסרה — כפילות |
| 6 | ce8fa6289 | :1133 — ללא mark ו-m | אותו קוד | אותו סוג קלט (index/q בלי mark/m) מכוסה ב-Property 5 | Property 5: default behavior unchanged | הוסרה — כפילות |

הוכחה (לכל מוטציה של שורה אחת ב-lib/core/external_uri_router.dart, אחרי ההסרה): (א) index מתאפס כשיש mark — נכשלת Property 1; (ב) m בלי trim — נכשלת Property 3; (ג) q לא מתעלם כשיש mark — נכשלות Property 4 ועוד; (ד) markText תמיד null — נכשלות בדיקות קיימות; (ה) markSection דלוק כשיש q — נכשלת Property 5. ב-lib לא שונה דבר.

## בדיקות

- הקובץ: לפני — 194 עברו, 0 נכשלו, 0 דולגו; אחרי — 188 עברו, 0 נכשלו, 0 דולגו (ההפרש בדיוק 6 הבדיקות שהוסרו).
- כיסוי של lib/core/external_uri_router.dart: 226 שורות מכוסות לפני ו-226 אחרי, אין שורה שאבדה.
- dart analyze נקי; dart format עובר על הקובץ כולו בראש הענף.
- git diff רק בקובץ אחד תחת test/.

<!-- SUITE -->
