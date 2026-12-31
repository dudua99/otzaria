READY
QA עצמאי ל-split34. ענף refactor/split34 @ 9cc309d042 (בסיס 7c7efc06c). לא נוספו commits.
כותרת: פיצול: שורת המסד האישי ומיזוג אירועי גוגל עוברים לקבצים משלהם (העברה בלבד). אין issue: בלי Fixes/Refs.
1. split_check.py 7c7efc06c HEAD: ‏MISSING 9 / ADDED 10. כולם שינויי השם (_AttachedLibraryTile, _GoogleEventsMerger, _GoogleEventMapper) ועוד super.key. שמות ברמה העליונה 12 → 12. בדיקה משלי: אחרי החלפת השמות, השורות שנמחקו בכל commit זהות לשורות שנוספו, באותו סדר. ההבדל היחיד הוא import ו-super.key.
2. הפניות ב-lib+test: ‏3→3, ‏4→4, ‏2→2. ‏_AttachedLibraryTile של app_info_dialog.dart היא מחלקה אחרת, ולא נגעו בה.
3. flutter analyze על כל הפרויקט: אין בעיות. dart format על 4 הקבצים: אין שינוי. ui_lint --check: 0 חדשות, בענף וב-dev. אין רשומה של הקבצים ב-baseline.json.
4. הבדיקות: לא הרצתי את כל 3,101 הקבצים. הרצתי את כל מה שהשינוי יכול להשפיע עליו:
   - 1,120 קבצי בדיקה שמייבאים את 4 הקבצים, גם בעקיפין (גרף import/export/part): בענף 16,574 עוברות / 42 מדולגות / 13 נכשלות, ב-dev ‏16,574 / 42 / 13. אותן 13 בדיקות, כולן בדיקות הרשאה שנכשלות כשרצים כ-root.
   - 209 קבצים נוספים שקוראים קוד מקור כטקסט (lib/, ui_lint, readAsStringSync): בענף 3,423 / 184 / 5, ב-dev אותו דבר ואותן 5 בדיקות.
   - 1,772 הקבצים שנשארו לא מייבאים את הקוד שהשתנה ולא קוראים אותו, ולכן הם מריצים אותה תוכנית בדיוק בשני הצדדים. בנוסף, הכותב השווה 2,300 קבצים וקיבל אותן תוצאות.
5. Xvfb: בנייה אמיתית ל-Linux (flutter test -d linux, בדיקה זמנית שלא נדחפה). האפליקציה עלתה, LibrarySettingsTab הציג את AttachedLibrariesPanel, ו-CalendarWidget נפתח עם ה-CalendarCubit של האפליקציה. לא היה אף FLUTTER ERROR. אחרי סוף הבדיקה הופיעה בלוג השגיאה [LibraryChanges] "No element" מ-main_window_screen._tourFinished, כי ה-stream נסגר בסיום. הקוד הזה לא שייך לשינוי.
6. אין import חדש במסלול של main.dart: הקבצים החדשים מיובאים רק מהקבצים שמהם יצאו.
קונפליקטים: merge-tree מול upstream/dev 0cb9cc1b4 נקי, ו-dev לא שינה את הקבצים מאז הבסיס. בדקתי את ה-PRs שמספרם 7500 ומעלה. רק ל-#7698 יש שינוי ב-google_calendar_repository.dart, ומול הענף הוא יוצר קונפליקט. אבל כל 5 ה-commits שלו כבר נמצאים ב-dev (git cherry: כולם "-"), ולכן זה ראש ישן של PR שכבר נכנס, לא PR פתוח שנפגע.
לא מצאתי מקרה שבו משהו נהיה גרוע יותר למשתמש. אין הגדרה חדשה. בדיקה ויזואלית מקומית לא נחוצה.
