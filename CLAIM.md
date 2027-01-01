claim: qa-union33 by worker 00-C at 2026-12-31T23:09:23Z
instructions: WORKER.md + QA.md + notes/dec31.md section union33
plan: merge every open dudua99 PR (search API: 38 open) except 8436 8576 8595 8597 8598 8601 8603 8620 on newest upstream/dev; conflicts + diff file; flutter analyze; full suite -j 2 vs dev; union-only failures -> pair of PRs
wip: wip/qa-union33 (not yet)
next: set up flutter, build union
heartbeat: 2026-12-31T23:12:32Z
wip: wip/qa-union33 e57065cf0 (union of 31 PRs on dev 0cb9cc1b4, ascending order)
done so far:
- 31 PRs (search API open author:dudua99 = 38 minus 8436-list); each alone vs dev: merge-tree clean 31/31
- conflicts: 8640, 8649, 8661 each with 8510 in talmud_daf_view.dart; resolved by applying the PR's talmud_daf_view hunks to talmud_daf_pager.dart (applied cleanly). Diffs = git diff dev...pr/N -- talmud_daf_view.dart with path renamed
next: flutter 3.50.1 setup, pub get, analyze union, full suite -j 2 union and dev
heartbeat: 2026-12-31T23:18:19Z
done so far: flutter analyze on union e57065cf0: No issues found (110s)
running: full suite on union: cd union33 && flutter test -j 2 --file-reporter json:/tmp/u33/union.json (log /tmp/u33/union.log); then failing files on dev 0cb9cc1b4
heartbeat: 2026-12-31T23:24:45Z
done so far: union suite first attempt failed on native build (needs libgtk-3-dev: apt-get install libgtk-3-dev pkg-config clang cmake ninja-build); restarted 23:27Z.
finding: #8640 merged to dev 4d24c00e3 at ~23:15Z -> #8510 now CONFLICTS with dev (talmud_daf_view.dart); resolution = 8640 hunk applied to talmud_daf_pager.dart (same tree as union). all other PRs clean vs new dev.
next: when suite ends: list failing files, rerun them on dev worktree /home/user/dev33 (dev 0cb9cc1b4), write BODY/VERDICT + diffs -> prbody/union33-qa
heartbeat: 2026-12-31T23:33:21Z (loop, suite running)
heartbeat: 2026-12-31T23:48:24Z (loop, suite running)
heartbeat: 2027-01-01T00:03:26Z (loop, suite running)
heartbeat: 2027-01-01T00:18:28Z (loop, suite running)
progress 2027-01-01T00:19:42Z: union suite ~17k tests, 21 failures in 11 files, all 21 fail identically on dev 0cb9cc1b4 (root env). rerun cmd: flutter test -j 1 <files> in /home/user/dev33
heartbeat: 2027-01-01T00:33:31Z (loop, suite running)
heartbeat: 2027-01-01T00:48:33Z (loop, suite running)
heartbeat: 2027-01-01T01:03:35Z (loop, suite running)
heartbeat: 2027-01-01T01:18:37Z (loop, suite running)
heartbeat: 2027-01-01T01:33:40Z (loop, suite running)
done: prbody/union33-qa 6e771d5 (2027-01-01T01:35:05Z)
