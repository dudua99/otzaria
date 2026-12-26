claim: fix-8239s
time: 2026-12-26T20:45:51Z
worker: 00-W1
what: 8239s — keep offline staged-data install button in ready state (PR #8239 branch fix/semantic-offline-buttons-8173)
instructions: FIX.md + notes/8239s.md
wip: wip/fix-8239s (none yet)
done so far:
- claimed
next: setup flutter, write failing test
heartbeat: 2026-12-26T20:52:16Z
wip: wip/fix-8239s 70db5c25abeb9baa85f3894142f34ed76c834bac
done so far:
- flutter 3.50.1 in /opt/flutter, libgtk-3-dev needed (apt) for super_native_extensions hook
- root cause confirmed: _compute reports stagedDataFound only in needsDownload; scheduleVectorsUpdate is only called after an in-app library update (app_scope_providers), so after the offline assistant the button is the only path
- failing tests committed on wip (test/settings/panels/semantic_data_panel_offline_test.dart, 3 new)
next: run the test file (expect fail), then fix: _compute ready -> stagedDataFound: staged release for current library version not installed + payload; panel ready button shown offline when staged, text 'התקן'
