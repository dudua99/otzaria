READY
בדיקה עצמאית (QA) של test/audit-user-content-import-ta10-20, ראש b869d4fac (לא נוספו קומיטים).
כותרת PR: בדיקות user_content_import: הסרת שתי בדיקות כפולות
הסרה 1 (removeAll בלי נעילה): המקבילה ':238' מריצה את אותו removeAll על אותו קובץ ובודקת את אותן שתי תוצאות ועוד ok; ב-removeAll אין ענף שתלוי בנעילה (_serial → _onOwnConnection → _removeAllFiles), כך שאין מסלול שרק הבדיקה שהוסרה עוברת בו.
הסרה 2 (כתובת טקסטואלית): המקבילה ':65' מייבאת את אותה כתובת "רטו א" עם אותו fakeResolver ובודקת targetLineIndex 41 ו-targetRef; היעדר עמודת יעד_אישי בבדיקה שהוסרה נבדק בעוד כ-10 בדיקות באותו קובץ.
4 המוטציות שב-BODY שוחזרו בעותק נפרד, וכולן נתפסות בבדיקות שנשארו:
- resolved→0 (user_content_importer.dart:954): נכשלות 'קולט דור וקישורים' ו'כתובת וספר חוזרים נפתרים פעם אחת'.
- targetRef: null (שורה 985): נכשלת 'קולט דור וקישורים'.
- בלי DELETE FROM user_import_file: נכשלות 'removeAll ממתין לנעילה' ו'מופעי ספרייה על אותו מסד'.
- בלי clearAllUserContent ב-_removeAllFiles (שורה 370 בלבד): בדיוק 4 נכשלות, ביניהן 'removeAll ממתין לנעילה'.
test/user_content_import (Flutter 3.50.1, עם כיסוי): בסיס 48208cfd8 271/0/0, ענף 269/0/0.
כיסוי: אין שורת lib שאבדה (השוואה מלאה של lcov). תיקון קטן ב-BODY: "150/150" ו-"381/381" נוסחו מחדש כשורות מכוסות מתוך 157/437 (הנתונים זהים בבסיס ובענף).
"מי משתמש": custom_folders_bloc.dart:585 (removeAll), user_sidecar_sync.dart:304 (importContents), importFiles בלי קורא ב-lib — אומתו ב-git grep.
analyze/format נקיים; רק test/ (27-); אין תג issue בשורות שהוסרו; מיזוג נקי גם מול upstream/dev העדכני 5af2c4187.
להחלטת המתאם: שני הקבצים ברשימת הקבצים שנחסמו בגלל #7286. אומת: #7286 סגור, ואף אחד מ-69 ה-PRs הפתוחים כעת לא משנה את שני הקבצים (ראשי כולם נמשכו ונבדקו מול merge-base).
