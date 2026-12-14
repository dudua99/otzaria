## מה השתנה
בקובץ find_ref_open_result_test.dart (תיקיית find_ref) הוסרה בדיקה אחת שהיא כפילות מלאה של בדיקה אחרת באותו קובץ.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 2452b20df | find_ref_open_result_test.dart:836, תוצאת ספר בלבד ממשיכה מהמיקום שבהיסטוריה | פתיחת תוצאת איתור דרך openBook / book_open_coordinator.dart (נקרא מדיאלוג האיתור ומעוד מסכים) | אותו קלט בדיוק (סימנייה באינדקס 40 ותוצאת ספר 'בראשית') ואותה קביעה (index == 40) | find_ref_open_result_test.dart:1370, תוצאת ספר בלבד אינה בוחרת דבר — בודקת גם index וגם linkSelectedLine | הוסרה — כפילות. מוטציה: הסרת lastOpened?.index ב-book_open_coordinator.dart:208 — הבדיקה הנותרת נכשלת |

## בדיקות
find_ref_open_result_test.dart: ב-dev 38 עברו, בענף 37 עברו (ההפרש הוא הבדיקה שהוסרה). dart analyze ו-dart format נקיים; השינוי רק בקובץ test/. הרצת כל תיקיות find_ref/indexing/semantic_search/search_feedback על dev: 2610 עברו, 1 נכשלה קיימת (semantic_models_test) שאינה קשורה.

<!-- SUITE -->
