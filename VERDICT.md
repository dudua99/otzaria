READY
QA בלתי תלוי של prbody/7665r2-fix (סבב 2 של #7665, מחליף את #7710). לא נדרשו commits חדשים בקוד.
ענף: feat/reader-forward-next-to-back-7665-r2 @ a3cc6fe4d9154f859be377fa13b7c60ffc51ea76 (ללא שינוי).
כותרת ה-PR: תיקון issue #7665 — "קדימה" ב-PDF עובר ל"עוד" כשאין לו מקום ליד "חזרה". ‏Refs #7665 (issue פתוח; אין PR פתוח אחר).
הוכחת כשל: קבצי הבדיקה של הענף הועתקו לראש הישן אחרי מיזוג dev (a3a511108): נכשלת בדיוק "קדימה ב־PDF בחלונית מפוצלת 208" עם "A RenderFlex overflowed by 44 pixels on the right" (אותו מספר כמו בסקירה של Y-PLONI); 108 אחרות עוברות. בענף: 109/109. על dev הבדיקה החדשה (208) עוברת — כמו אצל המתחזק; שם נכשלות רק בדיקות העיצוב של סבב 1 (קדימה ליד חזרה), כצפוי.
סקירת קוד: שימוש בתשתית קיימת (mergeFoldedIntoTrailingMenu/absorbTopBarFolds — כבר בשימוש בקורא הטקסט ב-dev). "קדימה" ב-PDF הוא AppTopBarItem נפרד בעדיפות normal עם menuAction — מתקפל ל"עוד" עם אותו כיתוב/אייקון/פעולה כמו ב-dev. אין שינוי בקיבוץ ברוחב רגיל. הסרת ToolbarActionId.forwardLocation (מסבב 1) — אין שימוש אחר (git grep ריק), flutter analyze מלא נקי.
צילומים אמיתיים של המפיק נבדקו (qa-shots/7665-real2 @ aebdecec0): ב-210 "קדימה" ב"עוד" ("מעבר קדימה אל עמוד 20"); ב-360 צמוד ל"חזרה".
בדיקות (flutter 3.50.1, -j 1, 102 קבצים שמייבאים את מסכי הקורא/PDF/ResponsiveActionBar/AppTopBar): ענף 1681 עברו / 2 דולגו / 0 נכשלו; base upstream/dev 1ac6201a7: ‏1676 / 2 / 0 (ההפרש = 5 המקרים החדשים). ב-BODY עודכנו המספרים למדידה הזו.
flutter analyze מלא: No issues. ‏dart format --set-exit-if-changed על 5 הקבצים: 0 changed. ‏ui_lint --check: 0 חדשות.
קונפליקטים: merge-tree מול upstream/dev נקי; מול 66 ה-PR הפתוחים — אין קונפליקט חדש לעומת dev.
תיקוני BODY: "Refs #7665" הועבר לסוף הגוף (היה לפני הצילומים); מספר ה-PR הפתוחים 66.
אין הגדרה חדשה. הערה (לא קשורה, קיימת ב-dev): גלישה של 27px בסרגל הזום של PDF בחלונית 210 (pdf_zoom_bar.dart:38).
