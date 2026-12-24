claim: qa-7883t
time: 2026-12-24T00:16:43Z
worker: 99-U8
instructions: QA.md + notes/7883t.md
next: read notes, setup
heartbeat: 2026-12-24T00:19:20Z
done so far:
- point 1 by code reading: no Loaded list misses an installed plugin (SqliteException keeps old list; reopen checks table; upgrade/overwrite = INSERT OR REPLACE atomic; safe mode keeps savedEnabled; seed adds only); only a really new/empty plugins DB (wiped #2610 / fallback) prunes, recoverable from backup
next: flutter pub get, run 7883s tests + own tests
heartbeat: 2026-12-24T00:26:27Z
done so far:
- 89/89 branch tests pass (7 files)
- own test test/tools/plugin_tabs_partial_list_test.dart (5: safe mode, sqlite reload fail, dev plugin missing folder, real disable control, two windows no loop) passes on branch; local only so far
next: run on 5e3b3bbf1 + dev worktrees
heartbeat: 2026-12-24T00:43:57Z
done so far:
- own tests: 3 behaviour tests fail on 5e3b3bbf1 and dev, pass on branch; 3 partial-list guards pass on all
- format/analyze clean (1 info unused import in my test, to fix), ui_lint rc 0, merge-tree clean vs dev cb4bcf7d7 + 46 open PRs (4 conflicts pre-exist vs dev, no extra files)
- suites running: test/tools tabs workspaces plugins navigation core/windowing settings/panels on branch + base (logs /tmp/suite_*.log, cmd: flutter test -j 2 --no-pub -r expanded <dirs>)
next: counts, commit my test, real Linux app round, prbody
heartbeat: 2026-12-24T00:52:57Z
done so far:
- pushed QA test commit ce1425b0a to fix/close-disabled-plugin-tabs-7883 (ff from 5c7ca496e)
- suites: branch 9602/38skip/2fail (root perms, fail on dev too); dev+branch tests 9572/38/25
- real-app env ready (/tmp/w), harness phases setup|safemode|disable|restart; first build running (~20 min)
next: run 4 phases, push qa-shots/7883t-real + prbody/7883t-qa
heartbeat: 2026-12-24T01:13:10Z real app: setup phase OK; running safemode/disable/restart
done: prbody/7883t-qa 57e8ff8bc6a66ad846e4c124b0b12042ff867f12 (READY; branch ce1425b0a; shots qa-shots/7883t-real 8d2058c99) 2026-12-24T01:19:04Z
