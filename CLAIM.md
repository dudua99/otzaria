claim qa-a11y31
started: 2026-12-31T08:53:43Z
worker: 00-A
what: independent QA per QA.md of prbody/a11y31-fix (3 branches: fix/context-menu-semantics-action-a11y31 @ d956adb56, fix/reader-heading-semantics-a11y31 @ a562e13a6, fix/search-siblings-expanded-a11y31 @ 37de6f392)
instructions: QA.md + notes/dec31.md section a11y31
wip: wip/qa-a11y31 (none yet)
next: setup flutter, read fix result + notes
progress 2026-12-31T08:57:24Z:
done so far:
- read prbody/a11y31-fix (VERDICT/BODY/TABLE), reviewed 3 diffs
- flutter 3.50.1 in /root/flutter; worktree /tmp/w/b1 = branch 1
next: pub get; nested-region test (AppSelectionArea wraps a region around lines that have their own region: does the inner action survive?); talmud_daf prepareMenu at centre; fail-on-base for 3 tests; related suites
progress 2026-12-31T09:04:13Z: fail-on-base ok (13 new tests: base +3 -10). running suites: base (225 files /tmp/w/setbase.txt) and branch1 (121) with flutter test -j 1 -r json; then branch2 (146), branch3 (86)
next: compare per-file counts; review heading/expanded in real views; shots for branch 3 if time
progress 2026-12-31T09:12:29Z:
- own tests: nested regions ok (inner menu wins); headings do not spread to neighbours (8 combos), heading with a link = header node with empty label (note); card InkWell around siblings toggle keeps own flags
- dev already exposes semantics longPress that opens the menu where openOnLongPress=true -> BODY claim of branch 1 must be corrected (gain: VoiceOver custom actions + areas with long press off)
- analyze/format/ui_lint/l10n --check clean; merge-tree 45 open PRs: no new conflict
- shots for branch 3 NOT made (needs WPE build + new-engine index); left as REAL SHOTS NEEDED
next: suites b1/base running, then b2/b3 auto-start (/tmp/w/run.sh); write prbody/a11y31-qa
progress 2026-12-31T09:17:17Z: QA tests pushed: branch1 308f3602c, branch2 fa640af6e (fail on dev, pass on branch). suites still running.
heartbeat: 2026-12-31T09:19:15Z (loop)
heartbeat: 2026-12-31T09:34:18Z (loop)
done: prbody/a11y31-qa 2caac9c (READY; branch1 308f3602c, branch2 fa640af6e, branch3 37de6f392; REAL SHOTS NEEDED for branch 3) 2026-12-31T09:44:57Z
