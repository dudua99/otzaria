claim: fix-speed79
time: 2027-01-01T14:14Z
worker: 00-B
what: speed79 perf (notes/jan01.md section speed79), branch perf/settingsopen-0101 on #8678 head 0b92e019e
instructions: FIX.md + notes/round29.md perf29 rules + notes/jan01.md speed79 (rules of speed43-45, 11:10Z)
wip: wip/fix-speed79 (not yet)
heartbeat: 2027-01-01T14:29:12Z
done so far:
- older TABLEs read (speed34/47/57/62): open + tab switch build everything in first frame; re-checked with widget probe: after-frame work = animations only
- library tab: default-path setState coalesces with other loads in test; no measurable gain -> dropped
- FOUND: system tab open -> BackupService.analyzeBackupStatus decodes whole latest backup (Isolate.run json) + compares settings/workspaces/plugins/notes DB/bookmarks when backup age >24h, but hasSignificantChanges is read only when age inDays > 7 (system_settings_tab.dart _buildAutoBackupSubtitle). Fix: early return at inDays <= 7.
next: count test (fails on base), fix, timing of analyze with a realistic backup, related tests
done: prbody/speed79-fix b546a3e (scout, no change; wip/fix-speed79 10c4a88) 2027-01-01T14:31:30Z
