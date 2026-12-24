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
