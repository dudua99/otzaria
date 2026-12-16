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
