claim qa-func32
worker: 00-A
time: 2026-12-31T19:03:16Z
what: independent QA per QA.md of prbody/func32-fix, branch refactor/func-3112 @ 84f719d33
instructions: QA.md + notes/dec31.md section func32
wip: (none yet)
next: setup flutter, compare methods line by line, related tests branch vs dev
heartbeat: 2026-12-31T19:08:07Z
done so far: diff of the 3 methods read line by line: pure moves, same order/messages; types ok (snapshots promoted List, start/end dynamic->Object?)
running: flutter test -j2 test/utils/file test/plugins on branch (/home/user/qa) and dev 7c7efc06c (/home/user/base), logs /home/user/logs
next: analyze/format/ui_lint, merge-tree vs open PRs, own edge tests, prbody/func32-qa
