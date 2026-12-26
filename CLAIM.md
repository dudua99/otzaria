claim: 2026-12-26T22:53:27Z worker 00-W3
will do: shots-re8253 real-app before/after captures of fix/page-shape-initial-links-8176-v3 @ e74bf35cb per notes/linuxshots/SHOTS.md -> qa-shots/re8253-real + prbody/shots-re8253-fix
instructions: WORKER.md + notes/linuxshots/SHOTS.md + prbody/re8253-qa BODY.md
heartbeat: 2026-12-26T22:59:04Z
done so far:
- env: apt deps, Flutter 3.50.1, rustc 1.101, library v41 downloaded (sha ok); WPE/lunar/libjpeg in progress (/work/s2.sh)
- BEFORE = upstream/dev 29ee380c6; AFTER = local cherry-pick of cddd1fdb21 000ec62802 e74bf35cb5 onto it (clean; tree == e74bf35cb)
- harness: based on shots_8176_test.dart from prbody/8176-shots REPORT.md + extra burst 'column' (column-only commentator)
next: build linux debug, run before/after, make GIFs/stills, push qa-shots/re8253-real + prbody/shots-re8253-fix
heartbeat: 2026-12-26T23:15:59Z (loop)
done: prbody/shots-re8253-fix d4e17344e1187805403e4d493d2c16bab556f89f (captures qa-shots/re8253-real baa9ba2ca0, report prbody/re8253-shots ce45d2b69) 2026-12-26T23:16:21Z
