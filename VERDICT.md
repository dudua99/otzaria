READY
QA לענף test/audit-ta13b — ראש b4df6ddf9 (בלי קומיטים חדשים; אין צורך בתיקון).
כותרת לקטע: בדיקות semantic_search: הסרת כפילות וחיזוק בדיקות חלשות בעדכון מהכונן
התמזגות: merge-tree מול upstream/dev 8e3de824c נקי; שני הקבצים וקוד ה-lib שהם בודקים (semantic_drive_files.dart, semantic_mirror_update.dart) לא השתנו ב-dev מאז הבסיס a5ed2ae40.
הסרות (2 מתוך 2) — הוכחו במוטציה:
- "גודל ו-SHA-256 תואמים": semanticFileMatches מחזירה תמיד null → 3 בדיקות שנשארו נכשלות, ובהן בדיקת החותמת (:154).
- "ביטול באמצע החישוב" (אוחדה): ביטול שאינו נרשם ב-_hashInIsolate → 3 שנשארו נכשלות (כולל המאוחדת); ביטול שאינו נרשם ב-boundedDriveRead → ":219 stat תקוע" נכשלת. הבדיקה שהוסרה עוברת בכל אחת מהמוטציות לבד (נשענת על שני המסלולים יחד), כך שהכיסוי עבר לבדיקות ממוקדות.
חיזוקים (3 מתוך 3) — כל מוטציה שוחזרה: הישנה עוברת, החדשה נכשלת:
- תיקייה בגודל עצמה (מחיקת בדיקת הסוג), דיווח התקדמות מצטבר (port.send(chunk.length)), התקדמות האימות במסלול במקום (onProgress?.call(1, …)).
"מי משתמש היום": נבדק ב-git grep (semantic_mirror_update.dart:456, :381, semantic_mirror_vectors.dart:43) — נכון.
בדיקות על dev עדכני: semantic_search dev 822/0/1 → ענף 820/0/1 (ההפרש = 2 הבדיקות שהוסרו; הכשל היחיד זהה — semantic_models_test, הרצה כ-root). כיסוי שני הקבצים: 0 אבד / 0 נוסף. analyze/format נקיים; רק test/; אף קובץ מרשימת ה-PR-ים הפתוחים; אין תגי issue בשורות שהוסרו.
הערה לרכז: prbody/ta13b-g-fix שוחזר מהארכיון (archive/deleted-branches-2026-12-23); הענף test/audit-ta13b עצמו לא נמחק.
