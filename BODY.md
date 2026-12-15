## מה השתנה
בדיקות `test/personal_notes/`: הוסרו 2 בדיקות כפולות, חוזקו 2 בדיקות חלשות. נקראו כל הבדיקות בתיקייה (כ-130 קבצים); כל השאר נשארו.

| # | קובץ:בדיקה | הקוד הנבדק — מי משתמש בו | למה | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|
| 1 | personal_note_editor_test.dart — כפתורי הגדלה/הקטנה משנים את גודל הכתב | `PersonalNoteEditorBody` (3 שימושים ב-lib) | אותו זרם ואותם ערכים (18.0 ואז 16.0) | personal_note_editor_toolbar_test.dart:290-297 | הוסרה. מוטציה `_fontSizeStep = 3` — בדיקת הסרגל נכשלת |
| 2 | personal_note_tags_editor_test.dart — לעורך יש שדה הוספת תגית נפרד | אותו ווידג'ט | רק מוצאת את השדה; הסרגל פותח, מקליד, סוגר ובודק תוכן ותגיות | personal_note_editor_toolbar_test.dart:241-269 | הוסרה. מוטציה: שינוי מפתח השדה — 8 בדיקות נכשלות |
| 3 | personal_note_content_view_test.dart — תצוגה מקדימה של Delta ארוך | `PersonalNoteContentView` (5 שימושים) | נבדק רק שאין חריגה, לא הקיצור | אין | חוזקה: נבדק שהטקסט המוצג קצר מ-200 תווים. מוטציה: `_truncateDelta` מוחלף ב-`decoded` — ישנה עוברת, חדשה נכשלת |
| 4 | note_text_utils_test.dart — קוצץ תוצאה ארוכה מ-100 תווים | `extractDisplayTextFromLine` | `lessThanOrEqualTo(100)` עובר גם בחיתוך ל-50 | אין | חוזקה: ערך מדויק. מוטציה `substring(0, 99)` — ישנה עוברת, חדשה נכשלת |

קומיטי פורמט נפרד ל-personal_note_editor_test.dart (הקובץ לא היה מפורמט).

## בדיקות
- ענף: `flutter test test/personal_notes` — 982 עברו, 2 דולגו, 0 נכשלו. בסיס צפוי: 984 (הפרש = 2 הבדיקות שהוסרו; לא הורץ בנפרד).
- dart analyze ו-dart format על הקבצים — נקיים. רק קבצי test/ שונו.
- כיסוי: לא הושווה; שתי ההסרות נבדקו במוטציה ובדיקות שנותרו נכשלות.
<!-- SUITE -->
