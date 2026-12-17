claim qa-7057a
2026-12-17T08:23:37Z worker 00-B: independent QA per QA.md of prbody/7057a-fix (fix/library-update-fat32-delta-limit-7057 @ cddc4ab04 + updater.patch)
wip: wip/qa-7057a (none yet)
instructions: QA.md + notes/7057a.md
done so far: nothing
next: read QA.md/notes, set up flutter, verify test fails on dev
2026-12-17T08:28:03Z heartbeat (00-B): flutter 3.50.1 at ~/flutter, app pub get ok; updater cloned ~/upd, patch applies on main 94e1bf1 (main-fix) and pin 1ad7567a3 (pin-fix). Findings so far: patch adds a double blank line + one >80-col line (format nit, updater CI only runs dart analyze).
next: updater analyze + tests main vs main-fix; app: pubspec_overrides -> ~/upd pin-fix, fail-on-dev of new test, suites test/library_update test/empty_library branch vs dev
