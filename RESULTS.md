hang-ext (#8280) measurements, 29.12, upstream/dev 26b643ca2, flutter test (JIT) on Linux.
Probe: ext_alloc_test.dart (put it under test/tmp_probe/ and run `taskset -c 0 flutter test test/tmp_probe/ext_alloc_test.dart`).
Synthetic attached DB: 40000 external_link rows (comma refs, daf refs "ב." / "ג:", "פרק .. פסוק .."), official target = full fixture with line_ref.
Real readResolvedExternalLinks in Isolate.run (same isolate group = shared heap, as in _syncInIsolate); UI isolate loop allocates lists and records the longest gap.
1 core (taskset -c 0): idle 1812us; with sync 8286/4211/4842us.
4 cores: idle 1893us; with sync 5923/1610/1894us.
UI isolate holding 3M live lists: 1 core idle 8447/2692/1626/6081us, with sync 6995/7699/4867us; 2 cores idle 5723/2045/2128/2092us, with sync 6770/2543/4085us.
Sync cost: ~160us per row (6.5s for 40k rows) on the worker; no multi-second UI pause.
sqlite3 3.9.3: sqlite3_step is NOT isLeaf (only trivial getters are), so a long step does not block safepoints.
vm_service AllocationProfile accumulatedSize under flutter test --enable-vmservice gave inconsistent (negative) deltas: not usable for counting bytes.
