# Part 3: top performance candidates (shared UI controls)

## 1. items_list_view.dart:423-428 (+ :643-647): rebuilds on every caret or selection change
- **Trigger:** in the History or Bookmarks search field, the user clicks inside the field, moves the caret with the arrows or Home/End, or changes the selection. Focusing the field can also set a selection.
- **Cost:** the `TextEditingController` listener runs `setState` on every notification, not only when the text changes. Each one is a full `build`: `_rankedEntries` scores every item (or the filter pass runs), `_buildDisplayRows` regroups the items, and the visible rows are rebuilt. All of this is O(n) in the list length, and history lists can be long. `onClear` adds a second `setState` after `clear()` has already notified.
- **Smallest fix:** in the listener, add `if (_searchController.text == _searchQuery) return;` before `_clearFocus()` and `setState`. Then drop the `setState` in `onClear`, or make it a no-op.
- **Risk:** low. One side effect today: moving the caret clears the arrow-key row focus. After the fix the row focus stays until the text changes, which is probably the intended behaviour.

## 2. nav_side_panel.dart:337: a TextPainter is measured per tab, per build
- **Trigger:** switching tabs in the navigation panel, which rebuilds twice through the `TabController` listener (:247, :265). When there is a `leadingTab`, it also runs on every width change through `LayoutBuilder` (:284), so every frame while the user drags the side pane.
- **Cost:** `PanelTab.labelFits(context)` (panel_tab_header.dart:39-55) creates a `TextPainter`, lays it out and disposes it, once for each tab.
- **Smallest fix:** compute `labelFits` once at the top of `build` or `_buildWithLeadingTab` and pass the bool into `_tab`. A better option is to cache it by `(textScaler, titleSmall style)`.
- **Risk:** none.

## 3. raised_markers.dart:635-661, :568-573: each paint and hit-test repeats the placement work
- **Trigger:** moving the mouse over reader lines that have clickable raised markers (commentary letters, note markers) runs a hit-test on every pointer move. Any repaint of such a line also triggers it.
- **Cost:** `_resolvePlacements()` walks the child render subtree, calls `localToGlobal` for each `RenderParagraph`, and allocates a signature list before it can use the cache. In `paint`, `_painterFor` then builds a 7-part interpolated string key and hashes the glyph `TextStyle` for each marker, on every paint.
- **Smallest fix:** store the `TextPainter` in `RaisedMarkerPlacement` when placements are computed, so `paint` stops building keys. In `hitTest`, reuse `_placements` when it is non-null; layout already clears it, and paint can do the signature check.
- **Risk:** low to medium. If a paragraph is relaid out without the overlay's own layout running, `hitTest` could use stale placements until the next paint. This is the reason the signature exists.

## 4. overflow_tooltip_text.dart:137-143, :54-71: a second text layout for every new width
- **Trigger:** dragging the side or navigation pane to resize it, or resizing the window. The widget has 32 call sites (navigation trees, lists).
- **Cost:** each row lays out a second `TextPainter` to detect overflow, and caches the result by `(layout record including TextStyle, maxWidth)`. When the width changes every frame, every visible row misses the cache every frame. That doubles the text layout work and churns the 2000-entry LRU. Even a cache hit hashes a record that contains a `TextStyle`.
- **Smallest fix:** when `maxLines == 1` and the text has no `\n`, compare `width` with a width-independent `maxIntrinsicWidth` (one layout per `layout` value, which `_RenderTextIntrinsics` already has). Use the full measurement only for multi-line text.
- **Risk:** low, as long as the ellipsis and rounding edge cases are handled with a small epsilon.

## 5. rtl_text_field.dart:318-346: the cursor blink rebuilds the whole field
- **Trigger:** focusing any search or input field (58 call sites), typing, or moving the caret.
- **Cost:** the custom blink calls `setState` on the whole `RtlTextField` every 500 ms for 8 s after each action. That is 16 rebuilds of `TextField`, `InputDecorator`, the shortcuts map and the wrappers per action. Each controller notification also creates a new `Timer.periodic`. The timer is bounded (it stops after 8 s or on blur), so there is no CPU use while idle.
- **Smallest fix:** keep `_cursorVisible` in a `ValueNotifier<bool>` and wrap only the `TextField` in a `ValueListenableBuilder`. The `TextField` still rebuilds, but the wrappers do not. The bigger win would be to go back to the engine's blink.
- **Risk:** low. The gain is modest.

## 6. smart_text_widget.dart:145, :217, :223-237: repeated scans of each line's HTML on every build (impact unsure)
- **Trigger:** every visible reader line is built during scrolling, on settings changes, and on highlight-revision changes.
- **Cost:** each build runs several scans of `processedHtml` that are not cached:
  - `AppFonts.taamimSafeFontFamily` runs a regex `hasMatch` over the whole HTML when the font lacks taamim.
  - `isStandaloneHadran(source)` checks the source text.
  - `SearchHighlightCss.hasTokens` scans for highlight tokens.
  - `RaisedMarkers.extract` does 4 `contains` checks before its cache lookup.
  - A new `TextStyle` is built and hashed as the LRU key in `parseLine`.
  All of these are O(line length) per build.
- **Smallest fix:** memoize `(fontFamily, hadran, hasTokens)` per `processedHtml` instance, for example in an Expando or the existing LRU.
- **Risk:** low. Not measured, so the real impact is unsure.

## 7. app_top_bar.dart:1180-1188 with pdf_book_screen.dart:4741: the PDF toolbar relayouts on every rebuild (frequency unsure)
- **Trigger:** any rebuild of the PDF reader's `AppTopBar` outside the combined view.
- **Cost:** `centerFitsBesideFoldable` is a closure created anew on each build. `shouldRelayout` compares `centerFits` by identity, so every rebuild relayouts the toolbar. When folding is needed, `_RenderAdaptiveTopBar.performLayout` resets `extraFolds` to 0 and loops, running several full layouts of the leading row.
- **Smallest fix:** make `centerFits` stable (a cached closure per `isCompact`/`touch`), or pass its parameters and compare those in `shouldRelayout`.
- **Risk:** low. How often the PDF top bar rebuilds was not checked.

## 8. edge_scrollbar_behavior.dart:55-66: an ancestor walk on every scrollbar build (minor)
- **Trigger:** every `Scrollable` build on desktop.
- **Cost:** `_isTextFieldScrollable` walks the ancestors up to the nearest `Scrollable`. For top-level lists that is the full tree depth. It is cheap per call.
- **Smallest fix:** only check when `reserveGutter` is true, which is already the case. Beyond that, nothing worth doing.
- **Risk:** none. Low value.

## 9. keyboard_dialog_navigation.dart:152-170: a full subtree walk per key press (minor)
- **Trigger:** arrow, PageUp/PageDown or Home/End keys in read-only dialogs.
- **Cost:** each press walks the whole dialog element subtree to find the scrollable body.
- **Smallest fix:** cache the found `ScrollableState` until it unmounts.
- **Risk:** none. Low value.
