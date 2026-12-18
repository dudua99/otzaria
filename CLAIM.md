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
progress 2026-12-18T09:00:11Z: analyze (full flutter analyze clean), format, ui_lint --check OK; merge-tree vs 64 open PRs: no new conflicts.
running: related suites (102 files) branch vs base; real shots BEFORE build in /home/user/shots (integration_test/shots_7665r2_test.dart — copy is in scratch, based on prbody/7665-shots test + split pane 210/360 via OpenTabInSidePane+UpdateSplitRatio, window 1000; 1200 = window 1280)
next: AFTER shots (checkout bd81adae7 in shots worktree), push qa-shots/7665-real2, BODY/VERDICT
heartbeat: 2026-12-18T09:09:35Z (loop)
heartbeat: 2026-12-18T09:24:38Z (loop)
progress 2026-12-18T09:34:07Z: head a3cc6fe4d on wip/fix-7665r2-b (3rd commit: text menu row label = tooltip, like dev). Shots done: qa-shots/7665-real2 aebdecec01fc2e8836bb9913e96d2caba877f786, report prbody/7665r2-shots. BODY drafted.
running: related suites (102 files) on a3cc6fe4d -> /tmp/rel_branch2.log (base dev 1772/0/2; previous head 1777/0/2)
next: push feat/reader-forward-next-to-back-7665-r2, prbody/7665r2-fix
heartbeat: 2026-12-18T09:39:41Z (loop)
done: prbody/7665r2-fix b39f92d424b3a6c30256faa6f9a21d60fe2cfea8 (branch feat/reader-forward-next-to-back-7665-r2 @ a3cc6fe4d, shots qa-shots/7665-real2 aebdecec01fc2e8836bb9913e96d2caba877f786) at 2026-12-18T09:53:50Z
