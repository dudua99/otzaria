# btn-readerA2 — the rest of area readerA (24.12, coordinator)

btn-readerA measured 7 of 210 handler rows and read 2 of 47 files: `git show origin/prbody/btn-readerA-fix:FILES.tsv` / ACTIONS.tsv, scenario readera_test.dart. Continue from the first
"no" row (lib/book_common/range_edit/text_range_edit.dart). Its fix (exitSelectionMode) is done: build and measure WITH perf/reader-click-btn-readerA merged, otherwise every
click shows the old rebuild. Rules: notes/btn.md 0, 8, 9, 11. Read for the known patterns first (section 8), measure only what looks costly; actions a user does often come first:
copy, highlight, note on a line, dictionary, commentator menu, next/previous section, font size, page up/down.
Win rule: ≥20% AND ≥20 ms on weak, or a proven needless rebuild/DB read removed by a very small change. Result prbody/btn-readerA2-fix, branch `perf/<topic>-btn-readerA2`.


## HANDOVER 24.12 20:15 (the previous worker was stopped at 17:00Z by the usage limit; its container is gone, only what is pushed exists). Start here, do not start over.
The full progress log is claim-old/fix-btn-readerA2-2412-3:CLAIM.md. NEW RULE for every unit: push the probe scenario, the measuring script and each finished TSV to wip BEFORE the next long run (two units lost two hours of measurements tonight).
It ran for 12 minutes only: wip/fix-btn-readerA2 @ 8d003417a has a first a2_test.dart (probe scenario). No numbers yet.

## HANDOVER 24.12 22:45 (run 2, 99-U7, stopped by its 3 h limit; log claim-old/fix-btn-readerA2-2412-4:CLAIM.md)
wip/fix-btn-readerA2 @ 541ffc43e: a2_test.dart + NOTES.md section 99-U7. Normal, 1 launch: next chapter 4,571 rebuilds, previous chapter 2,658, context menu 2,348; next/previous section fail in the scenario (Bad state: No element).
readerA + reader2 + reader3 are now one PR (#8205, perf/reader-rebuilds-btn-reader3-qa @ 844c5bac1): measure on upstream/dev MERGED with it. next/previous chapter belong to btn-nav4 (claimed): leave them out.
Next: fix the section actions in a2_test.dart; what the 2,348 rebuilds of a right click are (on #8205 it is already 2,047 / 0 lines); weak run; continue the ledgers from lib/book_common/range_edit/text_range_edit.dart.
