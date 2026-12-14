# #7261 (Alt+חץ, ההדגשה נעלמת): לא מוכן, לא שוחזר על dev

## מה נבדק באפליקציה האמיתית

- build של Linux מ-upstream/dev ‏24756171f, על Xvfb, עם ספרייה v41 (v41-20261126162443, ה-sha256 אומתו), חלון 1536x864, ממשק בעברית.
- בדיקת probe מקומית (לא נדחפה) פתחה ספר והפעילה את הניווט בדיוק כמו הקיצור הגלובלי: `navNextSegmentNotifier.value++` / `navPreviousSegmentNotifier.value++`, ב-keyboard_shortcuts.dart.
- בתרחיש הראשון נשלחו גם מקשי Alt+↓ אמיתיים, עם אותה תוצאה.
- בכל שלב נרשמו `selectedIndex`, המיקום הנמדד, וה-`SelectionGutterPainter` שעל המסך. נרשם גם כל שינוי בחירה בזרם ה-bloc, כדי לתפוס גם ביטול רגעי.

המצב אחרי שהניווט נחת (gutter = הפס בשוליים, בפיקסלים מראש החלון):

```
    [A side slow down] settled: split=true sel=23 top=23 vis=[23, 24, 25, 26, 27, 28] bars=gutter@94-136
    [B side rapid down] settled: split=true sel=28 top=28 vis=[28, 29, 30, 31, 32, 33] bars=gutter@94-136
    [C side slow up] settled: split=true sel=37 top=37 vis=[37, 38, 39, 40, 41, 42] bars=gutter@94-136
    [D side rapid up] settled: split=true sel=32 top=32 vis=[32, 33, 34, 35, 36, 37] bars=gutter@94-136
    [E side preselected down] settled: split=true sel=24 top=24 vis=[24, 25, 26, 27, 28, 29] bars=gutter@94-136
    [F below slow down] settled: split=false sel=23 top=23 vis=[23, 24, 25, 26, 27, 28] bars=gutter@94-136
    [G below rapid down] settled: split=false sel=28 top=29 vis=[29, 30, 31, 32, 33, 34] bars=gutter@94-136
    [H side long paragraphs] settled: split=true sel=6 top=6 vis=[6, 7, 8, 9, 10, 11] bars=gutter@94-174
```

בזרם ה-bloc אין אף `selectedIndex=null` בשום תרחיש (מקרא: A/B ‏↓ בצד לאט/מהר, C/D ‏↑ בצד לאט/מהר, E קטע שנבחר מראש, F/G מתחת לאט/מהר, H מסילת ישרים).

## מה כן נמצא בקוד (הקשחה אופציונלית)

ב-`_onScroll` (‏combined_book_screen.dart) יש מרוץ סמוי. `_scrollByLines` שולח `UpdateSelectedIndex(target)`, ומיד `scrollToLine` מפרסם `ReadingPosition.target(target)` עם `visibleLines=[target]`. `_onScroll` רץ על הפרסום הזה לפני שהבחירה החדשה הגיעה ל-state. אם הבחירה הקודמת לא ב-`visibleIndices` וגם לא ב-`[target]`, הוא מבטל אותה.

באפליקציה האמיתית `visibleIndices` של ה-bloc עדיין מכיל את הבחירה הקודמת, ולכן זה לא קורה. בבדיקת ווידג'ט עם bloc שלא מעדכן `visibleIndices`, זה כן קורה (`Expected: <2> Actual: <null>`).

הענף `fix/alt-arrow-keeps-selection-7261` @ d97f97b8c מתעלם ב-`_onScroll` מ-`isTarget`, כמו שה-bloc כבר עושה. זה שלוש שורות, עם בדיקה. בענף 1009 בדיקות עברו ו-0 נכשלו. ב-dev עם הבדיקה: 1008 עברו ו-1 נכשלה.

זה לא תיקון של מה שהמדווח ראה, כי אין לו שינוי נראה על dev.

## מה צריך כדי להמשיך

- את ה-build של המדווח (תאריך או sha של ה-nightly ‏0.9.98+99803, מהאבחון של דוח האפליקציה). השערה לבדיקה, לא קביעה: אם ה-build מלפני 24.11, הבעיה תוקנה ב-01ac31048 (#5904, ביטול בחירה ב-Alt+↑ במפרשים בצד).
- צעדים מדויקים מהמדווח: ספר, תצוגה, האם לחץ קודם על קטע, האם הפס נעלם מיד או אחרי גלילה.

סעיף 1 (חיצים בלי Alt) והבקשה להדגשה אחידה הם עדיין החלטה של המתחזקים, כמו שכתוב ב-7261s14. #7314 הוא נושא נפרד.
