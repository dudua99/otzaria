READY
בדיקה עצמאית של ענף test/audit-text-book-combined-view-ta1-11, ראש 1af56ccd6 (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות text_book/view/combined_view: הסרת כפולות וחיזוק בדיקה חלשה
4 ההסרות נקראו מול המקבילות: קלט וציפייה זהים אות באות (shouldClear… מול בדיקת issue #674 שנשארה; shouldShowOpenCommentatorsPaneEntry מול commentators_context_menu_test:790; shouldShowOpenLinksPaneEntry מול :1148).
הוכחת הסרה, 3 מוטציות — בכל אחת נכשלות בדיקות שנשארו: return false במקום hasOwnSelection (נכשלת בדיקת #674); true במקום hasSelectedCommentators (נכשלת :790); hasLinks && isLinksTabActive (2 נכשלות).
חיזוק: 3 המוטציות שוחזרו ב-text_display_transforms.dart (שם הוי"ה תמיד; פיסוק תמיד; סמני הערות תמיד) — בכל אחת הבדיקה הישנה עוברת והחדשה נכשלת (בפיסוק, 3 הכישלונות בבסיס הם בדיקות אחרות, והרביעית בענף היא הבדיקה המחוזקת).
combined_view + commentators_context_menu_test + pdf_book_screen_test: בסיס 422/0/0, ענף 418/0/0 — שוחזר. כיסוי: 0 שורות lib אבדו; 67/68, 17/23, 10/10 — שוחזר.
analyze/format נקיים; רק test/ השתנה; #674 נשמרה; הקובץ לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
תוקן ב-BODY.md: מספר הקוראים של applyTextDisplayProfile — 11 קריאות בקוד מלבד העטיפה (נכתב 13).
קוד מת (applyDisplayTextPreferences בלי קורא ב-lib) — נכון.
