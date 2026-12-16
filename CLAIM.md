claim fix-7338d by worker 00-B
started: 2026-12-16T18:13:36Z
instructions: FIX.md + notes/7338d.md
wip: wip/fix-7338d (none yet)
next: setup flutter, read notes/in/7338.md, PR #7521/#7522
2026-12-16T18:20:01Z progress:
done so far:
- flutter 3.50.1 in ~/flutter, branch fix/plugin-db-read-failure-7338d from upstream/dev 5275ee458
- finding: bloc _onLoadPlugins already emits PluginSystemError + raw snack on SqliteException; no errors.txt line; refresh failure wipes loaded list; PluginSystemDatabase keeps the dead main handle (_database) forever
next: failing tests (bloc: friendly message + one errors.txt line per code + keep list on refresh failure; db: drop main connection after SqliteException), then fix
2026-12-16T18:31:48Z progress:
wip: wip/fix-7338d 5caa36615
done so far:
- e053822c4 failing tests (4 fail on base, verified); 28e4ea6ed fix (db: drop main conn + 1 errors.txt line per code; bloc: friendly msg + retry snack, keep loaded list; install/uninstall same msg); 5caa36615 tools panel inline message+retry (+widget test)
- new tests pass (5 + panel 45/45)
next: related suites branch vs base (test/plugins test/settings/panels), analyze/format/ui_lint, merge-tree vs open PRs, real shots of settings panel error state, prbody
2026-12-16T18:42:58Z progress: suites running (bash /tmp/run_suites.sh); real shots env ready (/root/shots: env.sh run.sh prep.sh shots_7338_test.dart; corrupt plugins_host page 2); BEFORE run started in /home/user/shotswt
heartbeat: 2026-12-16T18:47:11Z (loop; suites: bash /tmp/run_suites.sh)
2026-12-16T19:00:36Z done: prbody/7338d-fix 439a0b4e40f426f473d5c8e5071d0c35007dcf5f (branch fix/plugin-db-read-failure-7338d @ 5caa36615, shots qa-shots/7338-real f6e85eda2)
