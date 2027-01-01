READY
QA עצמאי של prbody/pluginbridge0101-fix: התוצאה NO CHANGE נכונה. אין קוד, אין PR.
dev d568bacbf, Flutter 3.50.4, flutter test -j 1 על plugin_bridge_adapter_test.dart ו-wal_fallback_connection_test.dart:
- כ-root: 335 עברו, 1 דולגה, 2 נכשלו. נכשלו "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים" ו"מסד מצב משתמש קיים ומוגן כתיבה עדיין נקרא", כמו אצל הכותב.
- כ-root בלי cap_dac_override, cap_dac_read_search ו-cap_fowner: 337 עברו, 1 דולגה, 0 נכשלו. כדי שהבדיקה תהיה עצמאית השתמשתי ב-setpriv --bounding-set ולא ב-capsh של הכותב. וידאתי ב-/proc/self/status: CapBnd=000001fffefffff1.
- בקוד: plugin_bridge_adapter_test.dart:5618 עושה chmod 555 לתיקייה, ו-wal_fallback_connection_test.dart:84 עושה chmod 444 למסד. root עוקף את שתי ההרשאות. אצל משתמש רגיל הן נאכפות, וזה מה שהבדיקות מצפות לו. שתיהן מדולגות ב-Windows.
משתמש לא יכול להיתקל בזה. אין שורת באג.
הערה לסביבה: כדי להריץ בלי היכולות צריך ש-SDK של Flutter יהיה בבעלות root, כי ה-tarball נפרס עם uid אחר. הכותב כתב את זה, ואישרתי שזה נכון.
אין החלטה פתוחה.
