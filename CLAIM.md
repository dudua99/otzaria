claim fix-8327
time: 2026-12-27T11:52:39Z
worker: 00-W1
will: QUEUE row 8327 per FIX.md
instructions: FIX.md + QUEUE row 8327
wip: wip/fix-8327 (none yet)
done so far: -
next: read issue, reproduce
heartbeat: 2026-12-27T11:57:47Z
wip: wip/fix-8327 (test commit soon)
instructions: FIX.md + QUEUE row 8327
done so far:
- issue read (search API): side-pane heading search, "כא, ב"; only toc_navigator_screen uses filterTocEntriesForSearch
- v44 data: Shulchan Aruch / Mishnah Berurah TOC has ONE level (סימן only; seif is only in line heRef/line_ref), many Torah commentaries have פרק > פסוק
- design: comma-separated query -> last part whole-word on the entry, earlier parts whole-word on ancestors top-down; no-comma queries unchanged
next: failing test in test/text_book/toc_filter_test.dart (group issue #8327), then fix in toc_filter.dart
