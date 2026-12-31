claim: speed34
time: 2026-12-31T19:38:15Z
worker: 00-D
instructions: WORKER.md + notes/dec31.md sections speed31, speed34 + notes/round29.md perf29 rules + notes/round24.md + notes/btn.md 7-12
plan: branch perf/screens-3112 on latest upstream/dev; measure library screen (large category) + each settings page + switching, one core
next: setup, read older TABLE.tsv files

update: 2026-12-31T19:43:18Z
wip: wip/fix-speed34 27c181aeb (speed34/speed34_test.dart = scenario, quiet.patch = speed31 probe fix)
done so far: env ready (Flutter 3.50.1 in /root/sw/flutter, library v44 no index, probe tool from perf/action-probe-btn f1509e686 + quiet patch); worktree /home/user/w = perf/screens-3112 on upstream/dev 7c7efc06c
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed34_test.dart --cpu normal --data real --runs 1 --warm 2 --count-builds --out /root/m/trial-normal.tsv (first build ~20 min)
next: read trial, pick candidates (whole-tab setState in library settings tab initState: 4 async setStates), count tests, fixes
