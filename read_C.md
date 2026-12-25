# read_C — lib/core/windowing performance audit (read-only, every line read)

## 1. Files

```tsv
lib/core/windowing/app_drag_to_move_area.dart	44	yes	:30 onDoubleTap on caption drag area (intended: dbl-click maximize). Above a dialog the event also goes to the barrier (window_caption_hit_test.dart:70), so the DoubleTap arena hold delays the click-outside dismiss by ~300ms. :32 awaits isMaximized channel before maximize.
lib/core/windowing/app_quit.dart	49	yes	-
lib/core/windowing/app_virtual_window_frame.dart	121	yes	:54 two serial awaits on every stateChanges notify. For Dart windows these are sync getters (cheap). Used only for view windows (app.dart:169). :76 top-edge onDoubleTap: no tap competitor, so no delay.
lib/core/windowing/app_window_caption.dart	269	yes	:69 refresh coalesced into one frame callback, then one isMaximized read (good). For Dart windows stateChanges = handle.changes, so it also fires on resize/title/activation (:52).
lib/core/windowing/app_window_controller.dart	89	yes	-
lib/core/windowing/app_window_id.dart	33	yes	-
lib/core/windowing/app_window_keys.dart	137	yes	:68 TabThumbnailCache per window (lazy). Capture is triggered from main_window_screen.dart:2549 on every switch away from reading (outside this dir).
lib/core/windowing/app_window_scope.dart	56	yes	-
lib/core/windowing/caption_button_colors.dart	38	yes	-
lib/core/windowing/cross_window_tab_drag.dart	692	yes	:144 canTransfer runs SYNC at every drag start (incl. in-strip reorder): JSON round-trip + full OpenedTab build/dispose. :156 60ms Timer runs windowAtCursor channel from drag start even while inside strip (:279 discards). Snapshot sent at every drag (:166).
lib/core/windowing/device_chrome.dart	30	yes	-
lib/core/windowing/dialog_owner.dart	112	yes	:36 registry.windows copies list per call; trivial. :83 FFI walk only when a dialog opens; cheap.
lib/core/windowing/dock_progress.dart	64	yes	- (deduped to 1% steps, macOS only)
lib/core/windowing/dock_progress_listener.dart	34	yes	- (no subscription off macOS)
lib/core/windowing/drag_preview_colors.dart	40	yes	-
lib/core/windowing/external_tab_drag.dart	72	yes	-
lib/core/windowing/last_active_window.dart	15	yes	-
lib/core/windowing/mac_menu_bar.dart	354	yes	- (rebuild only on shortcuts/language change via BlocSelector :40)
lib/core/windowing/new_window_placement.dart	52	yes	-
lib/core/windowing/runner_window_channel.dart	343	yes	:314-342 canTransfer = jsonEncode/jsonDecode + OpenedTab.fromJson (builds BLoC/repo/subscriptions) + dispose, synchronous on UI thread. The doc says it is expensive.
lib/core/windowing/snap_layouts.dart	282	yes	:183-196 post-frame callback re-armed after EVERY painted frame while a maximize button is mounted (Windows). Each run: getTransformTo + 9 full hitTestInView (:106-110). :219 isCurrent repeats _exposedRect. Not idle (no frame request).
lib/core/windowing/tab_drag_preview.dart	344	yes	:52 toImage thumbnail. :121 capture capped at 1.2MP (≈4.8MB RGBA per drag start). Placeholder/compose use async toImage (good).
lib/core/windowing/tab_thumbnail_cache.dart	126	yes	- (bounded 12 entries/8MB, max 2 concurrent; eagerness decided by caller)
lib/core/windowing/window_caption_hit_test.dart	201	yes	:46-79 for hits inside a caption region (incl. mouse hover hit-tests), adds a full extra probe hitTest (:101), matrix invert per region (:86) and ancestor walk (:114). ~2x hit-test cost over the title bar; needs measurement.
lib/core/windowing/window_fullscreen_cubit.dart	48	yes	-
lib/core/windowing/window_fullscreen_top_bar.dart	125	yes	-
lib/core/windowing/window_manager_app_window_controller.dart	126	yes	- (WindowListener attached only while listeners exist :104-113)
lib/core/windowing/window_opener.dart	36	yes	-
lib/core/windowing/window_role.dart	40	yes	-
lib/core/windowing/window_title_sync.dart	83	yes	- (deduped :74). For Dart windows setTitle makes handle.changes notify all listeners (see view_window_scope).
lib/core/windowing/multiview/cocoa_view_window_native.dart	169	yes	:117 hide() is a no-op on macOS
lib/core/windowing/multiview/gtk_view_window_native.dart	376	yes	-
lib/core/windowing/multiview/host_window_app_window_controller.dart	158	yes	-
lib/core/windowing/multiview/in_process_tab_drop.dart	399	yes	:304 drop copies the tab via fromJson (needed). :271 waits on bloc.stream.firstWhere (bounded by removal).
lib/core/windowing/multiview/linux_webview_host.dart	29	yes	-
lib/core/windowing/multiview/multi_view_host.dart	102	yes	:45-68 on each registry notify (open/close only), contentBuilder runs again for every Dart window. Rare event; needs measurement.
lib/core/windowing/multiview/multiview_flag.dart	264	yes	-
lib/core/windowing/multiview/view_focus_sync.dart	68	yes	-
lib/core/windowing/multiview/view_window_close_flow.dart	146	yes	:84-131 Dart-window X: window stays on screen through isLastVisibleWindow channel, PreCloseRegistry.runAll (flushes ALL windows :117) and awaited rememberClosed DB load+saveClosed (:129) before handle.destroy (:131).
lib/core/windowing/multiview/view_window_native.dart	329	yes	:294-309 1s one-shot Timer + frameState channel after every main-window resize/state change, all session long (reports each problem once). Minor.
lib/core/windowing/multiview/view_window_opener.dart	734	yes	:237 awaits _store.delete(slot) DB before window creation. :195 every open waits behind the serialized queue (rememberClosed etc.). :258 JSON round-trip copy per tab (needed).
lib/core/windowing/multiview/view_window_registry.dart	256	yes	:142 windows getter copies the list on each access (used in 60ms drag poll via resolve); trivial.
lib/core/windowing/multiview/view_window_scope.dart	211	yes	:82/:189 handle.changes fires on resize ticks, activation and title. On each: setWindowMinimized (:93), persistence.scheduleSave (:104), ensureVisualUpdate + post-frame (:196-200). Each is cheap; needs measurement.
lib/core/windowing/multiview/window_event_log.dart	40	yes	-
```

## 2. User-facing handlers

```tsv
app_drag_to_move_area.dart:29	caption empty area (drag)	pan on title bar	startDragging (channel / PostMessage SC_MOVE)	-
app_drag_to_move_area.dart:30	caption empty area (double-click)	double-click title bar	await isMaximized → maximize/unmaximize	Intended double-tap. Holds the arena, so a click-to-dismiss over a dialog barrier waits ~300ms. Serial query before acting (2 round-trips).
app_virtual_window_frame.dart:75	top resize edge (Dart window)	pan on top 4px	startResizing → PostMessage WM_NCLBUTTONDOWN	-
app_virtual_window_frame.dart:76	top edge double-click	double-click top edge	maximizeVertically	- (no competing tap)
app_window_caption.dart:161	minimize (tips.minimize, label from caller)	click	widget.onMinimize ?? window.minimize	-
app_window_caption.dart:121/129/135	maximize / restore (tips.maximize/restore)	click, or runner HTMAXBUTTON → snap_layouts.dart:268	maximize/unmaximize → stateChanges → frame cb → isMaximized → setState(caption)	-
app_window_caption.dart:169	close (tips.close)	click	window.close → main: onWindowClose flow; Dart window: ViewWindowCloseFlow.run	Dart window: see Candidate 1
app_window_caption.dart:250	AppCaptionIconButton (e.g. fullscreen; tooltip from caller)	tap	widget.onPressed	- (onTap only, no double-tap)
snap_layouts.dart:259-268	maximize via Win11 snap button	runner channel 'maximizeButton'	_setState hover/pressed; clicked → onPressed	per-frame probe cost (Candidate 3)
window_fullscreen_top_bar.dart:40	'צא ממסך מלא'	BarButton in top bar	FullscreenHelper.toggleFullscreen(false)	-
window_fullscreen_top_bar.dart:122	'מסך מלא' (mobile)	toolbar action	FullscreenHelper.toggleFullscreen(true)	-
window_fullscreen_top_bar.dart:69	fullscreen hint snack	auto-hide entered	Settings get/set + UiSnack once	-
mac_menu_bar.dart:77	'הגדרות…'	macOS menu	_navigate(Screen.settings)	-
mac_menu_bar.dart:121/126/131	'ספרייה' / 'עיון' / 'חיפוש'	macOS menu	pop overlays → NavigateToScreen (+library focus)	-
mac_menu_bar.dart:136	'כלים'	macOS menu	ToolsLauncherController.open	-
mac_menu_bar.dart:146/151	'סימניות' / 'היסטוריה'	macOS menu	showDialogUntilTornDown	-
mac_menu_bar.dart:252	'בטל','בצע שוב','גזור','העתק','הדבק','בחר הכל'	macOS Edit menu	Actions.maybeInvoke on primaryFocus	-
cross_window_tab_drag.dart:119	tab drag start	onDragStarted (tab_context_menu.dart:134)	canTransfer (sync full tab build) + beginTabDrag + 60ms poll timer	Candidate 2
cross_window_tab_drag.dart:166	tab drag snapshot	onTabSnapshot	toByteData rawRgba (≤4.8MB) → visible-pixel scan → setTabDragImage channel	runs on every drag, also in-strip reorders; needs measurement
cross_window_tab_drag.dart:320	tear-out threshold	onTearOutChanged	setTabDragOutsideStrip channel	-
cross_window_tab_drag.dart:226	drag end	onDragFinishedAnywhere	cancel timer, freeze/end preview	-
cross_window_tab_drag.dart:547	drop outside window	onDroppedOutside	windowAtCursor → confirm → transfer to peer or openWindow	-
in_process_tab_drop.dart:349	drop into another window	runner/peer transfer	receiveTransferredTab → NavigateToScreen(reading) → raise/focus	-
view_window_scope.dart:136	any pointer down in Dart window	Listener	AppWindowKeys.activateWindow	- (O(1))
view_window_registry.dart:161	system close / Alt+F4 of Dart window	native close request	entry.requestClose → ViewWindowCloseFlow.run	Candidate 1
view_window_opener.dart:279	new empty window	menu/shortcut (caller outside)	openWindow → DB delete → placement → registry.open → wait first frame → reveal	Candidate 5
view_window_opener.dart:321	reopen closed window (Ctrl+Shift+T)	shortcut/menu	load closed list (DB) → restore main or open session	-
cocoa_view_window_native.dart:77	Dock click with no window	macOS runner	reopenFromDock	-
(tray)	-	-	no tray code in these files	-
```

## 3. Candidates (ranked by expected user impact)

**1. Closing a Dart window stays visible until all flush and DB work is done.** `multiview/view_window_close_flow.dart:84-131`.
- Mechanism: when the user clicks X, `serializeClose` runs these steps in order: `isLastVisibleWindow` (awaits a `windowManager.isVisible` channel call, view_window_opener.dart:573), the dialog/tab confirmations, `entry.closing = true` (:114), `await _flush()` = `PreCloseRegistry.runAll` (:117), which flushes *every* window, then `await recording` (:129). `rememberClosed` is queued behind the opener's `_serialized` queue and does `_store.load` + `saveClosed` DB I/O. Only after all of that does `entry.handle.destroy()` run (:131).
- Cost: the first visible reaction to the click (the window going away) waits on disk I/O for all windows. On a 1-core machine this can easily take hundreds of ms. Needs measurement of `runAll`.
- Minimal change: right after `entry.closing = true` (:114), hide the native window (`ViewWindowNative.hide(hwnd)`; on macOS `hide` is a no-op today, so it would need an `orderOut`). Leave the rest of the sequence as is.
- Caveat: after this point the code only cancels the close on `abandon()`. That path would need to show the window again.

**2. Every tab drag start pays for a full tab build, even plain reordering.** `cross_window_tab_drag.dart:144` → `runner_window_channel.dart:314-342`. Applies on Windows with multiview.
- Mechanism: `begin()` calls `canTransfer(tab)` synchronously. That is `jsonEncode`/`jsonDecode` plus `OpenedTab.fromJson` (BLoC, repository, subscriptions per the doc) plus `dispose`. It runs on the UI thread in the drag-start frame. The result is only read after the pointer has left the strip (`_poll` returns at :279 while `!_leftStrip`; the checks are at :292/:305) or on drop-outside (:581).
- Also on every drag:
  - A 60ms `Timer.periodic` (:156) makes a `windowAtCursor` channel call every tick from the start, while still inside the strip.
  - The window snapshot (≤4.8MB RGBA readback plus channel send, :175-205) is sent too.
- Minimal change: compute `_transferable` lazily the first time `setPointerLeftStrip(true, …)` fires (:327), or in `_poll` on first use. Keep the existing fallback in `_canTransfer`. Pure in-strip reorders then never build the probe tab.
- Starting the poll timer only once `_leftStrip` is true would also save about 16 channel calls per second during reorders. It needs care, because `_trackDepth` (:278) relies on samples taken before tear-out, though `_captureDragOrigin` seeds it.
- The snapshot is sent at drag start on purpose (:164). Don't change that without measuring.

**3. Snap Layouts check runs on every painted frame.** `snap_layouts.dart:183-196`, `:80-118`.
- Mechanism: while a maximize button is mounted (Windows, main window plus each Dart window), a post-frame callback re-arms after every frame. Each run does `getTransformTo` and 9 `GestureBinding.hitTestInView` probes over the whole view per button. `_send.isCurrent` (:219) calls `_exposedRect()` again.
- It does not request frames, so the idle cost is zero. But during scrolling, animations or a window resize, every frame pays for 9+ full-tree hit tests on the UI thread. Needs measurement (profile `SnapLayoutsBridge.check`).
- Minimal change: throttle the probe, e.g. skip it if under ~100ms have passed since the last one, and re-arm with `addPostFrameCallback` only when that time has passed. Or probe the 9 points only when the button's global rect or the root Overlay's entry count has changed since the last check. With throttling, the native rect would update up to ~100ms later when a menu covers the button. That is a small behaviour change, so say so if adopted.

**4. Caption click to dismiss a menu or dialog is delayed by ~300ms.** `app_drag_to_move_area.dart:30` together with `window_caption_hit_test.dart:65-71`.
- Mechanism: the drag area registers `onDoubleTap`. Over a dialog, the scope deliberately sends the event to both the region and the barrier. After the first tap-up, the `DoubleTapGestureRecognizer` holds the arena, so the barrier's tap-to-dismiss only resolves when the double-tap times out (`kDoubleTapTimeout` 300ms).
- The double-tap itself is intended (double-click maximizes). The side effect is only on click-outside-dismiss over the caption.
- Possible minimal change: register `onDoubleTap` only when no route is on top. That is hard to know from here. Alternatively, accept the delay as is. Low priority unless users click the title bar to dismiss.
- Also, `onDoubleTap` awaits `isMaximized()` over the channel before `maximize()` (two round-trips). The caption already tracks `_isMaximized`. Minor.

**5. Opening a new window waits on the DB first.** `view_window_opener.dart:229-276`.
- Mechanism: `openWindow` is queued behind any pending `rememberClosed`/`beforeMainWindowHides` work (`_serialized` :195). It then awaits `_store.delete(slot)` (:237) before `_sourceWindow()` and `registry.open`. The window is hidden until its first frame anyway, so the main cost is building a second full widget tree in the same isolate. That part is unavoidable.
- Possible change: start `_store.delete(slot)` together with `_sourceWindow()` and the tab copies, and await it just before `_open`. That keeps the ordering guarantee (delete before the new session writes) and overlaps disk work with the FFI and JSON work. Small gain; needs measurement.

**6. Dart window listeners run on every resize tick and title change.** `view_window_scope.dart:90-105`, `:192-201`, plus `app_window_caption.dart:65` and `app_virtual_window_frame.dart:47`.
- Mechanism: `handle.changes` is the framework `WindowController`. It notifies on size, activation, title and constraints, so it fires on every resize step and on every tab switch, because `WindowTitleSync` → `setTitle` also triggers it.
- Per notification:
  - `PluginRuntimeDispatcher.setWindowMinimized` (not deduped here)
  - `_persistence.scheduleSave()`
  - a post-frame callback plus `ensureVisualUpdate()`
  - the caption refresh frame callback
  - an async `_refresh` with two awaits in the frame
- Each is cheap, and they are coalesced per frame where it matters. Needs measurement.
- Minimal change: skip `setWindowMinimized` and `scheduleSave` when minimized and activated are unchanged and the size is unchanged, since a title change doesn't need a bounds save. Cache the last `isMinimized` and `isActivated`.

Not candidates:
- `tab_thumbnail_cache`: bounded, and capture is triggered by the caller at main_window_screen.dart:2549. It has to happen before the reading page hides, so it can't be deferred.
- `scheduleMainFrameCheck` (view_window_native.dart:294): a one-shot 1s debounce per resize, not idle polling.
- No periodic timer keeps running while idle. The only periodic timer is the drag poll, and it is cancelled in `end`, `dispose`, the hand-off and the reject path.
- No launch warm-ups in these files: the Snap Layouts handler and the GTK lookups are lazy.
- Every listener seen is removed in `dispose`.
