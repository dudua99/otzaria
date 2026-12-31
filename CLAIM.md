claim: hang8547 fix
time: 2026-12-31T05:53:12Z
worker: 00-F
instructions: FIX.md + notes/dec31.md section hang8547
next: read notes, reproduce
heartbeat: 2026-12-31T06:00:31Z
done so far:
- issue #8547 read (public): one sample, stack _rejectEditDuringProcessQuit+0x0 <- _endCorrectionSessions+0x74 <- _onUninstallPluginRequested; triage: memory pressure (ws 105MB vs private 1192MB), other hangs in other trivial frames
- on dev the uninstall path no longer calls _endCorrectionSessions (3dc874023, 29.12): purgeOwner moved into PluginInstallerService.finishRemoval
- measurement test test/perf_tmp/purge_stall_8547_test.dart (env SESSIONS/EDITS/LEN): max main-loop gap during purgeOwner. S=1 E=10: gap 2.8ms
- env: needs apt libgtk-3-dev for super_native_extensions native build
next: measure S=32 E=500 L=2000 on dev and on tag 0.9.98.3+809, under 1GB memory limit

takeover: 2026-12-31T07:23:17Z from fea3fd2 (worker 00-B)
instructions: FIX.md + notes/dec31.md section hang8547
next: read notes + prior findings, measure purge stall
heartbeat: 2026-12-31T07:30:45Z (00-B)
done so far (00-B):
- code: purgeOwner main-thread part = null check + removeOwner (<=32 sessions, unawaited _end) + _finalizing loop; repository.purge runs in its own isolate in production (PluginCorrectionDraftRepository.isolate). Same in 0.9.98.3+809.
- measure test/perf_tmp/purge_stall_8547_test.dart (not committed; env SESSIONS EDITS LEN MODE=remove). dev aa70ad07f: S=32 E=500 L=2000 sync_prefix 3.07ms, max loop gap 10.2ms (direct sqlite on main thread = upper bound)
next: same on tag 0.9.98.3+809 + MODE=remove + under cgroup 1GB; then prbody/hang8547-fix NOT READY (no code cause, memory pressure)
done: prbody/hang8547-fix 253020cc0 (NOT READY, no code cause: memory pressure; numbers in VERDICT)
