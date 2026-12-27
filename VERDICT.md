READY
ענף: test/audit-ta10c, ראש f057fced1 — שלושה קומיטים על upstream/dev e34af2750 (קובץ אחד; סוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות טאבים: הסרת כפילויות וחיזוק בדיקות חלשות ב-tabs_bloc_test
קבוצה חדשה ליד ta10: test/audit-ta10 ו-test/audit-ta10b כבר READY ועברו QA — העבודה החדשה בענף נפרד (כמו ta12c/ta13d), הענפים שעברו QA לא השתנו.
27.12 (T2): #8213 מוזג ושחרר את tabs_bloc_test (165 בדיקות, לא נבדק עד עכשיו) — נקרא במלואו: 4 הוסרו (כפילויות: 2 של מיקום AddTab ← OpenOrFocusTab:1738, RemapBookPaths ← remapBookPathsAwaitable:2054, שכפול pinpoint ← reading_snapshot_test:55), 2 חוזקו (פוקוס בלי חיפוש — bloc לא טעון הסתיר שליחה; pinpoint עם sectionIndex שווה ל-index); לכל אחת מוטציה.
נקראו גם searching_tab_new_search_test ו-no_free_text_report_test (שוחררו) — הכול נשאר.
אימות: test/tabs בסיס 1030/0/0 ← ענף 1026/0/0 (‎-4); כיסוי tabs_bloc_test לבדו 4977 = 4977; analyze/format נקיים; רק test/; אף PR פתוח לא נוגע בקובץ.
כל קובצי ta10 ברשומה; נותרו רק reports/link_target_report_dialog_test + services/link_target_report_service_test — skipped(open PR #8079), כמו בקבוצה ta10. מוכן ל-QA (לא על ידי T2).
27.12 18:55Z (T2): שים לב — PR פתוח #8342 (פיצול קבצים ארוכים) מפצל את tabs_bloc_test.dart לקובצי part; git merge-tree של test/audit-ta10c מול ראש #8342 (21ab3b9e9) = קונפליקט. אם #8342 ימוזג לפני ה-PR המשולב — צריך להעביר את 4 ההסרות ו-2 החיזוקים לקבצים המפוצלים ולהריץ מחדש את המוטציות. מול upstream/dev a865de22b הענף נקי.
