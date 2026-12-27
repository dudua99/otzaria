claim: fix-load-engine
worker: 00-A
time: 2026-12-27T10:02:03Z
will: load-engine perf per notes/load27.md (new search engine at launch/rest/search tab open; LOADS.tsv; best 1-2 fixes)
instructions: WORKER.md + FIX.md + notes/load27.md + notes/round24.md
wip: wip/fix-load-engine (none yet)
next: read notes, build ledger

heartbeat: 10:35Z
done so far:
- worktree on upstream/dev e34af2750, flutter 3.50.1, v44 in ~/.cache/otzaria-real-library (fetch.sh from perf/action-probe-btn)
- flutter test needs: apt libgtk-3-dev (super_native_extensions rust build) + rustup 1.99.0
- dev baseline: library_index_life_test +41 -2 on this machine
next: probe test (flutter test, real v44 read-only, empty index) for SeforimBackend open phases + hasUnindexedBooks at launch

heartbeat: 10:11Z
wip: wip/fix-load-engine 197b4636e (probe/ = probe test + AOT lexicon bench + dev log)
findings:
- cold open of the engine on v44 (JIT test): 1,240 ms; lexicons 870, bookOrder 894 (parallel), checkIndex 36, openIndex 37
- AOT bench: AcronymLexicon.parse 340 ms + TranslationLexicon.parse 50 ms, RSS +65 MB, at EVERY launch (SeforimBackend._openNow -> _loadLexicons)
- only used by advanced word options 'ראשי תיבות' / 'תרגום ארמי' (seforim_search_engine_operations.dart:122-123)
next: load lexicons on demand for requests with those options (gate before _scoped/_counts/prime), count test, measure

heartbeat: 10:19Z
branch: perf/search-lexicons-on-demand-load-engine @ 144763258 (2 commits on upstream/dev e34af2750; pushed)
done so far:
- fix: SeforimBackend.lexiconsFor(request) loads acronyms/translations only for requests with those word options; open keeps only the magic dictionary
- test search_lexicons_on_demand_test: dev -2 (TranslationLexicon loaded at open), branch +2
- cold open probe v44 (JIT, 6 alternating runs): dev ~1,134 ms -> branch ~966 ms; lexicons phase 755 -> 5 ms
- AOT bench lexicon parse: normal 390 ms CPU, slow core ~1.2 s, RSS +65 MB peak (probe/ in wip)
running: /root/probe/suite.sh w|base (158 related files, flutter test -j 1)
next: suite counts, analyze/format/ui_lint, merge-tree vs open PRs, LOADS.tsv, prbody/load-engine-fix

heartbeat: 
heartbeat: 10:27Z suites still running (w +2776 -3, base +2726 -3 at 8.5 min); LOADS.tsv + BODY draft local

done: prbody/load-engine-fix 6c9b016 (READY; branch perf/search-lexicons-on-demand-load-engine @ 144763258)
