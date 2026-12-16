## מה השתנה
בדיקות של הערות אישיות (`test/personal_notes/`), ארבעה קבצים, ללא שינוי בקוד היישום:
- `personal_note_editor_keyboard_fit_test.dart` — בדיקה אחת חוזקה (+ קומיט פורמט נפרד של `dart format` לשורות import שלא היו מפורמטות ב-dev).
- `widgets/personal_notes_sidebar_visible_lines_test.dart` — הוסרה בדיקה כפולה אחת.
- `personal_notes_word_export_test.dart` — הוסרה בדיקה כפולה אחת.
- `personal_note_editor_test.dart` — שתי בדיקות זהות אוחדו ללולאה אחת (שמות הבדיקות וכל ההנחות נשמרו).

נקראו במלואן גם `bloc/personal_notes_storage_sync_test.dart` (הבדיקה "הודעה שמגיעה אחרי סגירת ה-bloc אינה זורקת" נשארה: הסרת `_changesSubscription.cancel()` מ-`close()` מפילה אותה ב-`Bad state: Cannot add new events after calling close`; ה-`expect(bloc.isClosed, isTrue)` שבה קישוטי, אבל הבדיקה עצמה אמיתית).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | e957ee7dd | personal_note_editor_keyboard_fit_test.dart:259 "Escape בכותרת עם מקלדת פתוחה סוגר בלי לשנות הערה" | `PersonalNoteEditorDialog` — טיפול ב-Escape (`_handleCancel`). נפתח מ-create_personal_note.dart:71, personal_notes_screen.dart:1698/1760, personal_notes_sidebar.dart:954 | השם מבטיח "בלי לשנות הערה", אבל הבדיקה בדקה רק שהחלון נסגר (`findsNothing`). Escape ששומר במקום לבטל גם סוגר את החלון — והבדיקה עברה | widgets/personal_note_editor_dialog_keyboard_test.dart:206 "Escape מהכותרת מבטל" — בודקת שאין תוצאה אבל לא שהחלון נסגר, ובלי מקלדת פתוחה ופוקוס על "שמור" | חוזקה: הבדיקה קולטת `onSave` ומוודאת `saved == null`. מוטציה: personal_note_editor_dialog.dart:254 `_handleCancel()` → `_submit()` — הישנה עוברת, החדשה נכשלת (`Expected: null, Actual: PersonalNoteEditorResult`) |
| 2 | 79413640c | widgets/personal_notes_sidebar_visible_lines_test.dart:74 "טעינת ההערות נשארת לפני העדכון המקומי של השורות" | `PersonalNotesSidebar.initState` (`_loadTarget` + `_syncVisibleLines`). בשימוש ב-tabbed_commentary_panel.dart:285 וב-pdf_commentary_panel.dart:2209 | העדכון המקומי של השורות הוא `ValueNotifier` פנימי ואינו עובר דרך ה-BLoC, כך שהסדר שבשם אינו נראה לשום בדיקה: היפוך `_loadTarget()`/`_syncVisibleLines()` ב-initState לא הפיל אף בדיקה, גם לא את זו. מה שהיא כן בודקת: `indexWhere(LoadPersonalNotes) >= 0` ו-`visibleLineUpdates isEmpty` — שניהם כבר נבדקים | אותו קובץ :55 "בהרכבה השורות הגלויות אינן נכתבות ל-BLoC הגלובלי" (אותו קלט, אותה הנחה); טעינה בהרכבה — widgets/personal_notes_sidebar_linkable_notes_test.dart (4 בדיקות) | הוסרה. מוטציות על מה שנשאר: הסרת `_loadTarget()` מ-initState — 4 בדיקות ב-linkable_notes נכשלות; שליחת `UpdateVisibleLines` מתוך `_setVisibleLines` — 4 בדיקות בקובץ נכשלות |
| 3 | 7d675c472 | personal_notes_word_export_test.dart:400 "הטקסט שסומן נפתח מודגש עם נקודה בסוף" | `PersonalNotesImportExportService.buildWordExportBlocks` — משתמש יחיד: personal_notes_screen.dart:921 (ייצוא ל-Word) | אותו מסלול (עוגן לא ריק → `<b>עוגן.</b> גוף`) ואותה צורת הנחה מדויקת כמו :382, שגם גוברת על כותרת מתחרה; המקרה היחיד שונה בקלט — כותרת null — מכוסה ב-:418 וב-:435 | אותו קובץ :382 "בחירת המילים עדיפה על כותרת התצוגה"; :418, :435 | הוסרה. מוטציות ב-personal_notes_import_export_service.dart על מה שנשאר: בלי `<b>` — 7 נכשלות; בלי נקודה — 7; `displayTitle!` — 22; התעלמות מהעוגן — 3 |
| 4 | 204405e6a | personal_note_editor_test.dart:178 "כפתור bold פועל גם כ-toggle ומסיר עיצוב קיים" + :219 "כפתור קו חוצה פועל גם כ-toggle ומסיר עיצוב קיים" | סרגל העיצוב של `PersonalNoteEditorBody` — בשימוש ב-personal_note_editor_dialog.dart:323 וב-inline_note_editor.dart:418 | שתי העתקות זהות של כ-40 שורות שנבדלות רק באייקון ובמאפיין Quill | אין | אוחדו ללולאה על (שם, אייקון, מאפיין). שני השמות, הקלט וארבע ההנחות נשמרו; 16 בדיקות בקובץ לפני ואחרי |

## קוד מת (לא שונה ב-PR הזה)
- `UpdateVisibleLines` (personal_notes_event.dart:207) וה-handler `_onUpdateVisibleLines` (personal_notes_bloc.dart:29, :319): `git grep 'UpdateVisibleLines(' lib` — אין אף מקום שיוצר את האירוע; החלונית שומרת את השורות הגלויות מקומית. נבדק ב-test/personal_notes/bloc/personal_notes_visible_filter_test.dart, ובקובץ visible_lines רק כדי לוודא שהוא *לא* נשלח.

## בדיקות
- `test/personal_notes` כולה (`tool/flutter_test_in_ram.sh --coverage`): בסיס upstream/dev c9c41a09b — 982 עברו, 2 דולגו, 0 נכשלו; ענף — 980 עברו, 2 דולגו, 0 נכשלו. ההפרש = שתי הבדיקות שהוסרו.
- כיסוי (`coverage/lcov.info`, בסיס מול ענף): אף שורת lib שכוסתה בבסיס לא אבדה (רק רעש: +1 שורה ב-database.dart ו-docx_cache.dart).
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על ארבעת הקבצים: נקי.
- שינוי רק תחת `test/`; אין תגיות issue בשורות שהוסרו.
<!-- SUITE -->
