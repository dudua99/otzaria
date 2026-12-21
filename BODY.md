## מה היה שבור
בספר שיש לו מהדורה מקבילה שאינה המהדורה המובנית, כפתור "מהדורה מקבילה" בסרגל הכלים הציג סמל PDF (#7925). דוגמה למהדורה כזו: תנ"ך כתר מהמאגר הלא רשמי. באותו זמן, תפריט המהדורות הציג לאותה מהדורה סמל ספר. בספר PDF קרה אותו דבר בכיוון ההפוך: הכפתור הציג סמל עמודת טקסט.

## הסיבה
ב-`buildParallelEditionsAction` (`lib/book_common/view/parallel_editions_action.dart`) הכפתור הראשי השתמש תמיד ב-`companionIcon`, הסמל של המהדורה המובנית. זה קרה גם בכפתור הבודד וגם בכפתור המפוצל. התיאור (tooltip) כבר התחלף לפי `isCompanion`, אבל הסמל לא. זו לא נסיגה: גם לפני האיחוד של שני הכפתורים ב-32a753c548, כל קורא השתמש בסמל המובנית לכפתור הראשי.

## התיקון
- הכפתור הבודד, הכפתור המפוצל והתפריט מקבלים את הסמל מאותה פונקציה (`iconOf`).
- המהדורה המובנית שומרת על הסמל של הקורא (PDF בקורא הטקסט, עמודת טקסט בקורא ה-PDF).
- כל מהדורה אחרת מקבלת סמל ספר, כמו בתפריט.
- התיקון במקום אחד, ולכן הוא מכסה את שני הקוראים. אין הגדרה חדשה.

## צילומים מהאפליקציה
הצילומים מהאפליקציה האמיתית: build של Linux על Xvfb, ספרייה v44, חלון 1280×800, ממשק בעברית. הספר הוא "תשובות הרמב"ם". הוא לא כולל מהדורת PDF מובנית, ונוספה לו מהדורה חיצונית אחת.

אין בסביבה הזו מיפוי של מהדורה חיצונית, ולכן רתמת הצילום הזריקה אותה דרך נקודות ההזרקה הקיימות של `ParallelEditionsService` (`builtInExternalIdsFor`, `externalBooksLoader`). אין בזה שום שינוי בקוד האפליקציה. הרתמה נמצאת ב-`qa-shots/7925-real`.

המצב אומת ביומן של עץ הווידג'טים:
- לפני: לכפתור "פתח מהדורה מקבילה" יש `icon=document_pdf`.
- אחרי: לאותו כפתור יש `icon=book_24`, ואין בסרגל אף כפתור אחר עם סמל PDF.

| לפני | אחרי |
|---|---|
| ![before](https://raw.githubusercontent.com/dudua99/otzaria/2f4f87b9f675fd861788b4cc594c8bf844a47448/before_toolbar.png) | ![after](https://raw.githubusercontent.com/dudua99/otzaria/2f4f87b9f675fd861788b4cc594c8bf844a47448/after_toolbar.png) |

Fixes #7925

## בדיקות
- **בדיקה חדשה** ב-`test/book_common/view/parallel_editions_action_test.dart`:
  - מהדורה ראשית שאינה מובנית מקבלת סמל ספר, בכפתור הבודד וגם בכפתור המפוצל (גם ב-`ActionButtonData.icon` וגם בווידג'ט עצמו).
  - כשהמהדורה המובנית ראשונה, הסמל שלה לא משתנה.

  על upstream/dev (a1ec75174) הבדיקה נכשלת: `Expected: IconData(U+0E001) / Actual: IconData(U+0F3AD)`. בענף היא עוברת.
- **הבדיקות הקשורות** (`flutter test -j 1`): `test/book_common`, `parallel_editions_service_test`, `text_book_screen_actions_test`, `user_book_versions_catalog_test`, `bar_split_button_test`, `responsive_action_bar_overflow_order_test`, `declarative_program_compiler_test`.
  - בענף: **690 עברו, 0 נכשלו**.
  - בבסיס: **689 עברו, 0 נכשלו**.
- **בדיקה חוזרת ובלתי תלויה (21.12):** 80 קובצי בדיקה שמייבאים את `text_book_screen.dart`, את `pdf_book_screen.dart` או את קוד המהדורות המקבילות (`flutter test -j 1`): בענף 874 עברו, 0 נכשלו, 0 דולגו; ב-dev עם קובץ הבדיקה החדש 873 עברו ונכשלה רק הבדיקה של #7925. (בשתי הריצות נספרה גם שגיאת טעינה של `test/pdf_book/support/pdf_reader_position_fixture.dart`, שהוא קובץ עזר בלי `main` ולא בדיקה.)
- `dart analyze` ו-`dart format` נקיים. ‏`ui_lint`: אין הפרות חדשות, ה-baseline לא השתנה.
- `git merge-tree` מול 38 ה-PR הפתוחים: אין קונפליקט חדש.

<!-- SUITE -->
