claim: speed70 by worker 00-D at 2027-01-01T10:36:10Z
instructions: WORKER.md + FIX.md + notes/jan01.md speed70 (rules speed43-45) + notes/round29.md perf29
plan: opening a PDF book and the first pages: count work, remove only real waste
next: read older TABLE.tsv (speed52/53, perf29/30, pdfopen rows), base 19862762c7
2027-01-01T10:48:27Z wip: wip/fix-speed70 26b8bd205
base: pr-8678 head 3b3a31089 (perf/round-0101)
done so far:
- probe (debugOnRebuildDirtyWidget + scheduleBuildFor stacks): opening = 3755 widgets, 4 whole-screen setState: 4995 (path resolved, needed), 4277 (links loaded, _linksLoading/_hasCompanionTextBook, needed), 1717 (textSearcher, needed), 6505 _loadPdfPointNotes (empty->empty, NOT needed, 728 widgets)
- test 286dcaa04 (test/pdf_book/pdf_point_notes_rebuild_test.dart) fails on base, fix: listEquals guard in _loadPdfPointNotes; open 3755 -> 3027
next: test/pdf_book -j2 branch vs base worktree, ui_lint, merge-tree open PRs, prbody
2027-01-01T11:10:14Z done: prbody/speed70-fix a1f7a6ecb (branch perf/pdfopen-0101 @ c1361f2ea, READY)
2027-01-01T11:11:01Z done (final): prbody/speed70-fix 91958c88c
