time: 2026-12-27T06:57:11Z
worker: 00-D
task: independent QA of prbody/7887c-fix (branch fix/pdf-trackpad-scale-jitter-7887 @ 05647a0b1, #7887) per QA.md + notes/ms27.md 7887c
wip: wip/qa-7887c (none yet)
instructions: QA.md + notes/ms27.md (7887c) + prbody/7887c-fix
done so far: claimed
next: read BODYs, checkout branch, review, own tests
progress 2026-12-27T06:59:56Z: 4 author tests + 3 own QA tests fail on base, pass on branch (own tests in /tmp only; will go to prbody). Found: 'event.scale == 1' already in releases 0.9.98.2+807 and 0.9.98.3+809/+14 -> not proven as the reporter's regression. Local uncommitted: drop unreachable _beginScaleIfNeeded call in undecided path (-1 line).
next: related tests (test/pdf_book + importers of pdf_book) branch vs base, then commit/push the -1 line, prbody/7887c-qa
heartbeat: 2026-12-27T07:14:06Z related tests (160 files, flutter test -j 1 $(cat list)) running on branch+base in /home/user/otzaria and /home/user/base
takeover: 2026-12-27T08:30:34Z from 5a7fa1354ff5ffa24e6c5962c04a8574b3409c39 (worker 00-D run 7:35; previous run stopped without heartbeat)
next: related tests branch vs base, re-check the -1 line (unreachable _beginScaleIfNeeded), own tests, prbody/7887c-qa
heartbeat: 2026-12-27T08:38:12Z
done so far:
- previous run had already pushed 09a0f2a2f (-1 line). Own tests (screen level, /tmp/qa/zz_qa_7887_test.dart, will go to prbody): drift 1.2% scroll and sparse jittered scroll fail on dev, pass on branch; pinch from start unchanged
- found: slow pinch after scroll lost the first 1.5% (1.3 -> 1.28) because _scaleOrigin = previous scale; pushed 3a9968c8c (remove _scaleOrigin, -3 lines, + recognizer test that fails on 09a0f2a2f)
- related tests: 160 files; base run in /home/user/base (log /tmp/qa/pdf-base.log), branch re-run on 3a9968c8c (/tmp/qa/pdf-branch.log)
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, prbody/7887c-qa
heartbeat: 2026-12-27T08:56:33Z base 160 files: 2030 pass / 0 fail; branch run on 3a9968c8c in progress
done: prbody/7887c-qa 665fd7c2ecf887528399d803c1e68e5d7f59e2ab (2026-12-27T09:03:51Z), branch head 3a9968c8c
