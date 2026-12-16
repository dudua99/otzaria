claim: 7370ci
started: 2026-12-16T13:09:17Z
worker: 00-C
task: CI fix for PR #7488 per notes/7370ci.md
instructions: FIX.md + notes/7370ci.md
wip: wip/7370ci (none yet)
next: merge fix/library-f5-refresh-7370 with upstream/dev locally, reproduce
heartbeat: 2026-12-16T13:19:33Z
done so far:
- Flutter 3.50.1 (CI version on dev), apt libgtk-3-dev needed for native build
- reproduced: PR head c5343bbf2 merged locally with upstream/dev 161265224 -> 6/6 fail at line 243 (text "2 קובצי PDF ..." not found)
next: check PR alone, bisect, root fix
