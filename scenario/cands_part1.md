# Part 1: top candidates (shared UI controls)

1. **lib/widgets/text/otzaria_search_field.dart:318, 432-434** (`_onTextChange`)
   - Trigger: any keystroke, cursor move, arrow key, select-all on focus, and every pointer move while drag-selecting text, in any of the ~29 OtzariaSearchField uses (SelectionDialog, nav panels, search).
   - Cost: `setState` on every TextEditingController notification (text, selection or composing) rebuilds the whole field. That includes a new InputDecoration, InputDecorator update, the suffix Row, `extraActions.build` (plugins) and, when `compactHintText` is set, a fresh TextPainter for the hint (l.517-529, inside a LayoutBuilder).
   - Fix: keep `_lastHasText`. Call setState only when `text.isEmpty` flips, or when the text changes while unfocused (needed for the overflow tooltip at l.729-730). The clear button already has its own ValueListenableBuilder, and the plugin actions listen to the controller themselves (plugin_search_field_actions.dart:145).
   - Risk: low.

2. **lib/widgets/dialogs/selection_dialog.dart:52, 63-71** (`_filterItems`)
   - Trigger: every controller notification in the dialog's search field, including selection-only changes. Fires per keystroke, per cursor move and per drag-select move.
   - Cost: lowercases label+searchValue for all items, allocates a new filtered list, and setState rebuilds the ListView. This is O(items) string allocations per event.
   - Fix: return early when `query == _lastQuery`. Precompute the lowercased labels once in initState.
   - Risk: none.

3. **lib/widgets/misc/app_dropdown_field.dart:112-122, 272** (`_preferredMenuWidth` in build when `isExpanded:false`)
   - Trigger: every rebuild of a SettingsDropdownTile (settings_card.dart:891 passes isExpanded:false), i.e. every rebuild of a settings screen. The calendar city dropdown (calendar_settings_panel.dart:257, all cities, under an unconditional `BlocBuilder<CalendarCubit>`) re-measures every city name on each CalendarCubit emit.
   - Cost: `calculateAppMenuPreferredWidth` builds and lays out TextPainters over all labels, plus a list copy, on each build.
   - Fix: cache the result in State, keyed by the label list (listEquals), textScaler, metrics and menuMinWidth.
   - Risk: none.

4. **lib/widgets/feedback/indexing_warning.dart:152** (`buildWhen: IndexingInProgress.bookProgressChanged`)
   - Trigger: background indexing while the full-text search screen or the search dialog is open. This can run for hours.
   - Cost: rebuilds the banner subtree on every processed book, although the output depends only on InProgress-vs-not plus the two ValueListenables.
   - Fix: `buildWhen: (p, c) => (p is IndexingInProgress) != (c is IndexingInProgress)`.
   - Risk: none. The banner text never shows progress.

5. **lib/widgets/layout/context_overlay_panel.dart:170-172, 434-463** (closed panel with `preserveChildStateOnClose`)
   - Trigger: after the reading-settings panel (main_window_screen.dart:4322) or the library settings panel (library_browser.dart:3870) has been opened once, it stays mounted at opacity 0 for the rest of the session.
   - Cost: the hidden panel is still laid out on relayout, still rebuilds on every SettingsBloc change (e.g. font-size shortcuts while reading), and its tickers stay enabled.
   - Fix: when `!isOpen` and the slide-out has finished (the existing `_disposeChildTimer` point), wrap the child in `Offstage(offstage: true)` + `TickerMode(enabled: false)`. State is kept.
   - Risk: low. Check that the first-frame reopen animation still looks right.

6. **lib/widgets/lists/commentators_selection_panel.dart:567-574, 755, 780, 414, 422**
   - Trigger: building the commentators list (every search keystroke, every checkbox toggle, scrolling).
   - Cost: `widget.selectedCommentators.contains` is a List lookup, called per row, per group row (`every`) and over all rows in `_allVisibleSelected`. That is O(n*m) per build; with roughly 300 commentators all selected, about 90k string compares per toggle. `_toggleGroup` has the same O(n*m) per tap.
   - Fix: `final selected = widget.selectedCommentators.toSet()` once per build, and in the toggles.
   - Risk: none.

7. **lib/widgets/lists/nav_tree_tile.dart:599-603** (`NavTreeGroupCard`)
   - Trigger: painting any nav tree (TOC, search tree, notes, commentators), every frame while scrolling.
   - Cost: every row gets an anti-aliased ClipRRect, including middle rows with zero radii. That is one clip per visible row per frame.
   - Fix: wrap in ClipRRect only when `isGroupStart || isGroupEnd`.
   - Risk: very low. InkWell splashes are already clipped to the row.

8. **lib/widgets/navigation/app_top_bar_overflow.dart:383 + 465** (`_RenderFoldingRow.performLayout`)
   - Trigger: any AppTopBar relayout (window resize, label animations inside bar items).
   - Cost: each folded item is laid out loose and then tight-zero in the same pass. The constraints alternate, so the layout cache never hits.
   - Fix: measure folded candidates with `getDryLayout`, or keep the cached loose size and skip the second layout when the item was already folded. `_kids` allocates a list on each hit test (every hover move); keep a cached list instead.
   - Risk: low-medium, because this is layout code.

9. **lib/widgets/controls/action_buttons.dart:387-438** (`_BalancedText`)
   - Trigger: layout of a centered ActionButton with an icon (empty_library_screen, calendar_times_panel).
   - Cost: O(words) TextPainters per layout, never disposed (native paragraphs wait for GC).
   - Fix: dispose them and cache by (text, maxWidth).
   - Risk: none. Impact is low.

10. **lib/widgets/misc/link_context_menu_entry.dart:304, 452-484, 514**
   - Trigger: link hover preview open while settings change or the preview re-lays out.
   - Cost: `BlocBuilder<SettingsBloc>` without buildWhen. Each rebuild redoes stripInlineNotes, stripHtml, a regex replace with a new RegExp, possibly an HTML parse in `_inlineHeadingLines`, and a TextPainter.
   - Fix: hoist the RegExp, and memoize cleanContent and the inlined HTML per `link.content` result.
   - Risk: none. Impact is low because previews are short-lived.

Not worth it or unsure: middle_click_autoscroll `_capture` on every scroll tick app-wide (cheap); nav_rail_column IntrinsicHeight (intentional, small); rtl_hard_break_workaround full-text scan per keystroke (only long notes); RenderSettings.hashCode allocation.
