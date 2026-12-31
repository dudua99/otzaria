claim off8276 by worker 00-B at 2026-12-31T16:23:06Z
instructions: WORKER.md + FIX.md + notes/dec31.md section off8276 (#8276 plugin link in offline mode)
wip: wip/fix-off8276 (not yet)
done so far: -
next: trace app.openUrl / app.getConnectivity / network gate with isOfflineMode=true
heartbeat: 2026-12-31T16:31:47Z
wip: wip/fix-off8276 073ed08d5
done so far:
- traced app.openUrl / getConnectivity / network gate with offline mode on dev 7c7efc06c
- test (3 cases) on wip passes on dev: offline -> allowlisted target asks confirmation (online it does not), one answer per call; getConnectivity isOnline=false
- "הועתקה" text not in app (lib/assets/sdk scripts)
next: write prbody/off8276-fix (NOT READY: plugin code; text for author; maintainer question on offline dialog)
done: prbody/off8276-fix 8235ee519 (2026-12-31T16:32:32Z)
