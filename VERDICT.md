READY
QA עצמאי ל-prbody/7404r-fix. לא נוספו קומיטים.
ענף: fix/heading-underline-color-7404 @ 069dbc3d5d89908b9a25adbd5eda37f432a8bb6b, על upstream/dev a1ec75174 (זה גם הראש הנוכחי של dev; merge-tree נקי).
כותרת PR: תיקון issue #7404 — קו הקישור בצבע הקישור במקום קו שחור מתחת לכותרת מקושרת
Fixes #7404. ה-issue פתוח, ואין PR פתוח אחר עליו.
- שורש: אומת. df879a6226 (‏#6011) עוטף כותרות section-source ב-<a href>. כלל ה-CSS של <a href> קבע רק color, וב-Flutter הקו יורש את decorationColor מ-DefaultTextStyle של ערכת הנושא (onSurface). התיקון במקור ה-CSS היחיד לשני מסלולי הרינדור, ועוד שורה ב-linkStyle של המצב הרציף. 3 שורות לוגיקה, מינימלי.
- הוכחת כישלון: הבדיקה החדשה נכשלת 3/3 על dev ועוברת 3/3 על הענף.
- סוויטות -j 1 (test/widgets/smart_text וכל קובץ שמייבא את הקבצים, 75 קבצים): ענף +1176 -1, בסיס +1173 -4. ה-1 המשותף הוא קובץ עזר בלי main (test/support/issue6516_notes_marker_fixture.dart). ה-3 בבסיס הם הבדיקות החדשות.
- analyze/format נקיים, ui_lint --check תקין (0 חדשות). merge-tree מול 22 PR פתוחים: אין התנגשות חדשה.
- צילומים: qa-shots/7404-real. מדדתי בסקריפט (בלי לפתוח את התמונות) את שורה y=175, ‏x=1421–1479: לפני 59/59 ‏#201b13, אחרי 59/59 ‏#805610. זהה לדיווח. ב-BODY הקישורים לתמונות קובעו ל-SHA.
- תאום שנבדק: continuous_reading_paragraph.dart:532 (כש-linkStyle == null) עדיין יורש את צבע הקו, אבל בקוד הנוכחי linkStyle תמיד מגיע מ-ReaderParagraphRun, שתוקן. אין צורך לשנות.
- אין הגדרה חדשה. להחלטת המתחזקים (מופיע ב-BODY): אפשר גם להסיר את הקו מכותרות section-source.
- כדאי בדיקה ויזואלית מקומית בערכה כהה (קו בצבע הקישור הבהיר).
