claim: fix-btn-library
time: 2026-12-24T10:14:42Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-library) + prbody/btn-harness-fix
plan: probe scenario for library actions (open, category in/out, breadcrumb, filter typing, preview, view kind) on dev; ledgers; changes only outside #8046 hunks
heartbeat: 2026-12-24T10:26:50Z
wip: wip/fix-btn-library b371684 (scenario library_test.dart + lib-normal-1.tsv)
done so far:
- normal baseline: library open from reader 586 ms content, category select 523, category open 512, home 117, filter typing ~530-640 (250 ms debounce by design), book preview 120
- lead: with the preview pane on, a single click on a category waits the 300 ms double-tap timeout (library_browser.dart:2473 GestureDetector(onDoubleTap) around CategoryGridItem); books the same (grid_items.dart:524 _BookCardDoubleTapRecognizer, #8046 hunk)
running: /root/run5.sh = A/B with a local build where the category double tap is removed (measurement only), 3 launches
next: baseline 3 launches of 'library category select' on clean dev, compare; weak run; VERDICT
heartbeat: 0.000000Theartbeat: 2026-12-24T10:37:15Z wip/fix-btn-library; weak baseline running (/root/run7.sh); next: fill weak numbers, push prbody/btn-library-fix
done: prbody/btn-library-fix c1e7dae91f 2026-12-24T10:45:07Z (NOT READY / MAINTAINER DECISION double-tap delay; ledger partial, continue from wip/fix-btn-library)
