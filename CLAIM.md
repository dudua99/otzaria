claim fix-re8535c by worker 99-U9 (started 18:3xZ)
instructions: FIX.md + prbody/re8535-qa VERDICT point 3 + notes/pal30.md re8535/new30e
wip: wip/fix-re8535c + final branch fix/alt-toc-lazy-semantics-5994b @ e6edf05d8
done so far:
- QA test 9abc68e06 cherry-picked; fails on 8ed1af548 (focus stuck on 156/181 offscreen)
- fix in _KeptRoot: focus entering an offstage kept root -> jumpTo(index root)+ensureVisible; key (arrows/Tab) on offstage focused row -> reveal then replay move; Tab from selected row (order -1) -> jumpTo(0) then nextFocus (dev goes to list top)
- 3 new tests pass on branch; 2 arrow tests pass on dev (7.5 min); branch 12 files 78/78 before Tab test
- measure (branch): 160 and 697 roots: 47 built tiles, 49-58 semantics nodes, far jump shown
- merge-tree: dev clean; PR 8046/8156 one-line padding conflict pre-existing (not from this round)
next: dev Tab test alone (running), write prbody/re8535c-fix
heartbeat: 2026-12-30T19:32:28Z
done: prbody/re8535c-fix 66afe7f6e (branch fix/alt-toc-lazy-semantics-5994b @ e6edf05d8) 2026-12-30T19:36:39Z
