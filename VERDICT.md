READY
ענף: refactor/dead-code-r24-dead @ e3701612f (בסיס upstream/dev 136465554; ממוזג נקי עם upstream/dev 4d8293300)
כותרת PR: הסרת קוד מת: שמונה פונקציות שנשארו בלי קוראים (getBookDataSource, sourceIndicator, ועוד)
Refs #1692 (אין issue לסגור)

QA בלתי תלוי (99-U7, session 06:56Z):
1. היסטוריה: בדקתי git log -S לכל אחד מה-8. שבעה נכונים. תיקון בשורה 1: הקורא האחרון של getBookDataSource הוסר ב-8a608bf73 (palmoni5, #404, FutureBuilder ב-grid_items), לא ב-516ed85a8 (שהסיר קורא קודם); העטיפה ב-FileSystemData הוסרה ב-779410fdb = #2412, לא #2617. תוקן ב-BODY (הודעת ה-commit עצמו לא נכתבת מחדש — אין force push). אין שימוש בשם באף מקום ב-repo (lib/test/tool/docs/packages/integration_test), ואין החלטת מתחזק לשמור (חיפוש בהודעות commit; 1094be554 מתאר את ההתנהגות שעברה ל-userCommentatorAvailability).
2. כיסוי: 21 בדיקות הוסרו — כולן בדקו רק את הקוד המוסר (scheduleAfterTwoFrames 1, extractReferenceWords 4, noteWithinDateRange 5, isReleasedBy 1, reorderedBuiltInToolIds 7, restoreCommentaryLineBreaks 3). למסלולים החיים יש בדיקות משלהם (reorderIdsAroundTarget ב-built_in_tools_order_test; סינון התאריכים ב-SQL ב-personal_notes_search_test; restoreSelectedTextLineBreaks/restoreCommentarySelection ב-selected_text_restore_test וכו').
   מוטציות: (א) resolveProviderForBook מחזיר ספק ממופה שגוי → בדיקת הניתוב השנייה נופלת. (ב) userCommentatorDetails מדלג על שורה → 8 בדיקות ב-user_content_importer_test/user_links_loader_test נופלות. בדיקת הניתוב הראשונה לא תופסת התעלמות מ-categoryId — וגם המקור לא תפס (אותו _resolveBookKey עם נפילה לכותרת).
3. commit שהוספתי: e3701612f "פורמט: dart format על שלושה קבצים שהשתנו בענף" — היוצר החזיר 3 hunks של שורה ריקה בין קבוצות import; לפי QA.md אסור להחזיר (CI מריץ dart format על קבצים שהשתנו). עכשיו dart format --set-exit-if-changed על כל הקבצים שהשתנו: נקי.
4. flutter analyze (אחרי מיזוג מקומי עם upstream/dev 4d8293300): No issues found. ui_lint --check: תקין. test_timings.json תקין.
5. בדיקות (flutter test -j 4, אותה רשימה כמו של היוצר): ענף 7,133 עברו / 36 דולגו / 2 נכשלו; בסיס 136465554: 7,154 / 36 / 2. אותן 2 נפילות (root בסביבה). הפרש 21 = הבדיקות שהוסרו.
6. merge-tree מול 40 PR פתוחים: אין התנגשות חדשה (#3036/#6220/#6283/#6319 מתנגשים עם dev כבר, אותם קבצים).
7. QA.md סעיף 8 (snapshot/רצפים/חלון שני/עלות): לא רלוונטי — הסרה בלבד של קוד שאין אליו קריאה; שום מסלול ריצה לא משתנה.
אין צורך בבדיקה חזותית.
