claim qa-7441
started: 2026-12-18T14:36:02Z (worker 00-D)
what: independent QA per QA.md of prbody/7441-fix, branch fix/filter-tree-keep-at-scopes-7441 @ b190be0bd
instructions: QA.md + notes/7441 (none)
next: setup flutter, reproduce on dev
heartbeat: 2026-12-18T14:46:12Z
done so far:
- repro test fails on dev 6ad (0 widgets רשב"א), passes on branch b190be0bd
- diff reviewed: expand-all/collapse-all consistent
next: related suites test/search test/semantic_search on branch (/home/user/otzaria) and base (../base), then analyze/format/ui_lint/merge-tree
