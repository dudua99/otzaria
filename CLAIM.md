claim: fix-8038f
worker: U1
started: 2026-12-23T14:21:54Z
instructions: FIX.md + notes/new2312c.md section 8038f + notes/in/8038.md
wip: wip/fix-8038f (none yet)
done so far: -
next: read find_ref_dialog initState/dispose + find_ref_bloc, write failing test
heartbeat: 2026-12-23T14:35:06Z
done so far: root cause: dialog dispose clears results when a find-ref provider exists (333f587ba/bfe878774) + refresh after learned order change (497609df2) emits FindRefLoading, new dialog has empty _shownRefs -> loader; 3 tests written (not committed yet)
next: make tests finish (hang), commit test, fix in find_ref_bloc/find_ref_dialog/plugin_find_ref_service
