claim: fix-7421t
time: 2026-12-23T17:22:50Z
worker: 99-U8
what: 7421t change per notes/7421t.md (limit hover box on section tree to 16 displayed lines)
instructions: FIX.md + notes/7421t.md
wip: wip/fix-7421t (none yet)
next: read PR branch, write failing tests
---
heartbeat: 2026-12-23T17:41:09Z
wip: wip/fix-7421t (tree = test commit + fix commit on top of PR head 4472bf50c)
done so far:
- test/text_book/view/commentators_tab_section_hover_limit_test.dart (11 tests, 9 fail on 4472bf50c) + updated hover test
- fix: NavTreeTile._HoverPreviewText (WidgetSpan Text maxLines<=16, fitted to (H-68)/2), Semantics tooltip, sectionFullText 1000
next: regression tests base vs branch, analyze/format/ui_lint, then real shots (env prep running: apt + library v41 download in /root/lib)
---
heartbeat: 2026-12-23T18:06:15Z
done so far: final local commits 467fa93c3 (tests) 22b15eebb (fix: _LongTextTooltip on RawTooltip, no UIL-026); tree in wip/fix-7421t
next: related suite on branch; real shots (Linux build), BEFORE=4472bf50c AFTER=22b15eebb, Tur סימן שא, משנה תורה, longest = דור המלקטים על אורח חיים סימן שח (1.36M chars, 8687 lines)
heartbeat: 2026-12-23T18:22:10Z (loop, shots build)
done: prbody/7421t-fix 91d30579cd6fd973294eb44e97a37739547c20c6 (branch feat/commentaries-tab-section-hover-7094 @ 22b15eebb, shots qa-shots/7421t-real @ eed885dbe) 2026-12-23T18:35:24Z
