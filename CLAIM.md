claim fix-jitter8546
started: 2026-12-30T19:13:42Z
worker: 99-U7
instructions: FIX.md + notes/pal30.md section jitter8546
heartbeat: 2026-12-30T19:15:26Z
wip: wip/fix-jitter8546 5d24924fe (on upstream/dev a86a2b2a5)
done so far:
- PROVEN (test/indexing/indexing_panel_steady_test.dart, fails on dev): real WorkStatusOverlay + indexingWorkStatusItem, Windows, RTL, 1280x800, run of 10 states (1-page PDF, 1,200-page PDF, scanned=null, retry). Card top jumps 602<->562 (x1.0) and 561/535/509/483 (x1.3) on every file; width 435.3<->436.0 (pause x moves 0.8px). Cause: single-item card = ConstrainedBox(maxWidth 380) with Flexible text column (~260px); detail "התקדמות: a/b · חילוץ PDF ברקע: x/y עמודים" wraps to 2 lines (3 at x1.3) and drops back to 1 line between PDFs (pdfTotalPages null) -> card grows/shrinks upward (bottom-anchored). Width follows text width.
interrupted: 3-hour run limit of worker 99-U7
next: small steady layout, e.g. (a) the PDF part as its own second line of the detail that stays reserved for the whole run once a PDF was seen (or always while isCreatingIndex), and (b) fixed card width (SizedBox width 380 / Expanded column) + tabular figures for the numbers; then test passes at x1.0 and x1.3, check compact density and a second panel (multi-item _WorkItemRow), related tests test/indexing test/work_status vs dev, prbody/jitter8546-fix.
resumed: 2026-12-30T19:15:39Z same worker (clock check: 2h used, not 3) — STILL WORKING, do not take over
done: prbody/jitter8546-fix 98f8c3ccd (READY; branch fix/indexing-panel-steady-8546 @ 0f1c1aa3f) 2026-12-30T19:24:26Z
