# #7338 (+#7339) — technical facts from app reports a8b76aa6 (#7338) and fb637522 (#7339) (anonymized; read by the PC, 15.12)
SAME MACHINE: both reports carry a byte-identical errors.txt. Portable install (state.portable = true), data root on a REMOVABLE drive
whose letter CHANGED: errors on 13.12 name `D:\<folder>\otzaria_data\...`, both reports (14.12) have dataRootPath `E:\<folder>\otzaria_data`.

Timeline:
- 13.12 ~09:00–10:59 local: 37 × `FileSystemException: writeFrom failed, path = 'D:\...\otzaria_data\app_preferences.hive' (OS Error: The volume for a file
  has been externally altered so that the opened file is no longer valid)` + 2 × `SqliteException(8714) disk I/O error` → the drive went away under the running app.
  Also 44 × "כשל בטעינת קישורי ספר" and 5 × "כשל בטעינת רשימת המפרשים", all `SqliteException(8714) ... disk I/O error`.
- 14.12 16:17Z, report a8b76aa6 (#7338 "the plugins disappeared"): diagnostics appInfo.plugins = {"error": "SqliteException(11): while selecting from
  statement, database disk image is malformed (code 11) ... SELECT p.*, COALESCE((SELECT granted FROM plugin_permission_grant WHERE plugin_id = p.plugin_id ..."}
  → the PLUGIN database is CORRUPT (SQLITE_CORRUPT) → no plugins listed.
- 14.12 16:32Z, report fb637522 (#7339 "plugins do not open"): appInfo.plugins enabledCount 20 (installed 20, 9 updated that day) — some open blank.
- No AppPaths "תיקיית המסדים אינה כתיבה" line in errors.txt; no PluginSystemError line either (records.txt is not part of reports).
