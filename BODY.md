## פיצול קבצים ארוכים — split34

העברת קוד בלבד, בלי שינוי התנהגות. כל commit מעביר חלק אחד לקובץ משלו.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/attached_libraries/view/attached_libraries_panel.dart` | 823 | 557 | `attached_library_tile.dart` | 277 | שורה אחת של מסד ספרים אישי בכרטיס "מסדי ספרים אישיים" |
| `lib/tools/calendar/repository/google_calendar_repository.dart` | 867 | 732 | `google_calendar_events_merger.dart` | 137 | מיזוג האירועים שהגיעו מיומן גוגל אל הרשימה הקיימת |

שינויי שם: `_AttachedLibraryTile` → `AttachedLibraryTile` (וגם `super.key`, כפי שכלל הקוד דורש מווידג'ט ציבורי), `_GoogleEventsMerger` → `GoogleEventsMerger`, `_GoogleEventMapper` → `GoogleEventMapper`.

## בדיקות
- `split_check.py`: לא חסר קוד. ההבדלים היחידים הם שינויי השם ו-`super.key`. מספר השמות ברמה העליונה זהה (12).
- מספר ההפניות לכל שם שהועבר זהה לפני ואחרי.
- `flutter analyze` על כל הפרויקט נקי, `dart format` נקי, ui_lint בלי הפרות חדשות.
- `flutter test`: 2,300 קבצי בדיקה רצו גם בענף וגם ב-dev. אותם 20 כשלונות בשניהם, כולם בדיקות הרשאה שנכשלות בהרצה כ-root. 89 קבצי הבדיקות של המסדים האישיים ושל לוח השנה עוברים.
- האפליקציה עולה ב-Linux (Xvfb), ומסך ההגדרות עם כרטיס המסדים האישיים נפתח בלי שגיאות.

<!-- SUITE -->
