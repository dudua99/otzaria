READY
ענף: test/audit-bookmarks-group-ta7-23, ראש c25a5268d (בסיס upstream/dev 1ac6201a7). השינוי רק ב-test/, 8 שורות נמחקו.
כותרת PR: בדיקות bookmarks: הסרת בדיקה כפולה של findSimilarGroup
נקראו במלואם 3 קבצים שבפנקס היו רשומים כקריאה חלקית: bookmark_group_test, selected_text_restore_stress_test, divine_name_markers_test (97 בדיקות). נשארו 96, הוסרה כפילות אחת. לא חוזקה ולא אוחדה אף בדיקה.
הוכחה: 4 מוטציות ב-bookmark_bloc.dart. כל אחת נתפסת בבדיקות שנשארו (3 נכשלות), וגם בבדיקה שהוסרה.
תיקיית test/bookmarks: בבסיס 118/0/1, בענף 117/0/1. כיסוי: לא אבדה אף שורה. analyze ו-format נקיים.
הקובץ לא מופיע ברשימת הקבצים של PR-ים פתוחים.
