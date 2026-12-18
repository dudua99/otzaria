READY
בדיקה עצמאית של ענף test/audit-bookmarks-group-ta7-23, ראש c25a5268d (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות bookmarks: הסרת בדיקה כפולה של findSimilarGroup
ההסרה נכונה: הבדיקה שהוסרה ('findSimilarGroup מזהה קבוצה זהה', קבוצה משותפת, התאמה מלאה, היקף ברירת מחדל) מכוסה ב-:197 (התאמה מלאה לקבוצה משותפת, isVisible(null)=true) וב-:233 (היקף ברירת מחדל עם קבוצה משותפת).
4 המוטציות שבטבלה שוחזרו ב-bookmark_bloc.dart (return null; דילוג על משותפות; סף > 1.0; overlap < bestOverlap): בכל אחת bookmark_group_test בענף 13 עברו/3 נכשלו, בבסיס 13/4 — בדיוק כפי שנכתב.
מי משתמש: findSimilarGroup נקרא רק מ-save_group_bookmark_dialog.dart:78 — נכון.
test/bookmarks: בסיס 118/0/1 דולגה, ענף 117/0/1 — שוחזר. כיסוי: 0 שורות lib אבדו; bookmark_bloc.dart 154, bookmark_group.dart 36 בשניהם — שוחזר.
analyze/format נקיים; רק test/ השתנה (8-); אין תגיות issue בשורות שהוסרו; הקובץ לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
BODY.md ללא שינוי מגרסת התיקון.
