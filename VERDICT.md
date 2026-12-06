READY
‏6706r: ‏rebase של PR ‏#6706 (issue ‏#6610) על upstream/dev לענף חדש, בלי merge ובלי force push. הענף הישן לא שונה.
ענף: fix/inline-markers-single-render-6610-v2, ‏head ‏289e6a35acbdca51c4c36683e774d0f4831c62c7 (נדחף ל-origin). ‏4 קומיטים מעל upstream/dev ‏16521c1fc.
כותרת ה-PR: תיקון issue #6610 — הצגת הטקסט בפתיחה רק עם ציוני המפרשים
קונפליקט: text_book_screen.dart. ‏4211cb3f57 (‏#3975) עטף את _buildHTMLViewer ב-TrackpadPinchListener. הפתרון שומר את הקוד של dev כמו שהוא, וה-Stack של הכיסוי (Opacity + LoadingIndicator) נכנס בתוכו כ-child. ה-diff מול dev זהה ל-diff הישן, חוץ מההזחה.
בדיקת #6610: נכשלת על dev (השדה awaitingInitialLinks לא קיים, הקובץ לא מתקמפל). בענף: 3 מתוך 3 עוברות.
סוויטה (text_book + tabs + בדיקות #3975 + 3 קבצים שמייבאים את המסך):
ענף: 4685 עברו, 2 דולגו, 1 נכשלה. בסיס: 4682 עברו, 2 דולגו, 1 נכשלה. הכישלון זהה בשניהם (page_shape_super_commentary_wait_test, נכשל גם על dev).
analyze ו-format נקיים. הפלט של ui_lint זהה בענף ובבסיס.
merge-tree מול 71 ה-PR הפתוחים: אין קונפליקט חדש לעומת dev.
פעולה לרכז: לפתוח PR מחליף מהענף -v2 ולסגור את #6706 עם הפניה אליו. ‏BODY.md כולל "Closes #6610".
מבחינה חזותית אין שינוי חדש לעומת #6706.
