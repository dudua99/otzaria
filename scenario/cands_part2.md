# Part 2: top performance candidates (shared UI controls)

## 1. link_preview_overlay.dart:440-459 + 593 + 623: whole preview content rebuilds every scroll frame
- **Trigger:** a link/commentary preview is open and tracking scroll, and the user scrolls the book. Floating `show()` previews track from the moment they open; menu-item previews track after a click pins them.
- **Cost:** `_onScrollChanged` calls `setState(_scrollDelta)` once per scroll frame. `build` recreates `AppSelectionArea(Builder(builder: widget.contentBuilder))` (line 593), so the content builder runs again and makes a new `LinkHoverPreviewContent`. Its build (link_context_menu_entry.dart ~455-485) re-runs `stripHtml(stripInlineNotes(raw))` plus two regex `replaceAll` over the whole commentary text, then makes a new `SmartTextWidget` and settings profile. All of this runs every frame just to move the panel. `MediaQuery.of(context)` (623) also rebuilds it on any inset change. `InlineBookNotePreviewContent` (333) uses `BlocBuilder<SettingsBloc>` without `buildWhen`.
- **Smallest fix:** build the content subtree once in State (`late final Widget _content = AppSelectionArea(..., child: Builder(builder: widget.contentBuilder))`). Then the rebuild hits an identical widget and stops at the `Positioned`. Better still, keep `_scrollDelta` in a `ValueNotifier` driving only the `Positioned`/`Transform`. Use `MediaQuery.sizeOf`.
- **Risk:** low. contentBuilder is fixed per panel. Check that the deferred selection action and `_ScrollPadding` still update when the max width changes: keep the outer ConstrainedBox dynamic and cache only the inner child.

## 2. font_dropdown_field.dart:62-111: full font menu built on every build of the closed field
- **Trigger:** any rebuild of a settings page that holds a font field. This includes every SettingsBloc change, and the scan-complete setState.
- **Cost:** per font it builds an AppMenuEntry, 2 `_FontPreviewText`, a `_FontEntryLabel`, an Opacity and a SizedBox, plus 2 `fontPaths.containsKey` calls. On top of that it makes 2 Sets, runs `fontEntries.any` in O(n), and `availableFonts` allocates a new list on each access. `selectedBuilder` does an O(n) `firstWhere`. All of this happens even though the menu is closed. It scales with installed Hebrew system fonts plus bundled fonts.
- **Smallest fix:** compute the entries lazily, only when the menu opens. That needs an `entriesBuilder` or callback in AppDropdownField (unsure whether one exists), or memoizing the list in State keyed on `AppFonts.availableFonts.length` / a scan generation. The selected label can use a map lookup.
- **Risk:** low to medium. The `hasSelectedFont` fallback entry must still be inserted.

## 3. otzaria_context_menu/menu_rows.dart:27 (reached from app_popup_menu.dart:1292/1353): a new Typography per menu row
- **Trigger:** every menu open (popup, anchored, split-button, context menu rows, submenus). In the font search menu it also runs on every row-boundary scroll step, because `SliverLayoutBuilder` rebuilds all visible rows (1229-1257).
- **Cost:** `_platformFontFamily` is a getter that builds `Typography.material2021(platform:)` (5 TextThemes, ~75 TextStyles) on each call. `buildAppMenuRowContent` calls it for every row build, and `createAppMenuPresentation` allocates closures for every row.
- **Smallest fix:** cache it, e.g. `final _fontFamilyByPlatform = <TargetPlatform, String?>{}` with putIfAbsent. One line, outside the part2 list, but every menu in this part pays for it.
- **Risk:** none. The value depends only on the platform.

## 4. app_popup_menu.dart:631 (+1025-1041): IntrinsicWidth over all items; search filter lowercases on every build
- **Trigger:** opening any anchored menu; typing in a search menu.
- **Cost:** `_AnchoredMenu` wraps a non-lazy `ListBody` of all items in `IntrinsicWidth`. Every item is built and laid out about twice per open. That is fine for under 20 items but grows with long menus (lists of books or commentators, if any use this path; unsure which callers pass long lists). The search menu calls `e.label.toLowerCase()` for every entry on every build and keystroke. `buildPage` (441) uses `MediaQuery.of`.
- **Smallest fix:** precompute lowercase labels once in initState. For long anchored menus, pass `minWidth` from `calculateAppMenuPreferredWidth` and drop IntrinsicWidth when it is known.
- **Risk:** low for the lowercase cache. Dropping IntrinsicWidth could change menu widths (medium).

## 5. scrollable_positioned_list_scrollbar.dart:168-198: setState on every scroll frame
- **Trigger:** scrolling any book view that uses the positioned list scrollbar (the main reader).
- **Cost:** each scroll update makes `metrics.copyWith()` and calls `setState`. That rebuilds the track Row, LayoutBuilder, MouseRegion, Listener, GestureDetector, Stack, thumb Container and `ScrollConfiguration.copyWith` every frame. The child list is not rebuilt. The cost is small but sits on the hottest path.
- **Smallest fix:** keep the thumb position and height in a `ValueNotifier`. Build the track once and use a `ValueListenableBuilder` (or CustomPainter with `repaint:`) for the thumb only. Call setState only when `_canScroll` flips.
- **Risk:** low.

## 6. segmented_control.dart:194-233, 311-344: TextPainter measurement inside LayoutBuilder
- **Trigger:** settings pages and toolbars with `twoRowsWhenClipped`, or 2-option controls with `shortLabel`. Runs on every layout-constraint change (window resize, side-pane drag or animation frames) and every parent rebuild.
- **Cost:** one TextPainter per option per pass, two passes in the two-row path, and repeated `_labelStyle` lookups. `_RenderSelectedSegmentFrame.paint` (547) walks the subtree on every paint, including hover-ink frames, in the white theme.
- **Smallest fix:** memoize `_Fit` in a small State keyed on (segmentWidth rounded, textScaler, labels), or skip when the width is unchanged. Cache the marker render object between paints and invalidate it on child change.
- **Risk:** low.

## 7. otzaria_search_field_button.dart:101-118,140: label TextPainter per keystroke
- **Trigger:** typing or moving the caret in any OtzariaSearchField that has labeled trailing actions. otzaria_search_field.dart:432 calls setState on every controller notification.
- **Cost:** one TextPainter layout per labeled button per keystroke or caret move.
- **Smallest fix:** a static LRU or `Expando` cache keyed on (label, style, textScaler). Separately, consider filtering `_onTextChange` to text changes only, which is outside this list.
- **Risk:** none.

## 8. panel_tab_header.dart:39-55: PanelTab.labelFits measures on every build
- **Trigger:** rebuilds of side-panel tab headers (tab switches, parent rebuilds).
- **Cost:** a TextPainter layout per tab per build. Tiny.
- **Smallest fix:** cache the result per (textScaler, fontSize).
- **Risk:** none.

## 9. rtl_selection_shortcuts.dart:271-275: new Actions map each build
- **Trigger:** every rebuild of the RTL reader wrapper.
- **Cost:** the new map makes `_ActionsScope` notify all Actions dependents below. The impact is unsure: it depends on how many widgets depend on Actions. `isTextInputContext` builds a runtimeType string for every ancestor per shortcut press.
- **Smallest fix:** hold the actions map in State (`late final`), or make it static if sharing Action instances is acceptable.
- **Risk:** low.

## 10. ad_popup_dialog.dart:163 / app_popup_menu.dart:441 / link_preview_overlay.dart:623: MediaQuery.of where sizeOf/paddingOf is enough
- **Trigger:** keyboard or inset changes while a dialog, menu or preview is open.
- **Cost:** a full rebuild of the route content.
- **Smallest fix:** `MediaQuery.sizeOf` / `paddingOf`. `avoidBounds` needs `displayFeaturesOf`.
- **Risk:** none.
