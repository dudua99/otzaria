# #6607 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6607-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 8530c20e-61a2-4c85-b8e3-7de09c983467  issue #6607  (2026-12-02T21:14Z)
REQUEST: NEEDS REPORTER INFO: באיזה התקן/מחווה הוגדל הכתב ("המגע בעכבר" — משטח מגע של מחשב נייד, עכבר מגע, מסך מגע, או Ctrl+גלגלת), ומה בדיוק נוסה להקטנה. (בדוח 8530c20e-61a2-4c85-b8e3-7de09c983467 — לבדוק אם יש צילום מסך או פרטי חומרה.)
app 0.9.98+99803 windows "Windows 10 Pro" 10.0 (Build 19045) x64  trigger=manual type=bug
title: תיקון קוראים [תוסף מובנה בתוך התוכנה, ולא מהתוספים החיצוניים]
description: הגדלתי את הטקסט ב'תיקון קוראים', על ידי המגע בעכבר, ואיני מוצא שום דרך להקטנת הטקסט בחזרה. גם איןלחצן הקטנה וגם בעכבר מגע זה לא מקטין.
גם כשסגרתי ופתחתי את התוכנה מחדש - הכתב נשאר במצב הגדלה.
תודה רבה!!
contactLog: 2 entries
  - out 2026-12-04T08:52: שלום, ותודה על הדיווח!

כדי להחזיר את הטקסט בתיקון קוראים לגודל רגיל כבר עכשיו: Ctrl+0 מחזיר לגודל הרגיל, ו-Ctrl ומקש המינוס מקטין בשלבים.

בבדיקה אצלנו, צביטה במשטח המגע מקטינה כרגיל, ולכן כדי להבין מה קרה אצלך נשמח לדעת:
1. האם מדובר במשטח מגע של מחשב נייד, או במסך מגע?
2. איך הגדלת: פתיחה של שתי אצבעות על המשטח, או Ctrl יחד עם גלילה?
3. כשניסית להקטין, לא קרה כלום, או שהטקסט דווקא גדל עוד?

אפשר פשוט להשיב למייל הזה. תודה רבה!
  - in 2026-12-04T12:34: ראשית - תודה על התגובה, אין עליכם! תזכו לכל ברכות התורה.

שנית - בזמן התקלה, ניסיתי במחשב של חבר שיש לו גם תוכנת אוצריא,
וגם אצלו הוא הצליח להגדיל את הטקטס במשטח המגע, ושוב אחר כך לא הצליח להקטין.

והתשובה:
1. משטח מגע של מחשב נייד.
2. הגדלתי ב 2 אצבעות על המסך.
3. ניסיתי להקטין - לא קרה כלום.

כעת הקטנתי עם Ctrl+0. תודה רבה.
files: images=0 minidump=no
diag collectedAt 2026-12-02T20:31:26.804402Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-03T19:02:42.082243Z"}
library: {"version": "41", "totalBooks": 8570, "personalBooks": 262, "pdfBooks": 39, "attachedLibraryCount": 0}
system: {"platform": "windows", "osVersion": "\"Windows 10 Pro\" 10.0 (Build 19045)", "arch": "x64", "processAbi": "windows_x64", "processors": 12, "dartVersion": "3.13.5", "memory": {"processRssMb": 415, "processPeakRssMb": 422, "totalRamMb": 32519, "availableRamMb": 18641, "processCommitMb": 363, "processPeakCommitMb": 371}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.25, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1030, "devicePixelRatio": 1.25}]}
state: {"portable": false, "webview2Prewarm": "ok 14ms, ended +787ms after launch", "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 1, "tabsByType": {"ToolTab": 1}, "currentTab": "ToolTab", "currentTitle": "תיקון קוראים", "plugins": []}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 92068, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["InkWell", "ListTile", "SettingsActionTile", "AnimatedDefaultTextStyle", "PhysicalModel"]}, {"msAgo": 84153, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 55916, "kind": "popup", "route": "_AnchoredMenuRoute<TikkunSection>", "owners": [], "scope": true}, {"msAgo": 53693, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 53684, "kind
startupTimeline (last 12):   pluginSafeMode: @621ms 0ms |   compactCacheDb: @621ms 0ms | Marks: |   bootstrapDone: @527ms |   bootstrapReady: @527ms |   appBuild: @545ms |   mainScreenInit: @547ms |   reveal:tabsPending: @571ms |   reveal:immediate:ToolTab: @572ms |   reveal:contentShown: @572ms |   reveal:firstFrame: @581ms |   presentMainWindow: @581ms
errors.txt: 4 blocks, 3 distinct

--- x1  2026-11-29T16:41:31 .. 2026-11-29T16:41:31  FlutterError | Null check operator used on a null value
Exception: Null check operator used on a null value
Library: scheduler library
Context: during a scheduler callback
Stack:
#0      MultiSelectableSelectionContainerDelegate._adjustSelection (package:flutter/src/widgets/selectable_region.dart:3421)
#1      MultiSelectableSelectionContainerDelegate.handleSelectionEdgeUpdate (package:flutter/src/widgets/selectable_region.dart:3174)
#2      StaticSelectionContainerDelegate.handleSelectionEdgeUpdate (package:flutter/src/widgets/selectable_region.dart:2278)
#3      StaticSelectionContainerDelegate.didChangeSelectables (package:flutter/src/widgets/selectable_region.dart:2350)
#4      MultiSelectableSelectionContainerDelegate._updateSelectables (package:flutter/src/widgets/selectable_region.dart:2472)
#5      MultiSelectableSelectionContainerDelegate._scheduleSelectableUpdate.runScheduledTask (package:flutter/src/widgets/selectable_region.dart:2449)
#6      SchedulerBinding._invokeFrameCallback (package:flutter/src/scheduler/binding.dart:1430)
#7      SchedulerBinding.handleDrawFrame (package:flutter/src/scheduler/binding.dart:1357)
#8      SentryWidgetsBindingMixin.handleDrawFrame (package:sentry_flutter/src/binding_wrapper.dart:128)
#9      SchedulerBinding._handleDrawFrame (package:flutter/src/scheduler/binding.dart:1198)

--- x1  2026-11-29T16:49:32 .. 2026-11-29T16:49:32  FlutterError | Bad state: RenderBox was not laid out: RenderParagraph#c6caa
Exception: Bad state: RenderBox was not laid out: RenderParagraph#c6caa
Library: scheduler library
Context: during a scheduler callback
Stack:
#0      RenderBox.size (package:flutter/src/rendering/box.dart:2304)
#1      RenderBox.paintBounds (package:flutter/src/rendering/box.dart:3131)
#2      _SelectionContainerState.boundingBoxes (package:flutter/src/widgets/selection_container.dart:218)
#3      MultiSelectableSelectionContainerDelegate._getBoundingBox (package:flutter/src/widgets/selectable_region.dart:2564)
#4      MultiSelectableSelectionContainerDelegate._compareScreenOrder (package:flutter/src/widgets/selectable_region.dart:2579)
#5      Sort._dualPivotQuicksort (dart:_internal/sort.dart:250)
#6      Sort._doSort (dart:_internal/sort.dart:64)
#7      Sort.sort (dart:_internal/sort.dart:33)
#8      ListBase.sort (dart:collection/list.dart:321)
#9      MultiSelectableSelectionContainerDelegate._flushAdditions (package:flutter/src/widgets/selectable_region.dart:2476)

--- x1  2026-12-02T22:28:59 .. 2026-12-02T22:28:59  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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
