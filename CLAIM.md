claim: 2026-12-18T08:17:59Z worker 00-C
will do: 7665r2 round 2 fix per FIX.md + notes/7665.md ROUND 2
instructions: FIX.md + notes/7665.md
heartbeat: 2026-12-18T08:24:36Z
wip: wip/fix-7665r2 c74d11d60
done so far:
- branch feat/reader-forward-next-to-back-7665-r2 = old head da6dd9be4 + merge upstream/dev (a3a511108)
- test commit: PDF split pane 208/320/360 RTL x1.3 forward test; text reader widths 210/300/320/360/1200
next: run tests on old head (need libgtk-3-dev for native assets), then fix: PDF forward as own foldable AppTopBarItem + mergeFoldedIntoTrailingMenu + absorbTopBarFolds
heartbeat: 2026-12-18T08:44:14Z
wip: wip/fix-7665r2-b bd81adae7 (clean: test 8684bd366 + fix bd81adae7 on merge a3a511108)
done so far:
- repro: PDF 208 split pane, RTL x1.3, windows platform: dev passes, old head overflows 44px (same as maintainer); fix passes
- pdf_page_keys_test + text_book_screen_actions_test: 109/109 on fix
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, shots, BODY/VERDICT
