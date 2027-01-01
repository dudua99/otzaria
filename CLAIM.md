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
