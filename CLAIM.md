claim fix-re8014
time: 2026-12-25T07:41:14Z
worker: 00-W3
what: re8014 per QUEUE.md row
instructions: FIX.md + notes for re8014
wip: wip/re8014 (not yet)
done so far:
- read notes/re8014.md; issue #7955 still open (search API); old branch origin fix/find-ref-numeral-location-7955 @ bf1a9a6ac
- Y-PLONI closure (25.12 00:57Z) lists 2 problems: (1) _singlePlace proves uniqueness from already-filtered results (hierarchical search stops at first match, one line per book, AltToc unchecked) - e.g. עץ חיים שער א / פרק א; (2) 'added' counted before cut -> promoting an in-list location can push out a title match (20 title matches + AltToc target fixture)
next: read find_ref_repository on dev; judge whether a full-TOC uniqueness proof + post-ranking prepend is feasible small; else NOT READY
heartbeat: 2026-12-25T07:42:48Z
