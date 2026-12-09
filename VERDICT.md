NOT READY
REMAINING: only the full two-build delta (stage C, ~5h). Everything else is done and verified; the patch is ready for a PR in SeforimLibrary.
- v42: הבעיה עדיין קיימת (בית יוסף 3900: 119 שורות / 261 '%'; ‏version_line 18,580 שורות, כולן NULL). ב-SeforimLibrary main ‏082beb37 אין תיקון.
- הפאץ' fix-6805-v2.patch: שלושה קומיטים על main ‏082beb37. (1) הפאץ' הקודם, הוחל נקי. (2) בדיקה. (3) הניקוי גם בהליכה על המהדורות: אותה פונקציה עוטפת את שני הענפים, 11 שורות במקום 9.
- הבדיקה החדשה נכשלת בלי התיקון (‏[%א]) ועוברת איתו. ‏sefariasqlite jvmTest: ‏1265/0 עם התיקון, ו-1265/1 בבסיס (רק הבדיקה החדשה נכשלת).
- נתונים אמיתיים (קובצי בית יוסף מייצוא v41, דרך reader + SefariaVersionsImporter): עם הפאץ' הקודם 116+3 שורות מהדורה שונות מהבסיס ועם '%' (משחזר את stage C). עם הפאץ' הזה 0 שונות ו-0 '%', וכל 18,580 השורות זהות לבסיס, כלומר יישמרו כ-NULL.
- לא הורצו: שתי הבניות המלאות ו-producePatchAndVerify. הדלתא הצפויה: book 1, ‏line 119 (charCount), ‏line_content 119, ‏version_line 0. בגלל זה הסטטוס NOT READY: אם הבעלים רוצה אישור בבנייה מלאה לפני PR, זה הצעד היחיד שנשאר.
- לא נפתח PR ולא נדחף כלום לריפו של הספרייה.
