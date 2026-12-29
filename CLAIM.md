claim: fix-re8027n
time: 2026-12-29T05:05:48Z
worker: 00-W3
what: notes screen on the new design, follow-up PR (old design of #8027 merged by mistake).
instructions: FIX.md + notes/new29.md (re8027n)
wip: wip/fix-re8027n (not yet)
next: read section, compare merged #8027 with re8027 work, plan
wip: wip/fix-re8027n 0b82ef457
done so far:
- feat/notes-screen-compact-rows-7982 = upstream/dev 2f553ff46 + cherry-pick of the 6 commits 415f8a528..b8dbcc251 of wip/re-8027 (clean; dev's notes files == ae0605f2a, so files now == wip/re-8027)
next: flutter install, tests branch vs base, analyze/format/ui_lint, merge-tree #8419, real shots
heartbeat: 2026-12-29T05:12:04Z
- merge-tree: open PRs touching the files (3036 8046 8156 8337) same conflicts as dev; #8419 clean both
- env: flutter 3.50.1 /opt/fl, apt+WPE+lunar libs+libjpeg62 done, library v41 sha ok
- running: suite branch then base (flutter test -j 1 $(test/personal_notes test/bookmarks test/history test/workspaces test/design_system test/widgets/lists test/navigation/title_bar_flyout_test.dart)) logs /tmp/branch.log /tmp/base.log
next: real shots with harness of qa-shots/re8027-real:shots_re8027_test.dart (BEFORE dev 2f553ff46, AFTER branch), push qa-shots/re8027n-real, prbody
heartbeat: 2026-12-29T05:27:42Z BEFORE shots ok (dev 2f553ff46, local /root/shots/out/s_before_*), AFTER running in /home/user/shotwt; harness = re8027 harness + choose the 'פתח' nearest the long note
heartbeat: 2026-12-29T05:38:46Z
- pushed feat/notes-screen-compact-rows-7982 @ 0b82ef457; qa-shots/re8027n-real @ dcf5134fa; branch suite 4168/3/0; analyze/format/ui_lint clean; new tests fail on dev
next: base suite count (/tmp/base.log), prbody/re8027n-fix
done: prbody/re8027n-fix 448d1ccf2 (READY; feat/notes-screen-compact-rows-7982 @ 0b82ef457; shots qa-shots/re8027n-real @ dcf5134fa) 2026-12-29T05:49:13Z
