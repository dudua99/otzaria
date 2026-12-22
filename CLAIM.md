claim fix-4394m
2026-12-22T05:26:24Z worker 99-U1: per FIX.md + notes/4394m.md -> prbody/4394m-fix
instructions: FIX.md + notes/4394m.md + queue line
wip: wip/fix-4394m (none yet)
next: read notes, recheck
2026-12-22T05:29:18Z progress:
wip: wip/fix-4394m 79794952a (branch rebased onto upstream/dev f25feaa3b, selected_text_copy_test resolved to 'רבי $marker יוחנן'; old head 88312a65c)
plan: glue seif tag to next word — markTurSeifTags emits U+00A0 for the space right after </b>; withTurSeifSpaces restores it on copy
next: failing sweep test (300-1200), fix, suites, shots v44
