claim: qa-8235
time: 2026-12-26T22:13:39Z
worker: 00-B
what: independent QA of prbody/8235-fix (fix/pdf-title-not-selectable-8235) per QA.md
instructions: QA.md + notes/in/8235.md
done so far:
- 0da0c6c83 test fails on dev 29ee380c6 (5/5 Expected 0 Actual 1), passes on branch c603798df (5/5)
next: flutter test -j 1 test/pdf_book + importers on branch (/home/user/otzaria) and base (/home/user/base), analyze/format/ui_lint, merge-tree vs open PRs, prbody/8235-qa
heartbeat: 2026-12-26T22:22:21Z
heartbeat: 2026-12-26T22:37:24Z (loop)
done: prbody/8235-qa 3b003bc4c658a24dc7194156672ea3be5e6c45a2 2026-12-26T22:40:30Z
