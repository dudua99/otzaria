claimed: 2026-12-21T20:34:16Z worker 99-U8
item: 7968 shots — real Linux app shots (settings search "מפרשים")
instructions: notes/linuxshots/SHOTS.md + notes/linuxshots/7968.md
wip: none yet
next: environment setup per SHOTS.md
heartbeat: 2026-12-21T20:35:40Z
instructions: notes/linuxshots/SHOTS.md + notes/linuxshots/7968.md
done so far:
- harness integration_test/shots_7968_test.dart written (local, not pushed; will be in REPORT)
- env setup running (apt deps, WPE SDK, lunar libs, libjpeg 2.1.5, library v41 download)
next: build + BEFORE run (a1ec75174), AFTER run (ce33d094c), push qa-shots/7968-real + prbody/7968-shots
heartbeat: 2026-12-21T20:40:11Z — env ready (WPE+lunar libs+libjpeg62, library v41 db+index sha verified); BEFORE build/run running: /tmp/claude-0/sh/run.sh before (flutter test integration_test/shots_7968_test.dart -d linux)
done: prbody/7968-shots 8000cbf + qa-shots/7968-real 6ada9eb6d (2026-12-21T20:55:18Z)
