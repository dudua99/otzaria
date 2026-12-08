# #5903 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/5903-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report 7d7d5386-01a2-4758-9e3e-2feda8e7afe8  issue #5903  (2026-11-23T16:58Z)
REQUEST: NEEDS REPORT: בדוח 7d7d5386-01a2-4758-9e3e-2feda8e7afe8 — אפשרויות החיפוש בפועל (קידומות כלליות/דקדוקיות, מלא/חסר, מרחק 7, סדר מילים), היקף הספרים, גרסת המנוע/האינדקס, ושגיאות/לוג חיפוש או minidump מזמן ה"חושב" של 5 דקות (האם תקוע בהכנת הדפוסים/סריקת המילון או בספירה).
app 0.9.98+99803 windows "Windows 11 Pro" 10.0 (Build 26200) x64  trigger=manual type=bug
title: חיפוש לא מוצא כלום
description: חיפשתי:
לא נתכונו אצלי אותן הדברים שכתבת
קידומת וכתיב מלא וחסר, במרחק של עד 7 מילים.
חיפש 5 דקות ועדיין חושב.
files: images=0 minidump=no
diag collectedAt 2026-11-23T10:21:55.318458Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context, inputFocus
app: {"fullVersion": "0.9.98+99803", "installType": "allUsers", "elevated": false, "previousVersion": null, "updatedAt": null}
library: {"version": "39", "totalBooks": 11670, "personalBooks": 3373, "pdfBooks": 39, "attachedLibraryCount": 1}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26200)", "arch": "x64", "processAbi": "windows_x64", "processors": 12, "dartVersion": "3.13.5", "memory": {"processRssMb": 1221, "processPeakRssMb": 1233, "totalRamMb": 16095, "availableRamMb": 9309, "processCommitMb": 732, "processPeakCommitMb": 1025}, "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.5, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1008, "devicePixelRatio": 1.5}]}
state: {"portable": false, "webview2Prewarm": "ok 17ms, ended +384ms after launch", "offlineMode": true, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 5, "tabsByType": {"TextBookTab": 3, "ToolTab": 1, "SearchingTab": 1}, "currentTab": "SearchingTab", "currentTitle": null, "plugins": []}
inputFocus: {"primaryFocus": {"kind": "popup", "route": "DialogRoute<AppReportDeliveryResult>", "owners": [], "scope": true}, "pressedKeys": [], "lockModes": [], "recentFocus": [{"msAgo": 136167, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivyFullTextSearch", "ActivePaneMarker", "ClipRRect", "PaneCard", "ClipRect"]}, {"msAgo": 130419, "kind": "text", "route": "DialogRoute<dynamic>", "screen": "CupertinoTheme", "owners": ["InputDecorator", "TextField", "CallbackShortcuts", "RtlTextField", "OverlayPortal"]}, {"msAgo": 127673, "kind": "popup", "route": "DialogRoute<dynamic>", "screen": "CupertinoTheme", "owners": ["AnimatedDefaultTextStyle", "CustomPaint", "PhysicalShape", "AnimatedPadding", "Dialog"], "scope": true}, {"msAgo": 127617, "kind": "other", "route": "MaterialPageRoute<dynamic>", "screen": "SnapshotWidget", "owners": ["TantivyFullTextSe
startupTimeline (last 12):   pluginSystemBloc: @175ms 1ms |   compactCacheDb: @227ms 0ms |   pluginSafeMode: @227ms 0ms | Marks: |   bootstrapDone: @162ms |   bootstrapReady: @162ms |   appBuild: @173ms |   mainScreenInit: @175ms |   reveal:immediate:Null: @191ms |   reveal:contentShown: @191ms |   reveal:firstFrame: @223ms |   presentMainWindow: @224ms
errors.txt: 15 blocks, 4 distinct

--- x3  2026-11-19T21:24:35 .. 2026-11-20T11:40:54  Indexing run | 
Duration: 247s
Completed: true
Processed: 3361/3361
Indexed: 3361
Failures: 0
Retryable: 0
Warnings: 0
Memory: processRssMb=594 processPeakRssMb=2033 totalRamMb=16095 availableRamMb=10108 processCommitMb=598 processPeakCommitMb=1108

--- x7  2026-11-20T12:34:18 .. 2026-11-20T12:34:21  FlutterError | Null check operator used on a null value
Exception: Null check operator used on a null value
Library: services library
Context: while processing the key message handler
Stack:
#0      SelectableRegionState._determineIsAdjustingSelectionEnd (package:flutter/src/widgets/selectable_region.dart:1625)
#1      SelectableRegionState._directionallyExtendSelection (package:flutter/src/widgets/selectable_region.dart:1661)
#2      _DirectionallyExtendCaretSelectionAction.invokeAction (package:flutter/src/widgets/selectable_region.dart:2076)
#3      _NonOverrideAction.invoke (package:flutter/src/widgets/selectable_region.dart:2008)
#4      _OverridableContextAction._invokeDefaultAction (package:flutter/src/widgets/actions.dart:1850)
#5      _OverridableActionMixin.invoke (package:flutter/src/widgets/actions.dart:1702)
#6      Action._invoke (package:flutter/src/widgets/actions.dart:357)
#7      ActionDispatcher.invokeActionIfEnabled (package:flutter/src/widgets/actions.dart:688)
#8      ShortcutManager.handleKeypress (package:flutter/src/widgets/shortcuts.dart:931)
#9      _ShortcutsState._handleOnKeyEvent (package:flutter/src/widgets/shortcuts.dart:1131)

--- x2  2026-11-20T10:45:06 .. 2026-11-20T10:45:24  App hang | AppHang: UI thread not responding
Message: AppHang: UI thread not responding
Detected: 1614226ms after launch
Memory: private 1128MB, working set 1268MB; system available 10213/16095MB (load 36%), commit available 11396/17119MB
Build commit: 463030539460-dirty
Dart build-id: b7cfc6984f9657ee9177e148885cc21d
Module PDB: ntdll.dll ntdll.pdb CDE33ED1E32C78E3ECA6171C84A5493B1
Module PDB: search_engine.dll search_engine.pdb A47A60A2DDF045A3B5DEB712567F279E1
Module PDB: flutter_windows.dll flutter_windows.dll.pdb 1BB4BE3D46A54495B92D87B986E47D301
Module PDB: USER32.dll user32.pdb F0BF56EE0A784974D49A58173A7CBC7E1
Module PDB: KERNEL32.DLL kernel32.pdb EB96AE1E1A7EFE44176774C15ED1FEB01
Module PDB: KERNELBASE.dll kernelbase.pdb 605ECD2E55DB33A16D8EC6DA29AB60871
Stack (module+RVA):
  ntdll.dll+0x32dbd
  ntdll.dll+0x32144

--- x2  2026-11-20T10:45:19 .. 2026-11-20T10:45:41  App hang recovered | 
Duration: 18546ms
```
