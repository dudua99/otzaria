## מה השתנה
בתיקייה `test/text_book/view/page_shape/` הוסרו 2 בדיקות. כל אחת מהן חוזרת על קלט וציפייה שבדיקה אחרת כבר בודקת, באותו קלט או בקלט חזק יותר:
- אחת ב-`default_commentators_map_test.dart`.
- אחת ב-`simple_text_viewer_test.dart`.

לא שונה קוד מחוץ ל-`test/`.

בתיקייה נקראו במלואם 23 קבצים, כ-198 הגדרות בדיקה (בלי לספור את הלולאות שמכפילות אותן). כל בדיקה הושוותה לשאר הבדיקות של אותו קוד, גם בקבצים אחרים.
- נשארו בלי שינוי: 196.
- הוסרו, כי הן כפילות: 2.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 4d405c14d | `default_commentators_map_test.dart:319` 'בחירה שמורה לא-ריקה גוברת — לא מחילים ברירת מחדל (null)' | `DefaultCommentators.resolveAutoSelection` (`default_commentators.dart:237`) — `pdf_book_screen.dart:3856`, `pdf_commentators_tab_screen.dart:679` | לפונקציה תנאי יחיד לבחירה שמורה: `if (savedSelection != null) return null`. הבדיקה המקבילה עוברת באותו תנאי עם בחירה שמורה לא-ריקה, ובנוסף מגדירה מפרשים לקטגוריה. בלי התנאי, הגדרת הקטגוריה הייתה מחזירה תוצאה, ולכן הקלט שלה חזק יותר. | `default_commentators_map_test.dart:246` 'בחירה שמורה פר-ספר גוברת על קביעת הקטגוריה' | הוסרה, כי היא כפילות. נבדקו 2 מוטציות ב-`:242`, וכל אחת נכשלת גם בבדיקה שנשארה: `&& savedSelection.isEmpty`, ו-`return savedSelection`. |
| 2 | 8caefa6d0 | `simple_text_viewer_test.dart:1932` 'Shift לחוץ — הניווט מוותר כדי לאפשר הרחבת בחירה (Shift+חץ)' | `shouldHandlePageShapeNavigationKeyEvent` (`simple_text_viewer.dart:143`) — ניווט המקלדת בצורת הדף (`:2051`) | יש בה שתי ציפיות, ושתיהן כבר נבדקות באותו קלט בדיוק. (א) KeyDown של חץ-למטה בלי Shift מחזיר true, כמו הציפייה הראשונה של :1899. (ב) אותו אירוע עם Shift מחזיר false, כמו 'Shift+חץ — עדיין חסום' ב-:1952. | `simple_text_viewer_test.dart:1899` 'אירועי החזקה של מקש מוכרים לצורך גלילה רציפה'; `:1952` 'Shift+Space מורשה לעבור כדי לאפשר גלילה אחורה' | הוסרה, כי היא כפילות. נבדקו 2 מוטציות, וכל אחת נכשלת גם בבדיקות שנשארו: `:147` `if (false && …)`; `:150` מחזיר true רק ל-`KeyRepeatEvent`. |

מספרי השורות בטבלה הם לפי dev.

**נבדקו ונשארו:**
- 'Ctrl+C ממפרש ממשיך לעבוד אחרי לחיצה ימנית על הבחירה' (`simple_text_viewer_copy_after_right_click_test.dart`) חופפת לגרסת `null/shared` של `simple_text_viewer_dynamic_copy_test.dart`. מוטציה ב-`_isWithinSecondaryTapWindow` לא הכשילה אף אחת מהן, ולכן אין הוכחה שהן כפולות. שתיהן נשארו.
- 'Shift+חץ אחרי גרירה במפרש משנה את בחירת המפרש' (issue #2367) מופיעה פעמיים, בשתי שכבות שונות: ב-`simple_text_viewer_test.dart`, ברמת הקורא, וב-`page_shape_commentary_shift_arrow_test.dart`, ברמת המסך, דרך ניתוב המקשים של `PageShapeScreen`. שתיהן נשארו.

## בדיקות
- `flutter test test/text_book/view/page_shape/` (44 קבצים):
  - בבסיס (dev 1ac6201a7): 387 עברו, 0 נכשלו, 0 דולגו.
  - בענף: 385 עברו, 0 נכשלו, 0 דולגו.
  - ההפרש הוא בדיוק 2 הבדיקות שהוסרו.
- כיסוי (`--coverage test/text_book/view/page_shape/`): 0 שורות שכוסו בבסיס ואינן מכוסות בענף. אותו מספר שורות מכוסות בבסיס ובענף:

  | קובץ | מכוסות / סה"כ |
  |---|---|
  | `default_commentators.dart` | 38/102 |
  | `page_shape/simple_text_viewer.dart` | 1557/1956 |
  | `page_shape_default_commentators.dart` | 34/34 |
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקיים.
- אף תגית issue לא הוסרה.

<!-- SUITE -->
