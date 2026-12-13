READY
QA בלתי תלוי (worker 99-U2) ל-7157s13. לא נדרשו קומיטים; הענף לא השתנה.
ענף: fix/next-commentator-wraps-7157 @ ff7d91b1debb130d17645b4210d32ff38e0c6e84 (2 קומיטים מעל upstream/dev 6f0668b34c — dev לא זז).
כותרת PR: תיקון issue #7157 — המפרש הבא חוזר מהמפרש האחרון לראשון. Refs #7157 (חץ "המפרש הקודם" נשאר להחלטת Nathaniel-260/Y-PLONI — נכון לא לסגור).
הוכחת כשל על הבסיס: 3 קובצי הבדיקה של הענף הועתקו ל-upstream/dev — 5 נכשלות (commentary_flat_items_test ×1, pdf_commentary_search_scroll_test ×2 ‏collapsed=false/true, commentary_anchor_scroll_test ×2), 48 עוברות; בענף כולן עוברות.
סקירת הקוד: התיקון בפונקציה אחת (nextCommentaryGroupTitle) שמשמשת את שתי החלוניות (commentary_list_base.dart:1432, pdf_commentary_panel.dart:1987) — שורש ולא עטיפה. מקרי קצה: מפרש יחיד → null (הכפתור מושבת כמו קודם); מיקום לפני הכותרת הראשונה → הראשונה כ"הבא" כמו קודם; מפה ריקה → null. הניווט עצמו (_scrollToCommentator) הוא jumpTo לאינדקס, כך שקפיצה אחורה לראש עובדת בלי שינוי.
בדיקות קשורות (66 קובצי בדיקה שמייבאים את commentary_flat_items/commentary_list_base/pdf_commentary_panel, ‏flutter test -j 1): ענף 958 עברו / 0 נכשלו / 0 דולגו; בסיס 957 / 0 / 0 (ההפרש: הבדיקה החדשה). (קובץ העזר test/support/issue6519_commentary_host.dart נכלל בטעות ברשימה ונכשל בטעינה בשני הצדדים — אינו קובץ בדיקה.)
dart analyze ו-dart format על הקבצים שנגעו — נקיים; ui_lint — ללא שינוי מול הבסיס.
קונפליקטים: merge-tree מול dev נקי; מול 52 ה-PR הפתוחים — אין קונפליקט חדש. אין PR פתוח שמכסה את #7157; ה-issue פתוח.
ויזואלי: אין שינוי פריסה; רק הכפתור ↓ לא מושבת במפרש האחרון. בדיקה מקומית קצרה מומלצת: 3+ מפרשים, לגלול לאחרון, ↓ → חוזר לראשון.
BODY.md = ה-BODY של המפיק ללא שינוי (המספרים שלו — 68 קבצים, 972/971 — ממערך קבצים מעט שונה; שניהם ללא כשלים).
