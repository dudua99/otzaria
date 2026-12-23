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
