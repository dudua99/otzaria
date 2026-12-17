2026-12-17T19:53:46Z worker 00-F: fix #7688 per FIX.md + notes/7688.md (first-run window default size clamp to work area)
2026-12-17T20:03:55Z progress
wip: wip/fix-7688 3c65f512b
instructions: FIX.md + notes/7688.md
done so far:
- failing test (commit 1): test/core/window_persistence_test.dart group 'הפעלה ראשונה במסך קטן (#7688)' — first-run setSize(1280x720) ignores the work area of the display center() uses (cursor display, else primary); fails on upstream/dev e9d50c3de
- root cause: 89dfcd89c (first-run setSize(1280,720)+center moved to Dart, no work-area fit); window_manager center() puts top at visibleTop+(visibleH-720)/2 <0 when screen is small
next: fix in WindowPersistenceBinding.applyRestoredBounds first-run branch: size = min(defaultSize, visibleSize of that display); then related suites, analyze/format/ui_lint, prbody/7688-fix
2026-12-17T20:10:16Z done: prbody/7688-fix 8d29ed5a588294f2432e0870b770e12ae75dd280 (branch fix/first-run-window-fits-work-area-7688 @ 725305725; wip/fix-7688 holds only the first draft test commit)
