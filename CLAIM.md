claim: fix-8442c
worker: 99-U7
time: 2026-12-29T16:34:59Z
instructions: FIX.md + prbody/8442b-fix VERDICT.md (next step) + wip/fix-8442b-probe
wip: wip/fix-8442c a10600e (probe test + workflow, orphan)
running: tmp/qa8442c-1798562367 (a05325ecc = cb517b95c + probe), windows-2025: branch then dev, 5 cycles each
next: read run logs (gh api repos/dudua99/otzaria/actions/runs?branch=tmp/qa8442c-1798562367), grep P8442R
heartbeat: 2026-12-29T16:39:40Z
heartbeat: 2026-12-29T16:53:32Z (run 52565969513 branch step running)
heartbeat: 2026-12-29T17:04:19Z (run 52569317474)
done so far:
- run 52569317474: real WebView2 takes focus (GetFocus=Chrome_WidgetWin_0), but Ctrl+Shift+Tab via keybd_event does not switch even once, on dev AND branch (5/5). summary in wip/fix-8442c run2-summary.txt
next: run with JS/Flutter key instrumentation (tmp branch pushed), find where the key stops
heartbeat: 2026-12-29T17:17:48Z
heartbeat: 2026-12-29T17:23:18Z (run 52573060034 instrumentation)
- run 52573060034: keys reach the plugin JS (trusted keydown), but flutterKeys=[]: no forward. Cause found in the PROBE: keybd_event with scan 0 -> e.code empty -> fixed:ctrl+shift+tab (codes Tab) does not match. Fixed with MapVirtualKey scan codes.
next: run 4 (scan codes + keyboard-only scenario like the reporter)
heartbeat: 2026-12-29T17:38:34Z
heartbeat: 2026-12-29T17:40:43Z (run 4)
heartbeat: 2026-12-29T17:49:01Z (run 4 52576882114)
- run 52576882114 (scan codes): dev 0/5 stuck and branch 0/5 stuck, click scenario AND keyboard-only scenario (1.5s between presses). summary wip/fix-8442c run4-summary.txt
next: run 5 = fast presses (250ms) + focus return time, then write prbody/8442c-fix (NOT READY if dev not stuck)
heartbeat: 2026-12-29T17:56:18Z
heartbeat: 2026-12-29T17:58:25Z (run 5)
heartbeat: 2026-12-29T18:04:33Z (run 5 52580068239)
heartbeat: 2026-12-29T18:12:40Z (run 5)
done: prbody/8442c-fix 15c0754 (NOT READY: dev not stuck with a real WebView2, 0/5 x3 scenarios) 2026-12-29T18:15:50Z
