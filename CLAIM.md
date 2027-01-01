claim: 2027-01-01T01:10:47Z by worker 00-E
unit: speed47 perf (settings: first opening of every settings page, every switch and slider: what is rebuilt, saved or read more than once)
instructions: WORKER.md + FIX.md + notes/jan01.md speed43-48 + notes/round29.md perf29 rules + notes/round24.md
wip: wip/fix-speed47 (not yet)
done so far: -
next: read older TABLE.tsv (speed31c covered settings open / tab change), settings code paths
heartbeat: 2027-01-01T01:19:05Z
wip: wip/fix-speed47 33c4523557
done so far: per switch: 1 write + 1 full readSettings (40-100us) = nothing to gain; sliders write only onChangeEnd (dialog applies live by design). Finding: settings page stays alive (KeepAlivePage); pane width saves at drag end rebuild the whole open settings tab (design 655, text 451 elements). d08e2f894 count test (fails on dev), 33c452355 buildWhen SettingsState.changedBesidesPaneLayout on 6 builders in lib/settings
next: related tests branch vs dev (test/settings), analyze, ui_lint, merge-tree, TABLE/BODY/VERDICT -> prbody/speed47-fix
done: prbody/speed47-fix 31eb888e8 (2027-01-01T01:26:46Z) READY perf/settings-0101 @ 33c452355
