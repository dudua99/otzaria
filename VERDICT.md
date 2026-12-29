READY
ANDROID-LOCAL-CHECK: Android (API 34, emulator or device), RTL, Hebrew UI, regular and compact density: open a PDF, go 3→5→7→9, then tap at the edges of the back button (start edge, top/bottom, next to the divider) and of its arrow; every tap must act (back / list). Same in a text book (reader-back-location). Look at the toolbar width.
ענף: fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a (על dev 2f553ff46, 10 קומיטים: 7 של #8307 כמו שהם, ועוד 3 חדשים).
כותרת ה-PR: תיקון issue #8234 — רשימת מיקומים קודמים בכפתור החזרה של PDF (Fixes #8234). אם רוצים PR המשך נפרד: "תיקון המשך ל-#8307 — שטח מגע של 48×48 לכל חלק של כפתור מפוצל".
מה חדש לעומת #8307 שנסגר: BarSplitButton תופס במגע (BarButton.isTouch) לפחות 48×48 לכל חלק, בכל צפיפות ובשני הכיוונים; במחשב אין שינוי במידות (67/61). toolbarWidth(touch) ו-ActionButtonData.touchToolbarWidth מעדכנים את החישוב של "עוד". הריפקטור לכפתור אחד לכל הקוראים נשמר.
בדיקת אימות: test/widgets/controls/bar_split_button_touch_target_test.dart — לפני התיקון 8 מקרי מגע (Android/iOS × צפיפות × כיוון) נכשלים, אחרי כל 21 עוברות.
סוויטה (129 קבצים קשורים, -j 1): ענף 2054 עוברות / 2 מדולגות / 0 נכשלות; dev 2029 / 2 / 0. בשניהם 2 קובצי עזר בלי main נכשלים בטעינה (קיים).
שתי בדיקות קיימות לחצו על מרכז הכפתור המפוצל (שבמגע הוא עכשיו הקו בין החלקים); עכשיו הן לוחצות על אייקון הסימנייה (קומיט נפרד).
analyze / format נקיים; ui_lint: אין הפרות חדשות, baseline לא השתנה. merge-tree מול 54 ה-PR-ים הפתוחים (כולל #8419): אין התנגשות חדשה.
פתוח להחלטה (ב-BODY): שני חלקים של 48 לא נכנסים ברוחב של כפתור אחד, ולכן במגע הכפתור המפוצל רוחבו 101 (ב-dev "חזרה" של PDF הוא 52, כל כפתור מפוצל היום 67). הכפתורים שאחריו זזים, ובחלונית צרה עוברים ל"עוד" מוקדם יותר, במגע בלבד. את "בלי להזיז את שאר הכפתורים" אי אפשר לקיים מילולית עם שני חלקים של 48. החלופה (לא מומשה): במגע כפתור אחד של 48 ורשימה בלחיצה ארוכה.
אותו תיקון חל על כל הכפתורים המפוצלים (גם "חזרה" של ספר טקסט, שב-dev כבר מפוצל וקטן במגע). זה מכוון: הבעיה ברכיב.
#8331 (fix/back-history-duplicates-8331 @ 784899f1b): לא נדרש לקוד הזה. הוא משנה רק את LineScrollController._rememberPosition, ונכנס בנפרד. כשהוא ימוזג, אותו כלל אפשר להחיל על PdfLocationHistory.
צילומים: לא צולמו מחדש. מראה המחשב זהה ל-#8307 (qa-shots/8234-real @ 3569ae769), אבל הסרגל של dev השתנה מאז (#8306/#8309). צריך צילומי אמת לפני/אחרי ב-Linux, ותמונה ב-Android (ההערה REAL SHOTS NEEDED ב-BODY).
הערות שוליים: נשאר ענף עזר wip/fix-re8307-final (המחיקה שלו נחסמה, 403); אפשר למחוק אותו.
