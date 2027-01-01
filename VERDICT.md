READY
QA נפרד של prbody/toldot8662-fix. מאגר Otzaria/toldot-gedolei-yisrael, ענף data/works-maskil-leeitan-8662 במזלג dudua99 @ 94395912a, מעל main ‏9aea32ef. אין commits חדשים: לא נמצא מה לתקן. אין PR.
כותרת: Add Yad Avraham and Nachal Eitan to R. Avraham Maskil LeEitan. ‏Refs Otzaria/otzaria#8662 ולא Fixes, כי "יד איתן" לא נוסף. ה-issue פתוח, אין לו assignee, ואין PR פתוח במאגר.
מקורות: בדקתי בעצמי את data/raw/wikipedia/Q4669081.wikitext, פרק "ספריו", שורות 51-54: "יד אברהם – על השולחן ערוך" ו"נחל איתן" (HebrewBooks 21825, עורך נפתלי משכיל לאיתן, וילנה תרט"ו). נפתלי מופיע בפרק "בניו" (שורה 43), ולכן "בעריכת בנו נפתלי" נתמך במקור. כל פרט בשני התיאורים נמצא במקור.
"יד איתן": לא מופיע באף קובץ ב-data/raw (חיפוש בכל התיקייה). לפי ההוראות (אין מקור, אין ערך) ולפי editorial-policy.md ("עובדות הנתמכות במלואן במקור המצוין ב-src"), נכון שלא נוסף.
מגבלת 6: ‏schema/biography.schema.json קובע maxItems 6 ל-works. ‏"מקור חכמה" הושמט, והסיבה רשומה ב-review.flags. זו החלטה פתוחה למתחזקים, והיא מופיעה כך ב-BODY.
כותרות הספרים (‏bookForWork באפליקציה משווה title מדויק מתוך ספרי הספרייה הרשמית, רק אם הכותרת ייחודית): בספרייה v45 ‏(seforim-schema8, ‏sha256 של החלקים כמו ב-note8605s) כל 29 הכותרות קיימות פעם אחת בדיוק, author 1353, ‏unlisted=0. "נחל איתן%" = בדיוק 28 הכרכים שבמיפוי, באותו סדר של orderIndex. "יד אברהם%" = ספר אחד. "מקור חכמה%" = 0.
בדיקות המאגר בענף: ‏unittest ‏61/61 OK. בלי החבילה mwparserfromhell נכשלת בדיקה אחת (test_editorial_intake), וכך גם ב-main. זה עניין של הסביבה, וה-README אומר להתקין אותה. ‏validate.py: ‏4151 נבדקו, 0 שגיאות (זהה ל-main). ‏package_release.py ci-validation ו-sha256sum --check תקינים. ב-biographies-app.json.gz יש ל-Q4669081 את שני החיבורים עם books. ‏review_publication.py origin/main HEAD: ‏4,152 כרטיסים בשתי הגרסאות, 0 השמטות חדשות.
dist/ ו-site/ לא נבנו מחדש. זה כמו ב-PR #14, ובהתאם להסבר ב-BODY.
בדיקה ויזואלית: לא נדרשת. אפשר לפתוח באפליקציה את כרטיס רבי אברהם משכיל לאיתן אחרי שחבילה חדשה תפורסם.
