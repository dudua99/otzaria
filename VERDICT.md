READY
QA בלתי תלוי ל-prbody/pdf8565-fix2. ענף fix/personal-pdf-same-name-8565 @ 5a59050bf, על dev ‏7c7efc06c (dev לא זז). לא שיניתי קוד ולא דחפתי לענף.
כותרת PR: תיקון issue #8565 — ספר טקסט מציע רק את מהדורת ה-PDF שלו. Fixes #8565.
נכשל ב-dev: 11 בדיקות האימות נכשלות ב-dev. בדקתי את 3 הקבצים get_companion_book, companion_pdf_personal_folder_8565 ו-find_ref_format_choice: ב-dev עברו 29 ונכשלו 11, ובענף כולן עוברות.
התאמה להכרעה (notes/dec31.md 18:15Z): ספר טקסט מקבל PDF רק מאותו מקור ומאותו מדף, או מסכת בבלי מצורפת. PDF -> טקסט לא השתנה, כי _offersOwnPdfOnly חל רק כשמבקשים PDF לספר טקסט. גרסאות.csv הוא מסלול נפרד: getPersonalVersionsOf ב-ParallelEditionsService, ולא getCompanionBook. הבדיקה של f3c51645d התהפכה וזה כתוב ב-BODY.
מה בדקתי:
- PDF רשמי במצב מסד הוא רק מסכת בבלי מצורפת עם מזהה talmud-pdf:, והיא מותרת גם ממדף אחר. ב-v45 אין ספרי PDF בטבלת book. ה-PDF של HebrewBooks הוא העתק לתצוגה בלבד (hebrew_books_tree_merge) ואינו נכנס לחיפוש המלווה.
- לשונית שמורה: TextBook.fromJson שומר id, categoryId ו-categoryPath, ולכן _shelfOf מוצא את המדף. יעד קישור (targetBookOf) נושא categoryId ו-source.
- מקרה קצה שנשאר: ספר שיש לו רק כותרת (searchResultBook כשהספר לא נמצא, main_window_screen:2713) לא מוצא את המדף שלו. לכן הוא לא יקבל PDF מאותו מדף, אבל מסכת בבלי מצורפת עדיין תוצע. היום רק PDF אישי יכול להיות במדף כזה, ולכן ההשפעה זניחה. זו גם הסיבה לשינוי ב-text_book_screen_actions_test: לספר הבדיקה לא היה מזהה ולא צומת קטגוריה.
- עלות: ספר בלי צומת קטגוריה עובר סריקה גלובלית נוספת אחת (getCompanionBooks), פעם אחת בכל לשונית, אחרי שהתוכן נטען (_resolveCompanionPdf). ספר עם צומת קטגוריה לא משלם יותר מבעבר.
- לשוניות PDF פתוחות לא מושפעות: הקוראים מצד ה-PDF מעבירים pdfBook במפורש.
בדיקות (225 קבצים, כל קובץ ב-test שמזכיר getCompanion* או PdfBook(): בענף 4657 עברו, 1 דולגה, 6 נכשלו. ב-dev ‏4649 עברו, 1 דולגה, 6 נכשלו. אותם 6 כשלים בשניהם: 3 קובצי עזר בלי main, plugin_bridge_adapter (כשל כתיבה), ו-2 ב-library_index_life. שלושת האחרונים תלויים בסביבה (ריצה כ-root). המחבר מדד 2316/7/0 מול 2308/7/0 על 179 קבצים.
analyze ו-format מהמחבר. ui_lint ללא שינוי ב-baseline (רק lib/library/models/library.dart שונה).
התנגשויות: merge-tree מול dev נקי. 86 ראשי PR של upstream מ-#8300 ומעלה שעוד לא מוזגו: אין התנגשות חדשה. אף PR פתוח לא נוגע ב-library.dart.
אין הגדרה חדשה ואין שינוי ב-pubspec.
להחלטת המתחזקים: כמו ב-BODY (זיהוי מסכת מצורפת בקטלוג הקבצים לפי המדף "תלמוד בבלי" שבשורש).
בדיקה ויזואלית: לא נדרשת. בדיקה ידנית מומלצת: בראשית עם PDF אישי בשם "בראשית" (אסור שיופיע לחצן PDF), ומסכת בבלי עם התיקייה המצורפת (הלחצן נשאר), גם אחרי פתיחה מחדש של האפליקציה.
