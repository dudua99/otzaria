NOT READY
סיבה: הבקשה אינה תקלה בקוד האפליקציה otzaria אלא תוספת נכס שחרור (קטלוג id→כותרת→קישור) בתהליך הבנייה של מאגר הספרייה (Otzaria/SeforimLibrary, manual-generate-release.yml).
ראיות: palmoni5 (11.11): "אפשר להוסיף את זה לפלט הבניה, השאלה אם זה משהו שאנחנו אמורים לעשות בכלל — @Y-PLONI מה אתה אומר?" — אין החלטת מתחזק עד היום.
yom-chadash (28.11) מתאר מימוש מוצע בתוך ה-workflow של SeforimLibrary (הפקה מ-build/seforim.db בשלב staging, עדכון רשימת הנכסים ובדיקת provenance) — כולו מחוץ למאגר otzaria.
בצד האפליקציה הקישור כבר קיים ותקין: lib/utils/book_link_builder.dart בונה otzaria://open/book/<id>, והנתב ב-lib/core/external_uri_router.dart מפענח אותו. אין שינוי נדרש ב-otzaria.
שייך ל: library-data / מאגר SeforimLibrary + החלטת מתחזק (Y-PLONI) האם בכלל לפרסם קטלוג כזה.
לא נוצר ענף עבודה ולא נדחף קוד.
