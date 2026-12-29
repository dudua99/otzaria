claim: fix-perf29-new
started: 2026-12-29T14:02:41Z
worker: U9 (99-U9)
instructions: WORKER.md + notes/round29.md (perf29 rules, perf29-new) + notes/round24.md + notes/btn.md 7-12
plan: review every lib-touching first-parent merge on upstream/dev since 27.12, find work that runs for nothing, count tests + fix
wip: wip/fix-perf29-new (not yet)
next: setup flutter, list PRs
heartbeat: 2026-12-29T14:07:10Z
done so far:
- flutter 3.50.1 at /root/sdk/flutter, pub get OK on upstream/dev 26b643ca2
- 42 first-parent merges since 27.12 listed; reviewing lib diffs (side panels 5acf9a271, #8282, #8364, find-ref PRs)
next: pick candidates, write count tests
