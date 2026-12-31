NOT READY
COVERED: prbody/pdf8565-fix2 (READY, 19:01Z) — ענף fix/personal-pdf-same-name-8565 @ 5a59050bf כבר מממש את אפשרות א שאושרה (shishkoM 17:57Z), ו-QA בלתי תלוי רץ עליו עכשיו (claim/qa-pdf8565, worker 00-E, heartbeat 19:25Z). לא כתבתי קוד כפול.
בדקתי שהענף מכסה את הדרישות של סעיף pdf8565b ב-notes/dec31.md:
- טקסט -> PDF: רק מאותו מדף ומאותו מקור, או מסכת בבלי מצורפת (_isOwnPdfEdition, ‏_shelfOf ב-lib/library/models/library.dart).
- מסכת בבלי מצורפת בלי מסד מזוהה לפי התיקייה (קטגוריה 'תלמוד בבלי' ישירות בשורש, או categoryPath זהה כשאין צומת), ולא לפי השם בלבד; עם מסד לפי מזהה talmud-pdf: (_isAttachedTalmudPdf).
- PDF אישי מתחבר רק דרך גרסאות.csv; כיוון PDF -> טקסט לא שונה.
- הבדיקות שהתהפכו בכוונה (f3c51645d, ‏66c64b6b0 ועוד שתיים) מפורטות ב-VERDICT/BODY של pdf8565-fix2.
המשך: ה-QA של qa-pdf8565 הוא הצעד הבא; אין צורך בשורה pdf8565b נפרדת.
