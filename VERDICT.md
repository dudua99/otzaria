READY
אפשרות א ל-#7057 (palmoni5): דלתא בכונן FAT32 נעצרת בתוך ה-transaction לפני שהמסד עובר 4GiB−1. Refs #7057.
אפליקציה: ענף fix/library-update-fat32-delta-limit-7057 @ cddc4ab0416e9848e6f8e90a90887e5420c4e150. שני קומיטים מעל upstream/dev 389c137e4: בדיקה 767ae3b2d, תיקון cddc4ab04.
כותרת ה-PR: תיקון issue #7057 — דלתא בכונן FAT32 נעצרת לפני שהמסד עובר 4GiB-1
תלות: ה-PR מתקמפל רק אחרי שהשינוי ב-otzaria_library_updater ימוזג והפין יעודכן. ה-PR של האפליקציה צריך להמתין לכך, או לקבל קומיט bump של הפין לפני המיזוג.
updater (הכנה בלבד, לא נדחף לשום מקום ב-Otzaria): updater.patch (git format-patch על main 94e1bf1, חל גם על הפין 1ad7567a3) ו-UPDATER_PR_BODY.md באנגלית, בסגנון ה-PR-ים הממוזגים שם.
updater: apply(maxDatabaseBytes) קובע PRAGMA max_page_count לפני ה-BEGIN. כשל SQLITE_FULL כשיש לפחות 1MiB פנוי נזרק כ-PatchApplyDatabaseSizeLimitException. הסיבה: אחרי rollback של הפקודה שנכשלה, page_count כבר לא מבחין בין מגבלה לבין דיסק מלא. כשאין מידע על מקום פנוי, נזרקת החריגה המקורית כמו היום.
בדיקות אפליקציה (test/library_update + test/empty_library): בענף 971 עברו, 4 דולגו ו-5 נכשלו. בבסיס 969/4/5. אותן 5 נכשלות בשניהם בגלל root. נוספו 2 בדיקות חדשות. בדיקת ה-FAT32 נכשלת על dev.
בדיקות updater: 1071/10/2 מול 1068/10/2 ב-main. אותן 2 נכשלות בגלל root. נוספו 3 בדיקות חדשות (WAL, DELETE ומגבלה שלא מושגת).
flutter analyze (כל הפרויקט), format ו-ui_lint נקיים. merge-tree נקי מול dev ומול כל ה-PR-ים הפתוחים. מיקום הפרמטרים שונה כדי לא להתנגש ב-#7375 של YMP112.
הערה ל-#7375: אם הוא ימוזג קודם (החלה בשרשרת בטרנזקציה אחת), צריך להעביר את maxDatabaseBytes גם ל-API של השרשרת ב-updater.
אין הגדרה חדשה. בדיקה ויזואלית לא נדרשת: אין שינוי UI, וההודעה זהה ל-#7549.
