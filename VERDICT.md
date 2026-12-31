READY
ניקוי dead31: ארבעה פריטים בלי שום שימוש הוסרו, commit לכל פריט, בלי שינוי בהתנהגות.
ענף: refactor/dead-3112 @ de9c6d3db, מעל upstream/dev df9820af5. נמחקו 71 שורות ונוספה שורה אחת.
כותרת ל-PR: "ניקוי: הסרת קוד שאיש אינו משתמש בו (sqlite_auto_extension, RetryableInit, migrationLinesToText, decodePatchToFile)"
ההוכחה לכל פריט נמצאת ב-TABLE.tsv: חיפוש בכל המאגר, ה-commit שבו נעלם הקורא האחרון, ואף PR פתוח לא מוסיף שימוש.
flutter analyze על כל הפרויקט נקי. dart format ו-ui_lint נקיים, וה-baseline לא השתנה.
12 קבצי בדיקה קשורים: בענף 119 עברו, 16 דולגו, 2 נכשלו. ב-dev אותו דבר בדיוק (אותם שני כשלונות של library_index_life, כי הבדיקות רצו כ-root).
merge-tree מול 71 ה-PR הפתוחים: אין התנגשות חדשה. לא נגעתי באף קובץ ש-PR פתוח משנה.
השארתי בכוונה: isPunctuationOnlyAnchor ו-resetPrivateUpdateDirectoryForTesting, כי הקבצים שלהם נמצאים ב-PR פתוח. גם הכפילות של embedded_text נשארה, כי הקובץ חייב להישאר זהה למנוע.
לא חיפשתי פרמטרים שמקבלים תמיד אותו ערך מעבר לקבצים האלה. הסבב היה קצר, ואפשר להמשיך בסבב נוסף.
אין שינוי חזותי, ולכן אין צילומים.
