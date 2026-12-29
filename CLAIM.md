claim: qa-8138c by worker 00-B at 2026-12-29T06:50:25Z
instructions: QA.md + notes/new29b.md section 8138b/8138c
target: fix/find-ref-tractate-initials-after-al-8138c @ 4e2b0c7b6
done so far: (nothing)
next: compare with QA'd 8138b content, run find_ref tests branch vs dev, merge-tree

2026-12-29T06:51:54Z
wip: none (QA only)
done so far: 8138c diff identical in content to QA'd 8138b (only line offsets); merge-tree vs dev 4cadac8d8 clean
running: test/find_ref + test/book_aliases (92 files) branch then base; v44 DB download (tool/perf_probe/fetch_real_library.sh from wip/fix-btn-harness)
next: own false-match queries with wip/fix-8138c-data fv_harness_test.dart, branch vs dev

2026-12-29T06:53:41Z
done so far: v44 DB at ~/.cache/otzaria-real-library (fetch_real_library.sh); own query set 3927 queries (gen.py in scratchpad: explicit al, explicit daf/siman marker, full section name + number equal to an abbreviation, bare initials, controls without sections)
next: run fv_harness_test (wip/fix-8138c-data) on branch and dev after the find_ref suites

2026-12-29T07:02:06Z
done: prbody/8138c-qa 4c04fba (READY, no new commits; data wip/qa-8138c 1b4c3ad)
done (final): prbody/8138c-qa 6775de0
