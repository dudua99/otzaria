claim: speed72 by worker 00-B at 2027-01-01T11:12:57Z
instructions: WORKER.md + FIX.md + notes/round29.md perf29 rules + notes/jan01.md section speed72
next: read notes, set up env
2027-01-01T11:18:17Z heartbeat
base: perf/workspaces-0101 from #8678 head f56d59296 (not merged yet)
done so far: read speed43 TABLE (switch 20 tabs settled: 229ms, 2902 widgets, decode of all workspaces <10%); code read of switch path
findings: (1) calendar plugin events loaded twice per switch, first with the OLD workspace id (main_window_screen TabsBloc listener fires before WorkspaceBloc emits the new id); (2) target tabs decoded in mutate then cloned again
next: flutter 3.50.1 at /opt/fl/flutter; unit count test of a switch (tab constructions, encodes, DB writes) in test/workspaces
2027-01-01T11:24:29Z done: prbody/speed72-fix 04607c327 (SCOUT DONE, no code; wip/fix-speed72 30760a26a)
