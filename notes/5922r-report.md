# #5922 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/5922-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 32af7f56-ced5-4231-be72-81e588c00cc6  issue #5922  (2026-11-23T20:56Z)
REQUEST: NEEDS REPORT: בדוח 32af7f56-ced5-4231-be72-81e588c00cc6: שם קובץ ה־PDF שנפתח (נתיב/מזהה מהדורת היברובוקס), ספר הטקסט המקביל שמופה אליו (bookId/נתיב) ומספר העמוד; ב־errors/diagnostics — שורת השגיאה שנרשמה בעת טעינת כרטיס המפרש (LibraryProviderManager / pdf_commentary_panel), כולל path2/index2 של היעד והספק (DB/קבצים) שהחזיר את השגיאה; וגרסת מסד הספרייה המקומית.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26200) x64  trigger=manual type=bug
title: המפרשים על הדף לא עולים
description: יש פרשים שנפתחים על הדף והוא כתב  שגיעה
files: images=1 minidump=no
diag collectedAt 2026-11-22T16:34:12.687880Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99800", "updatedAt": "2026-11-14T19:33:33.472114Z"}
library: {"version": null, "totalBooks": 9885, "personalBooks": 2816, "pdfBooks": 999, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26200)", "arch": "x64", "processAbi": "windows_x64", "processors": 12, "dartVersion": "3.13.5", "memory": {"processRssMb": 1137, "processPeakRssMb": 1362, "totalRamMb": 15811, "availableRamMb": 4786, "processCommitMb": 1193, "processPeakCommitMb": 1340}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 13ms, ended +370ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 5, "tabsByType": {"PdfBookTab": 2, "TextBookTab": 2, "ToolTab": 1}, "currentTab": "ToolTab", "currentTitle": "דיווח באגים", "plugins": [{"id": "com.software_bug_report.newplugin", "version": "2.0.6", "source": "packaged", "enabled": true}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 398458, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["InkWell", "AnimatedDefaultTextStyle", "CustomPaint", "PhysicalShape", "AppCard"]}, {"msAgo": 398429, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 398331, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["AdaptiveSidePane", "Positioned", "ClipRect", "AdaptiveSidePane", "NavSidePanel"]}, {"msAgo": 376408, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opaci
startupTimeline (last 12):   pluginSafeMode: @205ms 0ms |   compactCacheDb: @205ms 0ms | Marks: |   bootstrapDone: @126ms |   bootstrapReady: @126ms |   appBuild: @143ms |   mainScreenInit: @146ms |   reveal:tabsPending: @159ms |   reveal:immediate:PdfBookTab: @161ms |   reveal:contentShown: @161ms |   reveal:firstFrame: @192ms |   presentMainWindow: @192ms
errors.txt: 8 blocks, 4 distinct

--- x4  2026-11-17T12:21:11 .. 2026-11-22T17:48:54  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-11-22T18:07:29 .. 2026-11-22T18:07:29  FlutterError | Null check operator used on a null value
Exception: Null check operator used on a null value
Library: scheduler library
Context: during a scheduler callback
Stack:
#0      SelectionContainerDelegate.hasSize (package:flutter/src/widgets/selection_container.dart:320)
#1      MultiSelectableSelectionContainerDelegate._updateHandleLayersAndOwners (package:flutter/src/widgets/selectable_region.dart:2774)
#2      MultiSelectableSelectionContainerDelegate._updateSelectionGeometry (package:flutter/src/widgets/selectable_region.dart:2560)
#3      MultiSelectableSelectionContainerDelegate.didChangeSelectables (package:flutter/src/widgets/selectable_region.dart:2543)
#4      StaticSelectionContainerDelegate.didChangeSelectables (package:flutter/src/widgets/selectable_region.dart:2361)
#5      MultiSelectableSelectionContainerDelegate._updateSelectables (package:flutter/src/widgets/selectable_region.dart:2472)
#6      MultiSelectableSelectionContainerDelegate._scheduleSelectableUpdate.runScheduledTask (package:flutter/src/widgets/selectable_region.dart:2449)
#7      SchedulerBinding._invokeFrameCallback (package:flutter/src/scheduler/binding.dart:1430)
#8      SchedulerBinding.handleDrawFrame (package:flutter/src/scheduler/binding.dart:1357)
#9      SentryWidgetsBindingMixin.handleDrawFrame (package:sentry_flutter/src/binding_wrapper.dart:128)

--- x1  2026-11-22T18:11:31 .. 2026-11-22T18:11:31  Indexing run | 
Duration: 60s
Completed: true
Processed: 62/62
Indexed: 62
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=855 processPeakRssMb=1047 totalRamMb=15811 availableRamMb=5273 processCommitMb=781 processPeakCommitMb=1084

--- x1  2026-11-22T18:18:29 .. 2026-11-22T18:18:29  Indexing failures | PdfException: Failed to load PDF document (FPDF_ERR_FORMAT: 3).
Duration: 417s
Completed: true
Processed: 272/272
Indexed: 271
Failures: 1
Retryable: 0
Warnings: 0
Memory: processRssMb=866 processPeakRssMb=1081 totalRamMb=15811 availableRamMb=5323 processCommitMb=801 processPeakCommitMb=1096
--- Failure 1 ---
Kind: pdfUnsupported
Retryable: false
Book: 33 לג מנחות
Path: %USERPROFILE%\Desktop\חידו''ת\!דפוס חדש\בבלי עוז והדר\33 לג מנחות.pdf
Error: PdfException: Failed to load PDF document (FPDF_ERR_FORMAT: 3).
```
