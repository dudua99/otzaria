claim: fix-btn-launch
time: 2026-12-24T10:18:45Z
worker: 99-U8
instructions: WORKER.md, notes/round24.md, notes/btn.md, notes/btn-areas.md (btn-launch)
wip: wip/fix-btn-launch (not yet)
done so far: probe env + v44 library ready in this container (from btn-reader)
next: scenario for nav rail buttons / full screen / tour / work-status; baseline normal+weak

update 2026-12-24T10:33:18Z:
done so far: scenario integration_test/action_probe/launch_test.dart (8 actions: nav library/reading/search/find-ref/tools/extensions/settings, full screen); normal run 1 done: ui block 30-43 ms medians, widgets 1.5k-7.7k; post-action CPU is mostly llvmpipe raster + setup's book-open background work
next: normal run 2 (running), weak run, then prbody/btn-launch-fix
heartbeat: 2026-12-24T10:34:22Z (loop)

done: prbody/btn-launch-fix f9e4348 (SCOUT DONE) 2026-12-24T10:46:21Z
