claim fix-lib146
time: 2026-12-23T09:25:19Z
worker: U10
instructions: notes/olib23.md section lib146 + notes/in/SeforimLibrary_146.md
wip: none yet
next: read issue, clone SeforimLibrary
heartbeat: 2026-12-23T09:26:55Z
done so far: confirmed still needed: ForDB fordb-sha256-6d0ffc63 has row 'אברהם דיוויס,רבי אברהם דיוויס' and 5 books in book_info.csv with that author. Design: '-' target = no author in book metadata/author table; body author line kept (coordinate invariant of SefariaBookPayloadReader).
next: tests in SefariaAuthorCanonicalNamesTest + SefariaCanonicalAuthorImportTest, then fix in SefariaAuthorCanonicalNames/SefariaBookPayloadReader/SefariaCorpusIndex
done: prbody/lib146-fix 186303d READY (SeforimLibrary patch) 2026-12-23T09:44:25Z
