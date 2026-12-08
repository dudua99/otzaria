# #6676 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6676-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 8c79070b-6ac3-46b8-8b0d-7a89ddc96033  issue #6676  (2026-12-03T18:49Z)
REQUEST: NEEDS REPORT: בצילום המסך של הדיווח (app-report 8c79070b-6ac3-46b8-8b0d-7a89ddc96033) — לבדוק איזו תצוגה מופיעה: (א) כרטיס תוצאה בכלי "מילון ארמי-עברי" (כותרת מודגשת גדולה ולידה צורה מנוקדת אפורה נטויה), או (ב) חלון הפירוש שנפתח מתפריט ההקשר בספר (כותרת החלון לא מנוקדת, ובתוכו תיבות מנוקדות ממוספרות), או (ג) מילון אחר (ספר-הלעז / ספר מילון בספרייה). וגם: איזה ערך (המילה בכותרת).
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26100) x64  trigger=manual type=bug
title: מילון, בתצוגה המנוקדת
description: הקריאה למערך מנוקד, קשה מעט, מצורף צילו"מ, (למה הערך עצמו לא מוצג מנוקד?)
files: images=1 minidump=no
diag collectedAt 2026-12-03T17:31:40.984652Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "perUser", "elevated": false, "previousVersion": null, "updatedAt": null}
library: {"version": "41", "totalBooks": 11676, "personalBooks": 3368, "pdfBooks": 38, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26100)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 715, "processPeakRssMb": 877, "totalRamMb": 16102, "availableRamMb": 10574, "processCommitMb": 649, "processPeakCommitMb": 768}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 18ms, ended +563ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 5, "tabsByType": {"PdfBookTab": 1, "TextBookTab": 3, "ToolTab": 1}, "currentTab": "ToolTab", "currentTitle": "מילון ארמי-עברי", "plugins": []}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 83849, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 83746, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["SelectionArea", "RtlSelectionShortcuts", "SelectionCutFallthrough", "AppSelectionArea", "AnimatedDefaultTextStyle"]}, {"msAgo": 83652, "kind": "text", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["InputDecorator", "TextField", "CallbackShortcuts", "RtlTextField", "OtzariaSearchField"]}, {"msAgo": 78079, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", 
startupTimeline (last 12):   navigationBloc: @249ms 0ms |   pluginSystemBloc: @249ms 0ms | Marks: |   bootstrapDone: @151ms |   bootstrapReady: @151ms |   appBuild: @160ms |   mainScreenInit: @162ms |   reveal:tabsPending: @177ms |   reveal:immediate:TextBookTab: @178ms |   reveal:contentShown: @178ms |   reveal:firstFrame: @220ms |   presentMainWindow: @220ms
errors.txt: 20 blocks, 2 distinct

--- x3  2026-11-27T02:07:29 .. 2026-11-27T10:01:21  Indexing run | 
Duration: 479s
Completed: true
Processed: 8270/8270
Indexed: 8270
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=542 processPeakRssMb=2646 totalRamMb=16102 availableRamMb=5967 processCommitMb=504 processPeakCommitMb=909

--- x16  2026-11-27T02:36:55 .. 2026-12-03T15:12:54  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
Exception: ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 11001), uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1
Stack:
#0      IOClient.send (package:http/src/io_client.dart:227)
<asynchronous suspension>
#1      GithubRateLimitAwareClient.send (package:otzaria/library_update/services/github_rate_limit.dart:32)
<asynchronous suspension>
#2      BaseClient._sendUnstreamed (package:http/src/base_client.dart:93)
<asynchronous suspension>
#3      Future.timeout.<anonymous closure> (dart:async/future_impl.dart:1061)
<asynchronous suspension>
#4      GithubLibraryReleaseClient.fetchReleases (package:seforim_library_updater/src/services/github_library_release_client.dart:59)
<asynchronous suspension>
#5      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69)
<asynchronous suspension>
```
