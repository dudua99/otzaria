READY
QA בלתי תלוי של prbody/speed41-fix. ענף perf/calendar-3112 @ ad8b95165, ללא commit של QA (לא נמצא מה לתקן).
כותרת ה-PR: ביצועים: לוח השנה לא נבנה מחדש בכל פריים כשהחלונית בצד נפתחת
Refs #1692 (תיקון ביצועים חלקי).
כשל על הבסיס: בדיקת הספירה נכשלת על dev ‏b9993cfda (42 במקום 0) ועוברת בענף.
סקירת הקוד:
- LayoutBuilder + Center + ConstrainedBox הוחלפו ב-CustomSingleChildLayout.
- אילוצי הילד זהים: ‏loosen ו-maxWidth לפי אותו כלל.
- הגודל הוא biggest, כמו Center באילוצים חסומים. המיקום במרכז.
- בשני ההורים האילוצים תמיד חסומים: Expanded בתוך Row או Column של AdaptiveSidePane, או Stack במצב צף, ו-Expanded בתוך Column בפריסה הצרה. לכן אין סיכון של גודל אינסופי.
- intrinsic size של CustomSingleChildLayout שונה מזה של Center, אבל אף אב לא מבקש אותו.
- אף רכיב בפנים לא השתמש ב-constraints של ה-LayoutBuilder החיצוני מלבד הרוחב. ה-LayoutBuilder הפנימי (גודל הגופן) עדיין מתעדכן.
מה שהמשתמש רואה לא השתנה:
- השוואת פריסה מלאה בין dev לענף: מיקום וגודל של כל תא יום ושל כל טקסט בלוח.
- 12 גדלי חלון (כולל מעבר הסף של הפריסה הצרה), 30 פריימים של 16ms ומצב סופי בכל גודל, RTL ו-LTR.
- התוצאה: 56,323 שורות זהות בייט לבייט בכל כיוון.
בדיקות (71 קבצים, test/tools/calendar ו-personal_tools_responsive_test, ‏-j 1): בענף 1,063 עברו / 12 דולגו / 0 נכשלו. ב-dev עם קובץ הבדיקות של הענף ‏1,062 / 12 / 1 (בדיקת הספירה).
analyze ו-format נקיים; ui_lint: 0 חדשות; baseline.json ו-pubspec.lock לא שונו.
merge-tree מול dev ‏b9993cfda: נקי. מול 75 ה-PRs הפתוחים: 0 התנגשויות חדשות, ואף אחד מהם לא נוגע ב-calendar_main_panel.dart.
לא נמדד באפליקציה האמיתית (Xvfb). ספירת הבנייה דטרמיניסטית והפריסה זהה, ולכן אין צורך בבדיקה חזותית מקומית.
אין הגדרה חדשה.
