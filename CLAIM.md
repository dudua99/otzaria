claim: qa-7883t
time: 2026-12-24T00:16:43Z
worker: 99-U8
instructions: QA.md + notes/7883t.md
next: read notes, setup
heartbeat: 2026-12-24T00:19:20Z
done so far:
- point 1 by code reading: no Loaded list misses an installed plugin (SqliteException keeps old list; reopen checks table; upgrade/overwrite = INSERT OR REPLACE atomic; safe mode keeps savedEnabled; seed adds only); only a really new/empty plugins DB (wiped #2610 / fallback) prunes, recoverable from backup
next: flutter pub get, run 7883s tests + own tests
