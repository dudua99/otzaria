READY
תיקון קטן אחרי צילומי 8220b: מסך השגיאה של ספר שלא נמצא הציג "Bad state: הספר לא נמצא במסד הנתונים". עכשיו הוא מציג רק את הטקסט בעברית.
ענף: fix/renamed-book-saved-tab-8220 @ d9aca02c7 (שמונה קומיטים מעל dev 5d32e38bf; נוספו שניים מעל 5c11a284a, בדיקה ואחריה תיקון).
כותרת ה-PR (ללא שינוי): תיקון issue #8220 — לשונית שמורה של ספר ששמו שונה בעדכון הספרייה נפתחת ריקה
איך: בדקתי איך שאר הודעות TextBookError בבלוק מקבלות טקסט נקי. אין דרך כזאת: שלושת ה-emit של TextBookError בונים את ההודעה מ-e.toString(), וה-throw של 5c11a284a היה היחיד בבלוק. לכן במקום StateError נזרקת חריגה פרטית קטנה `_BookNotFound` (סוף text_book_bloc.dart), שה-toString שלה הוא TextBookMessages.bookNotFoundInDatabase. אין שינוי במסך עצמו.
בדיקה: missing_book_not_blank_test מצפה עכשיו להודעה המדויקת. היא נכשלה על 5c11a284a ועוברת ב-d9aca02c7.
test/text_book + test/tabs: בענף ‎+5195 ~1 -0, ועל 5c11a284a ‎+5195 ~1 -0.
analyze, format ו-ui_lint נקיים, וה-baseline לא השתנה. מול 54 ה-PR הפתוחים אין התנגשות חדשה. שבעה מהם נוגעים בבלוק ומתמזגים כמו על dev.
צילום חוזר של הזוג missing_book בלבד, עם אותו harness ‏(shots_8220_test.dart מ-prbody/8220b-shots), אותו seed (TabsRepository.importRaw) וספרייה v44-20261218123905 (sha256 של הארכיון 13ba97ef…fc7, תואם). הבנייה: Linux native debug ב-Ubuntu 24.04, ‏Xvfb + openbox, ‏Flutter 3.50.1, ממשק בעברית, 1280x800, ‏DPR 1, ערכת נושא בהירה.
qa-shots/8220-real2 @ c9c5ef3c3: before_missing_book.png (אותו קובץ dev מ-8220-real), after_missing_book.png (חדש), missing_book_before_after.png. הקישור ב-BODY עודכן. זוג 1984 נשאר מ-8220-real @ 29377d671.
יומן AFTER: ‏state=TextBookError message="הספר לא נמצא במסד הנתונים", ‏error text widget: "הספר לא נמצא במסד הנתונים", ממשק בעברית, אין snackbar, דיאלוג או אינדוקס, ואין FLUTTER ERROR. לשונית 1984 באותה ריצה: 952 שורות, שורה 416, "דף סה:", והתמונה זהה לצילום הקודם (0 פיקסלים שונים).
בדיקה מספרית בלי לפתוח תמונות: מול צילום ה-AFTER הקודם השתנו 14,756 פיקסלים, בשורת ההודעה (y≈400) ובפינה הימנית התחתונה. בצילום הקודם היה שם רכיב נוסף. בצילום החדש הפינה זהה לפיקסל לצילום של dev.
להחלטת המתחזקים: כמו ב-8220b (189 כותרות נוספות ששונו ואינן בטבלה).
