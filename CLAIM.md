claim fix-8052i
started: 2026-12-23T13:02:11Z
worker: 99-U8
instructions: FIX.md + notes/new2312c.md section 8052i + notes/in/8052.md
done so far:
- claimed
next: read notes, reproduce
heartbeat: 2026-12-23T13:04:02Z
wip: wip/fix-8052i eff85a22c
done so far:
- PROVEN on dev with real engine: dropOrphanedIndexEntries never drops id:/ext: keys (test orphan_official_index_entries_native_test: dropped 0, expected 2)
- fix in indexing_repository.dropOrphanedIndexEntries (guard: catalogue has id: keys)
next: related tests branch+base, analyze, BODY
done: prbody/8052i-fix a7dc14a branch fix/orphan-index-documents-8052 01140fbf0 at 2026-12-23T13:42:10Z
