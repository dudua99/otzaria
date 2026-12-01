NOT READY
כבר תוקן ב-upstream/dev: PR #6369 (Otzaria/otzaria, ענף codex/6345-portable-plugin-paths-20261129) מוזג ב-1.12.2026 (מיזוג 5d0c7c0cb).
קומיט התיקון: 27d37b2d4 "תוספים: שמור נתיבי התקנה תקינים לאחר העברת גרסה ניידת".
הקוד ב-lib/plugins/storage/plugin_system_database.dart (_rewritePortablePathsInIsolate) משכתב כעת install_path ו-dev_root_path לשורש הנייד החדש — בדיוק הסיבה שאובחנה בדיווח.
אין צורך בענף תיקון; נבדק מול upstream/dev 9f63ecafc. מומלץ לסגור את #6345 אם לא נסגר אוטומטית.
