claim: 2026-12-30T02:54:53Z worker 99-U9
item: dl8508 (#8508 Android download stall)
instructions: FIX.md + notes/new29d.md section dl8508
wip: wip/fix-dl8508 (none yet)
next: read QA, read download path + history, reproduce with local HTTP server
heartbeat: 2026-12-30T03:05:14Z
done so far:
- reporter build 0.9.98+99802 = release tag 0.9.98.2+807 (24ac21788), updater pin a9257039
- sizes: DB schema7 split 2,168,657,753 (part-000 1,992,294,400) + bavli 470,768,597 + catalog 6,359,212 + lexical 81,035,264; part-000 end = 73% of release total
- local HTTP server repro (stall mid body / reset / ignore Range / stall forever) on BOTH dev pin e81763b and release pin a9257039: recovers or ends with PatchNetworkException after retries. No endless network hang.
next: read foreground_work timeout + silent phases (segment assembly + part hash, join in release) ; ETA text 'מחשב את הזמן הנותר…' conditions
done: prbody/dl8508-fix 83f8af4 (NOT READY, NEEDS REPORT) 2026-12-30T03:10:54Z
