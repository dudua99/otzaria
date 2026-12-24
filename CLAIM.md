claim: fix-btn-reader
time: 2026-12-24T09:31:09Z
worker: 99-U8
what: btn-reader perf unit (notes/btn.md + notes/btn-areas.md section btn-reader + notes/round24.md)
instructions: WORKER.md, notes/round24.md, notes/btn.md, notes/btn-areas.md
wip: wip/fix-btn-reader (not yet)
done so far: -
next: setup probe + read code

update 2026-12-24T09:35:31Z:
done so far: probe env + library v44 + flutter 3.50.1 ready in container; scenario integration_test/action_probe/reader_test.dart (local, will be pushed to wip)
next: baseline run normal --count-builds (open text book / font bigger / nikud toggle / next chapter), then find waste by widget type
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_test.dart --cpu normal --runs 2 --count-builds --out base-normal.tsv
heartbeat: 2026-12-24T09:50:32Z (loop)

update 2026-12-24T09:55:42Z:
done so far:
- baseline normal (2 launches, base-normal.tsv): open text book 16,780 widgets built, ui block 54-140 ms; font bigger 2,907; nikud 2,872
- rejected: plugin per-line sync (syncReaderSectionForPlugins) costs <1 ms per action (instrumented)
- finding: on open, ~11 TextBookLoaded emissions after Loaded (divineNames, contentVersion x3, shownCommentators x2, heCategories, links, commentators, activeCommentators, linksLoading); lines built 179 for 38 distinct lines (~4.7x)
next: frame build ms per pass (instr3) -> decide whether merging/avoiding passes is a measurable win; then the 100 ms busy-loop proof on 'font bigger'
heartbeat: 2026-12-24T10:05:34Z (loop)

update 2026-12-24T10:10:45Z:
done so far: + busy-loop proof done (normal, 2 launches each side): font bigger reaction 90->185 ms, block 29->104; control nikud toggle 89->95 / 35->36. wip/fix-btn-reader @db57101 holds scenario, probe diffs, base-normal.tsv, X.tsv
- lead (not implemented): after the first content frame of 'open text book' 3-6 more reader passes = 35-86 ms build on normal (median ~50), gemara ~31 ms
next: weak run W.tsv (running), then write prbody/btn-reader-fix (SCOUT DONE + ledgers) 

done: prbody/btn-reader-fix 1a96e16 (SCOUT DONE, partial: 4 actions + busy-loop proof + lead; FILES.tsv not fully read) 2026-12-24T10:18:20Z
