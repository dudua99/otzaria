claim fix-6563z
started: 2026-12-22T17:56:38Z
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/6563.md
wip: wip/fix-6563z (none yet)
next: read notes, reproduce
2026-12-22T17:59:16Z heartbeat: flutter/flutter#193026 still OPEN (refs/pull/193026/merge exists, 22.12). Plan: app-side explicit-touch-tap fix: Dart global pointer route (touch/stylus tap hit-tests a writable RenderEditable, then focus lands in it) -> channel otzaria/touch_keyboard show/hide -> runner IInputPaneInterop::GetForWindow + IInputPane2::TryShow/TryHide (WRL ABI, no exceptions). Branch fix/windows-touch-keyboard-6563 (local). Result likely READY-with-WINDOWS-LOCAL-CHECK.
next: write lib/core/windowing/windows_touch_keyboard.dart + test, runner touch_keyboard.cpp
2026-12-22T18:10:44Z heartbeat: wip/fix-6563z 37acb37ec (test cda832589 fails on dev: missing WindowsTouchKeyboard; 10/10 pass on fix). touch_keyboard.cpp syntax-checked with mingw + SDK stub (mingw lacks inputpaneinterop.h). Flutter at /root/flutter, rust 1.99.0 + libgtk-3-dev needed for flutter test.
next: related suites test/core/windowing + test/installer branch vs base (/root/wt/base), ui_lint, merge-tree, prbody/6563z-fix with WINDOWS-LOCAL-CHECK
2026-12-22T18:19:04Z done: prbody/6563z-fix 1abeb9b (READY + WINDOWS-LOCAL-CHECK; branch fix/windows-touch-keyboard-6563 @ 37acb37ec6)
