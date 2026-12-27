IN PROGRESS
ענף: test/audit-ta10c, ראש 96581ab2d — שני קומיטים על upstream/dev e34af2750 (קובץ אחד, סוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות טאבים: הסרת כפילויות וחיזוק בדיקה חלשה ב-tabs_bloc_test
קבוצה חדשה ליד ta10: test/audit-ta10 ו-test/audit-ta10b כבר READY ועברו QA — העבודה החדשה בענף נפרד (כמו ta12c/ta13d), הענפים שעברו QA לא השתנו.
27.12 (T2): #8213 מוזג ושחרר את tabs_bloc_test (165 בדיקות, לא נבדק עד עכשיו): 4 הוסרו (כפילויות: 2 של מיקום AddTab ← OpenOrFocusTab:1738, RemapBookPaths ← remapBookPathsAwaitable:2054, שכפול pinpoint ← reading_snapshot_test:55), 1 חוזקה (פוקוס בלי חיפוש — bloc לא טעון הסתיר שליחה); לכל אחת מוטציה.
נקראו גם searching_tab_new_search_test ו-no_free_text_report_test (שוחררו) — הכול נשאר.
אימות: test/tabs בסיס 1030/0/0 ← ענף 1026/0/0 (‎-4); כיסוי tabs_bloc_test לבדו 4977 = 4977; analyze/format נקיים; רק test/.
למה IN PROGRESS: ב-tabs_bloc_test שני קטעים נקראו לפי הטענות בלבד (:3123–3555 קבוצת ApplyMarkHighlight/pinpoint, :3770–3885 Jump List/MoveTab) — הריצה הבאה תקרא אותם; reports/link_target_report_dialog_test + services/link_target_report_service_test עדיין חסומים (#8079).
