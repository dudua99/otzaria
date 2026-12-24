# btn-tabs2 — every value the cached tab item reads, and how a change reaches it

The item of the strip (`_HoverSelector` in lib/navigation/view/custom_title_bar.dart) keeps its built subtree while `_tabItemInputs` is `==`
(a record; OpenedTab has identity `==`, no override in lib/tabs/models). Every value read by `_buildTab` / `_buildNarrowTab` and their callbacks:

| value | where it is read | how a change arrives | test (test/navigation/title_bar_tab_switch_rebuild_test.dart) |
|---|---|---|---|
| tab object | everywhere | input `tab` (identity) | reorder/close test |
| index (divider start pad, `_tabContentWidth`, pointer down `index != current`) | build + callbacks | input `index` | reorder/close test |
| tab width (incl. frozen `_pinnedTabWidths`) | layout, close X, hover slots | input `tabWidth` | window width test |
| selected (`index == currentTabIndex`) | colours, bold, X with shortcut, TabActivationRegion | input | 15-tab switch test (selected item checked) |
| previous tab + previous selected (leading divider, hover select) | `_showLeadingDivider` | inputs `state.tabs[index-1]`, `index-1 == current` | 15-tab switch test (3 items: old, new, the one after the new) |
| hover of this / previous tab | divider, hover painter, hover X | `_HoverSelector.select` (own listener of `_hoveredTab`) — unchanged by this PR | existing hover tests (related suite) |
| hover-close held | hover X | own `ValueListenableBuilder(_hoverCloseHeld)` | existing |
| multi selection (`selectedTabs.contains`) | background painter | input | in-place test (multi selection colour) |
| multi selection at click time | pointer down `applyTabSelectionClick` | read live from `context.read<TabsBloc>().state` | click-on-unchanged-item test |
| current index at click/up time | pointer down / microtask on up | read live from the bloc (was already live on up) | click-on-unchanged-item test |
| context menu entries | `menuBuilder` | reads the bloc state when the menu opens | — (menu is built on open) |
| twin mark (`showLocationInTitle`) | title / location | input `tabsWithTwin.contains(tab)` | live location + new twin test |
| title (mutable, rename, plugin `titleOverride`) | title text | input `tab.title` | in-place test (rename), combined test (pane title: CombinedTab.title holds both pane titles) |
| live location (`currentTitle`, search title) | `LiveTabTitleBuilder` | own `ValueListenableBuilder` — unchanged | live location test |
| tooltip (plugin `tooltipOverride`, combined) | `TabTitleTooltip.message` / narrow `Tooltip` | input `tabTooltipOf(tab)` | combined + plugin tooltip test |
| pinned (mutable) | pin button, budgets | input `tab.isPinned` | in-place test (pin) |
| search running spinner | `SearchTabLeading` | own BlocSelector — unchanged | existing |
| tab icon (`tabContentIconData`: SearchingTab / TextBookTab.book, final fields; PdfBookTab type) | leading icon | follows from `tab` identity (final fields) | — |
| plugin tool icon | `buildToolTabLeadingIcon(pluginState)` | input `PluginSystemBloc.state` for ToolTab (same moment of reading as dev: on a rebuild of the strip) | — |
| close shortcut (setting) | tooltip of the X | input `Settings.getValue('key-shortcut-close-tab')` | in-place test (shortcut) |
| theme colours, density (`AppDensity` = Theme extension), language (`SettingsTextScope`), text scale (`MediaQuery`), Directionality | via the title bar's own `context` | inherited lookup on the title bar element → `didChangeDependencies` → `_dependencyGeneration` input | theme test, language test, density + text scale test |
| `_pointerInsideTabStrip`, `_lastComputedTabWidths`, `_closePressPosition` | callbacks (closeTab, hover enter) | fields read when the callback runs | existing close-in-a-row tests |
| preview activator (`TabThumbnailScope.onActivate`) | thumbnail click | `_previewActivator(tab)` reads `widget.onPreviewActivate` live; scope notifies on null/non-null change only | existing thumbnail tests |

Mutation check (local, not committed): removing any one of `_dependencyGeneration`, `tabTooltipOf(tab)`, `tabsWithTwin.contains(tab)`, `tab.isPinned`,
the close-shortcut setting or `selectedTabs.contains(tab)` from `_tabItemInputs` makes a test of the file fail. The removed combined-pane join was redundant
(all 9 tests pass without it, because `CombinedTab.title` = 'משולב: <right> | <left>'), so it was dropped (commit 940b99432).
