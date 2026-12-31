NOT READY
SCOUT DONE: אין באג באפליקציה. ה-0 של חיפוש בתוך ספר דרך המנוע היה בעיה של הרתמה של all8440 בלבד. אין ענף fix/inbook-engine-facets-3012 ואין commit לאפליקציה.
נבדק על upstream/dev ‏aa70ad07f, ‏Flutter 3.50.1, ספרייה v44 (seforim.db של v44-20261218123905) ואינדקס של המנוע הנוכחי (otzaria_search a4748615) שנבנה עם LibraryIndexJob של האפליקציה (8.5 דקות).
הבדיקה עוברת דרך הקטלוג האמיתי של האפליקציה (LibraryProviderManager.buildLibraryCatalog), ‏SearchRepository וה-gateway האמיתיים, ושולחת את הבקשה בדיוק כמו החלונית (text_book_search_screen.dart): ‏facets ריקים, ‏lineRanges=[BookLineRange('id:N', 0)], ‏limit 1001.
תוצאות ("שבת"): ברכות: רגיל 27, רגיל + קידומות דקדוקיות 44, מתקדם + קידומות דקדוקיות 44. בית יוסף: 1001 בכל ההגדרות (התקרה). אותם מספרים בדיוק עם facet '/' (מה שהרתמה עשתה) ועם ה-facet של הספר. אין אף תוצאה מספר אחר.
הסיבה בקוד: SeforimCatalog.booksFor מתייחס ל-facets ריקים ול-'/' באותו אופן (cats.isEmpty || c == '/'), ו-_scoped מצמצם את החיפוש לספר לפי filePath של הטווח. ב-v44 אין לספרים הרשמיים מזהה חיצוני (אין עמודה כזאת בטבלת book), ולכן המפתח תמיד 'id:N' והמנוע מוצא אותו.
אותו דבר גם בספרייה קטנה (SeforimTestLibrary): בקשת החלונית מחזירה את השורות הנכונות בכל מצב.
גם אילו המנוע היה מחזיר 0, החלונית עוברת לסריקה מקומית עם אותו מתאם (#4135, #7977), כך שהמשתמש לא היה רואה רשימה ריקה.
את הסיבה המדויקת ל-0 ברתמה לא שחזרתי. הרתמה בנתה קטלוג ידני (TextBook עם id וכותרת בלבד, בלי buildLibraryCatalog ובלי buildLibraryIndex של האפליקציה), ולכן אין לזה משמעות לאפליקציה.
ממצא לצד הבדיקה, לא באג: במצב רגיל "קידומות" (הכלליות) מסוננות בכוונה (normalizeParametersForMode, ‏exactWordOptionKeys). לכן "רגיל + קידומות" נותן 27 כמו רגיל.
הרתמה והתוצאות: wip/fix-inbook8440b @ a2dcdb384 (test/inbook8440b: real_library_test.dart, fixture_probe_test.dart, idx_build_test.dart). הרצה: LD_LIBRARY_PATH=<תיקייה עם libzstandard_linux_plugin.so שמצביע על libzstd.so.1> LIB=<תיקייה עם seforim.db> IDX=<שורש האינדקס> flutter test test/inbook8440b/real_library_test.dart
אפשרות להחלטת הרכז: אין היום בדיקה שמריצה את בקשת החלונית (facets ריקים + טווח) מול המנוע האמיתי. כל בדיקות המנוע הקיימות שולחות bookPath. fixture_probe_test.dart יכולה להפוך לבדיקת רגרסיה קטנה, אם רוצים.
