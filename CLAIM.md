claim: merge8306 fix
time: 2026-12-28T15:55:25Z
worker: 00-W5
instructions: WORKER.md + FIX.md + notes/new28.md (After the merge of #8306, merge8306)
next: merge each listed open PR into upstream/dev 6e2933a3e, analyze + tests
heartbeat: 2026-12-28T16:07:45Z
done so far:
- all 16 PRs fetched (upstream pull/N/head), git merge-tree vs dev 6e2933a3e: 0 text conflicts for all 16
- env: flutter 3.50.1, apt libgtk-3-dev needed for native assets in flutter test
running: per PR in worktree: merge into dev, flutter analyze (whole project), flutter test on tests changed by the PR + tests importing touched lib files; baseline = same union (714 files) on plain dev
re-run: test list = changed tests + 'git grep package:otzaria/<lib file>' in test/ on the merged tree
next: compare per-test results PR vs dev baseline; l10n regen check for 8349 + 8079; VERDICT table
heartbeat: 2026-12-28T16:18:11Z — 8397 OK (analyze 0, 300/300); 8396 analyze 0, 1 failure in plugin_bridge_adapter_test (write-failure test, suspect root env; waiting for dev baseline). l10n regen 8349/8079 identical. Merged 8320 keeps isContentCovered guard.
heartbeat: 2026-12-28T16:37:58Z — 8385 8384 8382 8349 OK so far; running 8320 then the rest; dev baseline at ~7450 tests
heartbeat: 2026-12-28T16:58:02Z — 8320 OK (3385 tests); continuing 8319..
heartbeat: 2026-12-28T17:18:21Z — dev baseline done (7 root-only permission failures); 8319 8318 OK; running 8309 (m-dev) and 8144 (m-base)
heartbeat: 2026-12-28T17:36:54Z — 8144 8309 8079 8308 7417 done; 8307 then 8298 left
done: prbody/merge8306-fix db688cfce at 2026-12-28T17:48:22Z
