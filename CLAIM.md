claim: fix-7631
worker: 00-C
started: 2026-12-17T12:56:11Z
wip: wip/fix-7631 (none yet)
instructions: FIX.md + notes/7631.md
done so far:
- claimed
next: verify on current dev, find floating link preview paths
heartbeat: 2026-12-17T13:00:12Z
- wip/fix-7631 713a8922f: test f16cfbc40 (fails on dev 0/2, passes on fix), fix = AppIconButton "דווח על יעד הקישור" in LinkHoverPreviewContent title row via LinkPreviewOverlay.show(onReportTarget) for combined view, page shape (anchor+note marker), inline notes anchors
- reporter link verified in v41 DB: link 12203416 LINKER מלכים ב א,יג -> בראשית לז,א (DB link, so covered); library v41 at ~/.local/share/otzaria/books
next: suites branch vs base (test/text_book/view test/widgets test/reports), ui_lint, merge-tree, real shots per SHOTS.md
heartbeat: 2026-12-17T13:15:22Z (loop; suites: bash /tmp/suite2.sh <dir> <log>; shots setup)
heartbeat: 2026-12-17T13:30:25Z (loop; suites: bash /tmp/suite2.sh <dir> <log>; shots setup)
heartbeat: 2026-12-17T13:45:27Z (loop; suites: bash /tmp/suite2.sh <dir> <log>; shots setup)
done: prbody/7631-fix 6e526e6 (branch fix/link-preview-report-target-7631 713a8922f, shots qa-shots/7631-real 961e2b237) 2026-12-17T13:47:17Z
