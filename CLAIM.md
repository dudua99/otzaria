claimed 2026-12-17T12:53:32Z by worker 00-F: fix 7661 per FIX.md + notes/7661.md -> prbody/7661-fix
instructions: FIX.md + notes/7661.md
wip: wip/fix-7661 (none yet)
next: read notes, verify on dev

2026-12-17T13:04:53Z progress:
wip: wip/fix-7661 7f5a00807
done so far:
- root cause: shouldShowIndexingWorkStatus (ae429fc9c) + per-PDF onProgress(null); scanned PDFs never fire ActualIndexingStarted
- test (main_window_library_load_failure_test 7661) fails on dev, fix commit passes; test/indexing test/work_status pass
next: suites branch vs base (test/navigation test/indexing test/work_status), analyze/format/ui_lint, merge-tree vs open PRs, prbody
2026-12-17T13:15:12Z done: prbody/7661-fix b38fc672514d1172647ebc2014f627e1d26d4ccb (branch fix/pdf-extract-status-flicker-7661 @ 7f5a00807, READY)
