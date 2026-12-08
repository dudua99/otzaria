# #6014 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6014-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report b4fb6206-d9ea-4309-b467-07f09c949f5c  issue #6014  (2026-11-25T06:39Z)
REQUEST: NEEDS REPORT: בדוח b4fb6206-d9ea-4309-b467-07f09c949f5c לחפש: שם/נתיב הספר האישי ופורמט המקור, שאילתת החיפוש ומספר התוצאה שנבחרה, ושורות errors/diagnostics סביב הניווט לתוצאה (getBookContentRange / scrollToSourceLine). בלי זה אין שחזור, ולפי כלל "לא מנחשים" לא נכתב תיקון.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26100) x64  trigger=manual type=bug
title: תשובה ללשאלה דיווח #3234
description: זה קרה לי הרבה פעמים בעיקר בספרים אישיים ארוכים אמנם בתקופה האחרונה זה לא קרה בכלל
אני בדרך כלל לא משתמש במחשב עם אינטרנט כך שלא יכולתי להשיב דרך המייל מיד
בד"כ משהו מביא לי את העדכונים ונשמח עם יוסיפו בתוכנה לעידכון כפתור "סנכרן הכל" שיעשה את כל הפעולות ביחד גם יוריד עידכונים גם תכונות נוספות וגם ישלח את הדיווחים ובלי לשאול את המשתמש שאלות
כמו"כ נשמח שיהיה אפשר לקבל את התגובות גם לפלאפון - אולי דרך קו אוצריא
תודה רבה!!
files: images=0 minidump=no
diag collectedAt 2026-11-24T19:32:20.922748Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "perUser", "elevated": false, "previousVersion": null, "updatedAt": null}
library: {"version": "39", "totalBooks": 21538, "personalBooks": 13239, "pdfBooks": 48, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26100)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 418, "processPeakRssMb": 584, "totalRamMb": 16194, "availableRamMb": 9313, "processCommitMb": 339, "processPeakCommitMb": 571}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 956, "physicalHeight": 1005, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 17ms, ended +852ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 5, "tabsByType": {"TextBookTab": 2, "ToolTab": 2, "PdfBookTab": 1}, "currentTab": "TextBookTab", "currentTitle": "חזון עובדיה - שבת", "plugins": [], "readers": [{"kind": "text", "state": "loaded", "view": "split", "continuousReading": false, "commentators": 1, "lines": 2250, "maxLineChars": 57909, "partiallyLoaded": true, "removeNikud": true, "pinpointHighlight": false, "searchActive": false}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 156891, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "SelectionContainer", "SelectionArea"]}, {"msAgo": 150709, "kind": "none"}, {"msAgo": 145065, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "SelectionContainer", "SelectionArea"]}, {"msAgo": 142451, "kind": "none"}, {"msAgo": 57403, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "
startupTimeline (last 12):   pluginSafeMode: @251ms 0ms |   compactCacheDb: @251ms 0ms | Marks: |   bootstrapDone: @157ms |   bootstrapReady: @157ms |   appBuild: @165ms |   mainScreenInit: @168ms |   reveal:tabsPending: @191ms |   reveal:immediate:TextBookTab: @194ms |   reveal:contentShown: @194ms |   reveal:firstFrame: @239ms |   presentMainWindow: @239ms
errors.txt: 21 blocks, 4 distinct

--- x13  2026-11-20T14:46:06 .. 2026-11-24T21:29:45  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x3  2026-11-20T14:50:49 .. 2026-11-21T18:50:59  Initialization Warning | SqliteException(5): while executing, database is locked, database is locked (code 5)
Exception: SqliteException(5): while executing, database is locked, database is locked (code 5)
  Causing statement: BEGIN IMMEDIATE, parameters: 
Phase: initialize
Component: External link index
Stack:
#0      throwException (package:sqlite3/src/implementation/exception.dart:101)
#1      DatabaseImplementation.execute (package:sqlite3/src/implementation/database.dart:295)
#2      _transaction (package:otzaria/attached_libraries/repository/external_link_repository.dart:1355)
#3      _syncIndex (package:otzaria/attached_libraries/repository/external_link_repository.dart:1171)
#4      _syncInIsolate.<anonymous closure> (package:otzaria/attached_libraries/repository/external_link_repository.dart:693)
#5      _RemoteRunner._run (dart:isolate:1234)
#6      _RemoteRunner._remoteExecute (dart:isolate:1228)
#7      _delayEntrypointInvocation.<anonymous closure> (dart:isolate-patch/isolate_patch.dart:316)
#8      _RawReceivePort._handleMessage (dart:isolate-patch/isolate_patch.dart:192)

--- x1  2026-11-21T21:57:34 .. 2026-11-21T21:57:34  FlutterError | Null check operator used on a null value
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

--- x3  2026-11-22T10:42:10 .. 2026-11-23T12:02:01  Indexing run | 
Duration: 298s
Completed: true
Processed: 2/2
Indexed: 2
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=871 processPeakRssMb=4444 totalRamMb=16194 availableRamMb=8310 processCommitMb=1466 processPeakCommitMb=1696
```
