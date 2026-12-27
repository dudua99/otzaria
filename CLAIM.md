claim: fix-8329
time: 2026-12-27T11:52:48Z
worker: 00-F
what: scout #8329 (dragged text preview does not always appear)
wip: wip/fix-8329 (none yet)
instructions: FIX.md + issue #8329 + QUEUE row
next: read issue, reproduce
heartbeat: 2026-12-27T11:56:41Z
done so far:
- issue read (0 comments, video not attached); code read: selected_text_drag.dart _startSystemDrag, vendored super_native_extensions win32 drag.rs
- win32 _start_drag cancels when the primary button is already up (GetAsyncKeyState) -> release before native start = no drag, by design (tests in selected_text_drag_release_test.dart)
next: widget test with slow prepare (scout), then prbody/8329-fix NOT READY/report
done: prbody/8329-fix 0424b1b756ac57165821fb700009faedba412f1f (NOT READY, NEEDS REPORT) 2026-12-27T12:02:46Z
