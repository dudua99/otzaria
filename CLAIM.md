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
