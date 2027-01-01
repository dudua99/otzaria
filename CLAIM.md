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
