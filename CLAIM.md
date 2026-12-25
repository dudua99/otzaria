claim: fix-re8119
worker: 00-W2
time: 2026-12-25T07:46:04Z
instructions: FIX.md + notes/re8119.md (redo closed PR #8119, issue #8037)
wip: wip/fix-re8119 (not yet)
done so far:
- read notes, old diff, package API (positioned_sliver_list 0.2.5)
- plan: measure real movement as pixels - (estimateOffsetToReveal(refIdx,0)+refOff) of the reference item recorded at the previous update; estimate corrections above the ref shift both -> 0 movement. keep thumb TOP (not ratio) when no movement; reset on ScrollPosition change.
next: port old tests + write tests for Y-PLONI's 3 problems (top kept when thumb height changes, list swap same controller, track click + +1000 correction same frame)
heartbeat: 2026-12-25T07:54:31Z
- wip/fix-re8119 @ 8f25b0b91: commit 1 tests (old #8119 tests + 3 new for ypl's gaps; fail on dev/old PR as expected)
- implementing reference-item movement model in lib/widgets/feedback/scrollable_positioned_list_scrollbar.dart; 12 existing tests (drag after estimate change, 'גם אומדנים שמשתנים', last row grows) fail -> investigating
heartbeat: 2026-12-25T07:59:06Z
- fix implemented (uncommitted yet): scrollbar file test 82/82 pass; test C now with a gap, fails on dev and old PR
next: commit fix to wip, run related tests (files in /tmp/reltests list = tests importing users of the scrollbar) on branch and base
heartbeat: 2026-12-25T08:01:34Z
- wip/fix-re8119 @ 71c68af3b (tests + fix). ui_lint: 0 new. merge-tree vs 38 open PRs: no new conflicts.
- running: flutter test -j 1 on 244 related test files (tests importing scrollbar users) on branch and ../base (upstream/dev worktree)
next: compare counts, then build final branch fix/scrollbar-thumb-stable-on-estimate-8037-v2 (2 commits), BODY/VERDICT -> prbody/re8119-fix
heartbeat: 2026-12-25T08:06:14Z related tests still running on branch
heartbeat: 2026-12-25T08:10:42Z
- final local branch built (../final, 2 commits 88a6e851b test + 5b6748912 fix, tree == wip 71c68af3b); not pushed yet
- running (bg): related tests branch+base, list = tests importing scrollbar users (239 files). Re-run: flutter test -j 1 <list> in repo and in upstream/dev worktree
next: counts -> push fix/scrollbar-thumb-stable-on-estimate-8037-v2 -> prbody/re8119-fix
heartbeat: 2026-12-25T08:21:02Z tests running (branch +2124 so far)
heartbeat: 2026-12-25T08:31:17Z tests running
heartbeat: 2026-12-25T08:40:27Z tests running (branch +3975, base +2513)
heartbeat: 2026-12-25T08:49:01Z branch related tests: +4144 ~2 -0 (239 files); pushed fix/scrollbar-thumb-stable-on-estimate-8037-v2 @5b6748912; base still running
done: prbody/re8119-fix 76b89d93b (READY), branch fix/scrollbar-thumb-stable-on-estimate-8037-v2 @ 5b6748912 — 2026-12-25T08:56:36Z
