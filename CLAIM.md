claim fix-6563z
started: 2026-12-22T17:56:38Z
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/6563.md
wip: wip/fix-6563z (none yet)
next: read notes, reproduce
2026-12-22T17:59:16Z heartbeat: flutter/flutter#193026 still OPEN (refs/pull/193026/merge exists, 22.12). Plan: app-side explicit-touch-tap fix: Dart global pointer route (touch/stylus tap hit-tests a writable RenderEditable, then focus lands in it) -> channel otzaria/touch_keyboard show/hide -> runner IInputPaneInterop::GetForWindow + IInputPane2::TryShow/TryHide (WRL ABI, no exceptions). Branch fix/windows-touch-keyboard-6563 (local). Result likely READY-with-WINDOWS-LOCAL-CHECK.
next: write lib/core/windowing/windows_touch_keyboard.dart + test, runner touch_keyboard.cpp
