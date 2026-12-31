claim fix-twin8554m
start: 2026-12-31T13:38:25Z
worker: 00-D
plan: real-app shots of PR #8593 head vs dev, mixed twin/regular tabs 8/12/16 + pinned -> qa-shots/8554-mixed-real, prbody/twin8554m-fix
instructions: WORKER.md + notes/dec31.md section twin8554m + notes/linuxshots/SHOTS.md + QA.md
wip: wip/fix-twin8554m
next: build env
heartbeat: 2026-12-31T13:40:29Z
done so far:
- BEFORE = upstream/dev aa70ad07f (= PR base), AFTER = PR #8593 head 673f4d925 (fix/twin-tab-book-name-8554), no code change
- env: apt deps, WPE 2.48.7 + lunar libs + libjpeg62 in /opt/wpe-sdk/lib; library v44-20261218123905 seforim-schema7 (sha verified) in ~/.local/share/otzaria/books
- harness: adapted from prbody/taam8469-shots REPORT.md (local only, goes into REPORT.md)
next: flutter pub get + build, run before/after, push qa-shots/8554-mixed-real + prbody/twin8554m-fix
heartbeat: 2026-12-31T13:58:34Z (loop, building/running shots)
heartbeat: 2026-12-31T14:01:22Z BEFORE done (out/before_*), AFTER running; harness /tmp/w/harness (will be in REPORT.md)
done: prbody/twin8554m-fix 4c71fcddd6 (shots qa-shots/8554-mixed-real @ 11a84a091) at 2026-12-31T14:06:24Z
