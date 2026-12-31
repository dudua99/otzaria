READY
QA בלתי תלוי של speed34. ענף perf/screens-3112 @ c301c78bd (3 commits מעל dev ‏7c7efc06c). לא נוספו commits.
כותרת PR: ביצועים: עץ הספרייה בונה מחדש רק את השורות שהשתנו (חץ במקלדת, פתיחה וסגירה של תיקייה)
אימות הכישלון: library_tree_rows_rebuild_test הועתק ל-dev. שם 0 עברו ו-3 נכשלו. בענף 3 עברו.
קריאת הקוד, שורה אחר שורה:
- כל פרמטר ש-_treeRow, ‏_categoryRow, ‏_bookRow ו-LibraryShowMoreRow מקבלים נמצא ברשימת הערכים של המטמון.
- הסגירות קוראות רק ערכים מהרשימה, או מצב חי בזמן הלחיצה (_isBackgroundOpenPressed, ו-context.settingsText בתוך menuBuilder).
- ל-Book ול-Category אין operator ==, ולכן ההשוואה לפי זהות. אין השמה בזמן ריצה לשדות author/heDesc/title/description (git grep).
- closedBranches, ‏hiddenBooks ו-parentPath הם int/String, ולכן אין החטאה קבועה של המטמון.
- LibraryCategoryRow, ‏LibraryBookRow ו-LibraryBranchSurface קוראים רק תלויות ירושה (Theme, ‏MediaQuery, ‏settingsText). כשהן משתנות השורות נבנות מחדש גם מהמטמון.
- ניסיון לשבור, בבדיקה משלי (לא נשמרה): רענון ספרייה עם אובייקטים חדשים ומחבר אחר בזמן שהתיקייה פתוחה. השורה מציגה את המחבר החדש: עבר.
- לא נמצא מקרה שבו התוצאה נעשתה גרועה יותר למשתמש.
בדיקות:
- test/library: ענף 491/0, ‏dev ‏488 עם 3 נכשלות (החדשות).
- 5 קבצים מחוץ ל-test/library שמייבאים את החלונית: ענף 495/0, ‏dev ‏495/0.
analyze: נקי. format: נקי. ui_lint: יציאה 0. baseline.json, ‏pubspec.yaml ו-pubspec.lock לא השתנו.
merge-tree: נקי מול dev ‏f7585107a ומול #8599. מבין 80 ה-PRs הפתוחים זה היחיד שנוגע בקובץ.
הערה קטנה, לא חוסמת: המטמון שומר ווידג'ט לכל שורה שנבנתה בעץ הנוכחי. בגלילה על עץ פתוח מאוד הוא גדל לפי מספר השורות שנבנו, והוא מתנקה בכל בניית עץ.
הcommit השלישי הוא הערה בלבד. כותרתו אומרת שאפשר לאחד אותו עם הקודם. זה לא נעשה כאן, כי אסור לשכתב היסטוריה.
בדיקה ויזואלית מקומית: לא נדרשת. אין שינוי במראה.
