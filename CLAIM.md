claimed: 2026-12-29T06:22:57Z
worker: 00-B
what: flaky29b per notes/new29b.md + FIX.md (three flaky tests)
instructions: FIX.md + notes/new29b.md section flaky29b
wip: wip/fix-flaky29b (not yet)
next: setup flutter, analyse page_shape_super_commentary_wait_test, semantic_drive_files_test, link_target_report_dialog_test
heartbeat: 2026-12-29T06:29:42Z flutter+deps installed; reproducing semantic_drive_files under load
heartbeat: 2026-12-29T06:44:10Z
done so far:
- semantic_drive_files: cause = test timing (isolate sleep(2) must outlast main isolate's cancel+500ms exit wait; margin 1.46s measured). fix plan: FIFO gate instead of sleep
next: reproduce page_shape_super_commentary_wait_test under load (taskset -c 0 + busy loops)
heartbeat: 2026-12-29T06:51:40Z
- page_shape: REPRODUCED deterministically with DbReadWorker.workerSetUpForTesting = sleep(2s): 'החלפת האב ... left' fails (dropdown lacks שער הציון) -> fixed-iteration waits. fix: condition waits
heartbeat: 2026-12-29T07:19:38Z semantic fix reworked to FFI write on FIFO (kill-window race found); final runs
done: prbody/flaky29b-fix 4482dd042 (branch fix/flaky-tests-5216 @ 27ac62cfd) 2026-12-29T07:23:50Z
