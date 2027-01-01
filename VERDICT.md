READY
QA עצמאי של func39. הענף refactor/func39 @ af25171d93 (בסיס upstream/dev 23f98fdfd9, שהוא עדיין ה-dev העדכני). לא נדחפו commits של QA: לא נמצא מה לתקן.
כותרת PR: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func39). אין issue (מתאים ל-PR המאוחד של ארגון הקוד).
קריאת ה-diff שורה-שורה: העברה בלבד, באותו סדר.
- processTorah: pageFactor עוברת כפרמטר, ו-`p = end` נשאר בתוך אותה לולאה. display נבנה לפני _shareShiraPageWidths בדיוק כמו קודם.
- readMetadataSync: כל היציאות המוקדמות (return null) קורות לפני שינוי כלשהו ב-tableEnds, ולכן הן זהות ל-continue של קודם. שתי המתודות החדשות נקראות בתוך ה-try, ולכן כל חריגה עדיין מחזירה null, והקובץ נסגר ב-finally.
- _parseRelease: אותן שגיאות באותו סדר (קודם malformed של body, אחר כך releaseUnverified, ואז artifactNotPublished לפי assetDigest ואחר כך notesDigest), ואותו ערך published.
אפיון עצמאי (קובץ בדיקה זמני, הורץ על dev ועל הענף, הפלט זהה בייט-בייט):
- processTorah, ב-40 צירופים: אחיד ושני גופני סת"ם נמדדים × 4 שיטות × 2 נוסחים, שלוש צורות הטעמים ותורה חלקית. כל שדות השורה נכללו בהשוואה.
- readMetadataSync על 126 גופנים ועל 1,260 עותקים קטועים או משובשים (511 מהם מחזירים null, 749 פלט חלקי).
בדיקות קשורות (tikkun_korim, semantic_search, utils/file, theme, library_mirror_semantic_vectors), ‏-j 2: ענף ‏+3206 ~56 -1, ‏dev ‏+3206 ~56 -1. הכשל זהה בשני הצדדים: semantic_models_test "מחיקה שנכשלה באמצע…", כי הריצה היא כ-root.
flutter analyze על כל הפרויקט: נקי. dart format על שלושת הקבצים: 0 שינויים. ui_lint --check: 0 חדשות.
קונפליקטים: merge-tree מול dev נקי. אף אחד מ-73 ה-PR הפתוחים לא נוגע בשלושת הקבצים, ואין קונפליקט חדש. ענפי ה-refactor/perf שלנו לא נוגעים בהם (חוץ מ-refactor/in-book-search-state-1692 הנטוש מנובמבר, שכבר מתנגש ב-6,801 קבצים).
שאלות של Y-PLONI מסעיף 8 של QA.md (מצב מול החלטה, רצפים מהירים, חלון שני וכו') לא רלוונטיות: אין שינוי התנהגות, אין מצב ואין אירועים.
בדיקה ויזואלית: לא נדרשת, אף מסך לא השתנה.
