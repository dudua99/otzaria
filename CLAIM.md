claim: 2027-01-01T10:27:01Z worker 00-B
item: qa-speed67 — independent QA of prbody/speed67-fix (perf/settings3-0101 @ efd7f7222, 7 buildWhen pairs)
instructions: QA.md + notes/jan01.md speed67 + notes/round29.md perf29 rules
wip: none yet
next: read diff, check every buildWhen against the fields each place shows
heartbeat: 2027-01-01T10:30:23Z
done so far:
- diff read: 16 one-line buildWhen: SettingsState.changedForReader (base perf/settings2-0101 da076c0f1)
- none of the 22 ignored fields is read in lib outside settings/library/tools/nav/plugins/update paths; none reachable from the 7 touched builders
- page_shape bottom font: read via Settings.getValue, refreshed by onSettingsChanged -> setState (never via SettingsBloc), so unchanged
running: new counting tests on base /work/qb (branch tests copied) and branch /work/qa
next: related tests both sides, analyze/format/ui_lint, merge-tree, BODY/VERDICT
heartbeat: 2027-01-01T10:33:58Z
- counting tests: 7 fail on base (settings2 + branch tests), pass on branch
- format/analyze clean, baseline/pubspec unchanged; merge-tree clean vs round-0101 head 3b3a31089 and dev 531adfe6a; 83 open PRs: no new conflict file or hunk
- own test (mixed emit, ignored change between, 3 emits in one frame): pass
running: 177 related test files branch/base
heartbeat: 2027-01-01T10:42:38Z (related tests running, branch ~1000 done)
done: prbody/speed67-qa 3e7eb75 (READY, no commits pushed to perf/settings3-0101)
