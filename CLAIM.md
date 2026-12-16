claim fix-7500b
2026-12-16T20:38:21Z worker 00-D: claimed. Doing notes/7500b.md (PR #7541 round 2: popup scrollbar at panel edge for ALL popups) -> prbody/7500b-fix
instructions: FIX.md + notes/7500b.md
wip: wip/fix-7500b (not yet)
next: fetch PR branch fix/popup-scrollbar-gutter-7500, audit popups
2026-12-16T20:43:22Z progress: wip: wip/fix-7500b 6184db21f (on PR head 53a49fd6b: show() + besideMenuItem styles contentScrolls; LinkHoverPreviewContent pads title/divider/messages, scroll views get scrollPaddingOf; CommentatorLinksPreview 'הצג עוד' padded)
audit: all floating previews go through LinkPreviewOverlay (show: 5 call sites; showContent: 5 (round 1); showBesideMenuItem: app_context_menu <- buildLinkContextMenuEntry (text/PDF/links menus) + commentators_menu CommentatorLinksPreview). No other OverlayEntry popup with scrolling text.
next: write failing tests test/widgets/misc/link_preview_scrollbar_edge_test.dart (show / beside single / beside multi), then split commits test-first
2026-12-16T20:48:55Z progress: wip: wip/fix-7500b-clean e350cacc6 (clean: test 6bfea095e + fix e350cacc6 on PR head 53a49fd6b; wip/fix-7500b is the obsolete draft)
done: test/widgets/misc/link_preview_scrollbar_edge_test.dart fails on 53a49fd6b (thumb 18/14/14 px from edge) and passes after (2 px).
next: related suites branch vs base (53a49fd6b), analyze/format/ui_lint, merge-tree, real shots (notes/linuxshots/SHOTS.md), BODY/VERDICT
2026-12-16T20:54:34Z progress: branch suites (126 files, -j 4) all passed +1479; base run in progress. merge-tree vs 73 open PRs: no new conflicts; no open PR touches the 3 files.
real shots: worktree /home/user/shotwt (BEFORE=53a49fd6b), test = book ברכות, states link_hover (LinkPreviewOverlay.show) + menu_link (right-click > קישורים > hover link) — building.
next: base counts, analyze/format/ui_lint, AFTER shots, push qa-shots/7500-real3, BODY/VERDICT
2026-12-16T21:08:45Z done: prbody/7500b-fix 4dbcd55fccbe28dae5a67abbe6d7ed1a9c7492f3 (branch fix/popup-scrollbar-gutter-7500 @ e350cacc6; shots qa-shots/7500-real3 @ 60c8e1c75)
