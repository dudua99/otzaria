claim fix-7500b
2026-12-16T20:38:21Z worker 00-D: claimed. Doing notes/7500b.md (PR #7541 round 2: popup scrollbar at panel edge for ALL popups) -> prbody/7500b-fix
instructions: FIX.md + notes/7500b.md
wip: wip/fix-7500b (not yet)
next: fetch PR branch fix/popup-scrollbar-gutter-7500, audit popups
2026-12-16T20:43:22Z progress: wip: wip/fix-7500b 6184db21f (on PR head 53a49fd6b: show() + besideMenuItem styles contentScrolls; LinkHoverPreviewContent pads title/divider/messages, scroll views get scrollPaddingOf; CommentatorLinksPreview 'הצג עוד' padded)
audit: all floating previews go through LinkPreviewOverlay (show: 5 call sites; showContent: 5 (round 1); showBesideMenuItem: app_context_menu <- buildLinkContextMenuEntry (text/PDF/links menus) + commentators_menu CommentatorLinksPreview). No other OverlayEntry popup with scrolling text.
next: write failing tests test/widgets/misc/link_preview_scrollbar_edge_test.dart (show / beside single / beside multi), then split commits test-first
