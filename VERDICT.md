READY
QA בלתי תלוי ל-ta7-1 (notes/testaudit.md סעיף 4). ענף test/audit-bookmarks-ta7-1 @ dc8b96bb4, מעל upstream/dev aa2dcb38d. לא נדחפו קומיטים חדשים.
כותרת PR: בדיקות bookmarks: איחוד בדיקות fromJson חוזרות
שורת REFACTOR: ארבע הבדיקות המקוריות בנו אותו JSON מינימלי, והבדיקה המאוחדת שומרת את כל ארבע הקביעות (commentatorsToShow ריק, isSearch=false, targetKind=book, createdAt=null). לא אבדה אף קביעה.
מוטציות ב-Bookmark.fromJson: ברירת מחדל isSearch=true, createdAt=DateTime(2000), targetKind=commentators. כל אחת מפילה את הבדיקה המאוחדת.
רק test/bookmarks/bookmark_bloc_test.dart השתנה. הקובץ לא נמצא ב-testaudit-openprs.txt, ובשמות שהוסרו לא היו תגיות או מספרי issue.
בדיקות test/bookmarks: ענף 117 עברו / 1 דולגה / 0 נכשלו. בסיס 120 / 1 / 0. ההפרש הוא 3, כצפוי.
כיסוי bookmark.dart: 142/185 בשני הצדדים (הגוף אמר 131 שורות, ככל הנראה בשיטת ספירה אחרת; הכיסוי זהה בכל מקרה). BODY.md עודכן עם המספרים שנמדדו.
dart analyze ו-format נקיים. merge-tree נקי, כי הענף כבר מעל dev.
אין שינוי חזותי.
