READY
בדיקה עצמאית (QA) של הענף test/audit-plugins-services-ta12-21, ראש 2ff39807e (על upstream/dev 7ebeda0f2; נטו 2 קבצים ב-test/plugins/services/). לא נוספו קומיטים.
כותרת PR: בדיקות plugins/services: הסרת כפילות וחיזוק בדיקה חלשה
הסרה (text_source_map_engine_test 'האורכים על המפה זהים לסריקה מלאה'): הבדיקה המקבילה text_source_map_service_test:28 בונה מפה באותו מסלול (build) על קלט קשה יותר ובודקת ערכים מדויקים (6/6). שתי מוטציות ב-text_source_map_service.dart:183-184 (אורך UTF-16 במקום גרפמות, לכל שדה בנפרד) — כל אחת מפילה את הבדיקה המקבילה. השדות נבנים רק שם (git grep).
חיזוק (webview2_creation_diagnostics_test 'missing parent and reused parent pid…', hasLength(2)): מוטציה אחרי _liveParent — מחזיק שה-pid של אביו מוחזר נשמט. הקובץ הישן מ-dev עובר, הבדיקה החדשה נכשלת.
test/plugins/services: בסיס (upstream/dev) 2264/0/12; הענף 2263/0/12 בשתי הרצות. ההפרש = ההסרה.
הבדיקה הלא-יציבה 'record logged folder conflict adds a holders entry after it' (באותו קובץ, לא שונתה) נכשלה בהרצות עם --coverage גם בענף וגם עם קבצי הבדיקה של הבסיס — לא קשור ל-PR; כדאי לטפל בה בנפרד.
כיסוי (אותו lib, קבצי בדיקה של בסיס מול ענף, 3 הקבצים הרלוונטיים): 1407 שורות בשניהם, אף שורה לא אבדה.
dart analyze / format נקיים. merge-tree מול upstream/dev הנוכחי (6693398b7) נקי, וגם מול ענף ta12-5. אף קובץ לא ברשימת ה-PR הפתוחים. אין תג issue בשורות שהוסרו.
הערה למתאם: בענף זוג קומיטים שמבטלים זה את זה (7925f71bb + 2ff39807e) על reader_section_content_tracker_test — נטו אפס; אפשר squash במיזוג.
BODY.md: גוף ה-PR של המחבר בלי שינוי.
