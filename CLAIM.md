claim: fix-8165b
worker: 00-W7
start: 2026-12-26T20:46:16Z
instructions: FIX.md + notes/8165b.md
plan: reduce gap between segments in commentator hover preview
wip: wip/fix-8165b d33cf2574
done so far:
- failing test (gap 24 == spaceLG) commit 1; fix spaceLG->spaceMD commit 2 d33cf2574, pushed fix/commentator-preview-gap-8165
- related tests 13 files: branch +422 / base +421 all pass; analyze/format/ui_lint clean; no conflicts with 35 open PRs
next: real-app shots per notes/linuxshots/SHOTS.md -> qa-shots/8165b-real, then prbody/8165b-fix
heartbeat: 2026-12-26T21:05:27Z
progress 2026-12-26T21:07:39Z: shots env = /root/w8165 (upstream/dev 29ee380c6 + probe files from perf/action-probe-btn, untracked), library v41 in ~/.cache/otzaria-real-library/v41, scenario integration_test/action_probe/shots8165b_test.dart (= prbody/shots-8165-fix:shots8165_test.dart + gap log). Running: SHOTS_PHASE=before tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/shots8165b_test.dart --release v41 --runs 1 --warm 0 --out /root/ap/before.tsv (first profile build 15-25 min)
next: before shot, then cherry-pick d33cf2574 into /root/w8165, after shot, qa-shots/8165b-real, prbody/8165b-fix
done: prbody/8165b-fix a977a88 (fix/commentator-preview-gap-8165 @ d33cf2574, shots qa-shots/8165b-real @ d4d7ecfce) 2026-12-26T21:22:48Z
