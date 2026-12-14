## מה נבדק
סקירת בדיקות אזור ta10 (personal_notes, tabs, app_report, reports, update, android_update, shamor_zachor, user_content_import, services, work_status). באצווה זו: `test/tabs/models/` — קובץ אחד שנסרק לעומק: `docx_book_wrap_test.dart` (3 בדיקות). פסק דין: KEEP ×2, FIX-WEAK ×1.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | dbfa72421, 82a37d78e | test/tabs/models/docx_book_wrap_test.dart:76, "כאשר fileType של DocxBook ריק, נופלים לברירת מחדל docx" | `ConvertibleDocumentBook.toTextBook` (lib/models/books.dart:593, `fileType: fileType ?? fallbackFileType`), נקרא מ-`OpenedTab.fromBook` (lib/tabs/models/tab.dart) | השם מבטיח fileType ריק, אבל הבדיקה בנתה `DocxBook` בלי `fileType`, כלומר עם ברירת המחדל `'docx'` של הבנאי — ה-fallback לא הופעל, והקביעה `fileType == 'docx'` חזרה על הבדיקה הראשונה בקובץ | אין בדיקה שמכסה את ה-fallback (נבדקו כל הבדיקות שקוראות ל-`toTextBook`, כולל test/utils/file/format_registry_consistency_test.dart:112) | חיזוק: הקלט הוא עכשיו `fileType: null` מפורש, ונוספה קביעה ש-`docx.fileType` אכן null לפני העטיפה. מוטציה: `fileType: fileType ?? fallbackFileType` → `fileType: fileType` — הבדיקה הישנה עוברת, החדשה נכשלת (Expected `'docx'`, Actual `null`). |

הערה: קומיט dbfa72421 הסיר תחילה את הבדיקה ככפילות; בבדיקת QA התברר שזה מקרה "שם מול קלט" (השם מבטיח fallback שקיים בקוד) — עם המוטציה הנ"ל כל 641 הבדיקות הרלוונטיות (test/tabs/models/ וכל קובצי הבדיקה שקוראים ל-`toTextBook`) עברו בלי הבדיקה הזו. לכן קומיט 82a37d78e מחזיר אותה בצורה מחוזקת. השינוי הנטו של ה-PR הוא חיזוק הבדיקה בלבד.
בנוסף `dart format` הוסיף שורה ריקה בין ה-imports של הקובץ (הקובץ ב-dev לא עבר את ה-format של Flutter 3.50.1).

## קוד מת (לא שונה ב-PR הזה)
אין.

## בדיקות
- test/tabs/models/ על base (upstream/dev): ‎+278 עוברות, 0 נכשלות. על הענף: ‎+278 עוברות, 0 נכשלות (לא הוסרה בדיקה; אחת חוזקה).
- מוטציה ב-lib (הוחזרה אחרי הבדיקה): הבדיקה מ-dev עוברת, הבדיקה מהענף נכשלת.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- `git diff --stat upstream/dev...HEAD`: קובץ אחד תחת test/ (‎+6/‎-5), לא ברשימת notes/testaudit-openprs.txt; אין תגיות issue בשורות שהשתנו. `git merge-tree` מול upstream/dev נקי.

<!-- SUITE -->
