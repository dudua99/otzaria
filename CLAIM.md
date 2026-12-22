claim qa-7987
worker: 99-U7
started: 2026-12-22T05:56:34Z
instructions: QA.md + notes/7987.md + prbody/7987-fix
done so far:
- claimed
next: read notes, fetch branch, fail-on-base
heartbeat: 2026-12-22T05:58:49Z
- fail-on-base: 3 new/changed test files on dev f25feaa3b: 130 pass / 11 fail (=11 new)
- combo: local merge of feat/text-book-location-shortcuts-7987 + refs/pr/7995 (4f66af08b) = 660f4f104 (local only, clean merge)
- Alt+Right default: removed by ypl 394738c9d (11.11) "preserve shortcuts..." — test 'קיצור קדימה אופציונלי שומר על Alt+Right שהוקצה להתאמת PDF' (users who assigned Alt+Right to fit-PDF keep it, no conflict). Do not change.
running: suite 172 files on ../q87 (combo) and ../base-dev
next: analyze/format/ui_lint, merge-tree vs open PRs, real-app: settings shortcuts rows before/after + Alt+Left in text book
heartbeat: 2026-12-22T06:13:58Z (loop)
heartbeat: 2026-12-22T06:19:52Z
- real app (Linux Xvfb, lib v44) BEFORE dev f25feaa3b vs AFTER 5eb4b6022: Alt+Left back works on branch (normal, focus-in-text, after drag-select, page shape), Alt+Right only when set, custom ctrl+alt+left honoured, Alt+Down segment intact, text field caret keeps Alt+Left; dev = no-op. Harness /tmp/w/h87 (local) -> will be in prbody REPORT
- analyze/format clean, ui_lint 0 new, no new conflicts vs 32 open PRs, no open PR uses Alt+Left/Right
running: suites 172 files on combo (q87 = branch + #7995) and dev
next: settings shots before/after, push qa-shots/7987-real, prbody/7987-qa
heartbeat: 2026-12-22T06:29:00Z (loop)
done: prbody/7987-qa 3b333ce15f1ede8097f17f7d823df4aa3f28095d (READY; branch unchanged 5eb4b6022; shots qa-shots/7987-real fa67b6bad) 2026-12-22T06:40:41Z
heartbeat: 2026-12-22T06:44:03Z (loop)
heartbeat: 2026-12-22T06:59:05Z (loop)
