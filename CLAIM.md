claim: fix-7887b
worker: 00-W6
time: 2026-12-27T05:02:44Z
plan: 7887b per FIX.md + notes/ms27.md section 7887b
wip: wip/fix-7887b (not yet)
instructions: WORKER.md + FIX.md + notes/ms27.md section 7887b + notes/btn.md + notes/btn-harness.md (tool on perf/action-probe-btn)
done so far:
- 2026-12-27T05:03:57Z read spec; reading lib/pdf_book/view/pdf_book_screen.dart (_onPdfViewerControllerUpdate runs on every scroll frame); flutter 3.50.1 downloading
next: measure UI-thread tasks during PDF scroll vs text scroll (Linux profile, timeline), then fix the biggest source
- 2026-12-27T05:10:01Z env ready (setup_linux_probe_env.sh from perf/action-probe-btn, flutter 3.50.1). probe tool/perf_probe/pan_starvation_probe.dart pushed to wip/fix-7887b 111dc1aa3
next: build linux profile with -t tool/perf_probe/pan_starvation_probe.dart (running now, 15-25 min), run under xvfb with PERF_DATA_DIR, compare text vs pdf poll intervals
- 2026-12-27T05:44:01Z measured (Linux profile, Xvfb, semantics on/off, normal + taskset weak; synthetic 600p vector PDF and 90p scanned JPEG 2000x3000): PDF pan is NOT busier than text on the UI thread (Dart CPU ~100 vs ~220 ms/3s, UI tasks ~100/s vs ~1100/s, semantics changed nodes ~0 vs ~3000, longest blocks equal). Engine: DM Update only from WM_TIMER (flutter_window.cc:511/818). Data in wip/fix-7887b tool/perf_probe/7887b-data.
next: write prbody/7887b-fix NOT READY + WINDOWS-LOCAL-CHECK (count WM_TIMER kDirectManipulationTimer on FLUTTERVIEW, PDF vs text, and which messages are queued)
done: prbody/7887b-fix 24df7a738 (NOT READY, NEEDS REPORT/WINDOWS-LOCAL-CHECK)
