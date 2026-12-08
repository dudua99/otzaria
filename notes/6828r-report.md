# #6828 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6828-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report aa0f5567-e583-44a8-96e0-dda1433344b6  issue #6828  (2026-12-07T14:15Z)
REQUEST: NEEDS REPORT: מהצילום/הדוח aa0f5567 — באיזה מסך הייתה הבחירה (ספר טקסט: תצוגה רגילה/משולבת/צורת הדף, פאנל מפרשים, PDF, תוצאות חיפוש), שם הספר ומספר השורה, ומה הטקסט המדויק סביב "המילה לפני פסיק" (ניקוד/טעמים? הפסיק בתוך תגית/סמן עוגן/הערה? יישור לשני הצדדים?), וגודל הגופן/זום.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26300) x64  trigger=manual type=bug
title: סימון מילה
description: משום מה יש פעמים שמאד קשה לתפוס את העכבר אל סוף המילה.
לדו' [מצורף תמונה] לתפוס מילה לפני פסיק. 
לקח לי חמש נסיונות עד שהצלחתי.
files: images=1 minidump=no
diag collectedAt 2026-12-07T10:35:45.562615Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-02T21:36:18.423864Z"}
library: {"version": "42", "totalBooks": 13292, "personalBooks": 4954, "pdfBooks": 224, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26300)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 649, "processPeakRssMb": 898, "totalRamMb": 8035, "availableRamMb": 1446, "processCommitMb": 1073, "processPeakCommitMb": 1097}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 92ms, ended +24801ms after launch", "offlineMode": false, "crashReportMode": "always"}
context: {"screen": "settings", "tabs": 8, "tabsByType": {"CombinedTab": 1, "TextBookTab": 6, "ToolTab": 1}, "currentTab": "TextBookTab", "currentTitle": "נדה", "plugins": [], "readers": [{"kind": "text", "state": "loaded", "view": "split", "continuousReading": false, "commentators": 30, "lines": 2809, "maxLineChars": 570, "partiallyLoaded": true, "removeNikud": false, "pinpointHighlight": false, "searchActive": true, "search": {"mode": "exact", "origin": "inBook", "distance": 0, "queryChars": 16, "queryWords": 3, "slashWrapped": false, "hasQuotes": false, "wholeWord": false, "partialWordHighlight": true, "wordOptions": {}, "alternativeWords": 0, "customSpacing": 0, "matchPolicy": {"querySemantics": "regular", "proximityScope": "wordDistance", "wordMatchMode": "all", "wordMatchCount": 2}, "resultLines": 3}}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 37490, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["SelectionArea", "RtlSelectionShortcuts", "SelectionCopyShortcuts", "CombinedView", "PluginTextReader"]}, {"msAgo": 36189, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["ProgressiveScroll", "ScrollConfiguration", "ScrollablePositionedListScrollbar", "SelectionContainer", "SelectionArea"]}, {"msAgo": 35350, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["SelectionArea", "RtlSelectionShortcuts", "SelectionCopyShortcuts", "CombinedView", "PluginTextReader"]}, {"msAgo": 34281, "kind": "other", "route": "MaterialPageRoute<dy
startupTimeline (last 12): Marks: |   stall:1573ms: @0ms |   bootstrapDone: @2540ms |   bootstrapReady: @2540ms |   appBuild: @2554ms |   mainScreenInit: @2564ms |   reveal:tabsPending: @2671ms |   waitingForActiveBook: @2683ms |   activeBookLoaded: @6441ms |   reveal:contentShown: @6441ms |   reveal:firstFrame: @6579ms |   presentMainWindow: @6579ms
errors.txt: 9 blocks, 4 distinct

--- x3  2026-12-01T20:34:02 .. 2026-12-06T10:00:29  Indexing run | 
Duration: 466s
Completed: true
Processed: 404/404
Indexed: 404
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=142 processPeakRssMb=1071 totalRamMb=8035 availableRamMb=1020 processCommitMb=433 processPeakCommitMb=880

--- x3  2026-12-02T18:57:53 .. 2026-12-07T09:17:40  Plugin WebView process gone | RENDER_PROCESS_UNRESPONSIVE
Exception: RENDER_PROCESS_UNRESPONSIVE
Plugin: com.beit-hamikdash.rishon-3d-model
Reason: UNRESPONSIVE
ExitCode: 259

--- x1  2026-12-03T17:14:45 .. 2026-12-03T17:14:45  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-12-03T18:56:31 .. 2026-12-03T18:56:31  FlutterError | Null check operator used on a null value
Exception: Null check operator used on a null value
Library: gesture
Context: while handling a gesture
Stack:
#0      StaticSelectionContainerDelegate._updateLastSelectionEdgeLocationsFromGeometries (package:flutter/src/widgets/selectable_region.dart:2187)
#1      StaticSelectionContainerDelegate.didReceiveSelectionBoundaryEvents (package:flutter/src/widgets/selectable_region.dart:2163)
#2      StaticSelectionContainerDelegate.handleSelectWord (package:flutter/src/widgets/selectable_region.dart:2254)
#3      MultiSelectableSelectionContainerDelegate.dispatchSelectionEvent (package:flutter/src/widgets/selectable_region.dart:3200)
#4      _SelectionContainerState.dispatchSelectionEvent (package:flutter/src/widgets/selection_container.dart:194)
#5      SelectableRegionState._selectWordAt (package:flutter/src/widgets/selectable_region.dart:1530)
#6      SelectableRegionState._handleTouchLongPressStart (package:flutter/src/widgets/selectable_region.dart:1008)
#7      LongPressGestureRecognizer._checkLongPressStart.<anonymous closure> (package:flutter/src/gestures/long_press.dart:745)
#8      GestureRecognizer.invokeCallback (package:flutter/src/gestures/recognizer.dart:362)
#9      LongPressGestureRecognizer._checkLongPressStart (package:flutter/src/gestures/long_press.dart:745)
```
