claim fix-re8535c by worker 99-U9 (started 18:3xZ)
instructions: FIX.md + prbody/re8535-qa VERDICT point 3 + notes/pal30.md re8535/new30e
wip: wip/fix-re8535c def31dc97
done so far:
- QA test 9abc68e06 cherry-picked; fails on 8ed1af548 (focus stuck on 156/181 offscreen)
- fix: _KeptRoot onFocusChange -> if root keptAlive offstage: jumpTo(index root) + ensureVisible(focused)
- second test (focus first, then scroll to top, then arrows) failed; fix: onKeyEvent in _KeptRoot replays arrow/Tab move after reveal
- both pass on branch
next: verify both tests on dev worktree, run 12 alt_toc_sidebar_* files branch vs dev, Tab/RTL/chips, node count, 697 roots, merge-tree open PRs
heartbeat: 2026-12-30T18:46:08Z
