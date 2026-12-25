# read_A — launch / main window / title bar performance audit

## 1. Files

```tsv
lib/main.dart	1851	yes	Post-reveal burst: 7 cache warm-ups at once (1435-1478) + book-order warm-up 1005 + WebView prewarm 834 + backup 1098 + attached rescan 1305 + LoadLibrary; MemoryTrend 15-min periodic 817; no UI handlers apart from window close 1806
lib/navigation/view/main_window_screen.dart	4957	yes	setState at screen root for launcher/reading-panel/search/find-ref toggles 2250,2259,2268,2273,4432,4439,4468,4482 rebuilds whole nav builder 4058; select(whole SettingsState) 4650,4731; IndexingBloc listener w/o listenWhen 3584; thumbnail capture on nav 2549
```

## 2. Handlers

```tsv
lib/main.dart:1806	window close (X / Alt+F4 / last window)	click on system close	AppWindowListener via setPreventClose -> quitFromLastViewWindow (flush, prompts)	-
lib/main.dart:1266	AppLifecycleListener onPause	app pause (mobile)	StartupCrashCounter.markStable	-
lib/navigation/view/main_window_screen.dart:4815	NavRailItem ספרייה/איתור/עיון/חיפוש/כלים/הרחבות/הגדרות (tooltip = shortcut)	click	_onNavTap -> toggle launcher (setState) / _handleSearchTabOpen / _handleFindRefOpen / NavigationBloc.NavigateToScreen -> listener _handleNavigationChange -> setState + animateToPage	כלים/הרחבות: setState at root; חיפוש/איתור: root setState in same frame as dialog push
lib/navigation/view/main_window_screen.dart:4836	pinned tool / plugin rail item (tool label)	click	_closeToolsLauncher + openToolTabById	-
lib/navigation/view/main_window_screen.dart:4769	NavigationBar destinations (mobile/narrow)	tap	_onBarNavTap -> _onNavTap or openToolTabById	same as rail
lib/navigation/view/main_window_screen.dart:4157	Listener on title bar	pointer down anywhere on title bar	_closeToolsLauncher (no-op when closed)	-
lib/navigation/view/main_window_screen.dart:4159	CustomTitleBar reading-settings button (הגדרות תצוגת הספרים)	click	_toggleReadingSettingsPanel -> setState whole screen	root setState
lib/navigation/view/main_window_screen.dart:4320	reading settings overlay close/scrim	click	_toggleReadingSettingsPanel	root setState
lib/navigation/view/main_window_screen.dart:2398	tools launcher scrim/close	click	_closeToolsLauncher -> setState	root setState
lib/navigation/view/main_window_screen.dart:2411	tools launcher tool tile	click	_closeToolsLauncher (setState) + openToolTab	root setState + tab open in same frame
lib/navigation/view/main_window_screen.dart:4130	KeyboardShortcuts find-ref (key-shortcut-open-find-ref)	shortcut	_handleFindRefOpen -> pop overlays, setState, showDialog FindRefDialog	root setState
lib/navigation/view/main_window_screen.dart:4131	KeyboardShortcuts new search (key-shortcut-open-new-search)	shortcut	_handleSearchTabOpen -> setState, showDialog SearchDialog	root setState
lib/navigation/view/main_window_screen.dart:4082	ReadingScreen onFindRefRequested	click/shortcut inside reader	_handleFindRefOpen	root setState
lib/navigation/view/main_window_screen.dart:4136	PopScope (Android back)	back key	_handleAndroidBackPress: exit fullscreen / close launcher / close panel / to library / double-back exit	-
lib/navigation/view/main_window_screen.dart:3598	indexing status: pause/resume	click	IndexingBloc Pause/ResumeIndexing	-
lib/navigation/view/main_window_screen.dart:3601	indexing status: economy toggle	click	SettingsBloc UpdateIndexingResourceMode	-
lib/navigation/view/main_window_screen.dart:3608	indexing status item	click	_openIndexingSettings -> openTab(library) + NavigateToScreen(settings)	-
lib/navigation/view/main_window_screen.dart:3616	snack "indexing completed with failures"	click	_openErrorLogFile: safer-mode password, ensureExists (sync IO), open file manager	-
lib/navigation/view/main_window_screen.dart:3632	library update: retry	click	RetryLibraryUpdate	-
lib/navigation/view/main_window_screen.dart:3635	library update: choose delta	click	ConfirmHeavyDelta	-
lib/navigation/view/main_window_screen.dart:3638	library update: full download	click	ConfirmFullDownload	-
lib/navigation/view/main_window_screen.dart:722	semantic model status: cancel	click	SemanticSearchRepository.cancelDownload	-
lib/navigation/view/main_window_screen.dart:724	semantic model status: retry	click	enableAndDownload	-
lib/navigation/view/main_window_screen.dart:1363	dialog "נדרשת הורדה מלאה" / "הורד עדכון מלא" / "המשך עם הנוכחי"	click	Confirm/DeclineFullDownload	-
lib/navigation/view/main_window_screen.dart:1532	dialog "נדרש איפוס אינדקס": "אפס ועדכן" / "אחר כך"	click	clearIndex then StartIndexing	-
lib/navigation/view/main_window_screen.dart:1153	mirror update confirm dialog	click	returns bool to coordinator	-
lib/navigation/view/main_window_screen.dart:1685	PluginInstallScreen (install/cancel, barrier)	click	ConfirmPluginInstall / CancelPluginInstall	-
lib/navigation/view/main_window_screen.dart:1718	dev PluginInstallScreen onConfirm/onCancel 1727	click	ConfirmDevPluginInstall / LoadPlugins	-
lib/navigation/view/main_window_screen.dart:1734	"התוסף כבר קיים": "התקן מחדש"/"ביטול"	click	InstallPluginRequested(force) / PluginOverwriteDeclined	-
lib/navigation/view/main_window_screen.dart:1756	"נמצא תוסף ישן באותו שם": "הסר את הישן"/"השאר"	click	UninstallPluginRequested xN / LoadPlugins	-
lib/navigation/view/main_window_screen.dart:2780	tour overlay onStepChanged / onNext 2781	click (tour next)	_handleTourStepChanged: navigation, dialogs, 4-6 post-frame markNeedsBuild	only during tour
lib/navigation/view/main_window_screen.dart:1297	OS fullscreen (F11) / maximize / restore / resize 1304,1313,1330	window action	WindowFullscreenCubit.set / FocusRepository.scheduleRestore(Debounced) / plugin focus restore	resize path is debounced
lib/navigation/view/main_window_screen.dart:1575	external activation (otzaria:// link, Jump List item, library search deep link 1645)	click outside app / paste link	parse -> await raise window -> _dispatchExternalUriAction	ShowInfo 1957 awaits AppInfoService.collect before any visible reaction (needs measurement)
```

## 3. Candidates

1. **Root `setState` for every panel/dialog toggle — main_window_screen.dart:2250, 2259, 2268, 2273, 4432, 4439, 4468, 4482.**
   Mechanism: `_isToolsLauncherOpen`, `_isReadingSettingsPanelOpen`, `_isSearchOpen` and `_isFindRefOpen` are fields of `MainWindowScreenState`, so each toggle rebuilds the whole `build` (3337). That recreates the MultiBlocListener (about 30 listener widgets), and because `BlocBuilder<NavigationBloc>` (4058) gets a new builder closure, its builder runs again. The rerun rebuilds `_EdgeToEdgeShell`, `KeyboardShortcuts`, `MyUpdatWidget`, `Scaffold`, `CustomTitleBar` (not const), `_buildPagesList` (new `KeepAlivePage`/`ExcludeFocus`/`OffscreenSelectionToolbarGuard`/`ReadingTabsSidePanel` wrappers), both `ContextOverlayPanel`s, `WorkStatusOverlay` and the nav rail. The rail is a new `BlocBuilder` instance, so it rebuilds as well, and its 7 items each call `ShortcutValidator.getShortcutValue` (`Settings.getValue` + normalize) and `formatShortcutForDisplay` (4796-4802). The cached pages themselves short-circuit because they are identical instances.
   Why it costs: these are the most frequent clicks (כלים, הרחבות, חיפוש, איתור, the reading-settings button). For search and find-ref, the root rebuild lands in the same frame as the dialog route push, so the dialog's first frame gets more expensive.
   Minimal change: keep the four flags in `ValueNotifier`s and wrap only the consumers in `ValueListenableBuilder`: the two `ContextOverlayPanel`s, the rail/bar selection (`_getActiveNavigationIndex`/`_getBarSelectedIndex`) and `CustomTitleBar.isReadingSettingsPanelOpen`. The UI stays the same. Size of the gain needs measurement (DevTools rebuild count / frame time on the toggle).

2. **Post-reveal warm-up burst — main.dart:1415-1479, plus 996-1009, 824-840, 1088-1104, 1296-1321, and LoadLibrary at main_window_screen.dart:1061.**
   Mechanism: as soon as `_mainWindowRevealedCompleter` completes, about 15 jobs start together. These are compactCacheDb, then Dictionary, BooksCache, AcronymsCache, GenerationCache, system fonts, ReferenceBooksCache and local HebrewBooks, all unawaited in parallel. Alongside them run the book-order warm-up, WebView prewarm, auto-backup, attached-library rescan + link index, crash check, session snapshot, the LoadLibrary catalogue build (the comment at 1032 says about 300 ms CPU on the main isolate) and, after it, background sync and indexing. The comment at 1411-1412 says BooksCache/AcronymsCache scan tens of thousands of rows on the main isolate.
   Why it costs: on 1 core at 40%, this burst lands exactly when the user makes their first clicks. The dictionary, ReferenceBooks (find-ref), GenerationCache and system-fonts warm-ups serve features that most sessions may never open.
   Minimal change: run the warm-ups one after another (await each in turn instead of 7 parallel `unawaited`), gate each on an idle window (for example no pointer/key event for about 2 s), and make dictionary / system fonts / ReferenceBooks lazy (first use) or delay them by a longer period. Behaviour is unchanged because they are pure caches. Which of them actually run on the main isolate needs measurement.

3. **Nav rail and bottom bar subscribe to the whole `SettingsState` — main_window_screen.dart:4650, 4731.**
   Mechanism: `context.select<SettingsBloc, SettingsState>((b) => b.state)` rebuilds the rail/bar subtree on every SettingsBloc emission. Font size, line height or theme changes in the reading-settings panel emit on each step, and each rebuild reruns `_resolvePinnedItems`, `_isAllToolsHidden` (iterating the catalogue and plugins) and the 7 Settings lookups for shortcut tooltips.
   Minimal change: select only the four fields used (`builtInToolsPinnedToNavRail`, `hiddenBuiltInToolIds`, `isOfflineMode`, `builtInToolsOrder`) as a record. One caveat: this only helps if SettingsBloc keeps the same Set/List instances on unrelated `copyWith`, since Dart `Set` equality is by identity; otherwise compare with `setEquals`/`listEquals` in a `BlocSelector`.

4. **Indexing progress listener without `listenWhen` — main_window_screen.dart:3584-3621 (and 3622-3627 for `bytesDownloaded`).**
   Mechanism: every `IndexingBloc` emission calls `WorkStatusCubit.upsert(indexingWorkStatusItem(...))`. The item carries fresh closures each time, so it is never equal and the cubit re-emits, which rebuilds `WorkStatusOverlay` and re-arms the collapse/auto-dismiss timers (work_status_cubit.dart:84-94). This repeats for every progress tick during indexing, which is already CPU-heavy. The library-update listener does the same for every downloaded-bytes change.
   Minimal change: add a `listenWhen` that compares only what the item displays (rounded percent, phase, isPaused, isEconomy, isInProgress), or throttle upserts to about 4/s. The display stays the same at human-visible granularity. The emission rate needs measurement.

5. **Thumbnail capture on the nav click that leaves the reading screen — main_window_screen.dart:2541-2551.**
   Mechanism: `_windowKeys.tabThumbnails.refresh(tab)` runs `capture(tab)` synchronously through `Future.sync` (tab_thumbnail_cache.dart:72) inside the navigation listener. That is the same frame in which the slide animation starts (likely a `RepaintBoundary.toImage` of `windowContentBoundary`). It is "unawaited" but not deferred.
   Why it costs: it adds work to the first frame of every library/settings click from the reader.
   Minimal change: capture when idle while the reader is still shown (for example debounced after the last tab change/scroll), so the click path does no capture. Needs measurement before acting; the comment at 2545 explains why it cannot simply move after the transition.

6. **Side effects inside `build` — main_window_screen.dart:4093-4096, 4229.**
   Mechanism: every run of the NavigationBloc builder (which includes every root `setState` from candidate 1) schedules a post-frame `_tourCubit.startIfNeeded` (`Settings.getValue` each time, tour_cubit.dart:93), `_scheduleTourOverlayInsert` and `_showChromeOnNewPage`.
   Cost: small per call, but it is paid on every toggle.
   Minimal change: call `_scheduleTourStartIfNeeded` only when `hasCheckedLibrary` flips, from the existing NavigationBloc listener (whose `listenWhen` would then also need to fire on that flip), and insert the overlay once in `initState`'s post-frame. Low priority.

Not found: no `onTap` + `onDoubleTap` on the same widget in either file. No leaked subscriptions: `_calendarCubit.stream.listen` at 879 ends when the cubit closes in `dispose`; the `DbReadWorker` listener, `_semanticWorkStatusSub`, window-listener callbacks, splash timer and readiness subscription are all removed in `dispose` (2090-2133). Process-lifetime listeners (main.dart:850 memory observer, 1318 attached-libraries changes) are intentional. Idle timers in these files: only MemoryTrend (15-min periodic) and the error-report flush (5-min periodic, per the comment at 1059), both negligible. Startup awaits do not block clicks: all heavy jobs are deferred until reveal.
