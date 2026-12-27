READY
ענף: perf/search-lexicons-on-demand-load-engine @ 144763258 (ללא שינוי מה-QA; לא נדחפו קומיטים).
כותרת PR: ביצועים: מילון ראשי התיבות ומילון התרגום הארמי נטענים רק לחיפוש שמבקש אותם
Refs #1692 (אין issue משלו; משימת ביצועים).

- כשל ב-dev: הבדיקה החדשה ב-dev e34af2750 ‏‎+0 ‏-2 (Expected: null, Actual: TranslationLexicon), בענף ‎+2.
- קוראי המילונים: רק options() (seforim_search_engine_operations.dart:122-123). כל הקוראים של options()/_scoped(): _hits (כולל _identicalText/_stream/_list/_page), _counts (כולל _facets), primeReaderHighlightPattern (כולל warmUp), preparePdfWordHighlightPattern — כולם ממתינים ל-lexiconsFor לפני הבנייה. smartOptions בונה בקשה בלי אפשרויות מילה. אפשרויות גלובליות מורחבות לכל מילה באפליקציה (expandGlobalOptionsToWords), ולכן asks() רואה אותן.
- במנוע (otzaria_search 4e36d34): המילונים נקראים רק כשאפשרות המילה דלוקה (otzaria_query.dart:391-397, 563, 693). אין מצב שבו חיפוש בלי האפשרות מקבל תוצאה אחרת.
- רצפים מהירים: 3 חיפושים ראשונים במקביל = טעינה אחת ותוצאה זהה; מילה שלילית לבדה טוענת רק את מילונה; כשל פענוח מחזיר null כמו ב-dev ומנסה שוב בחיפוש הבא.
- מחיר לאחרים: אין קריאה נוספת בשום פעולה; פחות עבודה בכל הפעלה. המחיר היחיד: חיפוש מתקדם ראשון עם "ראשי תיבות"/"תרגום ארמי" ממתין פעם אחת (~0.4 s). לא מצאתי מקרה שבו התוצאה למשתמש נעשית גרועה יותר.
- בדיקות (200 קבצים: test/search + כל מי שמזכיר את הקבצים/searchTexts): בענף ‎+2,488 ‏~6 ‏-5, ב-dev ‎+2,486 ‏~6 ‏-5; 5 הכשלים זהים (root: app_paths x2, plugin_bridge_adapter, library_index_life x2).
- dart analyze / dart format נקיים על 3 הקבצים; ui_lint --check: 0 חדשות; אין שינוי ב-pubspec.
- merge-tree מול upstream/dev נקי. שני קבצי lib נוצרו ב-#8213 (e34af2750); אף PR עם ראש ב-upstream (#7600 ומעלה, 345 refs) לא נוגע בהם מלבד #8213 שמוזג — אין התנגשות חדשה.
- לא נמדד ב-QA: זמן הפתיחה באפליקציה אמיתית (סומך על מדידת הכותב; הבדיקה הסופרת מוכיחה שהפענוח לא רץ בפתיחה).
- בדיקה ויזואלית מקומית: לא נדרשת (אין שינוי תצוגה).
