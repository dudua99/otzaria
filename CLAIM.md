claim: qa-re8253
worker: 00-D
time: 2026-12-26T21:36:17Z
what: independent QA of prbody/re8253-fix per QA.md + notes/re8253.md
instructions: QA.md + notes/re8253.md
branch under QA: fix/page-shape-initial-links-8176-v3 @ 000ec6280
done so far:
- flutter 3.50.1 at ~/flutter, pub get ok
next: read diff, run failing tests on base, suite test/text_book branch vs base
done so far:
- 4 verification tests fail on base 29ee380c6 (as claimed); needs apt libgtk-3-dev
next: running flutter test test/text_book -j 1 on qa and ../base (logs /tmp/suite_*.log); then edge checks (QA.md 8), lint, merge-tree, prbody
heartbeat: 2026-12-26T21:57:36Z (loop)
heartbeat: 2026-12-26T22:12:38Z (loop)
done so far:
- suites test/text_book: branch 4169/1/0, base 4165/1/4 (= author); merge-tree vs dev + 35 open PRs: no new conflict
- found race: _openingSelectionResolved read after await of page-shape defaults (DB) -> stale request stamped resolved; fix = snapshot before await (uncommitted, in container)
next: run test/text_book/bloc + view/page_shape on fix, commit, push, prbody
heartbeat: 2026-12-26T22:27:40Z (loop)
heartbeat: 2026-12-26T22:42:43Z (loop)
done: prbody/re8253-qa df889398a (READY; branch fix/page-shape-initial-links-8176-v3 @ e74bf35cb)
