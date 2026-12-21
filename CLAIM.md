claim: fix-7977 by worker 99-U8 at 2026-12-21T18:00:01Z
heartbeat: 2026-12-21T18:05:33Z
instructions: FIX.md + notes/7977.md + notes/in/7977.md
wip: wip/fix-7977 (not yet)
done so far:
- branch fix/in-book-search-word-options-7977 from upstream/dev a1ec75174 (local)
- code: engine path fallback (6b64a9ae4, #4135) runs literal whole-word scan (_scanContent) that ignores word options, while highlight uses word-option pattern (index FST / query-shape fallback) → highlight shows prefixed/suffixed variants, list empty
next: download v41 DB (/root/lib41), check "עירוי" occurrences in תורת הבית הארוך (standalone vs prefixed), then failing widget test + fix
