LIBRARY: Otzaria/SeforimLibrary — מובאות בתוך הטקסט נשמרות כבסיס מוצהר (baseProvenance=2 לפי זוג ספרים): 4,197 פסקאות ב-62 מפרשי שו"ע ב-v43 עם כמה בסיסים, ותוויותיהן לא מקושרות (ש"ך יו"ד: 377)
NOT READY לקוד אפליקציה. אין ענף ואין PR. מקרה (ב) לפי notes/7315a.md.
3855 שורה 7458 (סמן "סעיף יח", מתחת לכותרת "סעיף קטן נ"): שני קישורי COMMENTARY עם prov 2, מקפט, יח (הנכון) ומקפט, כה. השני נוצר מהמובאה "כדלקמן סכ"ה" בטקסט. declaredSectionSourceForLine מחזיר null בכוונה. אותו דבר ב-7452, 7454, 7456, 7468 ו-7470.
המקור: computeBaseProvenance ב-SefariaLinksImporter.kt (SeforimLibrary 1ccca15). הערך תלוי רק בזוג הספרים, כך מאז 95796c04. האפליקציה (#6296, df879a622) מניחה שהוא בסיס לכל שורה.
אומת דרך מסלולי האפליקציה (TextBookRepository/DatabaseLibraryProvider) על seforim.db של v43 ו-upstream/dev 161265224c. הקבצים probe-*.txt ו-ambiguous-per-book-v43.tsv בענף הזה.
הצעה לספרייה: להשאיר prov 2 רק לבסיס שתואם את סעיף ה-alt structure של השורה, ולהוריד את השאר ל-0. פירוט ב-BODY.md. patch קוד לא נכתב, כי אי אפשר לבנות ולבדוק כאן (ספריא חסומה).
חלופה באפליקציה (MAINTAINER DECISION): לבחור בין כמה בסיסים לפי סמן הסעיף הקרוב (_sectionMarkersByLine). זה כללי, אבל משנה את הכלל השמרני של #6296.
