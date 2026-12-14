READY
QA בלתי תלוי ל-ta11-1 (notes/testaudit.md סעיף 4), ללא קומיטים נוספים.
ענף: test/audit-core-ta11-1 ראש bf74757cd (מעל upstream/dev 85421b55e)
כותרת PR: בדיקות core/external_uri_router: הסרת כפילויות של בדיקות mark/m
6 שורות REMOVE: כל אחת נבדקה מול בדיקת ה-Property המקבילה — אותו parseUri, אותו קלט בדיוק (Uri.encodeComponent של 'בראשית'/'  ' זהה ל-URI שהוסר; index=5 בתוך 0..99; 'תורה' ב-Property 4 כולל searchQuery=null; index&q בלי mark ב-Property 5) וקביעות שוות.
5 מוטציות ב-lib (index עם mark, trim של m, q עם mark, markSection עם q, פענוח m) — כולן נכשלות בחבילה שנשארה.
עמודת "מי משתמש": parseUri נקרא מ-external_activation_service, main_window_screen, find_ref_dialog, plugin_deep_link_policy, personal_note_link_dialog — נכון.
קומיט הפורמט bf74757cd הוא פורמט טהור (אומת: dart format על ce8fa6289 = HEAD).
בדיקות: הקובץ 188/0 בענף מול 194/0 בבסיס; test/core כולו 1491 עברו/10 דולגו/2 נכשלו בענף מול 1497/10/2 בבסיס (2 הכשלונות זהים, app_paths_test, נובעים מהרצה כ-root).
רק test/ שונה; הקובץ לא ב-notes/testaudit-openprs.txt; אין תגיות issue בבדיקות שהוסרו. analyze/format נקיים; merge-tree נקי.
אין החלטות פתוחות; אין צורך בבדיקה חזותית.
