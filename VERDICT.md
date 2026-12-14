NOT READY
NEEDS REPORT: דגימה של ה-raster thread (flutter::Rasterizer / ANGLE / D3D) בזמן ש-PollOnce ממתין ב-OnWindowSizeChanged. בנוסף: האם החתימה הזו (PollOnce + OnWindowSizeChanged + NtUserMoveWindow) חוזרת בדוחות אחרים על מחשב בלי לחץ זיכרון (עומס < 60%, working set ≈ private).
מה כבר תוקן: PR #7134 (b36267023, מוזג 11.12, Refs #7122) תיקן את השגיאה שב-errors.txt של הדוח: 'Invalid argument(s): 60.0' מ-double.clamp ב-_PdfHorizontalScrollbarState.build בזמן שינוי גודל החלון. ב-dev ‏77c9108aa הקוד מוגבל ב-math.min(thumbMinSize, track) (lib/pdf_book/view/pdf_scrollbar.dart:295-298), ויש בדיקות ב-test/pdf_book/pdf_scrollbar_test.dart.
מה נשאר: התקיעה עצמה (7 שניות). בדגימה של ה-thread הראשי יש רק מנוע ומערכת, בלי אף פריים Dart. ‏OnWindowSizeChanged ממתין בלולאת ההודעות לפריים בגודל החדש. ה-thread הראשי פנוי, וה-raster thread לא נדגם.
ב-PR #7134 עצמו כתוב שהוא לא פותר את התקיעה. הטריאז' סיווג אותה כחיצונית (מחשב 5.8GB, עומס 72–88%, זיכרון פנוי 0.7–1.6GB), כמו #6870.
לפי כלל "בלי לנחש": אין בקוד שלנו נקודה שאפשר לקשור לתקיעה בלי דגימת raster. לא כתבתי קוד, ואין ענף ואין PR.
הצעה: לסגור את #7122 כחיצוני, עם הפניה ל-#7134 על החלק שתוקן (נוסח ב-COMMENT.md), או להשאיר פתוח עד שתגיע דגימת raster.
