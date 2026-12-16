READY
ענף: test/audit-plugins-services-ta12-21, ראש 60c067abf (3 קומיטים על upstream/dev 7ebeda0f2, קובץ אחד לכל קומיט).
כותרת PR: בדיקות plugins/services: הסרת כפילות וחיזוק שתי בדיקות חלשות
הסרה אחת (text_source_map_engine:56), שני חיזוקים (reader_section_content_tracker:293, webview2_creation_diagnostics:103). כל המוטציות הורצו.
test/plugins/services: בסיס 2264/12/0 (פעמיים); ענף אחרי ההסרה 2263/12/0; בראש הענף 2262/12/1 — הכישלון הוא בדיקה תלוית-תזמון שלא שונתה ('record logged folder conflict adds a holders entry after it'), שנכשלת גם על dev נקי (2 מתוך 4 הרצות). כדאי לטפל בה בנפרד.
כיסוי: אין אובדן מול הרצת בסיס שנייה; הבסיס עצמו לא דטרמיניסטי ב-lib/search (פירוט ב-BODY).
קוד מת: ReaderSectionContentTracker.forgetBook — אין לו קורא ב-lib (פירוט ב-BODY).
analyze/format נקיים; רק test/; אין קובץ מרשימת ה-PRs הפתוחים; מיזוג נקי עם upstream/dev.
הבדיקה העצמאית (QA) עדיין לא נעשתה.
