2026-12-16T22:47:48Z worker 00-E: claim fix-7633c — #7633 part ב round 2 (save row aligned with checkbox column) per FIX.md + notes/7633c.md, fast-forward on fix/search-scope-save-row-align-7633 -> prbody/7633c-fix
instructions: FIX.md + notes/7633c.md
next: setup, read 7633b result
2026-12-16T22:54:56Z heartbeat: wip/fix-7633c 1909f7c76 (test commit on top of fa467a053)
done so far:
- test commit 1909f7c76 (save icon center == checkbox center, RTL/LTR x 420/900)
- fix drafted locally: save row icon centered in 28px checkbox slot, text stays at other rows text start; keeps fa467a053 gutter commit
next: apt deps (libgtk-3-dev) for native assets -> run test fail/pass, commit fix, related suites, then real shots per SHOTS.md
2026-12-16T23:03:31Z heartbeat: wip/fix-7633c d95e10213
done so far:
- 1909f7c76 test (fails on fa467a053: 4 cases), 638d5b509 fix (11/11 pass), d95e10213 ui_lint dead baseline entry removed; analyze/format/ui_lint --check clean
next: related suites (38 files importing search menu/dialog) branch vs base ../base upstream/dev: flutter test -j 1 $(cat list) ; then real shots per SHOTS.md (library download running ~/dl)
