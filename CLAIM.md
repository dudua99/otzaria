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
heartbeat: 2026-12-21T22:03:07Z
- wip/fix-7861c now 2d9e8a0bf (+ characterization test: jump to hidden line shows previous text)
- v44 cross-book: 1537 editions with text / 627 books; 323 editions / 157 books hide >=1 section; holes inside a shown section: 185 editions / 130 books (probe in /tmp/w/xb, LD_LIBRARY_PATH=bundle/lib for zstd)
next: suites -j1 branch vs PR head, analyze/format/ui_lint, merge-tree, shots page-shape BEFORE 1881c127d / AFTER head
