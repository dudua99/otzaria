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
