claim: qa-btn-search2
time: 2026-12-24T14:36:23Z
worker: 99-U7 (run started 14:35Z; NOT the run that wrote btn-search2-fix, that run ended 14:29Z)
instructions: WORKER.md + QA.md + notes/btn-search2-qa.md + notes/btn.md section 0 + notes/round24.md
wip: wip/qa-btn-search2 (none yet)
next: setup env, fetch perf/in-book-search-scan-btn-search2 @4f51d466c, read diff
heartbeat: 2026-12-24T14:40:36Z
done so far:
- env in this container: flutter 3.50.1 /root/flutter; worktrees /root/qa (branch 4f51d466c), /root/base (upstream/dev 6e4af49ce); v44 DB /root/db/seforim.db; cargo build of engine 7.6.2 running
- read diff + engine literal_charwise_pattern/build_literal_pattern + Dart literal_search_pattern: narrowing proof holds on reading
- btn-nav QA not finished yet (claim/qa-btn-nav live) -> QA this branch alone (notes item 1)
next: own harness: production path (buildLiteralPattern+inBookNarrowKey) narrowed vs full, >=300 words x every prefix, >=60 books + personal-like books + special cases
heartbeat: 2026-12-24T14:53:45Z
wip: wip/qa-btn-search2 9cca8ce70 (QA commit on top of 4f51d466c: lastScannedLines counter removed from lib, tests prove narrowing by a witness pattern)
done so far:
- equality (own harness test/zz_local/qa_narrow_test.dart, production key path): 64 v44 books (40 plain + 22 nikud/teamim + בית יוסף + מיקרופדיה, none from the author's sample) + 3 personal-like books (html, invisibles, gershayim, maqaf, holy names, final letters mid-word, exactly 1000 / 1001 results): 312 words from the books (+ letters-only forms + specials) x every prefix, type/delete/retype = 6,446 requests, 0 diffs
- running: qa_host_test.dart (real searchInContent: two books in turns, paste, range changes, cancel, reloaded content)
- probe: env + library ready (/root/probe, scenario integration_test/action_probe/qa_search2_test.dart, uncommitted), smoke run building
next: probe dev vs branch normal x5, weak x3; suites; analyze/format/ui_lint; merge-tree vs #8046 #7939 #8120 #7528; BODY/VERDICT
heartbeat: 2026-12-24T15:00:17Z
done so far:
- host path equality (searchInContent real isolate: two books in turns, paste, range alternation, cancel between keys, reloaded content): 2,491 requests, 0 diffs
- btn-nav QA READY (fbe043e73) -> combined branch perf/in-book-search-btn-search2-qa @ e637352af = upstream/dev 6e4af49ce + 5 btn-nav commits + 4 search2 commits + QA commit 9cca8ce70 (cherry-pick, clean); also pushed 9cca8ce70 on perf/in-book-search-scan-btn-search2
- merge-tree clean vs dev, #8046 #7939 #8120 #7528, btn-nav; format/analyze clean; ui_lint --check ok
- running: suite branch (-j1, /root/suite_branch.log), probe builds comb/dev (/root/probe_build2.sh)
next: probe dev vs comb normal x5 (alternating), weak x3; suites comb + dev; BODY (one text with btn-nav) + VERDICT
heartbeat: 2026-12-24T15:09:13Z
running (long, ~2h): /root/probe_run.sh = probe dev 6e4af49ce vs comb e637352af alternating, normal x5 (taskset 0,1, warm 2) then weak x3 (warm 1), scenario qa_search2_test.dart (open pane, first search פרוזבול in בית יוסף, keys 2..7); suites comb/dev -j2 pinned to cores 2,3 (/root/suite_comb.log /root/suite_base.log)
heartbeat: 2026-12-24T15:24:16Z (loop)
heartbeat: 2026-12-24T15:39:19Z (loop)
heartbeat: 2026-12-24T15:54:21Z (loop)
heartbeat: 2026-12-24T16:07:46Z probe normal 3/5 per side done (/root/ap/normal_{dev,comb}_N.tsv); weak (5 actions, 3 per side) chained after; suites comb/base running
heartbeat: 2026-12-24T16:09:24Z (loop)
heartbeat: 2026-12-24T16:24:27Z (loop)
heartbeat: 2026-12-24T16:39:29Z (loop)
heartbeat: 2026-12-24T16:54:31Z (loop)
