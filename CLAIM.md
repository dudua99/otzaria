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
