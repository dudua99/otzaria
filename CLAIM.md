claim: fix-load-settings
time: 2026-12-27T14:52:55Z
worker: 00-W5
plan: queue row load-settings (measure area, LOADS.tsv, best 1-2 fixes over threshold)
instructions: FIX.md + notes/round24.md + notes/load27.md + queue row load-settings
wip: wip/fix-load-settings (not yet)
heartbeat: 2026-12-27T14:56:54Z
done so far:
- read load27/round24, btn-settings1/2/2b, btn-notes, btn-tabs VERDICTs (settings engine, settings tabs, shortcuts already measured: do not repeat)
- flutter 3.50.1 at /root/flutter, pub get ok, base upstream/dev 2eb9b4caa
- code read: history/bookmarks/workspaces all go through UserStateListStore.mutate: worker decodes JSON, sends raw list to UI isolate, UI runs fromJson of EVERY entry + apply + toJson of every entry (history cap 200 per group; workspaces decode every tab of every workspace)
next: probe test (test/zz_probe) timing one history save / workspace save / bookmark add with realistic sizes; then decide
