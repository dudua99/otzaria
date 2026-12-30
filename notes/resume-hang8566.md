claim hang8566
time: 2026-12-30T21:31:36Z
worker: 99-U9
instructions: FIX.md + notes/pal30.md section hang8566
next: read notes, reproduce
wip: none yet (investigation)
done so far:
- Linux real-app build env ready in this container; library v41; real app is building the NEW-engine index (8,270 books, ~22 min) via a local harness.
- candidates read: otzaria_search otzaria_text.dart _plainTerms (List.contains dedupe, quadratic in fuzzy term count), buildDisplayHighlightFromTerms (pattern cap 12,000 chars/word).
next: fuzzy 6-word search harness in the real app, find the long frame (CPU profile / stage timers), then fix + replay test.
heartbeat: 2026-12-30T21:37:39Z
interrupted: usage limit of the account at 21:39Z 30.12 (reset 21:40Z). Continue from next:
