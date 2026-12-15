## מה השתנה
בתיקיית indexing, בקובץ indexing_repository_test.dart, חוזקה בדיקה אחת: מונה המסמכים נבדק ב-greaterThan(0) למרות שהערך ידוע.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 3783cca10 | indexing_repository_test.dart:91, שתי ריצות שומרות תמונות מצב נפרדות | IndexingRepository.runIndexing / IndexingRunDiagnostics, בשימוש ב-indexing_bloc | greaterThan(0) על מונה המסמכים של PDF בעמוד אחד | אין | חוזקה ל-== 1. מוטציה: increment(documents, added + 1) ב-indexing_repository.dart:1694 — הישנה עוברת, החדשה נכשלת |

## בדיקות
הורצו כל התיקיות find_ref, indexing, semantic_search ו-search_feedback (ביחד, על הענף המאוחד של שלושת השינויים ועל dev): ב-dev — 2610 עברו, 6 דולגו, 1 נכשלה; בענף — 2609 עברו, 6 דולגו, 1 נכשלה. ההפרש הוא בדיוק הבדיקה שהוסרה בקבוצת find_ref; הכישלון (semantic_models_test: "מחיקה שנכשלה באמצע משאירה את סימן הבעלות") קיים גם ב-dev ואינו קשור לשינוי (הרצה כ-root). לא נוספו כישלונות. dart analyze נקי על הקבצים שנגעו, ו-dart format --set-exit-if-changed נקי. השינוי רק בקבצי test/.

<!-- SUITE -->
