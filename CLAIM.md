claim: fix-lib8166c
started: 2026-12-27T06:12:53Z by worker 00-B
plan: finish prbody/lib8166-fix after prbody/lib8166-qa (SeforimLibrary patch, range headers, keep-commentary rule), result prbody/lib8166c-fix
instructions: FIX.md + QUEUE row lib8166c + prbody/lib8166-qa + notes/ms27.md lib8166
heartbeat: 2026-12-27T06:15:56Z
wip: wip/fix-lib8166c 60ef8f2
done so far:
- data downloaded (see wip README), QA harness reproduces 5,682 v44 COMMENTARY links demoted
next: design = after pre-scan, for Tanakh deps whose blank same-chapter rows would be demoted, read comment + verse text from the repository and ADD homes (range header, span between homes, DH found in demoted verse not home); measure on harness; Kotlin + tests
heartbeat: 2026-12-27T06:22:48Z
wip: wip/fix-lib8166c f48c7c6 (patches-wip/ = 3 patches on otzaria@eefb4960: QA's 0001+0002 + wip commit)
done so far:
- h/rules.py simulates the keep-rules: header 50, between 1, adjacent 1, DH 31 links kept; all 50 RANGE-HEADERS kept; issue example still demoted
- Kotlin: addTanakhTextHomes (post pre-scan, reads lines via repository.getLinesByIds) + tanakhTextHome; SefariaTanakhVerseCitationTest 9/9 pass (JDK 25 at github temurin25 release, h/noandroid.py local only)
next: full jvmTest base vs branch; revert check; final counts per commentator (incl. Gur Aryeh), own sample of 200 after the fix; BODY; squash into one fix commit + test commit
heartbeat: 2026-12-27T06:34:29Z
wip: wip/fix-lib8166c 9edf382 (patches/ = final 0001-0003 on otzaria@eefb4960)
done so far:
- rules extended with Malbim «השאלות (X-Y)» (25 more): kept back 108 links; final demoted 5,574 links / 4,124 lines / 162 books; 0 lines left without COMMENTARY
- full jvmTest branch 1,418/1,418; revert of addTanakhTextHomes -> integration test fails
- sample of 200 read (sample200.txt)
next: base jvmTest count (running in /tmp/w/amcheck), write BODY/VERDICT, push prbody/lib8166c-fix
heartbeat: 2026-12-27T06:37:59Z (loop, full jvmTest running: h/gt.sh)
done: prbody/lib8166c-fix 1744e2f (2026-12-27T06:38:43Z)
