claim: qa-load-engine
time: 2026-12-27T10:36:44Z
worker: 00-D
plan: independent QA of prbody/load-engine-fix (perf/search-lexicons-on-demand-load-engine @ 144763258) per QA.md + notes/load27.md
instructions: QA.md + notes/load27.md
progress 2026-12-27T10:45:41Z:
done so far:
- fail-on-base: new test on upstream/dev e34af2750 = +0 -2, on branch 144763258 = +2
- reviewed readers of translations/acronyms: only options() (ops:122-123); all 4 entries (_hits, _counts, primeReaderHighlightPattern, preparePdfWordHighlightPattern) await lexiconsFor; smartOptions has no word options; engine uses lexicons only when the word option is on (otzaria_query.dart 391-397, 563, 693)
running: flutter test -j 1 test/search on branch (/home/user/otzaria) and base (/home/user/base), logs /tmp/s-*.log
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, prbody/load-engine-qa
done: prbody/load-engine-qa 7e432a2 (READY, no commits pushed to the branch) 2026-12-27T11:01:49Z
