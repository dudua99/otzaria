claim qa-4394l
started: 2026-12-21T07:35:06Z
worker: 99-U8
instructions: QA.md + notes/4394l.md + prbody/4394l-fix + prbody/4394l-shots
next: read inputs
progress 2026-12-21T07:40:29Z: env ready (Flutter 3.50.1 /root/flutter, worktree /tmp/w/br @ a2faca247). reading diff.
next: run new tests branch/base; probe selection retention on rebuild in a paragraph with shrunk gap
wip: wip/qa-4394l 88312a65c (QA test file test/widgets/smart_text/tur_seif_gap_layout_qa_test.dart, 10 pass on a2faca247)
finding: 6/901 widths (452-457) letter mid-line with shrunk gap (tag pulled back to previous line) - margins flush, extra gap missing; acceptable, document
selection survives rebuild + width change (tested)
next: base 400d1e63a fail-check of branch tests; related suites -j1 branch vs base; analyze/format/ui_lint; merge-tree dev + #7905
