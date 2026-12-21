claim fix-7861c
time: 2026-12-21T21:53:14Z
worker: 99-U9
instructions: FIX.md + notes/7861c.md + prbody/7861b-fix + prbody/7861b-qa
doing: PR #7939 branch fix/edition-hide-empty-sections-7861 @ 1881c127d: hide edition-empty sections in SimpleTextViewer + in-book search/jumps never land on hidden line
next: read notes + PR diff
heartbeat: 2026-12-21T21:57:57Z
wip: wip/fix-7861c bfd40030a (on top of PR head 1881c127d: test 6b6d7efc6, fix bfd40030a)
done so far: page-shape hiding (SimpleTextViewer._buildLine, main text only) + in-book search filter (_applySearchResults); both tests fail on 1881c127d, pass on branch
next: other landing paths (find-ref, links, bookmarks, history), cross-book v44 count, suites, shots
