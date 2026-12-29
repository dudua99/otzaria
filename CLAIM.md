claim: fix-8405 by worker 00-E at 2026-12-29T05:47:26Z
instructions: FIX.md + notes/new29b.md section 8405 (+ notes/new29.md top)
what: in-book search shows only first 1000 results; reproduce on v44, find why 1000, smallest design (lazy pages / window around position)

heartbeat 2026-12-29T05:54:39Z
done so far:
- root: engine in-book request (catalogue order = line order) limit kInBookEngineFetchLimit=1001, display cap kInBookResultsShown=1000 (lib/search/in_book_search_settings.dart:344, 308e1f6aa/defe0c888); local worker cap _maxSearchResults=1000 (section_search_utils.dart:20, mosh-dvd a0efa8f1f 2026-02-07)
- v44 db from release v44-20261218123905 (seforim-schema7.db.zst.part-000/001) -> /root/eng99lib/library/seforim.db; Beit Yosef = book id 3900, 38714 lines
- building index with wip/fix-load-newsearch test/nsprobe/build_index_test.dart (needs apt libgtk-3-dev clang cmake ninja-build)
next: measure engine time/memory for all hits of "רשב\"א" in Beit Yosef (limit 0 vs 1001), then decide: all hits vs window around position

heartbeat 2026-12-29T06:13:29Z
- design: window of 1000 around the open line (searchBookAroundLine in in_book_search_settings.dart); "all hits" rejected: 8339 hits = ~1.07s vs 140ms (v44, Beit Yosef "כתב")
- branch fix/in-book-search-beyond-1000-8405 pushed (test 561cae817 + fix); real engine check around.tsv (this branch)
next: regression tests branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, real shots (count text changes), BODY/VERDICT

heartbeat 2026-12-29T06:26:00Z
- tests: branch 614 pass / base 611 pass (+ missing new file), same 36 files; analyze/format/ui_lint clean; merge-tree: no new conflicts (PRs 7939, 8046, 8156 touch the files; 8046/8156 conflict in docs same as on dev)
- real shots running: harness integration_test/shots_8405_test.dart (untracked, copy in /tmp/w), env /tmp/w/env.sh (from wip/fix-shots-8278), Beit Yosef line 31021 query הרשב"א
- note: stray branch wip/fix-8405-branch (same commits as fix branch) could not be deleted (403)
next: AFTER shots, qa-shots/8405-real, prbody/8405-fix
