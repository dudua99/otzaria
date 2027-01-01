claim: qa-speed50
time: 2027-01-01T03:03:15Z
worker: 00-A
instructions: WORKER.md + QA.md + notes/jan01.md speed49/50/51 + prbody/speed50-fix
plan: independent QA of perf/lists-0101 @ c42ed7603
wip: wip/qa-speed50 (none yet)
next: read prbody/speed50-fix BODY/VERDICT
progress 2027-01-01T03:05:38Z: diff read (3 lib files). store serializes mutate/mutateInWorker via runInWriteQueue; sharedIdentity logic equals dev. next: flutter 3.50.1 setup, roundtrip/identity tests, related suite branch vs dev /home/user/base
progress 2027-01-01T03:14:23Z: fail-on-dev confirmed (3001/3000 -> 0). own test test/bookmarks/bookmark_worker_roundtrip_test.dart (10 book kinds x 3 workspace ids roundtrip, DB add+dup, add->remove quick, two windows, history remove by original object): passes on branch AND dev. wip/qa-speed50 @ 9f581c570.
running: related suite 165 files -j 2 on branch (/root/br.log) and dev (/root/base.log); re-run: flutter test -j 2 <files importing bookmark/history bloc+repo, workspace_scope, user_state_list_*>
next: counts, analyze/format/ui_lint, merge-tree, BODY/VERDICT -> prbody/speed50-qa
heartbeat: 2027-01-01T03:29:25Z (loop)
heartbeat: 2027-01-01T03:44:27Z (loop)
done: prbody/speed50-qa d3b91b9 (READY; branch perf/lists-0101 @ 9f581c570, QA test commit added) 2027-01-01T03:46:34Z
