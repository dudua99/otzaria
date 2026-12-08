# #6595 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/6595-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 937249aa-faf4-4b7a-939a-670acb893d46  issue #6595  (2026-12-02T19:32Z)
REQUEST: NEEDS REPORT: בדוח 937249aa (admin) — errors.txt/diagnostics: האם החיפוש היה חיפוש חכם; זמני פתיחת המודל/ensureOpen, טעינת ONNX ו־vectors, RAM פנוי, סוג הכונן (HDD/SSD), גרסת מנוע/מודל/וקטורים, ו־cpu usage בזמן החיפוש הראשון.
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26300) x64  trigger=manual type=bug
title: המשך לדיוח #2509
description: חיפשתי: דברים של הרב ודברים של התלמיד את דברי מי שומעים. החיפוש לקח דקה ושש עשרה שניות.
אחר כך חיפשתי שוב אותו חיפוש לחצתי על עריכת חיפוש ולא ערכתי אותו לחצתי אנטר, החיפוש לקח שלש שניות. 
דגם המעבד: Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

PS %USERPROFILE%> Get-CimInstance Win32_Processor | Select-Object Name

Name
----
Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz


PS %USERPROFILE%>

גירסא חדשה: 98.3
files: images=0 minidump=no
diag collectedAt 2026-12-02T19:32:18.541368Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99802", "updatedAt": "2026-11-02T21:36:18.423864Z"}
library: {"version": "41", "totalBooks": 13260, "personalBooks": 4952, "pdfBooks": 224, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26300)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "memory": {"processRssMb": 2385, "processPeakRssMb": 3228, "totalRamMb": 8035, "availableRamMb": 796, "processCommitMb": 1194, "processPeakCommitMb": 1302}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 32ms, ended +5374ms after launch", "offlineMode": false, "crashReportMode": "always"}
context: {"screen": "settings", "tabs": 9, "tabsByType": {"TextBookTab": 6, "PdfBookTab": 1, "ToolTab": 1, "SemanticSearchTab": 1}, "currentTab": "SemanticSearchTab", "currentTitle": null, "plugins": []}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 264625, "kind": "popup", "route": "DialogRoute<dynamic>", "screen": "SearchDialog", "owners": ["AnimatedDefaultTextStyle", "CustomPaint", "PhysicalShape", "AnimatedPadding", "Dialog"], "scope": true}, {"msAgo": 264390, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["CustomPlatformView", "InAppWebView", "PluginWebViewFocusRestorer", "AutoScrollBarrier", "PluginTabPage"]}, {"msAgo": 264350, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["KeyboardShortcuts", "Opacity", "MainWindowScreen", "SnapshotWidget"], "scope": true}, {"msAgo": 259936, "kind": "none"}, {"msAgo": 257179, "kind": "other", "route": "MaterialPageRoute<dyna
startupTimeline (last 12):   pluginSafeMode: @1998ms 0ms |   compactCacheDb: @1998ms 0ms | Marks: |   bootstrapDone: @1576ms |   bootstrapReady: @1576ms |   appBuild: @1596ms |   mainScreenInit: @1604ms |   reveal:tabsPending: @1711ms |   reveal:immediate:ToolTab: @1716ms |   reveal:contentShown: @1716ms |   reveal:firstFrame: @1929ms |   presentMainWindow: @1929ms
errors.txt: 7 blocks, 4 distinct

--- x3  2026-11-27T11:13:03 .. 2026-12-01T20:34:02  Indexing run | 
Duration: 355s
Completed: true
Processed: 393/393
Indexed: 393
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=748 processPeakRssMb=3758 totalRamMb=8035 availableRamMb=1517 processCommitMb=1791 processPeakCommitMb=2266

--- x1  2026-11-27T12:05:26 .. 2026-11-27T12:05:26  App hang | AppHang: UI thread not responding
Message: AppHang: UI thread not responding
Detected: 190004322ms after launch
Memory: private 1716MB, working set 953MB; system available 2685/8035MB (load 66%), commit available 5862/17251MB
Build commit: 463030539460-dirty
Dart build-id: b7cfc6984f9657ee9177e148885cc21d
Module PDB: ntdll.dll ntdll.pdb 44294CBD55E8CD67B3D56B689F03152D1
Module PDB: KERNELBASE.dll kernelbase.pdb 4957D45FC8F739B95DE0ABE1EAE2BC1C1
Module PDB: flutter_windows.dll flutter_windows.dll.pdb 1BB4BE3D46A54495B92D87B986E47D301
Module PDB: USER32.dll user32.pdb 8AA9427308F6A365E0A10363D99DF8151
Module PDB: KERNEL32.DLL kernel32.pdb E7D59A8480CEC3B15C62A36AD505637E1
Stack (module+RVA):
  ntdll.dll+0x1665c4
  KERNELBASE.dll+0x1eac9
  sqlite3.dll+0x22113

--- x1  2026-11-30T09:24:13 .. 2026-11-30T09:24:13  Library Update Error (checkForUpdate) | ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 110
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

--- x1  2026-12-02T18:57:53 .. 2026-12-02T18:57:53  Plugin WebView process gone | RENDER_PROCESS_UNRESPONSIVE
Exception: RENDER_PROCESS_UNRESPONSIVE
Plugin: com.beit-hamikdash.rishon-3d-model
Reason: UNRESPONSIVE
ExitCode: 259
```
