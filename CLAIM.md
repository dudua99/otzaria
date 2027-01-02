claim: qa-idxapp0101
time: 2027-01-01T23:03:48Z
worker: 00-A
plan: independent QA of prbody/idxapp0101-fix (scout, table, no code) per QA.md + notes/jan01.md section idxapp0101
instructions: QA.md + notes/jan01.md idxapp0101
heartbeat: 2027-01-01T23:08:52Z
done so far:
- env: flutter 3.50.4 /opt/flutter, apt deps, WPE 2.48.7 (sha ok), library v41 (sha256 ok) in /work/lib41
- code review: isFinalizing -> progress null -> indeterminate CircularProgressIndicator 64x64 in work_status_overlay (confirmed); progressInterval 100ms in library_index_job.dart:512 (confirmed)
- own probe (NOT the author's probe.patch): IndexingBloc.onChange logs state transitions to $QALOG; QAMODE dart-define forces normal mode
next: release build (flutter build linux --release --dart-define=QAMODE=normal), runs A=dev, B=dev+RepaintBoundary around the spinner, C=frozen spinner; per-thread CPU from /proc every 5s
heartbeat: 2027-01-01T23:32:54Z
- run A0 (release, normal, dev d568bacbf + own probe): indexing 403 s; bloc goes fin=true -> IndexingComplete within 0.1 s at 405 s, but merge_thread* keep ~0.95 core and llvmpipe ~2.8 cores AFTER IndexingComplete (the indexing work item is removed then). So the spinning thing during the merge is NOT the isFinalizing item -> finding to verify.
- run A (same + widget-tree probe listing every indeterminate ProgressIndicator every 2 s) running; tools in /work (qrun.sh, ana.py, probe-qa.patch) -> will push to wip/qa-idxapp0101
next: identify the spinner from states.tsv SPINNERS lines; then runs B/C on the right widget
heartbeat: 2027-01-01T23:33:43Z (loop)
heartbeat: 2027-01-01T23:48:45Z (loop)
heartbeat: 2027-01-01T23:56:43Z
- A (393 s + merge 147 s) and A2 (398 s + merge 135 s): llvmpipe 0.86-0.88 cores while indexing, 2.70-2.75 cores during the merge; the spinner during the merge is inside WorkStatusOverlay AFTER IndexingComplete -> the seforim_index item (seforim_index_work_status.dart, IndexBuildStage.merging, progress null, from #8213 e34af2750), not the indexing item of #1021.
- run C = only seforim_index merging frozen (progress 1.0) running; then B = RepaintBoundary around the overlay indicators
next: ana2.py C / B, write prbody/idxapp0101-qa
heartbeat: 2027-01-02T00:03:47Z (loop)
heartbeat: 2027-01-02T00:18:49Z (loop)
done: prbody/idxapp0101-qa 5b62b010e (wip/qa-idxapp0101 2b91f51) 2027-01-02T00:18:56Z
