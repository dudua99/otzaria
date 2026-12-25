# read_D — app_scope / theme / tour / work_status (perf audit, read-only)

## 1. Files

```tsv
lib/app_scope/app_scope_providers.dart	130	yes	All providers lazy (default/explicit). :45/:47 settings read twice at launch: readSettings() sync for initial state, then LoadSettings → loadSettings() re-reads + emits full state (settings_bloc.dart:171-192), then ensureFontLoaded for 3 fonts.
lib/app_scope/external_activation_service.dart	252	yes	- (OS file watch, no polling; subscriptions cancelled in dispose :155-170; per-event work is a string compare :115-117).
lib/app_scope/process_duties.dart	39	yes	-
lib/app_scope/window_scope_providers.dart	327	yes	:127+:176 saved tabs parsed twice on UI thread at launch: NavigationBloc ctor calls TabsRepository.loadTabs() (full JSON decode + OpenedTab.fromJson) only for .isNotEmpty (navigation_bloc.dart:28), TabsBloc LoadTabs repeats it. :115 AttachedLibrariesBloc lazy:false. :264 firstWhere sub never completes if state never matches.
lib/theme/app_colors.dart	44	yes	-
lib/theme/app_density.dart	164	yes	- (SmallWindowBuilder :116-123 correctly caches the themed subtree across resize frames; AppDensityListener one post-frame cb per flip).
lib/theme/app_focus_ring.dart	124	yes	:64-72 global early key handler + global pointer route on every pointer event (incl. hover moves), never removed; both return after 1-2 field checks → negligible. :31 resolver calls _ensureListening per resolve (identical check).
lib/theme/app_fonts.dart	1583	yes	:372 warm-up = full system-font scan in compute isolate, started at every launch (main.dart:1456); on 1 core it competes with UI. :1030-1035 non-collection face read+cmap scan SYNC on UI isolate; :1054/:1068 bold-sibling files read SYNC on UI isolate.
lib/theme/app_input_tokens.dart	39	yes	-
lib/theme/app_motion.dart	69	yes	-
lib/theme/app_seed_colors.dart	84	yes	-
lib/theme/app_shadows.dart	19	yes	-
lib/theme/app_surface_colors.dart	312	yes	:60-75 two HCT TonalPalettes per fromScheme (fine once per theme), but :111-114 of() recomputes them on EVERY call when Theme lacks the extension (splash ThemeData). :304-308 ReaderSurfaceScope does ThemeData.copyWith on each build.
lib/theme/app_surfaces.dart	365	yes	- (thin getters; :24 readerLink HSL conversion per call, cheap).
lib/theme/app_theme_data.dart	588	yes	:129 uiFontFamily getter builds Typography.material2021 each call; called 4x per light() (:353,:413,:458,:489) → 8x per App rebuild (light+dark) and per call in app_popup_menu.dart:1317. light()+dark() + 2x ColorScheme.fromSeed rebuilt together on any theme toggle.
lib/theme/app_tokens.dart	152	yes	-
lib/theme/calendar_event_colors.dart	121	yes	:212-219 HSL round-trip per call in dark mode (per event cell build; cheap). :243 RegExp built per call (sync path only).
lib/theme/layout_tokens.dart	109	yes	-
lib/theme/readable_ink.dart	21	yes	- (:127 computeLuminance per call, cheap).
lib/theme/search_highlight_css.dart	46	yes	- (:151 cheap precheck before regex).
lib/theme/theme_exports.dart	19	yes	-
lib/tour/bloc/tour_cubit.dart	513	yes	:255-261 skip() and :264-271 complete() await Settings.setValue BEFORE emit → tour overlay stays until the write finishes. :230 Timer.periodic(4s) only while autoplay, cancelled correctly. :143 one-shot 2-2.5 min tip timer per session.
lib/tour/bloc/tour_state.dart	93	yes	- (:90-91 props sort two small lists per equality check; trivial).
lib/tour/models/live_tip.dart	218	yes	-
lib/tour/models/tour_shortcuts.dart	66	yes	:59 RegExp built per call; :38-43/:63 reads up to 6 shortcut settings per tooltip-card build (card is rebuilt each target-monitor frame).
lib/tour/models/tour_step.dart	90	yes	-
lib/tour/models/tour_steps.dart	206	yes	-
lib/tour/tour_target_keys.dart	144	yes	-
lib/tour/view/tour_overlay_screen.dart	718	yes	:96 global HardwareKeyboard handler while mounted (removed in dispose; cheap reject). :269-291 per-step 260ms animated ImageFilter.blur on old+new card. :345-350/:388-394 per-frame setState up to 120/45 frames per step (only during tour). No buildWhen, but cubit emits rarely.
lib/tour/widgets/live_tip_card.dart	94	yes	-
lib/tour/widgets/spotlight_overlay.dart	85	yes	- (:144 saveLayer per paint; shouldRepaint compares list identity → repaints on every overlay rebuild, only during tour).
lib/tour/widgets/tour_progress_dots.dart	55	yes	-
lib/tour/widgets/tour_tooltip_card.dart	206	yes	:106 tourBodyText (settings reads + l10n + RegExp) on each build.
lib/work_status/work_status_cubit.dart	190	yes	:84-112 upsert emits whenever item != previous; progress is a raw double (and items may carry fresh closures), so every throttled download tick emits even when the shown floor-% is unchanged.
lib/work_status/work_status_item.dart	115	yes	:274-289 equality includes onTap/actions closures → items built with new lambdas (indexing item) never compare equal.
lib/work_status/work_status_overlay.dart	426	yes	:19 BlocBuilder without buildWhen: rebuilds on every tick, also when all items are collapsed/dismissed (returns shrink → cheap). :188 indeterminate CircularProgressIndicator when progress==null (also for kind==cancelled); :358 indeterminate Linear while running w/o progress.
lib/work_status/work_status_title_chips.dart	86	yes	:24 buildWhen allocates 2 lists per emission (cheap). :69 LoadingIndicator.inline spinner animates forever while a collapsed running item has progress==null; also shown for kind==cancelled (no producer today).
```

## 2. User-facing handlers

```tsv
tour_overlay_screen.dart:108	Enter / NumpadEnter (global key handler)	keyboard while tour step shown	_handleEnterKey → _advance → widget.onNext(step) or TourCubit.next → emit	- (on last step next→complete awaits settings write first)
tour_overlay_screen.dart:226 / tour_tooltip_card.dart:160	"הבא" / "בוא נתחיל" / "אני מוכן" / "סגור"	tour card button	_advance → onNext (main_window_screen) or cubit.next → emit currentIndex+1; last step → complete()	last step: await Settings.setValue before emit (tour_cubit.dart:269-270)
tour_overlay_screen.dart:227 / tour_tooltip_card.dart:130	"דלג על הסיור" / "דלג — אגלה לבד" / "ביטול"	tour card button	TourCubit.skip → cancel autoplay → await Settings.setValue → emit inactive	overlay removal waits for settings write (tour_cubit.dart:260)
tour_overlay_screen.dart:228 / tour_tooltip_card.dart:147	tooltip "הצגה אוטומטית — מעבר אוטומטי בין השלבים כל 4 שניות" / "עצור הצגה אוטומטית"	tour card icon button	toggleAutoPlay → emit + Timer.periodic(4s, next)	- (timer cancelled on skip/complete/goToStep/close)
tour_overlay_screen.dart:230 / tour_progress_dots.dart:213	dot, semantics "שלב N מתוך M"	tour progress dot InkWell	progressSteps (filters list) → indexWhere → goToStep → emit	-
tour_overlay_screen.dart:487 / live_tip_card.dart:60,77	"סגור" (tooltip) / "הבנתי"	live tip card	dismissLiveTip → emit → _persistResolvedTips (sync settings read+write, after emit)	-
tour_overlay_screen.dart:488 / live_tip_card.dart:82	"אל תציג טיפים נוספים"	live tip card	dismissAllLiveTips → emit → persist	-
work_status_overlay.dart:106-122	tooltip "כווץ לשורת הכותרת" / "סגור" / item.closeTooltip	work-status card X	cubit.dismiss() (collapse chip items + isDismissed) or cubit.hide()	-
work_status_overlay.dart:162	(item title/message; e.g. "לחץ לניסיון חוזר")	single-item card body InkWell	item.onTap (retry update / open indexing settings)	-
work_status_overlay.dart:289	(item row)	multi-item row InkWell	item.onTap	-
work_status_overlay.dart:329-340	tooltip "הרחב" / "כווץ"	row chevron	local setState(_expanded)	-
work_status_overlay.dart:413-423	action labels e.g. "עדכון דלתא", "הורדה מלאה", pause/economy toggles	action buttons in card	action.onPressed → bloc event	-
work_status_title_chips.dart:83	tooltip "<title>: <message>. לחץ להצגת הכרטיס"	title-bar chip	cubit.expand(id) → emit	-
app_focus_ring.dart:76 / :106	(no label) any Tab/arrow key, any pointer-down	global input hooks	flip ValueNotifier + markNeedsBuild on focused button	- (cheap, but permanent global hooks)
```

No onTap+onDoubleTap pairs in these files.

## 3. Candidates (ranked by expected user impact)

**1. Font files read synchronously on the UI isolate (app_fonts.dart:1030-1035, :1054, :1068).**
How it works: `_readFontFace` is `async`, but when `collectionIndex == null` (every plain .ttf/.otf, the common case) it calls `_readUsableFontBytes` directly. That does `FontFileReader.readBytesSync` on the whole file, copies it with `Uint8List.fromList`, and scans the cmap, all on the UI thread. `_augmentSystemFontWeights` then calls `SfntMetadataReader.readSync(selfPath)` and `_readFontBytesSync` for each bold-sibling candidate, also on the UI thread.
When it runs: at every launch for users whose reading or commentator font is a system font (settings_bloc.dart:186-191), and when the user picks a system font in the font dropdown.
Why it costs: Hebrew system fonts are often several MB, so the click or the first frames stall for a disk read plus a copy. On a slow disk this is long. Needs measurement.
Smallest fix: always go through `compute(_readUsableFontBytes, path)`, the way collections already do. Move the self/bold-sibling reading in `_augmentSystemFontWeights` into one `compute` call that returns the bytes. Nothing visible changes.

**2. Saved tabs parsed twice at launch (window_scope_providers.dart:127/:176 → navigation_bloc.dart:28).**
How it works: the `NavigationBloc` constructor calls `tabsRepository.loadTabs()` only to compute `.isNotEmpty`. That decodes the JSON and builds every `OpenedTab` with `fromJson`. `TabsBloc`'s `LoadTabs` does the same work again (tabs_bloc.dart:489).
Why it costs: the comment at :169-170 says it runs synchronously inside build, before the main screen exists. That is pure duplicate work on the launch critical path, and it grows with the number of saved tabs.
Smallest fix: give `NavigationBloc` a cheap "has saved tabs" check (non-empty raw `tabsJson` or a count, without `fromJson`), or reuse the list that TabsBloc already parsed. Keep the same skip rule for tabs that fail to restore if exact parity matters. Startup gain needs measurement.

**3. The tour's skip and close wait for a settings write before the overlay disappears (tour_cubit.dart:255-271).**
How it works: `skip()` and `complete()` do `await Settings.setValue(...)` and only then `emit(isActive:false)`. The overlay stays up, with its saveLayer scrim, until the storage future resolves.
Why it costs: the click's first visible reaction waits on I/O. On a weak PC that can be noticeable. How long the write takes needs measurement.
Smallest fix: emit first, then do the write without waiting for it (`unawaited`), or emit and then await. The stored status is the same. `startIfNeeded` reads the status only at launch, so the order does not matter.

**4. System-font warm-up at every launch (app_fonts.dart:372-390, called from main.dart:1456).**
How it works: a full scan of every installed font in a `compute` isolate, reading each file's metadata. It also builds the plugin-family maps.
Why it costs: most sessions never open the font list. On a single core at 40%, the isolate competes directly with first frames and first clicks. Users who chose a system font already get a targeted scan in `ensureFontLoaded` (:962-976).
Smallest fix: start the warm-up lazily, when the font dropdown or a plugin/PDF consumer first needs it (they already call `warmUpSystemFontsCache`), or after an idle delay. The risk is that the first opening of the dropdown is slower. It already handles a cold cache (font_dropdown_field.dart:195). Needs measurement.

**5. Work-status progress ticks rebuild the card and chips even when the shown % does not change (work_status_cubit.dart:84-112, work_status_overlay.dart:19, work_status_item.dart:274-289).**
How it works: `upsert` emits whenever the item differs from the previous one. `progress` is a raw double that changes on every throttled download chunk, and indexing items carry newly created closures, so they never compare equal. `WorkStatusOverlay`'s BlocBuilder has no `buildWhen`, and the chips rebuild through `listEquals`.
Why it costs: a steady stream of rebuilds of the card (text layout, progress painting) during long downloads or indexing. It runs only while work is running, so the effect is moderate.
Smallest fix: in `upsert`, return without emitting when `previous` equals the new item apart from progress and the floor-% is the same. Alternatively, store progress rounded to 0.01 in the item factories. That compare must ignore closure identity.

**6. Theme rebuild cost on a theme click (app_theme_data.dart:129, :165-294; app.dart:49-95).**
How it works: any change to dark mode, follow-system or seed color rebuilds both ColorSchemes (`fromSeed`, HCT math) and both full ThemeData objects. That includes 8 `Typography.material2021` constructions through the `uiFontFamily` getter and 2 `AppSurfaceColors` palette computations. MaterialApp's default AnimatedTheme then lerps the ThemeData and every extension and rebuilds every Theme dependent on each frame for about 200 ms.
Why it costs: this is the most expensive single click inside these files. On a weak PC the dark-mode toggle will not feel instant.
Smallest fix that changes nothing visible: cache `uiFontFamily` in a `static final`, since it depends only on the platform. Memoize `createColorScheme` and `light()` by `(seed, brightness, compact, variant)` so that toggling `isDarkMode` reuses the already-built themes. Dropping the 200 ms theme cross-fade (`themeAnimationDuration`) would remove most of the per-frame cost, but that is a visible change and the owner would have to decide. Needs measurement.

**Not candidates:** I checked these and found them already fine or negligible:
- The global key and pointer hooks in AppFocusRing.
- The tour's per-frame retries. They are bounded and run only during the tour.
- SmallWindowBuilder caching.
- The ExternalActivationService file watch.
- The one-shot tip timers.

The work-status spinners animate only while an item exists. The `kind==cancelled` spinner (title_chips:69, overlay:188) is latent, because nothing produces that kind today.
