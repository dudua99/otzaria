## מה השתנה
בקובץ `test/pdf_book/pdf_book_bloc_test.dart` חוזקה בדיקה חלשה אחת. לא נגעתי בקוד ייצור.

נבדקה כל הקובץ (80 בדיקות): 79 נשארו כמות שהן, 1 חוזקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0fba8dc02 | `test/pdf_book/pdf_book_bloc_test.dart:287` — "DocumentReady עם outline שומר outline במצב" | `PdfBookBloc` מטפל ב-`DocumentReady` (`lib/pdf_book/bloc/pdf_book_bloc.dart:359`); השדה `PdfBookLoaded.outline` משתתף בשוויון המצב (`_outlineNodeSignature` ב-`pdf_book_state.dart`), ומכאן בבנייה מחדש. תוכן העניינים בסרגל עצמו נקרא מ-`tab.outline` | הקלט היה `outline: const []` והטענה `expect(s.outline, isNotNull)` — לא מבחינה בין שמירת הרשימה לבין החלפתה ברשימה ריקה | אין (שאר בדיקות `DocumentReady` בודקות totalPages ו-isLoading) | הקלט הוא עכשיו outline עם צומת אחד; הטענה: `same(_outline)` וכותרת הצומת 'פרק א'. מוטציה: `outline: event.outline?.take(0).toList()` בשורה 359 — הבדיקה הישנה עוברת (80 עברו), החדשה נכשלת |

## בדיקות
- `test/pdf_book/pdf_book_bloc_test.dart` על base: 80 עברו, 0 נכשלו, 0 דולגו. על הענף: 80 עברו, 0 נכשלו, 0 דולגו (לא הוסרה אף בדיקה).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- שינוי בבדיקה אחת בלבד, ללא הסרה — אין שורת קוד שכיסויה יורד.
- QA בלתי תלוי:
  - המוטציה שוחזרה ב-`lib/pdf_book/bloc/pdf_book_bloc.dart:359`: ‏`outline: event.outline?.take(0).toList()`. עם הבדיקה הישנה 80 עברו ו-0 נכשלו. עם החדשה 79 עברו ונכשלה רק "DocumentReady עם outline שומר outline במצב".
  - אין בדיקה מקבילה ב-`test/` שבודקת את התוכן של outline אחרי `DocumentReady` (חיפשתי ב-`git grep`). הקובץ לא מופיע ב-notes/testaudit-openprs.txt, ואין בבדיקה תגית issue. הענף נקי מול upstream/dev העדכני.
  - תיקון בטבלה: בגרסה הקודמת נכתב שתוכן הסרגל נבנה מהמצב. בפועל `pdf_book_screen.dart:950,993` קוראים את `widget.tab.outline.value`, ואף view לא קורא את `PdfBookLoaded.outline`. השדה משמש רק בשוויון המצב, ושם הוא נבדק.

<!-- SUITE -->
