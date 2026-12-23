claim: qa-8037t
time: 2026-12-23T15:03:28Z
worker: 99-U10
instructions: QA.md + notes/8037t.md (prbody/8037r-fix)
wip: none yet
next: setup flutter, fetch fix/scrollbar-thumb-stable-on-estimate-8037, read diff

update 2026-12-23T15:09:32Z (99-U10): flutter 3.50.1 at /opt/flutter; branch f436adad5 merge-tree vs dev clean (dev +4 commits, none touch the scrollbar). running scrollbar test file on branch and base (../base worktree). base build of super_native_extensions (rust) failed once.
next: tests branch/base, analysis of drag/keys/jumps/lazy load, related suite, ui_lint, prbody/8037t-qa

update 2026-12-23T15:17:22Z (99-U10): FOUND+FIXED regression: itemCount change without scroll kept the thumb frozen (list 400->130 at index 100: thumb 140px vs physical 461px). commits 20a10beb6 test, 503a9fa23 fix pushed to fix/scrollbar-thumb-stable-on-estimate-8037 (+ wip/qa-8037t). scrollbar test file 74/74 branch, dev 65/9 fail.
next: temp checks of jumpTo index / scrollTo after deviation, related suite branch vs base, analyze/ui_lint, merge-tree open PRs, prbody

update 2026-12-23T15:25:09Z (99-U10): FOUND+FIXED 2nd defect: with a large deviation (Tur 114px) a click just below the thumb moved the text BACK (test: 2000->1888). commits a2e79ef0f test + 91b2007c2 fix (track position mapped through the deviation; identity without deviation). branch head 91b2007c2, scrollbar file 76/76. analyze/format clean, ui_lint 0 new, merge-tree vs 39 open PRs: no new conflict.
RUNNING: bash /tmp/w/suite.sh (218 related files, branch then base, -j 2). list = grep of the scrollbar users in test/.
next: suite counts, prbody/8037t-qa (BODY from prbody/8037r-fix + the 2 QA fixes)
heartbeat: 2026-12-23T15:33:19Z (loop, related suite running)
heartbeat: 2026-12-23T15:40:09Z (loop, related suite /tmp/w/suite.sh running)
heartbeat: 2026-12-23T15:48:22Z (loop, related suite running)
heartbeat: 2026-12-23T15:55:12Z (loop, related suite /tmp/w/suite.sh running)

done: prbody/8037t-qa daf4afe2a (READY; branch fix/scrollbar-thumb-stable-on-estimate-8037 @ 91b2007c2, 2 QA fixes) 2026-12-23T15:56:44Z
heartbeat: 2026-12-23T16:03:24Z (loop, related suite running)
heartbeat: 2026-12-23T16:10:14Z (loop, related suite /tmp/w/suite.sh running)
heartbeat: 2026-12-23T16:18:27Z (loop, related suite running)
heartbeat: 2026-12-23T16:25:16Z (loop, related suite /tmp/w/suite.sh running)
heartbeat: 2026-12-23T16:33:29Z (loop, related suite running)
