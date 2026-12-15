# #7339 — technical facts from app report fb637522 (anonymized; read by the PC, 15.12)
IMPORTANT: app reports contain ONLY diagnostics.txt, errors.txt and screenshots. There is NO plugin_logs table and NO plugin console output
in any report (checked fb637522 and #7427's 69573d89). So "NEEDS REPORT: plugin_logs" cannot be answered from existing reports.

Report collected 14.12 16:32Z. App 0.9.98+99803, Windows, WebView2 158.0.4370.61.
- PORTABLE data folder on a second drive: `D:\<folder>\otzaria_data\` (not %APPDATA%).
- 20 plugins installed (all packaged, all enabled); 9 of them updated on the report day (14.12), others 15.10 (4), 27.11 (3), 03.11 (2), 26.11, 03.12.
- errors.txt sections: "כשל בטעינת קישורי ספר" ×44, "Unhandled Error" ×39, "DB read worker stalled" ×6, "כשל בטעינת רשימת המפרשים" ×5, checkForUpdate ×3.
- The 39 Unhandled Errors: 37 × `FileSystemException: writeFrom failed, path = 'D:\...\otzaria_data\app_preferences.hive' (OS Error: The volume for a file
  has been externally altered so that the opened file is no longer valid)` (Win32 1006) and 2 × `SqliteException: disk I/O error`.
  → on this machine, files in the data folder intermittently become invalid under open handles (volume dismount/remount, removable/virtual/cloud-synced drive?).
- No plugin-specific error lines at all (no WebView creation failure, no process gone) in this report.
#7427's report (69573d89) by contrast: data in %APPDATA%, every launch in HWND mode, 29 plugin updates on the report day (see notes/in/7427-report.md).
