READY
QA בלתי תלוי ל-#6787. לא נדרשו קומיטים נוספים; הענף נשאר כמו שהוא.
ענף: fix/update-check-button-background-6787 @ 39ff232cf1228d95bc7ad9ba35f76c110c652201 (שני קומיטים מעל 8f1d3850b: בדיקה ואז תיקון).
כותרת PR: תיקון issue #6787 — רקע מוזר לכפתור עדכון הספרייה בזמן בדיקת עדכונים
Closes #6787. הסוגיה פתוחה, 0 תגובות, אין PR פתוח אחר עליה.
שורש: 126293309 ("סינכרון delta") הוסיף selected: isBusy. ב-BarButton.icon מצב selected מצייר barButtonSelected כרקע. אישרתי ב-git log -S. התיקון מוחק שורה אחת, ואי אפשר בפחות.
רגרסיות: ה-selected שימש רק לרקע ולצבע ה-fg. הספינר עובר מ-onSecondaryContainer ל-onSurfaceVariant, כמו במנוחה. אין ל-selected תפקיד ב-onPressed (הביטול נשאר), ואין שימוש אחר. יש דפוס דומה רק ביומן Google (selected: googleCalendarSyncInProgress). שם זה החיווי היחיד, ולכן בצדק לא שונה.
הוכחת כישלון: הבדיקה החדשה נכשלת על upstream/dev העדכני (950b62382), 0/2 (רקע 12% לעומת שקוף), ועוברת בענף, 2/2.
סוויטה (134 קבצים: כל מה שמייבא את library_browser, library_update ו-bar_button, וכל test/library/view), flutter test -j 1 עם Flutter 3.50.1:
  ענף: 3255 עברו, 26 דולגו, 5 נכשלו. בסיס dev 950b62382 (133 קבצים): 3253 עברו, 26 דולגו, 5 נכשלו.
  אותם 5 כשלים בשני הצדדים: בדיקות של תיקייה לקריאה בלבד ו-SQLITE_READONLY, שנכשלות כשמריצים כ-root.
analyze ו-format נקיים. ui_lint: 0 חדשות (83 שורות UIL זהות לבסיס).
merge-tree מול upstream/dev 950b62382 נקי. מול 66 ה-PR הפתוחים אין קונפליקט חדש לעומת dev.
צילומים: qa-shots/6787-real @ c0c4d7974. בדקתי את toolbar_checking_before_after.png: לפני יש מלבן רקע על הכפתור, ואחרי אין. התמונות כבר ב-BODY.
הערה: CI עלה ל-Flutter 3.50.1, ו-3.47.9 שכתוב ב-FIX/QA כבר לא עושה pub get.
בדיקה ידנית: לא הכרחית. אם רוצים, כדאי להשוות לתמונה שבסוגיה (לא נפתחה) כדי לוודא שזה הכפתור שהמדווח התכוון אליו.
