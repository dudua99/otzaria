claim: qa-load-launch
time: 2026-12-27T06:58:23Z
worker: 00-D
what: independent QA of prbody/load-launch-fix (perf/shamor-zachor-reader-ids-load-launch @ 6d4f99224) per QA.md + notes/load27.md + notes/round24.md
instructions: QA.md + notes/load27.md + notes/round24.md + notes/btn.md section 0

heartbeat: 2026-12-27T07:01:26Z
wip: wip/qa-load-launch 38f6aedd3
done so far:
- regression found: after a DB swap (library update reopen) containsBook -> null and the reader button flips to "add" for tracked books; dev reloads the tree (_hasRequestedData). Test fails on 6d4f99224, equivalent passes on dev. Fixed in 38f6aedd3 (reload ids in _onRepositoryChanged when requested).
- PDF keys negative, official ids positive: no id collision difference.
next: related tests (50 files from /tmp grep of importers + test/shamor_zachor) branch vs base, analyze/format/ui_lint, merge-tree, push to perf/shamor-zachor-reader-ids-load-launch, prbody/load-launch-qa

done: prbody/load-launch-qa 72692d8 (branch perf/shamor-zachor-reader-ids-load-launch @ 38f6aedd3) 2026-12-27T07:11:07Z
