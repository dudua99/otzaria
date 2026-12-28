READY
QA בלתי תלוי (T3, 28.12 17:10Z) של test/audit-ta9d @ 21bfca0cb — קומיט אחד על upstream/dev 6e2933a3e (ה-dev הנוכחי), קובץ אחד, ‎-13 שורות.
כותרת מוצעת לקטע: בדיקות ספרייה: הסרת בדיקה כפולה בכפתור האפשרויות של שורת הספר
1. ההסרה: "BookActionsMenuButton: נעלם כשאין פעולה זמינה" — נקראה מול library_items_test.dart:137. אותו ספר אישי (BookSource.user), אותו _FakeFileSystemData(canDelete:false), אותו hasBookVersionsToOpen; categoryId (4 מול 42) אינו משפיע על המסלול. ‎:137 עוברת דרך LibraryBookRow, המקום היחיד שבונה את הכפתור (library_rows.dart:305, git grep), ובודקת גם את הענף החיובי ואת המיקום. הבדיקה שהוסרה היא תת-קבוצה שלה.
2. מוטציה חוזרת: library_items.dart:237 ‏`if (!canDelete && !showVersions)` → `if (false)` על הענף, הרצת test/library/view כולה: 9 בדיקות נכשלות (‎:137, חמש של "שאילתות הפעולות", ושלוש של library_search_result_links_test). הטענה בגוף (‎:137 + חמש) נכונה; עדכנתי את השורה במספר המלא.
3. "מי משתמש היום": BookActionsMenuButton נבנה רק ב-library_rows.dart:305 — אומת.
4. ספירות: test/library/view בבסיס 242/0/0, בענף 241/0/0 (הורץ כאן, tool/flutter_test_in_ram.sh). analyze + format --set-exit-if-changed נקיים. רק test/ השתנה; אין תג issue בשורות שהוסרו.
5. קונפליקטים: הענף על ה-dev הנוכחי; אף אחד מ-79 ה-PR הפתוחים (search API, ראשי PR נמשכו) אינו נוגע ב-library_items_test.dart או ב-library_items.dart.
לא נדחפו קומיטים לענף.
