claim: fix-7670
worker: 00-C
started: 2026-12-17T12:08:49Z
wip: wip/fix-7670 (none yet)
instructions: FIX.md + notes/7670.md
done so far:
- claimed
next: setup flutter, history of pdf_book_bloc watchdog
heartbeat: 2026-12-17T12:11:06Z
findings:
- reporter path = not-opened path (slow msg then error): watchdog 3s LoadSlow + 6s DocumentLoadFailed(autoRetry:false); open NOT aborted (viewer stays mounted, 763451a6f/0f81a5644), retry only re-shows spinner; in-flight open completes => "retry works"
- why lately: 4f2e99668 (#6568, 2.12, not in 0.9.98.3) moved font prep (loadPagesProgressively of all pages + dispose/reopen when fonts missing) before publish => inside the 9s window
- plan: no timer failure before document opened; slow msg at 3s, error only after a long stuck ceiling (60s); opened-not-ready autoRetry path unchanged
next: flutter (~/flutter 3.50.1) pub get, failing fake-clock test in test/pdf_book/pdf_book_bloc_test.dart, fix bloc
