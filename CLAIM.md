claimed: 2026-12-21T20:55:32Z worker 99-U8
item: 7964 qa
instructions: QA.md + prbody/7964-fix + notes/7964.md
wip: none
next: read fix result, verify
heartbeat: 2026-12-21T20:58:09Z
done so far:
- diff reviewed; other live tips (tabs/reading/settings/commentators/print areas) unchanged by geometry
- fail-on-base: 2 new tests fail on dev (overlaps true), 70 pass
- analyze/format clean, ui_lint 0 new, merge-tree vs 57 open PRs: no new conflict, none touches the files
running: test/tour + personal_tools_responsive_test -j 1 branch+base
next: real shots (harness integration_test/shots_7964_test.dart, env from shots-7968 ready), BODY/VERDICT/REPLY
done: prbody/7964-qa 6015819 + qa-shots/7964-real ec1fe2b37 (2026-12-21T21:19:02Z)
