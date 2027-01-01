claim qa-fix8157
started: 2027-01-01T03:34:53Z
worker: 00-A
instructions: WORKER.md + QA.md + notes/jan01.md fix8445/fix8617/fix8157
wip: wip/qa-fix8157 (not yet)
done so far: -
next: read prbody/fix8157-fix, reproduce on dev, review diff
heartbeat: 2027-01-01T03:43:04Z
done so far:
- found regression in d4b0ce747: filter cancelled, only unused selected, one used before Delete -> protection dropped (test 7375f7d7f fails on branch, passes on dev)
- fix ccd561695 (in-use decided at selection time, PluginSelection._chosenInUse), wip/qa-fix8157
- related tests branch: +2872 ~6 -2 (checking the 2 failures)
next: same on dev, analyze/ui_lint, merge-tree, push to fix/bulk-uninstall-approved-8157, prbody
done: prbody/fix8157-qa 4ae410f (READY, QA commits 7375f7d7f + ccd561695 pushed to fix/bulk-uninstall-approved-8157) 2027-01-01T03:49:32Z
