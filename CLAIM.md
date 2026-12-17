claim qa-7728
claimed: 2026-12-17T22:59:26Z by worker 00-G
what: independent QA per QA.md of prbody/7728-fix (fix/scrollbar-label-tooltip-theme-7728 @ 75808b124a)
instructions: QA.md + notes/7728.md
wip: none yet
next: setup flutter, fail-on-base check
heartbeat 2026-12-17T23:06:36Z: flutter 3.50.1 + libgtk-3-dev installed; code review done (diff OK, tooltip textStyle has no fontSize); running related tests (16 files: scrollbar|tooltip|theme tests) on branch and base (../base = upstream/dev + new test)
next: compare counts, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/7728-qa
done: prbody/7728-qa 5083dd1014d35d71a2ad294d786b3e3963caf8d2 (2026-12-17T23:13:34Z) — READY
