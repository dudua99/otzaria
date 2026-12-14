## מה נבדק
תיקיית `test/support/`: 4 קבצי בדיקה (indexing_progress_capture, issue2167_global_search_capture, semantic_history_capture, search_engine_test_init_test). KEEP: 3 קבצים; הסרת בדיקות שלא בודקות דבר: 4 בדיקות בקובץ אחד.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה מיותרת | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1-4 | 7a81caa94 | test/support/indexing_progress_capture_test.dart:24 "indexing progress capture {compact,desktop}×{light,dark}" | `indexingWorkStatusItem` ו-`WorkStatusOverlay` — ייצור: lib/navigation/view/main_window_screen.dart:3490 | הבדיקה מוגדרת `skip: output == null` ורצה רק עם OTZARIA_INDEXING_UI_CAPTURE_OUT; אין שום הפעלה כזו בסקריפט/CI (grep), ומטרתה כתיבת PNG. ההצהרות הפנימיות (`find.text`) רק מחזרות בדיקות אחרות | test/indexing/indexing_work_status_test.dart:20,34 (טקסטי הפירוט) ו-test/widgets/work_status_overlay_test.dart (תצוגת ה-overlay) | הסרה |

נשארו (לא נגעתי): issue2167_global_search_capture ו-semantic_history_capture — שמות עם תגית issue (מוגנות), אותו סוג כלי-צילום; ראוי להחליט בנפרד.

## בדיקות
- `test/support`: בסיס 2 עברו, 12 דולגו; ענף 2 עברו, 8 דולגו (ההפרש 4 = ארבע בדיקות שדולגו תמיד).
- כיסוי: הבדיקות שהוסרו דולגו תמיד ולכן לא הריצו שורת קוד — לא אבד כיסוי (לא נמדד lcov בנפרד).
- `dart analyze test/support` נקי. שינוי ב-test/ בלבד.

- QA בלתי-תלוי: 3 מוטציות בקוד (`lib/indexing/indexing_work_status.dart`: טקסט "ניסיון חוזר לחילוץ PDF", טקסט "חילוץ PDF ברקע", תווית "השהה") — כל אחת נכשלת בבדיקות שנשארו (`test/indexing/indexing_work_status_test.dart`); 32/32 עוברות ללא מוטציה.

<!-- SUITE -->
