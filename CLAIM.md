claim qa-rv24b
started: 2026-12-24T04:49:03Z
worker: 99-U7 run 1798087743
what: review open PRs #8114 #8027 #7801 per notes/rv24b.md + rv24a.md
instructions: QA.md + notes/rv24a.md + notes/rv24b.md
wip: wip/qa-rv24b (none yet)
next: fetch PR heads, review diffs
progress 2026-12-24T04:58:11Z:
- 8114 @2b93dba76: diff reviewed, branch tests 75/0 pass, base = compile fail (API change) — looks good, no change planned
- 8027 @f854917a4: reviewed, merge-tree clean; no change planned so far
- 7801 @df7a62054: candidate simplification: orderDefaultCommentatorsForReading duplicates the era list (_eraCategories); splitByEra map is already era-ordered
next: implement 7801 simplification on fix/default-commentators-by-generation-7781, run tests
heartbeat 2026-12-24T05:15:42Z: 7801 simplification pushed 8eeb20362 to fix/default-commentators-by-generation-7781; wide test run (19 files + test/text_book/bloc + test/pdf_book) in progress; next: write prbody/rv24b-qa
done: prbody/rv24b-qa 8f51713ce8afa10f69603cbf4bf8348214f02fbc 2026-12-24T05:22:59Z
