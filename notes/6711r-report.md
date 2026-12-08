# #6711 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6711-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 2411943e-879c-4ad0-830a-de5a4edb669b  issue #6711  (2026-12-04T08:22Z)
REQUEST: NEEDS REPORT: בדוח 2411943e (admin): מה היה ה-pageNumber של הטאב "ברכות" שנפתח (tabs/session) מול הדף שביקש; האם נפתח דרך איתור / קישור / ספרייה עם פורמט בבלי=PDF (keyTalmudBavliOpenFormat); layoutMode של הספר (bookView / bookViewNoCover / רציף); ושורות [PageConverter] או PDF anchor בלוג.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 22000) x64  trigger=manual type=bug
title: כאשר אני פותח דף מסויים בPDF הוא פותח לי בעמוד אחרי זה
description: הרבה פעמים כאשר אני פותח לדוגמא ברכות דף ג. נפתח לי דף ג:
steps: אולי זה קשור להגדרה של פתיחת בתצוגת ספר, וכאשר אני מבטל אותו הוא נפתח לי בעמוד השני בספר
files: images=0 minidump=no
diag collectedAt 2026-11-30T10:14:07.318184Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "perUser", "elevated": false, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-05T18:36:35.519220Z"}
library: {"version": "38", "totalBooks": 8223, "personalBooks": 0, "pdfBooks": 38, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 22000)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 672, "processPeakRssMb": 700, "totalRamMb": 16102, "availableRamMb": 10887, "processCommitMb": 605, "processPeakCommitMb": 635}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 70ms, ended +382ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 7, "tabsByType": {"TextBookTab": 2, "CombinedTab": 1, "PdfBookTab": 3, "ToolTab": 1}, "currentTab": "PdfBookTab", "currentTitle": "יבמות", "plugins": [], "readers": [{"kind": "pdf", "searchActive": false}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 1767875, "kind": "text", "route": "DialogRoute<dynamic>", "screen": "SearchDialog", "owners": ["InputDecorator", "TextField", "CallbackShortcuts", "RtlTextField", "OverlayPortal"]}, {"msAgo": 1766867, "kind": "popup", "route": "DialogRoute<dynamic>", "screen": "SearchDialog", "owners": ["AnimatedDefaultTextStyle", "CustomPaint", "PhysicalShape", "AnimatedPadding", "Dialog"], "scope": true}, {"msAgo": 1766827, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["AdaptiveSidePane", "Positioned", "ClipRect", "AdaptiveSidePane", "NavSidePanel"]}, {"msAgo": 1765490, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts
startupTimeline (last 12):   pluginSafeMode: @242ms 0ms |   compactCacheDb: @242ms 0ms | Marks: |   bootstrapDone: @142ms |   bootstrapReady: @142ms |   appBuild: @157ms |   mainScreenInit: @160ms |   reveal:tabsPending: @179ms |   reveal:immediate:ToolTab: @182ms |   reveal:contentShown: @182ms |   reveal:firstFrame: @216ms |   presentMainWindow: @216ms
errors.txt: 16 blocks, 2 distinct

--- x14  2026-11-23T22:31:50 .. 2026-11-30T11:27:11  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-11-26T17:24:56 .. 2026-11-26T17:24:56  FlutterError | Null check operator used on a null value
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
