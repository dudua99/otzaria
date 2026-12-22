claim: fix-7877z
started: 2026-12-22T17:56:34Z
worker: 99-U1
instructions: FIX.md + notes/DIG22.md + notes/in/7877.md
next: read notes, reproduce
done so far: read notes/in/7877.md + prbody/7877-fix (earlier: RSS during indexing measured, NEEDS REPORT; reporter emailed 21.12 no answer yet). Code read: resume triggers (my_update_widget onResume update check, SqliteMemoryPressureObserver, TalmudDafAvailability.refreshIfChanged) - nothing that blocks title search found.
next: 3 NEW repro attempts with v44 + DataRepository.searchBooks probe: (1) SIGSTOP/SIGCONT the process (sleep sim) then search, (2) + drop_caches cold file cache, (3) title search latency WHILE runIndexing runs on 2 CPUs.
heartbeat: 2026-12-22T17:59:48Z
