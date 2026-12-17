claim: fix-7735b
worker: 00-D
start: 2026-12-17T23:01:03Z
instructions: FIX.md + notes/7735.md "ROUND 2" + prbody/7735-qa
wip: wip/fix-7735b (none yet)
next: design pressed state from requested mode; failing test
2026-12-17T23:04:48Z progress: wip/fix-7735b 5d9ff6a59. Design: IndexingState.isEconomy = repository.requestsEconomyIndexing (saved explicit mode, automatic -> engine); new IndexingResourceModeChanged re-emits (sent by SettingsBloc listener); engine switch unchanged (boundary). Tests: bloc group + listener test; "ריצה שמתחילה" fails on dev behaviorally.
next: suite test/indexing etc branch vs base, ui_lint, merge-tree vs open PRs, measure engine switch, build final branch fix/economy-indexing-pressed-7735 (2 clean commits), prbody/7735b-fix
2026-12-17T23:07:10Z progress: final branch built locally fix/economy-indexing-pressed-7735 (ecd0f55e5 test, d638a9ea5 fix) — not pushed yet; ui_lint ok; no new conflicts vs 67 open PRs. Running suites (bash /tmp/q/suite.sh: test/indexing test/work_status test/settings/engine + 67 importers, branch then base) and an engine bench (rust example economy_switch_bench over 400k real lines from v43). next: counts, push branch, prbody/7735b-fix
2026-12-17T23:29:32Z done: prbody/7735b-fix a001cd243 (READY, branch fix/economy-indexing-pressed-7735 @ d638a9ea5)
