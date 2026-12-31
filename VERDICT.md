READY
‏QA של eng6351 (‏#6351). ענף fix/multiword-alternative-6351 @ fe4b7b46b, על dev ‏aa70ad07f (dev לא זז). בענף 3 הקומיטים של המחבר ו-3 של ה-QA.
כותרת PR: תיקון issue #6351 — חלופה של כמה מילים נמצאת כביטוי בחיפוש המתקדם. ‏Refs #6351: ההדגשה של הביטוי בתוך ספר פתוח (טקסט ו-PDF) חסרה במנוע.
מה ה-QA מצא ותיקן:
1. באג (817d1deba בדיקה, fe4b7b46b תיקון): חלופה שמורה נוספת למילה לבד (search_query_words.dart:162). במילה אחת, כש"צריך למצוא" שמור על התאמה חלקית (מילה אחת לפחות, רוב או לפחות N), ‏_multiWordAlternatives שלח alternativesAsPhrases. המנוע זרק "alternatives_as_phrases: not with partial matching" (options.rs:794), והחיפוש כולו נכשל. ב-dev זה לא קרה, כי חלופה כזו לא יכלה להיווצר. התיקון: alternativesAsPhrases רק כש-wordMatch הוא all, כמו הכלל בממשק. החלופה נשמטת, והמילה עצמה נמצאת.
2. התיעוד של _limitsDistance נדחק מעל _phraseAlternatives, שהוכנסה ביניהם. הוחזר למקומו (6cc89f52d).
הכלל בממשק נבדק מול המנוע (otzaria_query.dart ‏_proximity ו-partial, ‏options.rs ‏refuse): זהה, או מחמיר במקרי קצה. דוגמה: שתי מילים שאחת מהן אינה ניתנת לחיפוש. נשאר פתוח: מילה שאינה ניתנת לחיפוש בעצמה עם חלופה של כמה מילים. המנוע מסרב לה (options.rs:1118), וזה מקרה נדיר.
הבדיקות נכשלות על dev: ‏search_panel_surface ‏+10 -2, ‏phrase_alternative עם הבדיקה החדשה (SeforimEngineException). על הענף הכול עובר.
בדיקות קשורות (187 קבצים: test/search ומי שמייבא את הקבצים ששונו): ענף ‏+2621 ~5 -2, dev ‏+2610 ~5 -2. שני הכשלים זהים בשני הצדדים (library_index_life_test, מכונה שרצה כ-root).
analyze ו-format נקיים (lib/search כולו), ui_lint יצא 0. ‏merge-tree נקי מול dev ומול 42 ה-PRs הפתוחים, ואין התנגשות חדשה.
שמירה, שחזור והיסטוריה: alternativeWords נשמר כמפה של רשימות (bookmark.dart, ‏searching_tab.dart, ‏reading_tab_search_state.dart), ורווח בתוך חלופה נשמר. אין מקום שמפצל לפי רווח.
לא נעשה: צילומים אמיתיים (REAL SHOTS NEEDED ב-BODY, ארבעה מצבים) ובדיקה על ספרייה v44 באפליקציה האמיתית. מומלץ לבדוק מקומית את י"א / "אחד עשר" ב-v44.
החלטה למתחזקים: ההדגשה במנוע (SeforimSearchEngine, ‏buildDisplayHighlight מילה-מילה), ורק אחריה Fixes.
