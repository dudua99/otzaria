READY
QA בלתי תלוי ל-7146s13. לא נדרשו קומיטים: הענף fix/pdf-hand-grabbing-cursor-7146 נשאר ב-109d277821 (2 קומיטים על upstream/dev 6f0668b34c, ‏merge-tree נקי).
כותרת PR: תיקון issue #7146 — יד סגורה בזמן גרירה במצב יד של PDF. ‏Refs #7146 (לא Closes, בגלל Windows; ראו למטה).
שחזור: הבדיקה החדשה בבסיס נכשלת (Expected grabbing, Actual grab), ובענף עוברת.
סט קשור (137 קבצים): בענף 1377 עברו / 0 נכשלו. בבסיס בלי הבדיקה החדשה 1376 / 0.
analyze ו-format נקיים. ui_lint זהה לבסיס (רק מספר השורה של הפרה קיימת ב-pdf_book_screen.dart זז).
קריאת הקוד:
 • רק ה-MouseRegion נבנה מחדש, כי הצפיין עובר כ-child של ValueListenableBuilder. מחוץ למצב יד הסמן נשאר MouseCursor.defer.
 • מקש ימני או אמצעי לא נחשבים (buttons & kPrimaryButton). השחרור מגיע ל-Listener גם מחוץ לחלון (מסלול hit-test של המצביע).
 • מקרה קצה זניח: אם הצפיין מושעה (_pdfViewerSuspended) באמצע לחיצה, הדגל נשאר true עד הלחיצה הבאה. אין לזה השפעה ממשית.
 • ההסתייגות ל-Windows נכונה: ב-app_cursors.dart גם _grab וגם _grabbing מחזירים את אותו _WindowsHandCursor (11fb02fda8). ב-Windows לא ייראה שינוי.
התנגשויות: אין התנגשות חדשה מול 49 ה-PRים הפתוחים.
MAINTAINER DECISION (נשאר מהמפיק): האם לצייר יד סגורה ל-Windows ב-AppCursors._grabbing.
צילומים: הסמן לא נקלט בצילום מסך. בדיקה ידנית בלינוקס או במק: מצב יד, לחיצה וגרירה, ולוודא שמופיע אגרוף.
