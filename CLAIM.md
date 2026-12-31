claim: func35
time: 2026-12-31T21:00:03Z
worker: 00-D
instructions: WORKER.md + notes/dec31.md section func32 (same rules) + notes/round29.md split29 proofs + prbody/func32-fix TABLE.tsv (skip its ten)
plan: list longest methods under lib with the analyzer (not widget trees, not files of open PRs), extract 3-5 clearest into named private methods, one commit each, branch refactor/func35 on upstream/dev 7c7efc06c
next: method-length list

update: 2026-12-31T21:05:17Z
branch: refactor/func35 (pushed), commit 1 = ExternalUriRouter._parseOpen 225 -> split (tests of 11 files: 374 pass branch = dev; analyze clean)
held files = open PRs via refs/pull/*/merge (86 open), excluding #6540 #5515 #3925 #2487 #3036 #756 (conflict with dev)
next: UserSidecarSync._applyFile, PluginStartupContributionsService._syncInternal, PluginFileDownloadService._downloadToPathOnce; then split_check, full suite, TABLE

update: 2026-12-31T21:08:30Z
branch: refactor/func35 @ 756c624e1c: 4c7e9a2a16 ExternalUriRouter._parseOpen, e477a92e1e UserSidecarSync._applyFile, 756c624e1c PluginStartupContributionsService._syncInternal. Related tests branch = dev (374, 60+286, 149).
running: full suite branch (/home/user/f35) and dev (/home/user/base): tool/flutter_test_in_ram.sh -j 2 -r failures-only > /root/m/full-{branch,dev}.txt (re-run the same command if interrupted)
next: split_check.py upstream/dev HEAD, TABLE.tsv, VERDICT, prbody/func35-fix

update: 2026-12-31T21:13:26Z
done so far: split_check (MISSING only continue->return x2 + 3 format rejoins; names 35->35), analyze whole project clean, merge-tree: only stale PRs #756 #2487 #3925 #5515 #6540 conflict (they conflict with dev too). TABLE.tsv drafted (/root/prb3).
running: full suites both sides (~3,300/42,000 at 21:13Z, same 5 failures so far)
next: compare failures, VERDICT/BODY, push prbody/func35-fix

update: 2026-12-31T21:33:59Z full suites still running (see counts in next update); BODY/TABLE drafted in container

update: 2026-12-31T21:44:22Z
wip: wip/fix-func35 bf546437cd (BODY/TABLE/SPLIT_CHECK drafts)
done so far: first full-suite pair stopped by a 30-min limit at ~13,100 tests: branch and dev identical (+13127/+13126, ~199 skipped, the same 13 failures).
running: branch full suite alone, -j 4: cd /home/user/f35 && tool/flutter_test_in_ram.sh -j 4 -r failures-only > /root/m/full-branch2.txt
next: compare with func32's dev run on the same base 7c7efc06c (42,252 pass / 450 skip / 27 fail) + my partial dev; push prbody/func35-fix

update: 2026-12-31T22:04:10Z branch full suite at +17677 ~250 -14 (running)

done: prbody/func35-fix d181eba (READY, branch refactor/func35 @ 756c624e1c)
time: 2026-12-31T22:32:36Z
