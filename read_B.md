# read_B — performance audit: title bar / window buttons / workspaces / tab strip

## 1. Files read (every line)

```tsv
lib/navigation/bloc/navigation_event.dart	34	yes	-
lib/navigation/bloc/navigation_state.dart	37	yes	- (3-field Equatable state, so the title bar's BlocBuilder<NavigationBloc> with no buildWhen at custom_title_bar.dart:326 is cheap)
lib/navigation/navigation_repository.dart	124	yes	- (no click path; checkLibraryIsEmpty is already async, :56; Android open runs in Isolate.run, :64)
lib/navigation/startup_indexing_decision.dart	44	yes	-
lib/navigation/utils/refresh_indexing_plan.dart	140	yes	-
lib/navigation/view/bottom_nav_labels.dart	72	yes	:34-44 builds and lays out 2 TextPainters per label on every build of the phone bottom bar (uncached). Small (about 10 layouts), so minor
lib/navigation/view/custom_title_bar.dart	2177	yes	:940 the reading-settings button sits inside AppDragToMoveArea (onDoubleTap), which holds every tap about 300 ms; :706-711/:797 setState rebuilds the whole bar to change tab widths; :1936 plus :820 run extra whole-view hit tests on each press; :1097 FlushHistory on workspace click
lib/navigation/view/reading_tab_strip.dart	1758	yes	:339-341 every tab switch runs _refreshThumbnail(previous), which calls boundary.toImage synchronously in didUpdateWidget (an offscreen render of the old tab); :387 Timer.periodic(16ms) runs only during edge auto-scroll and is stopped
lib/navigation/view/reading_tabs_side_panel.dart	380	yes	:80 hover-expand Timer, cancelled correctly. :133-160 resize drag relayouts the reading content every delta (inherent to live resize); child is passed through, so it is not rebuilt
lib/navigation/view/startup_work_gate.dart	224	yes	:138-143 previewIndexStatus runs at every launch without a tour (a startup index-status check, cost not in these files, needs measurement); :175 30 s fallback Timer, cleared
lib/navigation/view/tab_background_painter.dart	148	yes	- (shouldRepaint is correct)
lib/navigation/view/tab_context_menu.dart	729	yes	:119 allowsShortDropSelection to hitTestTabAction runs a full-view hit test per tab press; :517 "move to new window" awaits canOpenAnotherWindow before any visible reaction; :167 close awaits confirmCloseTabs (microtasks when clean)
lib/navigation/view/tab_search_menu.dart	566	yes	:315 BlocBuilder<TabsBloc> with no buildWhen, but only while the popup is open (small lists); :202 setState per keystroke over the whole panel. Minor
lib/navigation/view/tab_thumbnail_tooltip.dart	244	yes	:155-156 refresh on tooltip show (no-op for an unpainted tab). Images are disposed correctly
lib/navigation/view/tab_visuals.dart	692	yes	:506-513 hitTestTabAction runs hitTestInView over the whole view; :276-306 title-width cache (good); :201/:236 LayoutBuilder per title
lib/navigation/view/vertical_reading_tab_strip.dart	354	yes	:72-105 BlocBuilder rebuilds EVERY row (LiveTabTitleBuilder, RawTooltip, LayoutBuilders, SearchTabLeading BlocSelector) on every tab switch or selection change. There is no per-row memo like the horizontal _HoverSelector
```

## 2. User-facing handlers

```tsv
custom_title_bar.dart:430	מזער (in fullscreen)	click caption	await toggleFullscreen(false), then window.minimize()	sequential awaits, which the order requires; -
custom_title_bar.dart:514	הצג היסטוריה ({shortcut})	click	showDialogUntilTornDown(HistoryDialog)	-
custom_title_bar.dart:529	הצג סימניות ({shortcut})	click	showDialogUntilTornDown(BookmarksDialog)	-
custom_title_bar.dart:535 / :2103 / :2165	החלף שולחן עבודה ({shortcut}) [· נוכחי: name] (icon or pill)	click	HistoryBloc.add(FlushHistory) + WorkspaceSwitcherDialog	FlushHistory writes pending snapshots to disk while the dialog opens (needs measurement)
custom_title_bar.dart:793/794	tab strip MouseRegion	hover enter/exit	sets the flag; on exit with pinned widths, setState	setState at bar level rebuilds the whole title bar
custom_title_bar.dart:803	empty strip area	drag	_hitTestTab (full-view hit test), then startDragging	-
custom_title_bar.dart:820-822 / :890-891	empty strip area	double click	await isMaximized(), then maximize/unmaximize	2 platform round-trips; recognizer rejects pointers on tabs (no tab delay)
custom_title_bar.dart:876	strip above an open dialog	drag	_isOverTabBehindDialog, then startDragging	-
custom_title_bar.dart:919	כרטיסייה חדשה	click	PluginNewTabPageRegistry.open	-
custom_title_bar.dart:937	הגדרות תצוגת הספרים	click	onReadingSettingsPressed ?? showReadingSettingsDialog	wrapped (:940) in AppDragToMoveArea, whose onDoubleTap holds the arena, so the tap and ripple fire about 300 ms late on desktop
custom_title_bar.dart:968	מסך מלא (phone)	tap	toggleFullscreen(true)	- (no drag area on phone)
custom_title_bar.dart:1032-1058	עוד פעולות menu: היסטוריה / סימניות / החלף שולחן עבודה / הגדרות תצוגת הספרים / מסך מלא	tap, menu item	onSelected runs the action	-
custom_title_bar.dart:1118	מסך מלא / צא ממסך מלא	click caption	await toggleFullscreen	-
custom_title_bar.dart:1136	בטל הצמדה (pin icon)	click	TogglePinTab	-
custom_title_bar.dart:1373	סגור חלונית (split-pane X)	click	closePaneWithHistory: await confirmCloseTabs, AddHistory, ClosePane	-
custom_title_bar.dart:1609	סגור כרטיסייה (ctrl+w)	click X	closeTab: pin widths, closeTabWithHistory	-
custom_title_bar.dart:1724/1729	hover X (סגור כרטיסייה / סגור חלונית)	click	closeTab / closePane	-
custom_title_bar.dart:1682/1691/1698	tab MouseRegion	hover	_hoveredTab ValueNotifier; per-tab _HoverSelector rebuilds only the changed tabs	-
custom_title_bar.dart:1266/1657	tab context menu	right click	buildTabContextMenuEntries	-
custom_title_bar.dart:1920	tab	mouse down	middle: close; left: _hitTestCloseButton (full-view hit test), applyTabSelectionClick, pending selection	extra whole-view hit test per press
custom_title_bar.dart:1904	tab	mouse up	microtask, then SetCurrentTab	-
custom_title_bar.dart:1952	tab	Enter/Space/screen reader	_activateTab, then SetCurrentTab	-
reading_tab_strip.dart:594-609	DragTarget	drag over/drop	_updateDragPosition / _completeReorder, then MoveTab or DetachPane	-
reading_tab_strip.dart:614-624	strip Listener	mouse down/move/up	short-click bookkeeping	-
reading_tab_strip.dart:675/1534	tab	short mouse gesture (won before threshold)	onShortDropInPlace, then activateTab	-
reading_tab_strip.dart:1141-1170	tab	drag start/end/cancel	crossWindowDrag.begin/end; _buildPreview captures 2 images	only on drag; -
reading_tab_strip.dart:1147	tab (touch)	long press without move	openContextMenuWithin	-
reading_tab_strip.dart:918	Esc during drag	key	_cancelDrag	registered only while dragging; -
reading_tabs_side_panel.dart:190/196	side column	hover enter/exit	Timer(animNormal), then setState(_hoverExpanded)	-
reading_tabs_side_panel.dart:300-302	column resize handle	drag	_draggingWidth notifier; on end UpdateReadingTabsColumnWidth	relayouts the reading area every delta (inherent)
reading_tabs_side_panel.dart:326	כרטיסייה חדשה	click	PluginNewTabPageRegistry.open	-
reading_tabs_side_panel.dart:368	כווץ / הרחב את עמודת הכרטיסיות	click	local setState + UpdateReadingTabsColumnCollapsed	-
tab_context_menu.dart:283	הצמד / בטל הצמדת כרטיסייה	menu item	TogglePinTab(group)	-
tab_context_menu.dart:292 / :297	סגור {count} כרטיסיות / סגור	menu item	onCloseSelectedTabs / onCloseTab	-
tab_context_menu.dart:301	סגור הכל	menu item	await confirm, AddHistoryForTabs, CloseAllTabs	-
tab_context_menu.dart:305	סגור את האחרים	menu item	await confirm, CloseOtherTabs	-
tab_context_menu.dart:314	סגור כרטיסיות משמאל / מימין / שמתחת	menu item	closeTabsAfterWithHistory	-
tab_context_menu.dart:319	שיכפול	menu item	CloneTab / _duplicateTabs / plugin clone	-
tab_context_menu.dart:335	העבר לחלון חדש	menu item	await canOpenAnotherWindow, confirm, openWindow (up to 20 s), then remove tabs	no visible reaction until the platform calls return (needs measurement)
tab_context_menu.dart:348	העבר לחלון קיים, then peer	submenu item	confirm, sendTabToWindow per tab (sequential awaits)	-
tab_context_menu.dart:360	חלון חדש	menu item	WindowOpener.openEmptyWindow	-
tab_context_menu.dart:366	יציאה מכל החלונות	menu item	AppQuit.quitAll	-
tab_context_menu.dart:396	הצג לצד, then tab	submenu item	CreateCombinedTab	-
tab_context_menu.dart:416 / :422 / :428	סגור חלונית / החלף צדדים / חזרה לתצוגה רגילה	menu item	ClosePane / SwapSideBySideTabs / ExpandCombinedTab	-
tab_context_menu.dart:592	הצג כרטיסיות למעלה / בצד	menu item	UpdateReadingTabsPlacement	-
tab_context_menu.dart:611 / :625	כרטיסיות פתוחות, then a tab / סגור	submenu item	SetCurrentTab / onCloseTab (list refreshes from the TabsBloc stream)	-
tab_context_menu.dart:656	העבר לשולחן עבודה, then name	submenu item	confirm, MoveTabsToWorkspace	-
tab_context_menu.dart:114/120/132	strip reorder / short drop / drag start	drag	MoveTab / SetCurrentTab / crossWindowDrag.begin	-
tab_search_menu.dart:61	חיפוש כרטיסיות ({shortcut})	click / shortcut	showTabSearchMenu (toggle the PopupRoute)	-
tab_search_menu.dart:202	search field	typing	setState(_query), whole panel refilters	minor
tab_search_menu.dart:240	search field	arrows / Enter	highlight / _activateHighlighted	-
tab_search_menu.dart:338 / :341	row / סגור כרטיסייה	click	SetCurrentTab + pop / closeTabWithHistory	-
tab_search_menu.dart:349	נקה את הרשימה	click	ClearRecentlyClosedTabs	-
tab_search_menu.dart:359-362	closed row / שחזר כרטיסייה	click	RestoreClosedTab	-
tab_search_menu.dart:409	הצג את כל ההיסטוריה	click	pop + HistoryDialog	-
tab_thumbnail_tooltip.dart:126	thumbnail preview	mouse down	onActivate, then SetCurrentTab	-
tab_visuals.dart:562 / :599	TabCloseButton / TabPinButton	click	onPressed	-
tab_visuals.dart:638	tab	Enter/Space	ActivateIntent, then onActivate	-
vertical_reading_tab_strip.dart:133/134	row	hover	StatefulBuilder local setState	-
vertical_reading_tab_strip.dart:166	row	mouse down	middle: close; left: applyTabSelectionClick	-
vertical_reading_tab_strip.dart:175 / :186	row	click / Enter	_activate, then SetCurrentTab	single onTap, no double-tap; -
vertical_reading_tab_strip.dart:144 / :306	X / בטל הצמדה	click	_closeTab / TogglePinTab	-
vertical_reading_tab_strip.dart:121	row	right click	buildTabContextMenuEntries(isVertical)	-
```

## 3. Candidates (ranked by expected user impact)

1. **The "הגדרות תצוגת הספרים" button reacts about 300 ms late on desktop.** custom_title_bar.dart:926-951 wraps the button (and the phone fullscreen button) in `AppDragToMoveArea(aboveDialogs: false, child: Padding(child: settings))`. AppDragToMoveArea (lib/core/windowing/app_drag_to_move_area.dart) is a `GestureDetector` with `onDoubleTap`. On the first tap-up, the ancestor's DoubleTapGestureRecognizer holds the gesture arena for the button's pointer until kDoubleTapTimeout (300 ms). Only then does the button's TapGestureRecognizer win, so both the ripple and `onPressed` come late. This hits every click, on every machine. The same file already uses the correct pattern in `_buildActionButtons` (:491-496): drag area as `Positioned.fill` behind, buttons on top in a `Stack`. **Minimal change:** build `Stack([Positioned.fill(AppDragToMoveArea(aboveDialogs:false, child: SizedBox.expand())), Padding(child: settings/Row)])`, so the button is no longer a descendant of the double-tap detector. The empty padding stays draggable and double-click still maximizes.

2. **An offscreen render of the previous tab on every tab switch.** reading_tab_strip.dart:339-341: in `didUpdateWidget`, when the selection changes, `_refreshThumbnail(previous)` runs. That goes through TabThumbnailCache.refresh, then `Future.sync(capture)`, then `captureThumbnail`, which calls `boundary.toImage(pixelRatio)` synchronously during build (tab_drag_preview.dart:52). That builds a scene of the old tab's whole layer subtree on the UI thread, and the raster thread rasterizes it. This happens in the same frame that must build and paint the newly selected tab. On a single core, UI and raster threads compete, so the click-to-content time grows. The image is used only in the hover tooltip. Because the capture can only happen while the old tab is still painted, it can't simply be postponed. **Minimal change:** in `RenderTabContentBoundary.paint`, increment a paint counter and store it with the cached image. In `refresh`, skip the capture when a cached image exists with the same paint count and metrics (for example, switching back and forth between two tabs without scrolling). Needs measurement of the toImage cost on a large text tab.

3. **The vertical tab column rebuilds every row on each tab switch.** vertical_reading_tab_strip.dart:72-105: `BlocBuilder<TabsBloc>(buildWhen: changedBesidesActivePane)` returns a fresh `ReadingTabStrip` whose `tabBuilder` rebuilds all N rows. Each row has a `LiveTabTitleBuilder`, a `TabTitleTooltip`/`RawTooltip`, a `StatefulBuilder`, `buildFadedTabTitle` LayoutBuilders, and `SearchTabLeading` BlocSelectors. The horizontal strip avoids this with `_HoverSelector` input-memoization (custom_title_bar.dart:761-784, 2009-2060), so there only the old and new active tabs rebuild. **Minimal change:** wrap each vertical row in the same kind of memo, keyed by `(tab, index==current, selectedTabs.contains(tab), collapsed, width, showLocationInTitle, tab.title, tab.isPinned)`. Cost scales with the number of open tabs (needs measurement; it matters with 20+ tabs).

4. **The whole title bar rebuilds to change tab widths.** custom_title_bar.dart:706-711: the LayoutBuilder schedules a post-frame `setState` on `_CustomTitleBarState` whenever the measured width changes by more than 0.5. Likewise :797 on mouse exit after closing tabs. Either one rebuilds the entire bar: both BlocBuilders, the action buttons, the `_WorkspaceSwitchButton` TextPainter (:2142-2150), and the caption buttons. It also costs a second frame after any width change (window resize, the plus button appearing, a workspace pill name change). **Minimal change:** keep `_tabsAreaWidth`/`_pinnedTabWidths` in a `ValueNotifier` and listen to it only around `_buildTabsContent`, so just the tab row rebuilds. Medium-low impact.

5. **Duplicate whole-view hit tests on every tab press.** A single left press on a horizontal tab triggers, besides the framework's own hit test:
   - `_EmptyAreaDoubleTapRecognizer.isPointerAllowed`, then `_hitTestTab`, then `hitTestInView` (custom_title_bar.dart:820, 2004)
   - `_hitTestCloseButton`, then `hitTestInView` (:1936)
   - `allowsShortDropSelection`, then `hitTestTabAction`, then `hitTestInView` (tab_context_menu.dart:119, tab_visuals.dart:506)
   - a strip-local hit test from the above-dialog recognizer (:890, 902)

   **Minimal change:** memoize one `HitTestResult` per `event.pointer`/timestamp and check all three markers against it. Likely sub-millisecond, so low priority; needs measurement.

6. **Work started by the workspace click and at startup (needs measurement).**
   - custom_title_bar.dart:1097: `FlushHistory` is dispatched on every workspace-button click before the dialog opens. If snapshots are pending, it writes to disk during the dialog's opening animation. Consider flushing only when a switch or save is actually chosen inside the dialog. That has to be checked against WorkspaceSwitcherDialog's needs, which are outside these files.
   - startup_work_gate.dart:138-143: `previewIndexStatus` runs at every launch without a tour, to fix the index indicator (#4461). Its cost lives in the indexing bloc, outside these files. If it scans the library, consider deferring it until the indicator is first shown.

Non-issues verified:
- No onTap+onDoubleTap on the same widget in the strip: the double-tap recognizer rejects tab pointers in `isPointerAllowed`.
- The vertical strip uses only onTap.
- Every listener and subscription is removed: `_HoverSelector` :2037, `_externalDrag` :349, auto-scroll timer :350, `_TearOutGate` timer, side-panel hover timer :68, `StartupIndexingDeferral._cancelWait`.
- No periodic timers run while idle.
- `Settings.getValue` reads an in-memory cache.
- `confirmCloseTabs` with no correction panes resolves in microtasks.
