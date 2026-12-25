claimed: 2026-12-25T09:09:32Z by worker 00-E
task: btn-widgets perf per notes/btn-areas.md section btn-widgets
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-widgets)
progress 2026-12-25T09:10:59Z:
wip: wip/fix-btn-widgets (not yet)
done so far:
- env (Flutter 3.50.1, WPE, Xvfb) ready; probe tool from perf/action-probe-btn f1509e686 in worktree /root/bw (uncommitted), base upstream/dev 33c88bb0f
- running: fetch_real_library.sh --with-index (v44); profile build of examples scenario
- reading lib/widgets (146 files without commentary, 37,115 lines, 469 handler matches) in 3 parts -> FILES.tsv
next: pick top candidates from the read, write a probe scenario through 3 screens, measure before normal/weak
