claim: fix-wal8689
time: 2027-01-01T05:24:45Z
worker: 00-C
instructions: FIX.md + notes/jan01.md section wal8689
plan: branch fix/user-state-wal-8689
progress 2027-01-01T05:26:39Z:
done so far:
- UserStateDatabase (openAt temp, 20 enqueueWrite + read isolate + flushWrites + close) on dev 1c6c0fe91: after close() only user_state.db remains (-wal 234872 and -shm gone). DB-level close is correct.
- Windows session end (prepareForSessionEnd -> _flushForSessionEnd in window_listener.dart) never calls flushWrites/close of user_state: candidate, Windows only.
next: real Linux app build (SHOTS.md env) -> run, close window, ls user_state.db*; else write NOT READY with evidence.
progress 2027-01-01T05:38:09Z:
- REAL Linux app (debug build of dev 1c6c0fe91, Xvfb+openbox, strace): start -> user_state.db-wal 82432 + -shm 32768; normal close (WM_DELETE via wmctrl) -> unlink -shm and -wal at exit, only user_state.db 45056 remains. Linux does NOT reproduce.
- running: Windows probe, orphan branch tmp/wal8689 (workflow wal8689.yml, timeout 30m), run 53095509309. Delete branch after.
next: read run log; write prbody/wal8689-fix (likely NOT READY / NEEDS REPORT with exact paths that skip the close on Windows).
done: prbody/wal8689-fix 0aef9b773 2027-01-01T05:51:50Z (NOT READY, NEEDS REPORT). tmp/wal8689 not deleted: proxy 403 on delete.
