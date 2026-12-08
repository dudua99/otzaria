# #5969 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/5969-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report fd6851f0-c859-426b-be79-26cedf25d2ae  issue #5969  (2026-11-24T10:28Z)
REQUEST: NEEDS REPORT: בדוח fd6851f0-c859-426b-be79-26cedf25d2ae — שם הקובץ במאגר הפרטי (סוג: txt/docx/epub/pdf), השאילתה ואפשרויות החיפוש (מילים מלאות/חלקיות, מרווח, קיבוץ תוצאות), על איזו תוצאה נלחץ, היכן נפתח והיכן היה צפוי; האם הביטוי מופיע כמה פעמים באותה שורה ארוכה; וקובץ לדוגמה אם צורף.
app 0.9.98+99803 windows "Windows 10 Pro" 10.0 (Build 19045) x64  trigger=manual type=bug
title: חיפוש
description: כבר כתבתי מספר פעמים על התקלה שיש בהצגת תוצאות החיפוש בקבצים מהמאגר הפרטי, שיש מספר קבצים שכשאני רוצה לראות את ההרחבה של התוצאות ומקליק על התוצאה, לא נפתח לי במקום הנכון ואני צריך לגולל קצת. אשמח לקבל פתרון לכך.
files: images=0 minidump=no
diag collectedAt 2026-11-24T10:25:54.630259Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": true, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-02T21:34:30.360256Z"}
library: {"version": "40", "totalBooks": 11780, "personalBooks": 3483, "pdfBooks": 38, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 10 Pro\" 10.0 (Build 19045)", "arch": "x64", "processAbi": "windows_x64", "processors": 6, "dartVersion": "3.13.5", "memory": {"processRssMb": 1766, "processPeakRssMb": 1839, "totalRamMb": 8052, "availableRamMb": 1839, "processCommitMb": 1437, "processPeakCommitMb": 1527}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1040, "devicePixelRatio": 1}]}
state: {"portable": false, "webview2Prewarm": "ok 36ms, ended +369ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 14, "tabsByType": {"SearchingTab": 13, "ToolTab": 1}, "currentTab": "ToolTab", "currentTitle": "חנות תוספים", "plugins": [{"id": "otzaria.plugins_directory", "version": "2.14.1", "source": "packaged", "enabled": true}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 136050, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivyFullTextSearch", "ActivePaneMarker", "ClipRRect", "PaneCard", "ClipRect"]}, {"msAgo": 136035, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 136014, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivyFullTextSearch", "ActivePaneMarker", "ClipRRect", "PaneCard", "ClipRect"]}, {"msAgo": 118348, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivySearchResults", "Cl
startupTimeline (last 12):   pluginSafeMode: @215ms 0ms |   compactCacheDb: @215ms 0ms | Marks: |   bootstrapDone: @139ms |   bootstrapReady: @139ms |   appBuild: @154ms |   mainScreenInit: @156ms |   reveal:tabsPending: @179ms |   reveal:immediate:ToolTab: @181ms |   reveal:contentShown: @181ms |   reveal:firstFrame: @202ms |   presentMainWindow: @202ms
errors.txt: 5 blocks, 1 distinct

--- x4  2026-11-20T11:36:17 .. 2026-11-23T15:46:43  Indexing run | 
Duration: 94s
Completed: true
Processed: 2185/2185
Indexed: 2185
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=415 processPeakRssMb=1301 totalRamMb=8052 availableRamMb=2793 processCommitMb=378 processPeakCommitMb=800
```
