claim: fix-7948z
started: 2026-12-22T17:56:32Z
worker: 99-U9
instructions: FIX.md + notes/DIG22.md + notes/in/7948.md
next: read thread, reproduce category count jump
heartbeat: 2026-12-22T18:00:30Z
done so far:
- read thread + prbody/7948-fix (older NOT READY: needs report + maintainer decision on part 1)
- code read: tree counts = stream bookCounts (scope==search) or countByBook; external plugin summary adds BOOK counts into the same tree map (full_text_facet_filtering.dart ~330)
next: real-engine test: compare tree count before click vs narrowed search total (truncated single-word, grouping, external summary)
done: prbody/7948z-fix a18edf7aa (2026-12-22T18:07:48Z) NOT READY needs report; wip/fix-7948z 030f370aa
