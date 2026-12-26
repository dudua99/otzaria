READY
QA בלתי תלוי (T1) של test/audit-ta12c @ c4ec4c9a8 (תוצאת היצרן prbody/ta12c-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות plugins/services: הסרת כפילות וחיזוק בדיקה חלשה בדיספצ'ר התוספים
הסרה (שורה 1): הבדיקה שהוסרה זהה לצעד האחרון של :808. מוטציה בנפילה לרקע — נכשלות 3 בדיקות שנשארו.
חיזוק (שורה 2): מוטציה בלי _activate(pluginId) (plugin_lazy_activation_service.dart:385) — הישנה עוברת בבסיס, החדשה נכשלת.
"מי משתמש היום": dispatchEventToPlugin — plugin_bridge_adapter.dart:5114 ושירותי find-ref/חיפוש חיצוני/חיפוש בספר — נכון.
ספירות: test/plugins/services ‏2367/0/12 → 2366/0/12. כיסוי הקובץ שהשתנה 2000 = 2000; בהרצת כל התיקייה במקביל 94 שורות ב-lib/search ו-lib/core שונות — מקבצים שלא השתנו, תלויות תזמון (מוסבר ב-BODY).
analyze/format נקיים; רק test/ (קובץ אחד); הקובץ לא ברשימות ה-PR הפתוחים; הענף מכיל את upstream/dev f742cba60.
