READY
ענף: test/audit-ta8c @ ad44d91f2 (7 קומיטים מעל upstream/dev f742cba60, רק test/).
כותרת: בדיקות settings ו-navigation: הסרת כפולות וחיזוק בדיקות חלשות
המשך ל-ta8 (READY+QA, לא נגעתי בו): קריאה מלאה של כל 8 הקבצים שסומנו "scan-level only" בתיקון 25.12 23:30Z (T1 26.12 02:27Z–04:30Z, בעזרה). עכשיו כל קובצי ta8 נקראו במלואם.
test/settings/dialogs: 2 הוסרו, 2 אוחדו לאחת. test/settings/services: 4 הוסרו, 1 חוזקה. test/navigation: 1 הוסרה, 1 חוזקה. 3 קבצים נקראו ונשארו (app_scope_settings_sync, reading_tab_strip_thumbnail, settings_search_hidden_shortcuts).
3 התיקיות: 1428/2/3 → 1420/2/3 (3 הכישלונות זהים בבסיס ובענף: בדיקות הרשאות קבצים, המכונה רצה כ-root). כיסוי 43880 = 43880.
analyze/format נקיים; אין PR פתוח שנוגע בקבצים.
הדרוש: QA בלתי תלוי (qa-ta8c-g, לא T1).
