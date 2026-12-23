claim: fix-lib2199
time: 2026-12-23T10:53:16Z
worker: 99-U1
what: otzaria-library#2199 קונטרס ההתפעלות from Sefaria (notes/olib23.md lib2199)
instructions: WORKER.md + FIX.md + notes/olib23.md (general + lib2199)
wip: wip/fix-lib2199 (none yet)
next: read notes, investigate
wip: none (research item)
done so far:
- import code read (from_export/export.py: only json/<title>/Hebrew/merged.json; author white list check)
- books_metadata.json last regenerated 2025-11-21 (51876150)
next: downloading index/texts from storage.googleapis.com/sefaria-mongo-backup/dump_small.tar.gz to check the book's Hebrew version + date
heartbeat: 2026-12-23T10:55:11Z
done so far:
- book is in SefariaExport release 2026-12-17_17-12-50085246524-1 (titles.json), which DB v44 was built from; Sefaria index created 2025-04-28, he version 'The Neirot Foundation, 2024' license unknown
- otzaria-library from_export scripts/books_metadata.json are stale (newest book 2024-12-22) and not the live path; live path = SeforimLibrary generator/sefariasqlite
next: download v44 seforim-schema7.db.zst parts, check book table; read SefariaDirectImporter filters
heartbeat: 2026-12-23T11:03:49Z
done: prbody/lib2199-fix 397d82f86078381280c76d1257b771962426ec3f (NOT READY: already in DB v44 book 420)
time: 2026-12-23T11:09:56Z
