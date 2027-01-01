READY
QA בלתי תלוי של indexrace0101. לא נדרש שינוי; אין commit חדש.
ענף: fix/index-run-during-library-update @ 9d11a006f (על upstream/dev 32216a1b2, שהוא עדיין dev ב-01.01 09:09Z).
כותרת PR (נושא ה-commit): תיקון indexrace0101 — ריצת אינדוקס שעדכון ספרייה תופס לפני פתיחת המנוע נעצרת ולא נכשלת (מומלץ להחליף "indexrace0101" בתיאור). Refs #5216 (אין issue משלו).
כשל ב-dev: הבדיקה החדשה נכשלת ב-32216a1b2 עם "Bad state: seforim.db is held for an external write", ועוברת בענף (Flutter 3.50.1).
שורש: אומת. ב-e34af2750 ‏(#8213) פתיחת המנוע עברה לתוך buildLibraryIndex, אחרי _blockIndexingOnOpenFailure, ולכן סירוב של _openNow לא טופל.
התיקון: HeldForExternalWrite יורשת מ-StateError עם אותה הודעה. כל ה-`on StateError` הקיימים ב-lib ממשיכים לתפוס אותה, ואף קוד לא משווה את נוסח ההודעה. הטיפול זהה לבדיקה שלפני הריצה (rememberChangedBooks + cancelled), ולכן גם הבלוק רואה את מה שכבר ראה בבדיקה הזאת. קשה לעשות את זה בפחות שורות.
תרחיש משלי (זמני, לא נכנס לענף): המרוץ בריצה של בדיקת כל הספרייה. הריצה מתבטלת, checkLibrary נשמר, הריצה הבאה מוצאת את כל השורות. עובר.
בדיקות קשורות (52 קבצים שמייבאים את indexing_repository/seforim_backend, ‎-j 1): בענף ‎+956 ~1 -6, ב-dev ‎+955 ~1 -6. אותם כשלים בשניהם: 2 ב-app_paths_test ו-2 ב-library_index_life_test (ריצה כ-root), ועוד 2 קובצי עזר ב-test/support שאינם בדיקות. ההפרש הוא הבדיקה החדשה.
analyze: נקי. dart format על 3 הקבצים: 0 שינויים. ui_lint: 0 חדשות.
merge-tree מול dev: נקי. מול כל PR ≥7800 שנוגע באותם קבצים (‎#8059, ‎#8358, ‎#8641: נקי; ‎#8213, ‎#8343, ‎#6283 מתנגשים בדיוק כמו מול dev): אין התנגשות חדשה. רשימת ה-PR הפתוחים לא הייתה זמינה (ה-API חסום), ולכן נבדקו כל ראשי refs/pull.
אין הגדרה חדשה, אין שינוי חזותי ואין צורך בבדיקה חזותית מקומית. pubspec.lock לא השתנה.
