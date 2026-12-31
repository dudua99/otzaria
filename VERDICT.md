READY
QA בלתי תלוי לשלושת הענפים (בקשת הבעלים, winreader30; אין issue ציבורי ולכן אין Fixes). כל ענף PR נפרד.
a) READY fix/switch-row-state-screen-reader @ 32de38c88 — נוסף commit בדיקה אחד של QA: שורת איתור במצב סימון (לא הייתה מכוסה) היא תיבת סימון עם מצב ולא לחצן; נכשלת על dev, עוברת בענף. קשורות: ענף 685/0, dev 677/0 בלי החדשות (החדשות נכשלות על dev: 6+1+1). התבנית = CheckboxListTile של Flutter (internalAddSemanticForOnTap:false).
b) READY fix/commentaries-handle-semantics @ 97e5a0517 — ללא שינוי. קשורות: ענף 173/0, dev 172/0 בלי החדשה (החדשה נכשלת על dev).
c) READY fix/nav-toggle-name @ 8b2f6d7ec — ללא שינוי. קשורות: ענף 694/0, dev 689/0 בלי החדשות (שתיהן נכשלות על dev). פינות החלון הראשי: NEEDS LIBRARY MERGE dudua99/window_manager fix/resize-edges-no-semantics @ cbd96b8 (לא חוסם את c).
כותרות PR: כמו ב-BODY (= נושא קומיט התיקון בכל ענף).
analyze + format נקיים בכל הקבצים שנגעו בשלושה; ui_lint: 0 חדשות בשלושה, baseline לא השתנה.
merge-tree מול 45 PR פתוחים, dev aa70ad07f (לא זז): התנגשות חדשה רק מול #8583 שלנו (a: find_ref_panel.dart, c: nav_side_panel.dart), כמו שכתב המפיק.
תאומים: אין עוד Semantics עם button:true יחד עם checked/toggled, ואין ListTile עם onTap ומתג/תיבת סימון בלי הדגל. הערה צדדית ב-BODY: תיבת סימון בלי שם במצב בחירה ברשימת התוספים (צומת נפרד, לא אותה תקלה).
פלטפורמות אחרות: הצמתים שומרים מצב + פעולת לחיצה; b ו-c רק מוסיפים צומת/שם או מסירים צמתים ריקים של פסי גרירה (יש Alt+רווח).
MSAA ב-runner: לא חזרתי על ההרצה; המפיק ניסה פעמיים עם 6 ניסיונות והגשר של המנוע לא נפתח בלי קורא מסך. מומלצת בדיקה מקומית קצרה עם Narrator: שורת מתג בהגדרות ("מופעל/כבוי"), ידית "הצג מפרשים" בספר, כפתור "הצג ניווט" במצב הצצה.
אין שינוי חזותי, אין צורך בצילומים. בלי PR ובלי תגובות.
