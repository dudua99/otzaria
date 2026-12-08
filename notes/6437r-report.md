# #6437 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6437-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 9ff253d1-bea2-441f-b61a-f26c3b66f62e  issue #6437  (2026-11-30T19:17Z)
REQUEST: NEEDS REPORT: בשני צילומי המסך בדוח 9ff253d1-bea2-441f-b61a-f26c3b66f62e: מה הוגדר בהיקף החיפוש (מחבר "רבי משה בן מימון" בלבד, או גם ספרים/קטגוריות), אילו תוצאות הופיעו, ואילו תוצאות המדווח מצפה לראות (מאיזה ספר). בנוסף, במידע של הדוח: גרסת הספרייה ותאריך בניית אינדקס החיפוש, כלומר האם האינדקס נבנה לפני שנוספו facet-ים של מחבר.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26200) x64  trigger=manual type=bug
title: חיפוש לא טוב
description: מחפש 'שליל' מסנן מחבר 'רבי משה בן מימון' ולא מופיע כל התוצאות. ראה להלן תמונה 1 שיש רק שתי תוצאות מפירוש המשניות, ובתמונה 2 עוד פעם שלא מופיע.
files: images=2 minidump=no
diag collectedAt 2026-11-30T16:02:27.256432Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-03T19:05:15.426379Z"}
library: {"version": "40", "totalBooks": 10142, "personalBooks": 1845, "pdfBooks": 96, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26200)", "arch": "x64", "processAbi": "windows_x64", "processors": 2, "dartVersion": "3.13.5", "memory": {"processRssMb": 527, "processPeakRssMb": 674, "totalRamMb": 5965, "availableRamMb": 1565, "processCommitMb": 928, "processPeakCommitMb": 1045}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.25, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1020, "devicePixelRatio": 1.25}]}
state: {"portable": false, "webview2Prewarm": "ok 39ms, ended +2959ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 17, "tabsByType": {"TextBookTab": 11, "PdfBookTab": 5, "SearchingTab": 1}, "currentTab": "TextBookTab", "currentTitle": "רמב\"ם על משנה חולין", "plugins": [], "readers": [{"kind": "text", "state": "loaded", "view": "split", "continuousReading": false, "commentators": 0, "lines": 161, "maxLineChars": 3836, "partiallyLoaded": true, "removeNikud": false, "pinpointHighlight": false, "searchActive": true, "search": {"mode": "exact", "origin": "inBook", "distance": 0, "queryChars": 4, "queryWords": 1, "slashWrapped": false, "hasQuotes": false, "wholeWord": false, "partialWordHighlight": true, "wordOptions": {}, "alternativeWords": 0, "customSpacing": 0, "matchPolicy": {"querySemantics": "regular", "proximityScope": "wordDistance", "wordMatchMode": "all", "wordMatchCount": 2}, "resultLines": 1}}]}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 50822, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivyFullTextSearch", "ActivePaneMarker", "ClipRRect", "PaneCard", "ClipRect"]}, {"msAgo": 46691, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 46329, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["AdaptiveSidePane", "Positioned", "ClipRect", "AdaptiveSidePane", "NavSidePanel"]}, {"msAgo": 44802, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity",
startupTimeline (last 12):   compactCacheDb: @2146ms 0ms | Marks: |   bootstrapDone: @1230ms |   bootstrapReady: @1230ms |   appBuild: @1247ms |   mainScreenInit: @1250ms |   reveal:tabsPending: @1297ms |   waitingForActiveBook: @1301ms |   activeBookLoaded: @1666ms |   reveal:contentShown: @1666ms |   reveal:firstFrame: @1779ms |   presentMainWindow: @1779ms
errors.txt: 12 blocks, 2 distinct

--- x10  2026-11-23T21:16:16 .. 2026-11-30T17:12:48  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-11-25T15:30:24 .. 2026-11-25T15:30:24  Library Update Error (checkForUpdate) | ClientException with SocketException: A request to send or receive data was disallowed because the socket is not connect
Exception: ClientException with SocketException: A request to send or receive data was disallowed because the socket is not connected and (when sending on a datagram socket using a sendto call) no address was supplied (OS Error: A request to send or receive data was disallowed because the socket is not connected and (when sending on a datagram socket using a sendto call) no address was supplied, errno = 10057), address = api.github.com, port = 62398, uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1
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
