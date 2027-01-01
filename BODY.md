## מה היה שבור
כשהאפליקציה עולה עם סיור הפתיחה פעיל, ו"מה חדש בספרים" ממתין לסוף הסיור, פירוק של החלון הראשי כותב ל-errors.txt את השגיאה:
`Library changes notes: Bad state: No element`.

## איך משתמש מגיע לזה באפליקציה
- `LibraryChangesNotes.onStartup` רץ בכל עלייה, ו-`showPending` ממתין ל-`beforeAutoShow` **לפני** שהוא בודק אם יש הערות ממתינות. לכן הוא ממתין לסוף הסיור בכל עלייה עם סיור פעיל, גם כשאין הערות.
- `RestartWidget.restartApp` מפרק את החלון בלי לצאת מהתהליך. זה קורה בהחלפת מיקום הספרייה (`change_location_dialog.dart`) ובאיפוס ההגדרות (`settings_reset_flow.dart`).
- משתמש חדש בסיור הפתיחה שבוחר תיקיית ספרייה, או משתמש שמאפס הגדרות (אז הסיור מתחיל מחדש), מגיע לזה.
- בסגירה רגילה של החלון אין פירוק: התהליך יוצא ב-`exit(0)` או ב-`quitApplication`. בבדיקת libupd0101 זה נראה בפירוק של בדיקת האינטגרציה.

## הסיבה
`08ee60ca5` רשם `beforeAutoShow = _tourFinished`. ‏`_tourFinished` ממתין ל-`_tourCubit.stream.firstWhere(...)`. ב-`dispose` של החלון ה-cubit נסגר, הזרם נגמר בלי מצב מתאים, ו-`firstWhere` זורק `StateError("No element")`.

## התיקון
- `_tourFinished`: כשהזרם נסגר, ההמתנה משתחררת (`orElse`). הסיור של חלון שהתפרק כבר לא יסתיים. זה אותו דפוס שכבר נמצא באותו קובץ, ב-`_onCorruptLibraryDb`.
- `showPending`: אם ההמתנה הוחלפה בזמן שחיכה, הוא ממתין גם לחדשה. אחרי `RestartWidget` החלון החדש רושם את ההמתנה שלו, וכך הערות שממתינות לא קופצות מעל הסיור של החלון החדש. בלי השינוי הזה, ה-`orElse` לבדו היה מציג אותן מעל הסיור החדש.
- אין מצב חדש ואין הגדרה חדשה. לא נוסף try/catch.

## בדיקות
- `test/navigation/main_window_library_load_failure_test.dart`: חלון שנסגר בזמן הסיור משחרר את ההמתנה. ה-MainWindowScreen האמיתי עם סיור פעיל, ואז פירוק. על dev: `StateError: Bad state: No element`. עם התיקון: עובר.
- `test/library_update/library_changes_notes_test.dart`: ההערות ממתינות לסיור של החלון החדש. על dev ההערה מוצגת מיד. עם התיקון: רק אחרי סוף הסיור החדש.
- 133 קובצי בדיקה קשורים: כל מה שמייבא את main_window_screen, library_changes_notes או tour_cubit, וכל test/library_update ו-test/tour. הורץ עם `flutter test -j 1`.
  - dev ‏d568bacbf: 2302 עברו, 4 דולגו, 4 נכשלו.
  - הענף: 2304 עברו, 4 דולגו, 4 נכשלו.
  - 4 הכשלים זהים בשניהם: `library_update_repository_test.dart`, בדיקות של תיקייה לקריאה בלבד. הן נכשלות כי המכונה רצה כ-root, והרשאות הקבצים לא חלות עליו.
- `dart analyze` ו-`dart format` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרה חדשה, ה-baseline לא השתנה.

<!-- SUITE -->
