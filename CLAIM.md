claim: fix-btn-links2
time: 2026-12-24T23:17:29Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-links.md + notes/btn-links2.md
wip: (none yet)
done so far:
- env ready in this container (flutter, probe, library v44+index)
next: read notes + prbody/btn-links-fix, width table (step FIRST)
heartbeat: 2026-12-24T23:20:52Z
wip: wip/fix-btn-links2 15c8b72 (links_width_test.dart + links-sample.tsv: 322 real lines with >60 links, 304 books, from v44 by sqlite)
done so far:
- read notes/btn-links.md, btn-links2.md, prbody/btn-links-fix VERDICT, package code (_buildSubmenuChildren, buildAppMenuRowContent, calculateAppMenuLabelMaxWidth, contextMenuMaxWidth 320)
- running: width table in the real app (probe scenario links_width_test.dart, output /tmp/w/links-width.tsv)
next: table of widest fallback/resolved label vs labelMax at scale 1.0/1.5 -> choose threshold; then the window+spacers mechanism
