# btn-links2 — "קישורים" opens at once, small code (25.12 00:45, coordinator)

Read notes/btn-links.md (all, also the end), prbody/btn-links-fix (VERDICT, tests), branch perf/links-submenu-lazy-btn-links @ bb0c77fa5.
btn-links is PARTIAL: weak 2.6 s → 1.27 s, still a freeze, and +238 lines: a second drawing of the button's geometry for every row. Not good enough and too much code. Keep its TESTS and scenario; replace the mechanism.

## Mechanism: rows in the window + two spacers
Above the threshold (60) the Column gets: SizedBox(height: hiddenAbove * rowHeight), the real rows of the window (visible area + 1 screen on each side), SizedBox(height: hiddenBelow * rowHeight). No drawn copies of rows. The window grows / moves with the scroll position; a built row stays built while the menu is open (so hover, highlight and preview never disappear). Tree = O(visible).
- Row height: read it from the first real row after layout (all leaf rows have one line); a submenu whose entries are not all plain leaf rows (dividers, nested submenus, colour rows) keeps today's path.
- Width: one of the spacers has the width of the widest label, by the package's own batched measurement (menu_rows.dart). For the label that arrives later (`link.displayReference`) add ONE optional field to AppContextMenuEntry (the future of the label text), used by buildLinkContextMenuEntry; when it completes the width is measured again, coalesced to once a frame.
- FIRST (30 min): on 200+ real lines with > 60 links from many books compute the width of the widest fallback label and of the widest resolved label against the menu's maximum width at window widths 1280 / 800 and text scale 1.0 / 1.5. If above the threshold it is ALWAYS the maximum → no measurement and no new field at all: the spacer simply asks for the maximum width. Choose the threshold so that this is true, if there is such a number ≤ 150. This would make the change very small. Write the table.
- Keyboard: Down past the window, Up from the first row to the last one, type-ahead if it exists: the window must contain the target before the highlight moves. The wrap from first to last (946 rows) must be as fast as opening.
- Screen reader: today it can walk over all rows. With spacers it can walk only over the built ones + scroll. Say exactly what changes. If the user of a screen reader loses rows (`MediaQuery.accessibleNavigation` / semantics enabled) → today's path when semantics are on (`SemanticsBinding.instance.semanticsEnabled`).
Target: lib +100 net lines at most; weak 946 links: longest frame < 100 ms (goal 50), 165 links < 50 ms.
Then ALL proofs of notes/btn-links.md, this time also 1-5 in the real app (pixels by count; never open an image).
Also measure what btn-links did not: 946 `displayReference` lookups at every right click: how long the DB worker is busy, weak.
Take the 2 commits of perf/context-menu-panel-once-btn-readerA2 (17eb8f082) into the branch, with the checks written at the end of notes/btn-links.md.
Branch perf/links-submenu-window-btn-links2. Result prbody/btn-links2-fix. `Refs #1692`. No PR, no comments.
