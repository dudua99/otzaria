NOT READY
ANDROID-LOCAL-CHECK: Android (API 34, emulator or device), RTL, Hebrew UI, regular and compact density. Open a PDF and go 3→5→7→9. Tap at the edges of the back button (start edge, top, bottom, next to the divider) and at the edges of its arrow: every tap must act (back / list). Do the same in a text book (reader-back-location). In this run three emulator runs booted fine, but my real-tap harness never delivered a tap (details below) — the check by real touches is still open.
ענף האפליקציה: fix/pdf-back-touch-targets-8234 @ d5fade15e1, על dev ‏1eb40eb62 (עדכני ל-01.01 07:22Z). 13 קומיטים: 10 הקומיטים של fix/pdf-back-touch-targets-re8307 ב-cherry-pick נקי, 0865514317 (תיקון השורה DafBookLayout.pairs → cover בבדיקה שלא מתקמפלת ב-dev; להשמטה אם dev יתוקן קודם), ושני קומיטים חדשים להערה השנייה של Y-PLONI.
ההערה השנייה של Y-PLONI (notes/new29.md, re8307 qa: בחירה ישנה מהרשימה מזיזה את יעד PageDown) לא נבדקה באף סבב קודם, ושוחזרה בענף: עמוד 1, בחירה ישנה של 5, ו-PageDown הגיע ל-6 (Expected 2, Actual 6).
- 10e5cda452: בדיקה שנכשלת (pdf_page_keys_test, ‏PDF אמיתי).
- d5fade15e1: התיקון. ‏_travelToLocation קבע את _lastInitiatedTargetPage לפני שה-bloc בדק את הבחירה. עכשיו הרשימה בודקת קודם ב-PdfLocationHistory.hasPreviousAt, שהיא אותה בדיקה ש-takePreviousAt עושה (+11 ‏-4 ב-lib). בספר טקסט goBackTo כבר בודק לפני כל שינוי.
Android: שלוש הרצות ב-Actions של ה-fork, על tmp/android8234: ‏53111116223, ‏53115870896, ‏53120204187. האמולטור עלה בכל ההרצות. גודל הכפתור נמדד על המכשיר, ב-Pixel 6 ‏dpr 2.625, ב-8 מצבים:
- #8307 כפי שנסגר: 67×40 ברגיל, 61×36 בקומפקטי.
- הענף: 101×48 בכל המצבים.
נגיעות אמיתיות: אפס. print של בדיקת אינטגרציה מגיע למארח רק בסוף, ולא מופיע ב-logcat. גם קובץ ב-cache דרך run-as לא נקרא, ואת הסיבה אי אפשר לראות מכאן, כי הורדת artifacts חסומה. הכלי, האבחון והצעה להמשך (flutter drive, שמזרים את הפלט בזמן אמת) נמצאים ב-wip/fix-android8234 @ c08a1e9.
tmp/android8234 לא נמחק: המחיקה נדחתה פעמיים (החיבור נסגר, remote end hung up). ה-workflow רץ רק ב-push לענף הזה, ולכן הוא לא יופעל שוב. צריך למחוק אותו ידנית.
בדיקות קשורות, 31 קבצים, -j 2: בענף 924 עוברות ו-0 נכשלות. ב-dev, על 29 קבצים: 860 עוברות, ונכשל קובץ אחד (daf_selection_actions_test לא מתקמפל ב-dev).
analyze ו-format על 19 הקבצים: נקיים. ui_lint: אין הפרות חדשות. merge-tree מול dev נקי, ומול 19 ה-PR-ים הפתוחים שנוגעים בקבצים אין התנגשות חדשה.
כותרת PR מוצעת: תיקון issue #8234 — רשימת מיקומים קודמים בכפתור החזרה של PDF. ‏Fixes #8234.
החלטות פתוחות: רוחב 101 במגע, והחלופה של לחיצה ארוכה, ב-BODY תחת "להחלטת המתחזקים". הצילומים של Linux מ-re8307s עדיין תקפים, כי שני הקומיטים החדשים אינם משנים את המראה.
