READY
QA בלתי תלוי ל-2445s14b. נמצאה ותוקנה בעיה אחת, בשני קומיטים חדשים על אותו ענף (בלי force push):
- החיפוש החכם באפליקציה עובר דרך SemanticSearchRepository → OnnxSemanticEngineAdapter.search, וזה קרא ל-searchSemanticWithLexicalCount בלי lineRanges. הענף העביר את הטווח רק ב-RustSearchEngineOperations (שלא משמש את כרטיסיית החיפוש החכם), ולכן בפועל בחירת כותרת הייתה מריצה שוב את אותו חיפוש בלי צמצום. הבדיקות של המפיק עברו כי הן בודקות את הבקשה ברמת ה-repository המזויף.
- e392bdbf0 בדיקה (נכשלה בראש 013e0a4a0: Expected [BookLineRange] Actual null), ‏18bc553fc תיקון (שורה אחת).
ענף: feat/smart-search-heading-filter-2445 @ 18bc553fcacaad598fa97d61c65fe72e8e5f4881 (5 קומיטים מעל upstream/dev 1b20b6096).
כותרת PR: תיקון issue #2445 — בחירת כותרת בעץ הסינון של החיפוש החכם. ‏Fixes #2445.
בדיקות האימות נכשלות ב-dev (לא מתקמפלות: אין lineRange/lineRanges/bookHeadings) ועוברות בענף (25/25 + 20/20 במתאם).
סוויטה קשורה (199 קבצים: test/semantic_search, test/search וכל מי שמייבא קובץ שהשתנה): ענף 3247 עברו, 5 דולגו, 2 נכשלו; dev ‏3236 עברו, 5 דולגו, 2 נכשלו. אותן 2 נכשלות בשניהם (ריצה כ-root: semantic_models_test, plugin_bridge_adapter_test).
dart analyze ו-dart format נקיים בכל הקבצים שהשתנו; ui_lint זהה ל-dev (0 חדשות).
התנגשויות: merge-tree מול dev נקי; מול 123 ה-PRs הפתוחים אין התנגשות חדשה (ל-#3036 אותן התנגשויות כמו מול dev).
נבדק: אפשרויות הכרטיסייה (_options) אף פעם לא נושאות lineRange (submit בונה אפשרויות חדשות), ולכן narrow בלי טווח מבטל את הצמצום; הטווח לא נשמר ב-JSON; "חפש מחדש" ועמודים נוספים שומרים אותו; מספרי השורות זהים ליחידות של tocSectionRange בחיפוש בתוך ספר.
אין הגדרה חדשה. להחלטת המתחזקים (ב-BODY): הרחבה לחיפוש הרגיל, ספירה לכל כותרת.
עדיין חסר: צילומים מהאפליקציה האמיתית (REAL SHOTS NEEDED ב-BODY) — דורש מודל ווקטורים; מומלצת בדיקה חזותית מקומית: חיפוש חכם → ספר אחד → כותרות → לחיצה מצמצמת את התוצאות בפועל.
