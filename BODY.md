# 8257b — Ctrl+Tab / Ctrl+W dead in a restored smart-search tab (#8257), round 2 (notes/ms27.md)

## Result: NOT READY, needs the Windows check in VERDICT line 2

I answered the questions of ms27.md from the code (upstream/dev 5d32e38bf, Flutter 3.50.1, flutter_inappwebview @ 7db7001ed).

### 1. Does any shortcut compare the full pressed set (so a stuck W or Tab would block it)?
- **Ctrl+Tab**: no. `lib/shortcuts/keyboard_shortcuts.dart` ~742 checks `event.logicalKey == tab` plus the modifier flags only.
- **Ctrl+W** (close-tab) and every other configurable shortcut: no. `ShortcutHelper.matchesShortcut` (`lib/shortcuts/shortcut_helper.dart:194`) checks the event's main key and the modifier flags only.
- Modifier flags can't go stale: the Windows embedder resyncs Ctrl/Shift/Alt/Win from `GetKeyState` on every event (`SynchronizeCriticalPressedStates`).
- A stuck **non-modifier** key heals by itself: when FLUTTERVIEW gets a fresh WM_KEYDOWN of a key the engine still holds, the engine first sends a synthesized key-up (`engine/src/flutter/shell/platform/windows/keyboard_key_embedder_handler.cc:228`, "This happens if the window lost focus before it could receive the key up").
- Shortcuts that DO compare the full set: the `LogicalKeySet` bindings: Ctrl+F in `text_book_screen.dart:2916/2919`, plus `combined_book_screen.dart:2718`, `simple_text_viewer.dart:3586`, `personal_note_editor.dart:665`. A stuck W or Tab blocks them until that key is pressed again with the focus in Flutter. These are not the shortcuts of #8257.
- **Conclusion:** `pressedKeys: [W, Tab]` at report time means the key-ups went to another Win32 window. No W or Tab press reached FLUTTERVIEW after that, up to the report. The dead shortcuts mean the keys aren't reaching Flutter at all. A blocked pressed set doesn't explain them.

### 2. Who can hold the native focus once the shown tab isn't a plugin tab?
What already exists on Windows:
- The library hands the focus back to the Flutter view whenever a WebView host is hidden: `native_focus.h` `releaseFocusFromHost`, called from `InAppWebView::syncHostWindowVisibility`. It runs on pause/resume (`notifyVisibilityChanged`) and on `setHostWindowHidden` (the platform view leaves the screen or goes under a cover). It also runs on an unresponsive renderer.
- In `pause()`, `applyPendingBrowserState()` (put_IsVisible(FALSE), which moves the focus from the input window to the host) runs before `notifyVisibilityChanged` → release. That order is right.
- `returnKeyboardFromHiddenPluginWebView` (25fdbd9e6, #2945) is macOS-only on purpose: the commit says "בשאר הפלטפורמות אין קריאה" (no call on the other platforms). Windows relies on the library release above.
- Deferred focus requests are re-checked against visibility in Dart (`requestKeyboardFocus` → `shouldMoveKeyboardFocusToPlugin`). `_suspendForeground` cancels a remembered request.

Gaps I found (not proven to be the cause):
- **G1, library:** `InAppWebView::requestFocus()` / `requestFocusIfNeeded()` (`in_app_webview.cpp` ~4556) call `MoveFocus` with no check of `visibilityState_.shouldBeVisible()` or of the host window's visibility. If a MoveFocus lands after the host was hidden, the focus goes into a hidden WebView, and nothing releases it until a click. Plugin keyboard handoff (Ctrl+Tab / Ctrl+W into a plugin tab) followed by a quick switch away is the case that fits "switch into a plugin tab loses the key-up".
- **G2, app:** `_suspendForeground` awaits the JS `plugin.suspended` event (up to 3 s) before the native pause. It also runs behind the resume of the new tab, in `_serializeInstanceLifecycle`. If the platform view also stays "shown" for the library in that window (no `setHostWindowHidden(true)`), the WebView keeps the keys for that time. At startup, with WebView2 still busy, this window can be long.
- Prewarm (`WebViewEnvironment.prewarm` / `useTempWebView`) creates a windowed controller under the environment-manager HWND and sets put_IsVisible(false) right away. I didn't find a path where it takes the focus, but WebView2 taking focus on creation is a known upstream behaviour. Worth seeing in the Windows log.

The coordinator already found that the symptom reproduces only when the Win32 focus leaves FLUTTERVIEW. The step that decides which of G1/G2/other it is: log which window holds the focus, and whether it's visible, while the shown tab isn't a plugin tab. Exact steps are in VERDICT line 2. Under NO GUESSING I didn't push a speculative fix.

### 3. #8179 (Ctrl+K works only after a click in the text)
`git tag --contains bee86f422` → `0.9.98+801`, `0.9.98.2+807`, `0.9.98.3+809`. The reporter's build is 0.9.98+99803 (0.9.98.3), so it already had bee86f422. bee86f422 does **not** fix #8179. It may be the same Win32-focus mechanism. The same log would show it.

### Previous round
prbody/8257-fix (fix/semantic-search-tab-shortcuts-8257 @ d7d19e38d) makes the smart-search tab request Flutter focus when it's shown. The coordinator's Windows check found it doesn't help once the Win32 focus is outside FLUTTERVIEW. That fits the analysis above: Flutter-side focus can't move the Win32 focus.
