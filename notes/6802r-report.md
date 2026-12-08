# #6802 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6802-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report ab813e04-0e05-41a7-85c0-653a3e2d95c0  issue #6802  (2026-12-06T18:49Z)
REQUEST: NEEDS REPORT: בצילום המסך/בדוח (ab813e04-0e05-41a7-85c0-653a3e2d95c0) לבדוק: (1) האם בחלונית הצד מופיע "טווח עמודים: מעמוד / עד עמוד" (מצב צילום צורת הדף — PDF של עמוד אחד) או "טווח הדפסה: התחלה / עד"; (2) האם תצוגת "צורת הדף" הייתה פעילה בספר; (3) האם היה טקסט מסומן בעת לחיצה על הדפסה (הדפסת בחירה); (4) מה כתוב בשורת "N שורות נבחרו מתוך M" ובמספר העמודים בתצוגה המקדימה.
app 0.9.98+99803 windows "Windows 11 Home" 10.0 (Build 26200) x64  trigger=manual type=bug
title: הדפסת הספרים לא פועלת כראוי
description: הייתי צריך להדפיס את כל איגרת אל עשרת השבטים ובתפריט הצד באפשרויות של תחילת הדפסה ועד איפה להדפיס לא נתן לי לבחור עד איפה להדפיס ונתן רק את העמוד הראשון, למעשה העתקתי הכל לקובץ וורד ומשם ייצאתי לPDF והדפסתי אך משם לא הצלחתי להדפיס 
בכל אופן ישר כח על התוכנה המועילה והמשודרגת
files: images=1 minidump=no
diag collectedAt 2026-11-26T19:41:38.109327Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "perUser", "elevated": false, "previousVersion": null, "updatedAt": null}
library: {"version": "40", "totalBooks": 8298, "personalBooks": 0, "pdfBooks": 39, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 11 Home\" 10.0 (Build 26200)", "arch": "x64", "processAbi": "windows_x64", "processors": 2, "dartVersion": "3.13.5", "memory": {"processRssMb": 743, "processPeakRssMb": 783, "totalRamMb": 3902, "availableRamMb": 206, "processCommitMb": 313, "processPeakCommitMb": 349}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1280, "height": 800, "devicePixelRatio": 1, "refreshRate": 60}], "views": [{"physicalWidth": 1280, "physicalHeight": 752, "devicePixelRatio": 1}]}
state: {"portable": false, "webview2Prewarm": "ok 156ms, ended +1471ms after launch", "offlineMode": true, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 8, "tabsByType": {"PdfBookTab": 1, "TextBookTab": 3, "ToolTab": 3, "SearchingTab": 1}, "currentTab": "TextBookTab", "currentTitle": "אגרת אל עשרת השבטים", "plugins": [], "readers": [{"kind": "text", "state": "loaded", "view": "split", "continuousReading": false, "commentators": 0, "lines": 23, "maxLineChars": 2675, "partiallyLoaded": true, "removeNikud": false, "pinpointHighlight": false, "searchActive": false}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 148237, "kind": "popup", "route": "DialogRoute<bool>", "screen": "CupertinoTheme", "owners": ["InkWell", "CupertinoTheme", "AnimatedTheme", "AnimatedDefaultTextStyle", "CustomPaint"]}, {"msAgo": 142620, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "SelectionContainer", "SelectionArea"]}, {"msAgo": 141434, "kind": "none"}, {"msAgo": 130684, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "SelectionContainer", "SelectionArea"]}, {"msAgo": 128888, "kind": "none"},
startupTimeline (last 12):   pluginSafeMode: @1070ms 0ms |   compactCacheDb: @1070ms 0ms | Marks: |   bootstrapDone: @559ms |   bootstrapReady: @559ms |   appBuild: @570ms |   mainScreenInit: @579ms |   reveal:tabsPending: @709ms |   reveal:immediate:SearchingTab: @714ms |   reveal:contentShown: @714ms |   reveal:firstFrame: @819ms |   presentMainWindow: @819ms
errors.txt: 22 blocks, 8 distinct

--- x12  2026-11-24T23:53:04 .. 2026-11-26T17:52:25  Startup heartbeat delay | 
Message-loop timer delayed for 3063ms, at 3063ms after launch (the thread may be blocked or WM_TIMER starved) (capture 1/6)
Build commit: 463030539460-dirty
Module PDB: ntdll.dll ntdll.pdb C3093720177DA6851519DCFFE8DF53FE1
Module PDB: KERNELBASE.dll kernelbase.pdb 72CCE506944DE0267C172AD64287F9BD1
Module PDB: flutter_windows.dll flutter_windows.dll.pdb 1BB4BE3D46A54495B92D87B986E47D301
Module PDB: KERNEL32.DLL kernel32.pdb AE9E9D8F7AC1467A645320FDC23235D01
Stack (module+RVA):
  ntdll.dll+0x164a14
  ntdll.dll+0xa298e
  KERNELBASE.dll+0x22a58
  flutter_windows.dll+0xf85649
  flutter_windows.dll+0xf857e2
  flutter_windows.dll+0x4af9a
  flutter_windows.dll+0x7107d9

--- x1  2026-11-25T12:32:25 .. 2026-11-25T12:32:25  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-11-25T15:02:53 .. 2026-11-25T15:02:53  Indexing run | 
Duration: 29s
Completed: true
Processed: 106/106
Indexed: 106
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=386 processPeakRssMb=539 totalRamMb=3902 availableRamMb=785 processCommitMb=319 processPeakCommitMb=497

--- x3  2026-11-25T15:19:23 .. 2026-11-25T15:19:37  FlutterError | Null check operator used on a null value
Exception: Null check operator used on a null value
Library: services library
Context: while processing the key message handler
Stack:
#0      StaticSelectionContainerDelegate._updateLastSelectionEdgeLocationsFromGeometries (package:flutter/src/widgets/selectable_region.dart:2187)
#1      StaticSelectionContainerDelegate.didReceiveSelectionBoundaryEvents (package:flutter/src/widgets/selectable_region.dart:2163)
#2      StaticSelectionContainerDelegate.handleSelectAll (package:flutter/src/widgets/selectable_region.dart:2247)
#3      MultiSelectableSelectionContainerDelegate.dispatchSelectionEvent (package:flutter/src/widgets/selectable_region.dart:3197)
#4      _SelectionContainerState.dispatchSelectionEvent (package:flutter/src/widgets/selection_container.dart:194)
#5      SelectableRegionState.selectAll (package:flutter/src/widgets/selectable_region.dart:1850)
#6      _SelectAllAction.invokeAction (package:flutter/src/widgets/selectable_region.dart:2019)
#7      _NonOverrideAction.invoke (package:flutter/src/widgets/selectable_region.dart:2008)
#8      _OverridableContextAction._invokeDefaultAction (package:flutter/src/widgets/actions.dart:1850)
#9      _OverridableActionMixin.invoke (package:flutter/src/widgets/actions.dart:1702)

--- x1  2026-11-26T02:14:47 .. 2026-11-26T02:14:47  DB read worker stalled | "linksRange" did not answer within 10s; using fallback
Exception: "linksRange" did not answer within 10s; using fallback
Method: linksRange
Connection: db_read_worker
Args: title=כתובות, categoryId=15, fileType=txt, startLineIndex=0, endLineIndex=243

--- x1  2026-11-26T02:14:47 .. 2026-11-26T02:14:47  DB read worker stalled | "textRange" did not answer within 10s; using fallback
Exception: "textRange" did not answer within 10s; using fallback
Method: textRange
Connection: db_read_worker
Args: title=כתובות, categoryId=15, fileType=txt, startLine=304, endLine=943

--- x1  2026-11-26T16:30:56 .. 2026-11-26T16:30:56  App hang | AppHang: UI thread not responding
Message: AppHang: UI thread not responding
Detected: 21330ms after launch
Memory: private 275MB, working set 348MB; system available 1171/3902MB (load 69%), commit available 2823/5566MB
Build commit: 463030539460-dirty
Module PDB: win32u.dll win32u.pdb 6295787D0B7E537E98F77F31F4426D1C1
Module PDB: EmbeddedBrowserWebView.dll EmbeddedBrowserWebView.dll.pdb 96CFD0FF570196104C4C44205044422E1
Module PDB: USER32.dll user32.pdb CDB947D1B96B87977915DE04CF54279C1
Module PDB: KERNEL32.DLL kernel32.pdb AE9E9D8F7AC1467A645320FDC23235D01
Module PDB: ntdll.dll ntdll.pdb C3093720177DA6851519DCFFE8DF53FE1
Module PDB: KERNELBASE.dll kernelbase.pdb 72CCE506944DE0267C172AD64287F9BD1
Module PDB: flutter_windows.dll flutter_windows.dll.pdb 1BB4BE3D46A54495B92D87B986E47D301
Stack (module+RVA):
  win32u.dll+0x16e4
  EmbeddedBrowserWebView.dll+0x45783

--- x1  2026-11-26T16:30:59 .. 2026-11-26T16:30:59  App hang recovered | 
Duration: 9690ms
```
