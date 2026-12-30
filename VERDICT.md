NOT READY
NEEDS REPORT: בדוח e5f0ef12 (diagnostics.json / errors) — נתיב ה-executable, נתיב הספרייה (libraryPath) ומצב ההתקנה (portable/perUser), והאם יש שגיאות WebView/תוסף (שם התוסף, URL שנכשל, הודעת console) בזמן שהתיקייה נקראה "אוצריא". בדיאגנוסטיקה הנוכחית התיקייה כבר שונתה ל-D:\אוצריא98.3, ולכן הדוח מראה רק את המצב התקין.

לא שוחזר ולא נמצא מנגנון בקוד, ולכן אין תיקון (לפי הכללים: בלי שחזור ובלי סיבה מוכחת אין תיקון ספקולטיבי).

מה נבדק על upstream/dev 9d6985205:
- כל מקום ב-lib/, packages/, windows/ ו-installer/ שמחפש "אוצריא" בנתיב: he_categories_enricher.dart:139 (indexOf הראשון — באג אמיתי אך רק בהעשרת קטגוריות כ-fallback, לא נוגע לתוספים), category_settings_utils / book_details_service / libraryDisplayPath (נתיבים יחסיים בלבד), app_paths._detectBundledLibraryPath (לא רץ ב-Windows), managed_paths (יחסי לשורש ההתקנה). אף אחד מהם לא מגיע לגשר התוספים או להגשת קובצי התוסף.
- גשר התוספים: libraryPath שמוחזר לתוסף הוא נתיב יחסי מה-DB; categoryPath מעץ הקטגוריות; אין פיצול נתיב מוחלט.
- הגשת קובצי התוסף (plugin_asset_scheme, plugin_path_safety): בדיקה אמיתית עם תיקיות זמניות <tmp>/אוצריא/otzaria_data/plugins/... מול <tmp>/אוצריא98.3/... — resolvePluginAssetFile, pluginAssetUri, resolveWithinRoot, canonicalizeNearestExisting נותנים תוצאה זהה בשני השמות (2/2 עברו). ה-URI הוא otzaria-plugin://<id>/index.html ואינו מכיל את שם התיקייה.
- runner של Windows: חיפוש חלונות נעשה לפי class (FLUTTERVIEW / FlutterTaskRunnerWindow), לא לפי כותרת, כך שחלון סייר בשם "אוצריא" לא מתבלבל איתו.
- flutter_inappwebview (fork, 7db7001e): אין שימוש בשם תיקייה.

שאלות למדווח (מדויקות):
1. איזו תיקייה בדיוק נקראה "אוצריא": תיקיית התוכנה (שבה otzaria.exe ו-otzaria_data), או תיקיית הספרייה? מה הנתיב המלא (למשל D:\אוצריא\otzaria.exe)?
2. האם תיקיית הספרייה (עם התיקייה הפנימית "אוצריא" של הספרים) יושבת בתוך אותה תיקייה, כלומר D:\אוצריא\אוצריא\...?
3. מה רואים בפועל: מסך לבן/ריק בלשונית התוסף, הודעת שגיאה, או שהתוסף נפתח אבל לא מזהה את הספר/הדף הפתוח? באיזה תוסף (למשל "תמונות MDY") ובאיזה ספר?
4. האם זה קורה גם בתיקייה חדשה בשם "אוצריא" עם התקנה נקייה (בלי להעתיק otzaria_data ישן)?

ענף: fix/plugin-folder-name-8531 לא נוצר בפועל (אין קומיטים). לא נפתח PR.
