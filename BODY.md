## מה השתנה
שינוי אחד בקובץ `test/text_book/view/combined_view/combined_book_screen_test.dart`:
- הוסרו 4 בדיקות שחוזרות בדיוק על קלט וציפייה של בדיקות קיימות.
- חוזקה בדיקה אחת שהקלט שלה לא תאם את שמה.

לא שונה קוד מחוץ ל-`test/`.

בתיקייה `test/text_book/view/combined_view/` נקראו במלואם 19 קבצים, כ-196 הגדרות בדיקה (בלי לספור את הלולאות שמכפילות אותן). כל בדיקה הושוותה לשאר הבדיקות של אותו קוד, גם בקבצים אחרים.
- נשארו בלי שינוי: 191.
- הוסרו, כי הן כפילות: 4.
- חוזקה: 1.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת או לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b6f35826b | `combined_book_screen_test.dart:1223` 'מחזירה true כשאזור חיצוני מקבל בעלות ויש לנו בחירה משלנו לנקות' | `shouldClearSelectionOnExternalChange` (`selection_sync_controller.dart:64`) — 4 קוראים: `combined_book_screen.dart:1433`, `commentary_list_base.dart:1547`, `simple_text_viewer.dart:1635`, `links_list_view.dart:421` | אותו קלט בדיוק (בעלים אחר, יש בחירה משלנו) ואותה ציפייה (`isTrue`) כמו הבדיקה שאחריה, שמסומנת issue #674. | `combined_book_screen_test.dart:1236` (issue #674) | הוסרה, כי היא כפילות. הבדיקה עם תגית ה-issue נשארה. |
| 2 | b6f35826b | `combined_book_screen_test.dart:1492` '"פתח מפרשים" מוצגת כשהחלונית פתוחה על טאב הקישורים' | `shouldShowOpenCommentatorsPaneEntry` (`commentators_menu.dart:15`) — תפריט ההקשר בקורא הרגיל, בצורת הדף וב-PDF | אותו קלט (`true, false, false`) ואותה ציפייה (`isTrue`) כמו הציפייה הראשונה בבדיקה המקבילה. | `text_book/utils/commentators_context_menu_test.dart:790` 'פתיחת החלונית דורשת מפרשים נבחרים ולשונית מפרשים לא פעילה' | הוסרה, כי היא כפילות. |
| 3 | b6f35826b | `combined_book_screen_test.dart:1503` '"פתח קישורים" מוצגת כשהחלונית פתוחה על טאב המפרשים' | `shouldShowOpenLinksPaneEntry` (`commentators_menu.dart:215`) — `combined_book_screen.dart:1787`, `simple_text_viewer.dart:2328`, `pdf_book_screen.dart:1173` | אותה קריאה בדיוק (`hasLinks: true, isLinksTabActive: false`) ואותה ציפייה כמו בבדיקה המקבילה באותו קובץ. | `combined_book_screen_test.dart:1148` 'מחזירה true כשיש קישורים וטאב הקישורים אינו פעיל' | הוסרה, כי היא כפילות. |
| 4 | b6f35826b | `combined_book_screen_test.dart:1513` '"פתח מפרשים" מסתתרת כשאין מפרשים נבחרים אפילו אם זמינים בספר' | `shouldShowOpenCommentatorsPaneEntry` (כמו בשורה 2) | אותו קלט (`false, false, false`) ואותה ציפייה (`isFalse`) כמו הציפייה השנייה בבדיקה המקבילה. | `commentators_context_menu_test.dart:790` | הוסרה, כי היא כפילות. נמחקה איתה גם הקבוצה 'תרחישים חוצי-טאב בחלונית הצד', שנשארה ריקה. |
| 5 | 1af56ccd6 | `combined_book_screen_test.dart:2014` 'לא משנה טקסט כשכל ההעדפות מאפשרות הצגה מלאה' | `applyTextDisplayProfile` (11 קריאות בקוד מלבד העטיפה, למשל העתקה, ייצוא והדפסה), דרך העטיפה `applyDisplayTextPreferences` | השם מבטיח שאף העדפה אינה משנה את הטקסט. אבל הקלט הכיל רק ניקוד, כך שהבדיקה הייתה זהה ל-'שומר ניקוד כשהניקוד מוצג' (:1940). | :1940, ובו רק ניקוד | חוזקה: הקלט כולל עכשיו ניקוד, טעם, פיסוק, שם הוי"ה וסמן הערה, והטקסט צריך לחזור כמות שהוא. נבדקו 3 מוטציות ב-`text_display_transforms.dart`. בכל אחת הבדיקה הישנה עוברת והחדשה נכשלת: `if (profile.replaceHolyNames)` ← `if (true)`; `if (profile.removePunctuation)` ← `if (true)`; הסרת סמני הערות תמיד. |

מספרי השורות בטבלה הם לפי dev.

**הוכחת ההסרות:** נבדקו 6 מוטציות, וכל אחת מהן נכשלת גם בבדיקות שנשארו (`combined_book_screen_test`, `commentators_context_menu_test`, `pdf_book_screen_test`), וגם בבדיקה שהוסרה ונוגעת לאותו קוד:
- ב-`commentators_menu.dart`:
  - בלי התנאי `hasSelectedCommentators`.
  - `false` תמיד במקום התשובה של `shouldShowOpenCommentatorsPaneEntry`.
  - `hasLinks && isLinksTabActive`.
  - `false` תמיד במקום התשובה של `shouldShowOpenLinksPaneEntry`.
- ב-`selection_sync_controller.dart`:
  - `return false` במקום `return hasOwnSelection`.
  - `!identical` במקום `identical`.

## קוד מת (לא שונה ב-PR הזה)
- `applyDisplayTextPreferences` (`combined_book_screen.dart:334`, מסומנת `@visibleForTesting`). אין לה אף קורא בקוד, והיא רק מעבירה את הקריאה ל-`applyTextDisplayProfile`. 11 הבדיקות בקבוצה 'applyDisplayTextPreferences' (`combined_book_screen_test.dart:1903`) בודקות בפועל את `applyTextDisplayProfile`, ולכן הן נשארו. אפשר להעביר אותן לקרוא ישירות ל-`applyTextDisplayProfile` ולמחוק את העטיפה.

## בדיקות
- הורצו כל 29 הקבצים בתיקייה `test/text_book/view/combined_view/`, ואיתם `test/text_book/utils/commentators_context_menu_test.dart` ו-`test/pdf_book/pdf_book_screen_test.dart`:
  - בבסיס (dev 1ac6201a7): 422 עברו, 0 נכשלו, 0 דולגו.
  - בענף: 418 עברו, 0 נכשלו, 0 דולגו.
  - ההפרש הוא בדיוק 4 הבדיקות שהוסרו.
- כיסוי (`--coverage` על אותם קבצים): 0 שורות שכוסו בבסיס ואינן מכוסות בענף. אותו מספר שורות מכוסות בבסיס ובענף:

  | קובץ | מכוסות / סה"כ |
  |---|---|
  | `commentators_menu.dart` | 67/68 |
  | `selection_sync_controller.dart` | 17/23 |
  | `text_display_transforms.dart` | 10/10 |
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ ששונה: נקיים.
- אף תגית issue לא הוסרה. #674 נשארה בבדיקה המקבילה.

<!-- SUITE -->
