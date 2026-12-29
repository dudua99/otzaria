claimed: 2026-12-29T05:08:39Z by worker 00-C
will do: fix 8424 per FIX.md + notes/new29.md section 8424
instructions: /tmp/FIX.md + notes/new29.md
done so far:
- env: flutter 3.50.1 in ~/flutter, v44 DB (SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001) -> ~/lib44/seforim.db, apt zstd libgtk-3-dev
- harness = wip/fix-8379:wip-8379/fv_harness_test.dart copied to test/find_ref/ (FV_DB FV_Q FV_OUT env)
- reproduced on dev 2f553ff46: 'חידושי הר"ן על פסחים' -> 0; 'חידושי הר"ן פסחים' -> 14 (heading "חידושי הר"ן" inside book 7554 'קובץ שיטות קמאי על פסחים')
next: find where the heading+title match drops the query with 'על'; failing test; fix
heartbeat: 2026-12-29T05:16:09Z
- failing test 6e006277a on wip/fix-8424 (test/find_ref/global_alt_toc_host_title_test.dart); fix in alt_toc_flat_entry.dart altTocHostTitleWords + canComeFromTitle for 'על' (uncommitted yet) -> 27/27 pass
- running real-lib compare: 5825 queries (wip-8379 queries.txt + 1861 'על' queries), branch then base
next: compare, commit fix, suites, prbody
heartbeat: 2026-12-29T05:18:25Z
