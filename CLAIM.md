claim: fix-load-net
time: 2026-12-27T05:47:23Z
worker: 00-C
what: load-net ledger (every network call / periodic check) + best 1-2 fixes, per notes/load27.md
instructions: WORKER.md + notes/load27.md (load-net) + notes/round24.md + notes/btn.md + FIX.md
wip: wip/fix-load-net (none yet)
next: read round24/btn notes, grep every network call site in lib
wip: wip/fix-load-net 632ca82a70ae933dd7aa79045cdbc9f85a90abe5 (load-net/LOADS.tsv = static ledger of all 46 HTTP call sites, 18 rows, TODO rows marked; load-net/NOTES.md = findings + next)
done so far:
- static ledger from grep (no runtime measurement yet), dev 5d32e38bf
- finding 1: checkOfficialOffers re-fetches the unpublished zmanenu manifest (404 now) on every AttachedLibrariesPanel creation / library setup dialog and logs each 404 to ErrorLogFile (attached_library_update_service.dart:658-688)
- finding 2: runScheduledCheck never records the daily stamp when a source answers 404 (404 -> error network -> reachedAll=false, :200-216) -> re-check every launch
- finding 3: 3 report-queue timers read the DB every 5 min with an empty queue (small)
interrupted: 2026-12-27T05:49:42Z 00-C stopped at its 3 h run budget (not a failure); nothing implemented yet
next: runtime counter run (see NOTES.md 'Next'), fill TODO rows, then implement fix 1 (+2) with counting tests per NOTES.md

takeover: 2026-12-27T05:54:53Z from caf6976 by worker 00-B (previous run interrupted at its budget)
heartbeat 2026-12-27T05:59:08Z 00-B: code branch perf/attached-404-load-net @ 8a95d75de pushed (fix1: no errors.txt entry for 404 of unpublished official offer; fix2: 404 of a source counts as reached -> daily stamp written). Tests test/attached_libraries/update pass.
next: fill TODO rows of LOADS.tsv (static, by call site), run related tests base vs branch, prbody/load-net-fix
done: prbody/load-net-fix fa76838 (branch perf/attached-404-load-net @ 8a95d75de) 2026-12-27T06:12:10Z
