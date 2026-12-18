READY
בדיקה עצמאית של ענף test/audit-text-book-view-ta1-13, ראש 541400d9d (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות text_book/view: חיזוק בדיקות מאזין ההערות במסך צורת הדף והסרת שתי כפילויות
חיזוק (page_shape_note_listener_predicate_test): 3 המוטציות שוחזרו ב-page_shape_screen.dart (תנאי השורה ← false; תנאי הספר ← false; kNotesTabIndex ← kCommentaryTabIndex) — הקובץ מ-dev 5/0 בכל אחת, הקובץ החדש נכשל (1, 1, 3 בדיקות). הקובץ החדש עבר 3 הרצות ברצף 5/0 (לא מתנדנד).
הסרות (left_pane_search_focus_test): שתי הבדיקות הן צעדים של :68 עם אותם קלט וציפיות. 3 מוטציות ב-resolveLeftPaneSearchFocus (wasShownNext בסגירה ← true; wasShownNext בפתיחה ← false; shouldFocus בסגירה ← true) — בכל אחת נכשלות בדיקות שנשארו.
105 קבצי השורש של test/text_book/view: בסיס 1464/0/0, ענף 1462/0/0 — שוחזר.
כיסוי: בהרצה שלי 7 שורות ב-sqlite3_utils.dart (מסלול נסיגת WAL) כוסו בבסיס ולא בענף. שני הקבצים המקוריים לבדם מכסים 0 שורות בקובץ הזה, ולכן זו שונות בין הרצות ולא אובדן אמיתי. BODY.md עודכן בהתאם (נכתב "0 שורות").
analyze/format נקיים; רק test/ השתנה; אין תגיות issue בשורות שהוסרו; הקבצים לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
