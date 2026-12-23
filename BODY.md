# otzaria-library#2199 — קונטרס ההתפעלות: הספר כבר נמצא באוצריא

## מה נבדק
1. **ספריא** (dump של ספריא מ-23.12.2026, `storage.googleapis.com/sefaria-mongo-backup/dump_small.tar.gz`, האוספים index ו-texts):
   - האינדקס "Kuntres HaHitpa'alut" נוצר ב-2025-04-28 (לפי ה-ObjectId). הקטגוריות: Chasidut > Chabad. המחבר: dov-baer-schneuri.
   - יש גרסה עברית: «The Neirot Foundation, 2024», language he, license "unknown". זה לא Copyright, ולכן הייצוא של ספריא כולל אותה. יש גם תרגום אנגלי.
2. **SefariaExport**: לפי build_provenance.json של v44, ה-DB נבנה מה-release `2026-12-17_17-12-50085246524-1`. ב-titles.json של ה-release הזה מופיע `"Kuntres HaHitpa'alut": "קונטרס ההתפעלות"`.
3. **ה-DB של אוצריא** (release v44-20261218123905 של SeforimLibrary, הקובץ seforim-schema7.db.zst; הרכבתי אותו מהחלקים ובדקתי את ה-sha256 מול המניפסט):
   - book id 420, «קונטרס ההתפעלות», בתיקייה **חסידות > חב״ד**. המקור: Sefaria. המחבר: «רבי דב בער שניאורי».
   - 957 שורות, 93,094 תווים, טקסט עברי מלא. שורה 0: «קונטרס ההתפעלות». שורה 3: «[אגרת השלוחה לכללות אנ״ש שנת תקע״ד לפ״ק]». שורה 4: «אהוביי אחיי ורעיי...».
   - הקובץ patch-v42-v44 לא משנה כלום בספר 420. כלומר, הספר היה כבר ב-v42 (6.12.2026).
   - באותה תיקייה נמצא גם «נר מצוה ותורה אור; שער היחוד» (id 424).

## למה המדווח לא מצא אותו
הוא חיפש ב-`sefariaToOtzaria/סקריפטים/books_metadata.json` שב-otzaria-library. הקובץ הזה ישן, והוא כבר לא חלק מבניית הספרייה:
- הוא שונה לאחרונה ב-2025-11-21 (51876150 "black and white list's").
- הספר החדש ביותר מספריא שמופיע בו נוצר בספריא ב-2024-12-22 («Ohr HaMeir»). הספר שלנו נוצר ב-2025-04-28, ולכן הוא לא יכול להופיע שם.
- היום ה-DB נבנה ב-SeforimLibrary (`generator/sefariasqlite`), ישירות מה-release של Otzaria/SefariaExport. הוא לא נבנה מהפלט של `from_export/export.py`.

גם הכללים של `from_export/export.py` לא היו פוסלים את הספר: «דב בער שניאורי» נמצא ברשימה הלבנה של המחברים (שורה 72), הספר לא נמצא ברשימה השחורה, ויש לו גרסה עברית.

## מה לא נבדק
- לא בדקתי באפליקציה עצמה, רק ב-DB. ב-DB הספר נמצא בתיקייה חסידות > חב״ד, ולכן הוא אמור להופיע שם בספרייה מגרסה 42 ומעלה.
- לא בדקתי באיזו גרסת ספרייה הספר נכנס לראשונה. בדקתי רק שהוא נמצא ב-v42 וב-v44.

## להחלטת המתחזקים
הקבצים `books_metadata.json` ו-`folder_metadata.json` ב-otzaria-library מתארים ייצוא מתחילת 2025, והם מטעים (כמו בדיווח הזה). אפשר לרענן אותם, לסמן אותם כהיסטוריים או למחוק אותם. לא עשיתי את זה כאן.

## פקודות
- `curl -s https://storage.googleapis.com/sefaria-mongo-backup/dump_small.tar.gz | tar -xz --wildcards './dump/sefaria/index.bson' './dump/sefaria/texts.bson'`, ואז `python3 check_sefaria_dump.py` (צריך pymongo/bson).
- `curl -sL -o titles.json https://github.com/Otzaria/SefariaExport/releases/download/2026-12-17_17-12-50085246524-1/titles.json`
- הורדה של `seforim-schema7.db.zst.part-000` ו-`part-001` מה-release v44-20261218123905, בדיקת sha256 מול המניפסט, פריסה עם zstandard (window 2^31), ואז `python3 check_db.py seforim.db`.
