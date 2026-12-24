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
