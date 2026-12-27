NOT READY
CAUSE DISPROVEN: אין קריאה כפולה של קישורי הספר בכרטיסיית המפרשים של PDF. אין מה לתקן בשורה הזו, ואין ענף.

מדידה באפליקציה האמיתית: Linux profile, ‏Xvfb, ספרייה v44, ‏upstream/dev e34af2750, ‏PDF של בראשית (114 עמודים, עם outline, נבנה ב-make-pdf.py של prbody/load-pdf-fix). התרחיש 'pdf commentary open' מ-loadpdf_test.dart, ‏2 הפעלות נפרדות, ‏3 פתיחות בכל אחת (קרה + 2 חמות).
וו מקומי (לא בענף): מחסנית לכל קריאה ל-getAllLinksForBook, ורישום initState/dispose של ה-State של הכרטיסייה.
התוצאה, בכל 6 הפתיחות:
- State אחד בלבד לכל פתיחה (COMM-INIT אחד, COMM-DISPOSE אחד). אין State שני.
- קריאה אחת של קישורי בראשית: ‏_ensureDataLoaded ‏(pdf_commentators_tab_screen.dart:555) ← TextBook.links ‏(books.dart:256). ‏"Found 149630 links".
- בפתיחה הראשונה של כל הפעלה בלבד יש קריאה נוספת ל-getAllLinksForBook, אבל של ספר אחר: "אוצר לעזי רש"י", ‏11,812 קישורים, מ-DictionaryLookupRepository._loadLaazLinksInternal ‏(:995) דרך _DictionaryLoad, פעם אחת בהפעלה (בלוק הלעז שמוצג ליד רש"י). זה התחום של PR #8314 (לעזי רש"י בעת הצורך), לא כפילות.
מקור הטעות ב-load-pdf: ‏"130,718 + 18,912 שורות" הן שתי השאילתות (קדימה + נכנסות) של קריאה אחת: ‏130,718 + 18,912 = 149,630, בדיוק מספר הקישורים של קריאה אחת. הקריאה ה"שנייה" בפתיחה הקרה הייתה של ספר הלעז.

מה נשאר (ל-LOADS, לא לשורה הזו): הקריאה האחת עצמה היא העומס, ‏900-1,850 מ"ש SQL (מדידת load-pdf, ‏normal), ‏149,630 אובייקטי Link. הכיוון: סיכום + חלונות לפי כותרת כמו בקורא (הכרטיסייה צריכה את כל רשימת המפרשים ואת הניווט החופשי, ולכן זה שינוי מבני). מומלץ לפתוח לזה שורה נפרדת אם רוצים.
ראיות: wip/fix-load-pdfct @ 89331ef (load-pdfct/trace-dev-normal.log, ‏app-log-excerpt.txt, ‏probe-trace.diff, ‏run-meas.sh, ‏loadpdf_test.dart).
PR #8319: לא נוגע בכרטיסיית המפרשים (חלון הקישורים של מסך ה-PDF), אין קשר לממצא.
