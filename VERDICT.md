READY
QA בלתי תלוי ל-7659 (prbody/7659-fix). לא הוספתי קומיטים.
ענף: feat/text-drag-out-all-views-7659 @ 77aa54f45. הענף נמצא מעל upstream/dev העדכני (e0293da15), ויש בו שלושה קומיטים: בדיקה, תיקון, וחזרה ל-SelectionArea רגיל.
כותרת PR: תיקון issue #7659 — גרירת טקסט נבחר החוצה גם בהערות ובחלונות הקריאה
‏Refs #7659. הנושא עדיין פתוח, אין בו תגובות ואין PR אחר שמטפל בו.
כשל על dev: שתי בדיקות AppSelectionArea נכשלות. בדיקת Quill לא מתקמפלת. בדיקה התנהגותית ב-dev מראה שאין SelectedTextDragRegion בתוך PersonalNoteContentView. בענף כל שלוש הבדיקות עוברות.
שורש התיקון: מקום אחד משותף, AppSelectionArea, ועוד גוף ה-Quill. הוא משתמש באותו SelectedTextDragRegion ובאותה בדיקת העתקה של המו"ל (_captureProtection + ensureCopyAllowed). זה לא עטיפה, ואי אפשר לעשות את זה בפחות שורות. רוב ה-diff ב-app_selection_area הוא הזחה.
רגרסיות: בדקתי את הקינון. AppSelectionArea לא נמצא בתוך אזור הגרירה של רשימת המפרשים, כי notesFooter נמצא בלשונית PersonalNotesSidebar. התצוגה המקדימה של קישור היא overlay. במגע לא השתנה כלום, כי _down מסנן כל מה שאינו עכבר. getPlainText של Quill מחזיר רק את הבחירה, ו-getPositionForOffset מקבל קואורדינטות גלובליות. בדקתי את שניהם במקור של החבילה.
בדיקות (‎-j 1, 338 קבצים קשורים): בענף עברו 5250, נכשלו 0 ודולגו 0. ב-dev עברו 5247, נכשלו 0 ודולגו 0. ההפרש הוא שלוש הבדיקות החדשות.
analyze ו-format נקיים. ui_lint: אין הפרות חדשות, וה-baseline לא השתנה.
התנגשויות: merge-tree מול dev נקי. מול 58 ה-PRs הפתוחים אין התנגשות חדשה, ואף אחד מהם לא נוגע בשלושת הקבצים.
הגדרה חדשה: אין.
להחלטת המתחזקים: גם חלונות מידע וכרטיסי כלים מקבלים עכשיו גרירה, כי הם משתמשים ב-AppSelectionArea.
בדיקה חזותית: אין שינוי בממשק. מומלץ לבדוק ידנית ב-Windows שגרירה מהערה מעוצבת (Quill) מגיעה ל-Word, ושבחירת Quill לא מתנהגת בצורה מוזרה כשהגרירה מתחילה. את זה אי אפשר לבדוק ב-widget test.
סביבה: Flutter 3.50.1, Linux. כדי לבנות את super_native_extensions צריך apt libgtk-3-dev.
