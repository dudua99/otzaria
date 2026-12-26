READY
ענף: test/audit-ta4d @ fc196cd52 (6 קומיטים מעל upstream/dev f742cba60, רק test/).
כותרת: בדיקות tools/calendar, perf_probe ו-release: חיזוק בדיקות חלשות ואיחוד כפולות
המשך ל-ta4 (#7806, ta4b ו-ta4c READY+QA — לא נגעתי בהם): קריאה מלאה של 6 הקבצים שנשארו מרשימת "scan-level only" של התיקון 25.12 23:30Z (ta4c קרא את ה-6 האחרים). עכשיו כל קובצי ta4 נקראו במלואם.
test/tools/calendar/helpers: 2 חוזקו, 3 אוחדו לטבלה. test/tools/calendar/dialogs: 4 חוזקו, 1 הוסרה. test/tool/perf_probe: 2 אוחדו לאחת. test/release: 2 חוזקו.
4 התיקיות: 1114/42/6 → 1112/42/6 (6 הכישלונות זהים בבסיס ובענף: zstd חסר במכונה, linux_split_update_packages_test). כיסוי 13228 = 13228.
analyze/format נקיים; אין PR פתוח שנוגע בקבצים.
הממצא החשוב: שתי בדיקות של validateReleaseManifest עברו גם כשהבדיקות שבשמן כבויות (שגיאה אחרת בפיקסצ'ר).
הדרוש: QA בלתי תלוי (qa-ta4d-g, לא T1).
