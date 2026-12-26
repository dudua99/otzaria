READY
ענף: test/audit-ta4d @ fc196cd52 (6 קומיטים מעל upstream/dev f742cba60, רק test/; QA לא הוסיף קומיטים). בדיקה עצמאית (T3) של עבודת T1.
כותרת: בדיקות tools/calendar, perf_probe ו-release: חיזוק בדיקות חלשות ואיחוד כפולות
מוטציות (worktree נפרד של upstream/dev, שוחזר אחרי כל אחת) — כולן שוחזרו:
- הסרה (calendar_dialogs «day print layout»): calendar_print_options.dart:81 day→week — הבדיקות שנשארו נכשלות (calendar_print_dialog_options_test «ברירת המחדל … day»).
- איחוד (android_startup_fixture): הוספת DELETE FROM lists באיפוס, ו-slot > 0 → slot > 1 — הבדיקה המאוחדת נכשלת בשתיהן.
- חיזוקים: molad_helpers.dart:197 יום מוזז (ישן 30/30 עובר, חדש נכשל); calendar_date_helpers.dart:296 יום=1 (ישן 21/21, חדש 3 נכשלות); calendar_event_dialog.dart:703 annualGregorian (ישן עובר, חדש נכשל); generate_release_manifest.dart:1140 ו-:1015 כבויות (ישן 47/47, חדש נכשל בכל אחת).
- 3 השורות שהועברו לטבלה: אותו קלט, הטקסט המלא — לא אבדה שום בדיקה.
ספירות שוחזרו: 4 התיקיות בסיס 1114/42/6 → ענף 1112/42/6. תיקון אחד ב-BODY: 5 מהכישלונות ב-linux_split_update_packages_test (zstd) ו-1 ב-release_draft_upload_test (rm לא נמצא ב-PATH של הבדיקה) — לא 6 ב-linux_split; זהים בבסיס ובענף.
כיסוי שוחזר: 13228 = 13228, 0 שורות אבדו.
"מי משתמש היום" נבדק במדגם (calendar_times_panel:1317/1335, calendar_screen:487, calendar_event_dialog:401/416, validateReleaseManifest ב-3 כלים) — נכון.
analyze/format נקיים על 4 הקבצים; רק test/; אין חפיפה עם PR פתוח ברשימה; אין תגי issue בשורות שהוסרו; merge-tree מול upstream/dev נקי.
