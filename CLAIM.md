claim: 2026-12-31T08:13:16Z worker 00-B
item: inbook8440b scout (notes/pal30.md section new30d)
instructions: FIX.md + notes/pal30.md new30d inbook8440b + prbody/all8440-fix
plan: check whether in-book search via the engine (grammatical prefixes) returns 0 in the real app because of empty facets
next: read all8440 harness, reproduce in real code path
heartbeat: 2026-12-31T08:19:45Z
done so far: code read: real panel sends facets=[] + lineRanges=[BookLineRange(filePath: BookIdentity.indexedFilePath(book))]; engine _scoped resolves the book via _bookIdOf (only 'id:N' or user index keys). Harness book keys were 'id:N'.
next: real-engine test (SeforimTestLibrary) of searchBookWithEngine with bookRange + prefix options; then real library check if needed
done: prbody/inbook8440b-fix e7a3867be (NOT READY: harness only, no app bug; wip/fix-inbook8440b a2dcdb384)
