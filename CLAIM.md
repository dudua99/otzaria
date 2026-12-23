claim: qa-8036b
time: 2026-12-23T15:20:22Z
worker: 99-U9
what: independent QA of 8036a (#8036 first arrow press after opening selects the passage at the reading position)
instructions: QA.md + notes/8036b.md
next: read notes, prbody/8036a-fix
heartbeat: 2026-12-23T15:23:42Z
done so far:
- branch fix/first-arrow-selects-passage-8036 @ 0b8a44a67 checked out as qa-8036; diff reviewed: focus guard (ancestor-of-primary, not scope, background tabs under ExcludeFocus -> canRequestFocus false), _scrollByLines change; #6022 intent kept (no pull-back), only +1 -> 0
- running test/text_book (+2 focus files) branch vs base (/tmp/w/run3.sh), fail-on-dev check in /home/user/app
next: collect counts, analyze/format/ui_lint, merge-tree, write prbody/8036b-qa
heartbeat: 2026-12-23T15:35:40Z suites running ~1700; analyze/format/ui_lint clean; merge-tree clean vs dev + 39 PRs; fail-on-dev confirmed (5/6 new + 3 changed), focus commit needed alone
heartbeat: 2026-12-23T15:47:48Z suites ~3000
done: prbody/8036b-qa f1876310163e39138d67826cbe0416c27d2b2f2e (READY, no new commits) 2026-12-23T15:52:13Z
