claimed 2026-12-17T20:00:11Z (worker 00-G): independent QA of prbody/7617b-fix per QA.md
instructions: QA.md + notes/7617b.md
wip: wip/qa-7617b (none yet)
next: setup flutter, fetch branch
2026-12-17T20:08:49Z heartbeat: setup done (Flutter 3.50.1, rust 1.99 + libgtk-3-dev for native assets); new test fails 3/4 on base e9d50c3de (verified). Diff reviewed: canFollow + _dropUnfollowableHrefs in processText.
next: related suites branch vs base (test/widgets/smart_text test/utils/text + importers), analyze/format/ui_lint, merge-tree, then prbody/7617b-qa
2026-12-17T20:20:42Z done: prbody/7617b-qa 656cf46 (READY, no new commits; branch fix/unsupported-link-plain-text-7617 @ adf14a45c)
