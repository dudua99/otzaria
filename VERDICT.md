READY
ענף: test/audit-plugins-services-ta12-21, ראש 2ff39807e (מבוסס על upstream/dev 7ebeda0f2). השינוי נטו: שני קבצים.
כותרת PR: בדיקות plugins/services: הסרת כפילות וחיזוק בדיקה חלשה
הסרה אחת (text_source_map_engine:56, מוטציות נתפסות ב-text_source_map_service_test:28), חיזוק אחד (webview2_creation_diagnostics:103, hasLength(2); מוטציה: הישנה עוברת, החדשה נכשלת).
הערה: הענף כולל קומיט חיזוק ל-reader_section_content_tracker_test (7925f71bb) וקומיט שמבטל אותו (2ff39807e) — אותו חיזוק כבר נמצא ב-test/audit-plugins-services-ta12-5. נטו הקובץ לא משתנה; merge-tree מול ta12-5 נקי. אם רוצים היסטוריה נקייה, אפשר squash ב-merge.
test/plugins/services: בסיס 2264/12/0 (פעמיים); ענף אחרי ההסרה 2263/12/0; אחרי החיזוק 2262/12/1 — הכישלון הוא בדיקה תלוית-תזמון שלא שונתה ('record logged folder conflict adds a holders entry after it'), שנכשלת גם על dev נקי (2 מתוך 4 הרצות). כדאי לטפל בה בנפרד.
כיסוי: אין אובדן מול הרצת בסיס שנייה; הבסיס עצמו לא דטרמיניסטי ב-lib/search (פירוט ב-BODY).
T3 סימן את שני הקבצים "kept" — כאן הוכחו מוטציות; ה-QA יכריע.
analyze/format נקיים; רק test/; אין קובץ מרשימת ה-PRs הפתוחים; מיזוג נקי עם upstream/dev.
הבדיקה העצמאית (QA) עדיין לא נעשתה.
