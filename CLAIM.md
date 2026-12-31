claim: fix-speed32b by worker 00-B at 2026-12-31T15:13:13Z
instructions: WORKER.md + notes/dec31.md (section of speed32b) + notes/round29.md rules
wip: wip/fix-speed32b (none yet)
done so far: claimed
next: read the rules, build the scenario

progress 2026-12-31T15:28:03Z:
wip: wip/fix-speed32b c814340ee (branch perf/personal-3112 on upstream/dev 7c7efc06c; harness test/zz_local/personal_scale_test.dart local, copy in wip later)
done so far:
- harness (real isolates, temp user-state db): history 5000 rows: load 169 ms, one write 290 ms total, of it 88 ms sync on UI isolate (decode+fromJson+toJson of all rows); bookmarks 2000 delete 104 ms
- win A: HistoryBloc._updateAndSaveHistory -> new mutateInWorker (whole decode/apply/encode in write isolate, snapshots sent as JSON text). count test test/history/history_write_in_worker_test.dart (entriesOnUiIsolate 3000 -> 0)
next: confirm count test fails on dev (worktree ../base), measure after, history/bookmarks/workspaces tests branch vs base, then notes (5000) + workspaces (30) screens

takeover: 2026-12-31T16:59:19Z from af40d81e000998c85818ea8de3a504c4b9e33eff by worker 00-G
next: continue from "next" above

progress 2026-12-31T17:06:33Z (00-G):
wip: wip/fix-speed32b c814340ee
done so far:
- count test fails on dev 7c7efc06c (Actual 3000, expected 0)
next: branch passes count test; history/bookmarks/workspaces/backup tests branch vs base; measure after with personal_scale harness (rebuild if not in wip)

progress 2026-12-31T17:15:16Z (00-G):
wip: wip/fix-speed32b 5b370108f (last commit = harness test/zz_local/personal_scale_test.dart, NOT for the final branch)
done so far:
- measured history write 5000 rows, 3x6 runs: dev total 284-407ms maxUiGap 111-215ms; branch total 214-305ms maxUiGap 11-35ms
- 12 test fakes override mutate -> bloc bypassed them (12 failures); fixed: fakes route mutateInWorker -> mutate (9b99ef303) + format commit of a dev-unformatted file (2df09d20b)
next: related tests branch vs base (/tmp list: history bookmarks core/user_state workspaces backup app_scope find_ref utils plugins/bridge/plugin_bridge_reader_tools_api_test), then build final branch perf/personal-3112 = 5ca4ffc7d + (c814340ee+9b99ef303 squashed) + 2df09d20b

progress 2026-12-31T17:31:44Z (00-G):
wip: wip/fix-speed32b 8d39396b1
done so far:
- found: worker path returned JSON copies of the tab snapshots -> state lost object identity + live Book (category). Fixed: mutateInWorker<R> returns (next, sources); bloc puts the original snapshot objects back. Test fakes use test/helpers/inline_worker_mutation.dart mixin; 9 assertions in 2 history tests compare toJson (a real store keeps no identity). test/history 196/196 pass.
- re-measured 3x6: total 239-337ms, maxUiGap 10-26ms (dev 111-215ms)
next: full related run (137 files) branch vs base; then final branch + prbody

progress 2026-12-31T17:53:52Z (00-G):
done so far:
- final branch perf/personal-3112 @ 1b1d44af2 (535b8ed29 count test, eb4d90bcf format of a dev file, 1b1d44af2 fix); tree == wip 8d39396b1 minus test/zz_local
- format clean, flutter analyze whole project clean, ui_lint exit 0, merge-tree clean vs 3 open PRs sharing a file (8595 8156 8046)
next: full related run alone on branch (/tmp/w/branch2.log, running), then prbody/speed32b-fix (BODY, VERDICT, TABLE.tsv)

done: prbody/speed32b-fix 8147c24 (branch perf/personal-3112 @ 1b1d44af2) 2026-12-31T18:12:54Z 00-G
