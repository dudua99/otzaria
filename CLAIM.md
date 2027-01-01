claim: fix-notemove0101
time: 2027-01-01T05:33:39Z
worker: 00-B
instructions: FIX.md + notes/jan01.md section notemove0101 + prbody/fresh0101b-qa VERDICT
plan: decide from the code what the user sees when the book file is missing; test from wip/freshb-4; branch fix/note-move-missing-book
wip: wip/fix-notemove0101 4802a6418
decision: refuse (same StateError bookTextUnavailable) when book.missing != null in _bookForPlace; a blind move drops evidence + title (probe), overwriting the location #8335 keeps while unavailable
next: related tests branch vs base (same list as noteedge0101), analyze, merge-tree, prbody
heartbeat: 2027-01-01T05:35:39Z
done: prbody/notemove0101-fix c14fea6a6 (branch fix/note-move-missing-book @ 5c008647b)
2027-01-01T05:48:09Z
