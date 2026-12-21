READY
REAL SHOTS NEEDED: בבא מציעא ב. → קבע את רש"י, תוספות, רשב״א ושיטה מקובצת כמפרשים קבועים לסדר נזיקין → בבא קמא ב. → "בחירת מפרשים". לפני: "רשב"א על בבא קמא" לא מסומן. אחרי: מסומן. (לא צולם ב-QA.)
QA בלתי תלוי ל-7962: ענף fix/commentator-match-gershayim-7962 @ 6c44321a7 (ללא קומיטים מה-QA; 3 קומיטים מעל upstream/dev a1ec75174).
כותרת PR: תיקון issue #7962 — התאמת שמות מפרשים מתייחסת לגרשיים (״) ולמירכאות (") כשווים. Fixes #7962.
fail-on-base: commentator_name_matching_test + category_settings_full_path_test מול commentator_name_matching.dart של dev — 29 עברו / 4 נכשלו; בענף 33/33.
הסטייה מההערות מאושרת: _normalizeBookSearchText (data_repository.dart:1184) מוחק גרשיים, ואז "ר"ן"→"רן" נמצא ב-contains בתוך "קרן אורה"; unifyHebrewQuoteMarks רק ממיר ״→" ו-׳→', והבדיקה "ר״ן אינו קרן אורה" מכסה את זה.
התנהגות: התאמה מדויקת ברשימה עדיין קודמת (contains המוקדם שקול לפרדיקט השוויון הראשון שהיה). הפונקציה מחזירה תמיד מחרוזת מהרשימה המקורית (indexOf על הרשימה המאוחדת) — כל 11 הקוראים (default_commentators ×2, page_shape_screen, page_shape_commentary_selection ×4, page_shape_default_commentators ×4) מקבלים שם קיים.
איחוד שני העותקים בחיפוש (FoundationalBookClassifier._normalizeQuotes, SearchCatalogueOrderHelper.topCategoryOrder) — אותה המרה בדיוק, בלי שינוי התנהגות; _normalizeQuotes לא נשאר בשימוש בשום מקום.
הערה (לא חוסם): העתק שלישי זהה נשאר ב-biographies_repository.dart:445 — מחוץ לתחום.
בדיקות -j 1 על 22 קובצי בדיקה שמייבאים את הקבצים שנגעו/את הקוראים: ענף 454/454; dev 449/449 (+5 החדשות).
analyze/format נקיים על 6 הקבצים; ui_lint 0 הפרות חדשות. merge-tree: dev נקי; אין התנגשות חדשה מול אף PR פתוח (כולל 7998/7999/8003/8004).
אין הגדרה חדשה.
