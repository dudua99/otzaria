claim: fix-8257b
time: 2026-12-27T05:02:46Z
worker: 00-W7
instructions: FIX.md + notes/ms27.md section 8257b
plan: #8257 shortcuts dead after restart (native focus / lost key-up)
next: read notes, reproduce
heartbeat: 2026-12-27T05:50Z
done so far:
- engine (3.50.1 keyboard_key_embedder_handler.cc:228) synthesizes key-up on a fresh native down of a key it still holds: a stuck non-modifier self-heals when FLUTTERVIEW gets the key again
- Ctrl+Tab / Ctrl+W do NOT compare the full pressed set (matchesShortcut / isControlPressed); LogicalKeySet shortcuts (Ctrl+F text_book_screen.dart:2916 etc.) DO
- Windows: library releases focus from host on hide (native_focus.h releaseFocusFromHost via syncHostWindowVisibility); native requestFocus/MoveFocus has no visibility check; Dart returnKeyboardFromHiddenPluginWebView is macOS-only
next: check #8179 vs bee86f422, write tests, decide READY / NOT READY
done: prbody/8257b-fix c336b3237 (NOT READY, Windows check)
