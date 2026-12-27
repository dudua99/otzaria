claim: eng99 by worker 00-W3
time: 2026-12-27T10:00Z
instructions: QUEUE.md line eng99 (scout, no code change) + FIX.md setup
wip: wip/eng99 (to be created: scripts + results TSV)
done so far:
- library v44: github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-000/001 (decompress with python zstandard; zstd not installed)
- flutter 3.50.1 from storage.googleapis.com
next: flutter pub get on upstream/dev e34af2750, write a dart probe that builds an otzaria_search index for the report books and runs the report queries via app repositories
heartbeat: 2026-12-27T09:58:05Z
