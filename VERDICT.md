NOT READY
סיבה: אין באג קוד פתוח לתקן — העבודה ב-#2996 כבר בוצעה (#3005, #3093, #4220, PR62 במנוע), ושני פערי השילוב מהאבחון של 3.11 כבר סגורים ב-upstream/dev (9f63ecafc):
- lib/search/bloc/search_bloc.dart:1274-1300 — _onLoadMoreResults שולח cancelRequestId ו-expectedSnapshot ומתחיל חיפוש חדש ב-SearchSnapshotChanged.
- lib/search/search_repository.dart:131-132 — אימות snapshot מול המנוע; search_engine_gateway.dart מעביר cancelRequestId בכל המסלולים.
מה שנשאר לפי עדכון dudua99 (20.11) הוא מדידות ביצועים חוזרות על קורפוס אמיתי בבניית Windows Release וסיכום פשרות — לא ניתן לביצוע בסביבת הענן (Linux, בלי קורפוס) ואינו תיקון קוד.
המלצה: לסגור את ה-issue אחרי המדידות, או לפתוח issue ממוקד אם המדידות יראו בעיה.
בדיקה מחדש: ה-issue פתוח, אין PR פתוח שמזכיר #2996. לא נדחף ענף תיקון.
