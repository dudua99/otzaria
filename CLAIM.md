claim: fix-noteedge0101
time: 2027-01-01T05:12:50Z
worker: 00-B
instructions: FIX.md + notes/jan01.md section noteedge0101
plan: failing test, root fix, branch fix/note-anchor-opening-bracket
wip: wip/fix-noteedge0101 1e6ef543a
done so far:
- test from wip/freshb-3 cherry-picked; fix in withAnchorEdges (skip opening tags before the opening sign); test passes (+28)
- DafBookLayout.cover repair commit (dev does not compile that test)
next: related tests branch vs base (list in /tmp, rerun: flutter test -j 1 test/personal_notes test/book_common/text_anchor ...), analyze/format, merge-tree #3036 #8337, prbody
heartbeat: 2027-01-01T05:29:05Z
done: prbody/noteedge0101-fix 0404eb54c (branch fix/note-anchor-opening-bracket @ 74354dfba)
2027-01-01T05:33:31Z
