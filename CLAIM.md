claim: fix-perf30-joinB
started: 2026-12-30T11:30:25Z
worker: 99-U8
instructions: WORKER.md + notes/pal30.md section perf30-joinB + notes/round29.md perf29 rules + FIX.md
wip: wip/fix-perf30-joinB (not yet)
next: build perf/reader-rebuilds-3012 from upstream/dev, cherry-pick load-hidden3 (5) + load-settings (4)
wip: wip/fix-perf30-joinB 934cad95d
done so far (2026-12-30T11:32:50Z):
- branch perf/reader-rebuilds-3012 on upstream/dev fef4b6567 (#8320 merged; #8306 content in dev = isContentCovered)
- 5 commits load-hidden3 clean; load-settings taken from the on-8306 variant (dev has isContentCovered); 1 conflict in didChangeDependencies resolved (keep tickerMode block + WorkspaceScope.of without listen)
next: pub get, analyze, tests fail-on-dev/pass, related suites, measurements
