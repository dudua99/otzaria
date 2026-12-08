# #6272 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6272-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report d72d9128-d988-4fe8-a479-64e30ee22b02  issue #6272  (2026-11-29T11:37Z)
REQUEST: NEEDS REPORT: בדוח d72d9128-d988-4fe8-a479-64e30ee22b02 — לחפש אם יש trace/לוג אירועי קלט בזמן הגלילה: האם המשטח שולח PointerPanZoom או PointerScroll (Precision Touchpad מול גלגל מדומה), ערכי panDelta/scrollDelta, ונתוני מכשיר/דרייבר משטח המגע (Synaptics/ELAN/Precision). בלי זה אין דרך לדעת איזה מסלול גלילה מאיץ.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26300) x64  trigger=manual type=bug
title: בגלילה על ידי שתי אצבעות בעכבר פתאום מריץ את הגלילה ללא התרעה
description: שיגלול לפי תזוזת האצבעות בלוח המגע של העכבר במחשבים ניידים ולא יריץ מהר יותר בפתאומיות
steps: זה קורה באופן קבוע בגלילת ספרים
files: images=0 minidump=no
diag collectedAt 2026-11-29T09:29:26.276829Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99800", "updatedAt": "2026-11-11T20:10:15.262103Z"}
library: {"version": "38", "totalBooks": 8254, "personalBooks": 31, "pdfBooks": 69, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26300)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 830, "processPeakRssMb": 3715, "totalRamMb": 15765, "availableRamMb": 7029, "processCommitMb": 1141, "processPeakCommitMb": 1556}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 24ms, ended +1222ms after launch", "offlineMode": false, "crashReportMode": "always"}
context: {"screen": "settings", "tabs": 5, "tabsByType": {"SearchingTab": 1, "SemanticSearchTab": 1, "PdfBookTab": 1, "TextBookTab": 2}, "currentTab": "TextBookTab", "currentTitle": "טור", "plugins": [], "readers": [{"kind": "text", "state": "loaded", "view": "pageShape", "continuousReading": false, "commentators": 7, "lines": 7874, "maxLineChars": 45762, "partiallyLoaded": true, "removeNikud": false, "pinpointHighlight": false, "searchActive": false}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 255808, "kind": "text", "route": "DialogRoute<dynamic>", "screen": "FindRefDialog", "owners": ["InputDecorator", "TextField", "CallbackShortcuts", "RtlTextField", "CustomPaint"]}, {"msAgo": 198859, "kind": "popup", "route": "DialogRoute<dynamic>", "owners": [], "scope": true}, {"msAgo": 198632, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 198567, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["AdaptiveSidePane", "Positioned", "ClipRect", "AdaptiveSidePane", "NavSidePanel"]}, {"msAgo": 174317, "kind": "other", "route": "Mate
startupTimeline (last 12):   compactCacheDb: @982ms 0ms | Marks: |   bootstrapDone: @637ms |   bootstrapReady: @637ms |   appBuild: @647ms |   mainScreenInit: @650ms |   reveal:tabsPending: @675ms |   waitingForActiveBook: @678ms |   activeBookLoaded: @812ms |   reveal:contentShown: @812ms |   reveal:firstFrame: @905ms |   presentMainWindow: @905ms
errors.txt: 6 blocks, 1 distinct

--- x5  2026-11-23T15:55:10 .. 2026-11-28T20:48:47  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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
