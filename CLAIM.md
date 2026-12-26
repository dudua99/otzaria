claim: fix-re8253
time: 2026-12-26T20:46:18Z
worker: 00-W3
instructions: FIX.md + notes/re8253.md (origin/cloud-notes), notes/in/8176.md
wip: wip/fix-re8253 000ec6280 (= final branch fix/page-shape-initial-links-8176-v3, 2 commits on 29ee380c6)
branch: fix/page-shape-initial-links-8176-v3 on upstream/dev 29ee380c6
done so far:
- commit1 tests 454de8e58 (fail on dev); fix WIP in wip: _resolvedTargetsSignature for page shape, non-blocking anchor query, SimpleTextViewer focus restore, cover in page_shape_screen
- flutter 3.50.1 at ~/flutter, pub get OK
- analysis: 4 problems: (1) _matchesOpeningSelection compares batch sig with active only; page shape batch sig = page targets+active -> never settles; (2) initialAnchorLinesFuture awaited before first emit (up to 3s); (3) cover blocks initial focus in page shape (no #8036 restore path, see 5f7ea61ed); (4) Tur/SA reuse tab path (openBook navigateToPositionIfReused) no wait
next: suites running: `flutter test test/text_book -j 1` in /home/user/otzaria (log /tmp/suite_branch.log) and base worktree at cddd1fdb2 (/tmp/suite_base.log); then ui_lint, merge-tree vs open PRs, real shots, prbody. Problem 4 (Tur/SA reuse existing tab) -> Refs, not fixed
heartbeat: 2026-12-26T20:50:44Z
heartbeat: 2026-12-26T21:02:31Z
heartbeat: 2026-12-26T21:04:41Z
heartbeat: 2026-12-26T21:24:19Z suites running (branch ~2500/4150, base ~2230)
done: prbody/re8253-fix 874931e7334bbabcf5fc4bf4ae70f6ea497545af (2026-12-26T21:33:25Z)
