claim: pdf5538 perf
time: 2026-12-30T08:11:30Z
worker: 99-U1
instructions: WORKER.md + notes/pal30.md pdf5538 + notes/round29.md perf rules
next: read notes
heartbeat: 2026-12-30T08:21:59Z
done so far (dev bcaafd11b, pdfrx Otzaria b6f53307 = 3.8.1, pdfrx_engine 0.10.9):
- T01 fixed in pdfrx (invalidateSearchHighlights without relayout for PdfViewerController; didUpdateWidget dirty only on layout params); otzaria uses base controller.
- T02 fixed in pdfrx (yield every 128 matches). T03 fixed in otzaria 00807088e3 (cooperative task runner). T06 fixed in dev (maxPendingPages 4 + stall error).
- T09 fixed (PdfTextSemanticsCache). T10 fixed (_goToPosition no release). T04 opt-in Pdfrx.pinHttpRangeRepresentation (otzaria opens local files only). T05/T07/T08 web-only (no web build). S02 done in dev (permanent missing-font listener + reload).
- M02: useCompactText not adopted; measuring A/B (test/_perf/compact_search_ab_test.dart, not committed).
next: A/B numbers -> decide; TABLE.tsv; prbody/pdf5538-fix
done: prbody/pdf5538-fix 751eff7
