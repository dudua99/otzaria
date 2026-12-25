claim qa-8225
time: 2026-12-25T08:53:07Z
worker: 00-F
what: independent QA of prbody/8225-fix (fix/pdf-outline-collapse-all-8225 @ 24528d607) per QA.md
instructions: QA.md
next: setup flutter, verify test fails on base, passes on branch
heartbeat: 2026-12-25T09:00:18Z
done so far:
- new test fails on base 33c88bb0f/8e3de824c, passes on branch 24528d607
- diff read: OK so far
next: related tests branch vs base, analyze/format/ui_lint, merge-tree
heartbeat: 2026-12-25T09:21:14Z
done so far:
- related 12 files + pdf_page_keys_test on branch: 235/0/0
- analyze/format/ui_lint clean; merge-tree clean vs dev 8e3de824c; no new conflicts with 31 open PRs
next: base run of same files (running), then prbody/8225-qa
done: prbody/8225-qa f06bab2fc (READY, no new commits)
time: 2026-12-25T09:29:47Z
