claim: 2027-01-01T00:36:14Z by worker 00-D
unit: union0101 (full suite perf/round-0101 @ 65bc22bddf vs dev b9993cfda)
instructions: WORKER.md + QA.md + notes/jan01.md section union0101
done so far: worktrees /root/u (65bc22bddf) and /root/d (dev b9993cfda), flutter 3.50.1, pub get, libgtk-3-dev installed
running: flutter analyze in both; then full suite: cd /root/u && flutter test -j 2 --file-reporter json:/root/res/u.json ; same in /root/d -> /root/res/d.json (run in parallel)
next: compare failures per test (only failures dev lacks count), bisect pair of commits for each, BODY/VERDICT -> prbody/union0101-qa
note: upstream/dev moved to ca66bd5a2 (#8657, #8650 merged); merge-tree check vs it at the end
heartbeat: 2027-01-01T00:40:29Z
done so far: flutter analyze: No issues found on 65bc22bddf and on dev b9993cfda
running since 2027-01-01T00:42:13Z: both full suites (-j 2 each), logs /root/res/u.log d.log
heartbeat: 2027-01-01T00:55:32Z (loop)
restart 2027-01-01T00:57:45Z: first suite runs broke the rust 1.99.0 toolchain (parallel rustup install race); reinstalled (rustup toolchain install 1.99.0 --profile minimal), restarted both suites (same commands)
heartbeat: 2027-01-01T01:10:35Z (loop)
heartbeat: 2027-01-01T01:25:38Z (loop)
heartbeat: 2027-01-01T01:40:41Z (loop)
heartbeat: 2027-01-01T01:55:43Z (loop)
heartbeat: 2027-01-01T02:10:46Z (loop)
heartbeat: 2027-01-01T02:25:49Z (loop)
heartbeat: 2027-01-01T02:40:52Z (loop)
heartbeat: 2027-01-01T02:55:54Z (loop)
done so far 2027-01-01T03:09:19Z: full suites ended. union 42316 pass / 452 skip / 27 fail; dev 42291 / 452 / 27; the 27 failures are the same tests on both (root env). wip/qa-union0101 fbe9effb7 has cmp.txt + json.
running: tests (731 files touching changed code) on merge of union with dev ca66bd5a2 in /root/m (931d64b9c)
next: BODY/VERDICT -> prbody/union0101-qa
heartbeat: 2027-01-01T03:10:57Z (loop)
heartbeat: 2027-01-01T03:26:00Z (loop)
done: prbody/union0101-qa c90a462e3 (2027-01-01T03:40:28Z)
