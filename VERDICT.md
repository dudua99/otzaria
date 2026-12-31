NOT READY
NEEDS LIBRARY MERGE: dudua99/SeforimSearchEngine fix/plain-terms-linear-8566 @ 2113379b48090f165925b6b8a2c698d1664b7266 (2 commits על Otzaria/SeforimSearchEngine master 75acf807; רק otzaria/ — תחום צוות אוצריא לפי AGENTS.md שם)
מה הוכח: שלב ריבועי על ה-isolate הראשי אחרי כל חיפוש מקורב שיש לו תוצאות — _plainTerms (List.contains) בבניית תבנית ההדגשה (SeforimHighlightPrime.pattern ← primeHighlightPattern בתוצאה הראשונה). שורש: מנוע c473f9c8 (21.12) + אפליקציה e34af2750 (#8213, _maxForms=50000).
מספרים: בדיקה בנתיב האמיתי (מנוע אמיתי, 6 מילים × ~16k צורות): התקיעה של ה-UI 6.6–8.0 שניות ב-dev, פחות מ-3 שניות עם התיקון. רשימות בצורת הספרייה האמיתית (v41, כולל צורות מנוקדות): 1.4–2.1 שניות ב-dev, 0.12–0.21 עם התיקון.
מה לא הוכח: ש-_plainTerms לבדו הוא כל 11.4 השניות של הדוח. האומדן מהספרייה האמיתית נותן כ-2 שניות על המכונה הזו (מרחק לבנשטיין 2 על אוצר המילים). לא הצלחתי לספור את הצורות שהמנוע באמת מחזיר על אינדקס אמיתי: שתי בניות של אינדקס מדגם (1,036 ספרים) יצאו 13MB, כנראה כי מפענח ה-zstd של השורות לא זמין בתוך flutter test. אם המנוע מרחיב יותר מלבנשטיין (קידומות, מילון), הזמן גדל ריבועית.
מומלץ לבדוק בדוח (NEEDS REPORT למקרה שזה לא מספיק): האם 9 הדגימות נמצאות באותה שרשרת קוראים כמו generateIndexFuzzyHighlightPattern / _plainTerms בבנייה עם סמלים תואמים. ואם יש עוד תקיעה אחרי ש-pin המנוע מעודכן, למדוד עם אותה בדיקה על אינדקס אמיתי במחשב של הבעלים.
ענף האפליקציה: fix/fuzzy-results-hang-8566 (מקומי) = wip/fix-hang8566 @ d228d5d25. קומיט 1 = בדיקת אימות (test/search/seforim/fuzzy_highlight_many_terms_test.dart): נכשלת ב-dev, עוברת עם המנוע המתוקן (נבדק עם dependency_override מקומי, שלא נכנס לקומיט). קומיט 2 = עדכון ה-pin של otzaria_search ל-commit הממוזג של Otzaria/SeforimSearchEngine, יחד עם pubspec.lock. לא נעשה עדיין, לפי הכלל "אסור pin ל-fork".
כותרת PR (אחרי המיזוג): "תיקון issue #8566 — הדגשת חיפוש מקורב נבנית בזמן לינארי (עדכון מנוע)"
בדיקות: מנוע 59/59 לפני, 61/61 אחרי (goldens זהים). אפליקציה test/search/seforim+2: בענף 190/1/3, ב-dev ‏190/1/2. הכשלון הנוסף הוא הבדיקה החדשה, שמחכה לעדכון ה-pin. 2 הכשלות המשותפות ב-library_index_life_test נגרמות מההרצה כ-root.
קונפליקטים: הענף מוסיף רק קובץ בדיקה חדש. merge-tree מול dev aa70ad07f נקי.
אין שינוי חזותי, ואין הגדרה חדשה.
מה צריך: המתחזקים של המנוע (KleiKodesh / pcinfogmach) ממזגים את התיקון, ואחר כך מעדכנים את ה-pin באפליקציה. pubspec.lock משתנה רק יחד עם pubspec.yaml.
