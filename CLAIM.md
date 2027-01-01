claim: fix-flake0101
time: 2027-01-01T13:10:02Z
worker: 00-E
what: flake0101 tests: signed_ready_to_install_reset_test fails by timing on windows-latest (job 164552124550 of run 53099584742)
instructions: WORKER.md + FIX.md + notes/jan01.md section flake0101
wip: wip/fix-flake0101 (not yet)
done so far: -
next: read the CI log, the test, find what the fake download waits for
2027-01-01T13:12:35Z progress:
wip: wip/fix-flake0101 dfda56aa1 (= tmp/flake0101-run1: timing prints in _startUpdate + IcaclsAclSource, test waits up to 240 s wall)
done so far:
- upstream job log not readable here (Otzaria/otzaria API blocked); working from the code
- suspect: on Windows prepareUpdateInstallerFile -> isPrivateDirectory (whoami + powershell.exe Get-Acl), twice when not private, then createPrivateDirectory (whoami + icacls); cold powershell under 4 parallel test files
- the test loop is 1200 x (runAsync 5 ms delay + pump) = iteration bound, ~15.6 ms timer granularity on Windows
- workflow tmp-flake0101 on tmp/flake0101-run1: 4 windows-latest shards x (5 solo runs + full CI set once); results -> tmp/flake0101-out-<run>-<shard>
next: read results, decide root fix (fewer powershell launches / test waits on status not on iteration count)
heartbeat: 2027-01-01T13:12:35Z
2027-01-01T13:25:53Z progress:
done so far (2):
- run 53143642585 (tmp/flake0101-run2, 4 windows-latest shards, powershell warmed by a probe step first): 20 solo + 4 full-set runs all pass, READY after 0.3-1.1 s (45-148 of the 1200 turns). Cold first powershell.exe -Command 1 per runner: 1.8, 1.9, 2.1, 11.6 s; warm 0.13 s
- cause: prepareUpdateInstallerFile -> isPrivateDirectory -> IcaclsAclSource.readSddl starts powershell.exe (Get-Acl); the first start on a fresh runner is seconds; the test waits 1200 turns (16-30 ms each on Windows), not a time. Twin: update_trust_regression_test (600 turns + 10 s for download start)
- fix (test only, one commit): fix/signed-ready-flake @ a6faa3c63 on #8691 head 9b1a093f7: both waits bounded by time (2 min) on the status
- wip/fix-flake0101 is the tmp instrumentation (not fast-forward from the fix); the fix lives on fix/signed-ready-flake
- before/after x20 run on tmp/flake0101-ba1 @ bc60cc5d0 (no warm-up, CI set), results -> tmp/flake0101-bout-<run>-<variant>-<shard>
next: read 40 results, write prbody/flake0101-fix
heartbeat: 2027-01-01T13:25:53Z
2027-01-01T13:36:49Z progress:
- before x20 (run 53144823570, fresh runners, no warm-up, CI set): 20/20 PASS; first readSddl 0.4-2.4 s; whole download pipeline <= 1.2 s; turns ~7 ms (the failed CI job: 1200 turns in 36 s = 30 ms, a loaded runner)
- after x20 running in the same run
- load run on tmp/flake0101-ld1 @ c213f6380: 8 busy loops during the CI set, before/after x10 -> tmp/flake0101-lout-<run>-*
next: read after + load results; if the stall is not shown, VERDICT says what is proven and what is not
heartbeat: 2027-01-01T13:36:49Z
heartbeat: 2027-01-01T13:54:08Z after x20 (no load) 20/20 PASS, pipeline <=1 s; waiting on load runs 53145* (tmp/flake0101-ld1 after) and 53146843459 (ld2 before)
heartbeat: 2027-01-01T14:11:31Z load runs finishing
done: prbody/flake0101-fix 6c8a5bb (READY, fix/signed-ready-flake @ a6faa3c63) 2027-01-01T14:23:19Z
