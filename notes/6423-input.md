# #6423 [linux] App keyboard shortcuts don't work while a plugin tab (WebView) is focused
filed: 2026-11-30 by aagprojectsteam-max | labels:  | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

## Bug

On Linux, while a **plugin tab** is focused, none of Otzaria's keyboard shortcuts work (e.g. `Alt+X` close tab, `Ctrl+1` locate source, and the rest). They work again only after focus leaves the plugin's WebView.

## Cause

`KeyboardShortcuts` (`lib/shortcuts/keyboard_shortcuts.dart`) dispatches app shortcuts from a `FocusManager` **late** key-event handler, which runs only if no widget in the focus tree handled the event.

The Linux WebView widget in the fork, `flutter_inappwebview_linux/lib/src/in_app_webview/custom_platform_view.dart`, `_handleKeyEvent`, forwards **every** key event to WPE and then always returns `KeyEventResult.handled`:

```dart
_controller._sendKeyEvent(type, keyCode, scanCode, modifiers, characters);
return KeyEventResult.handled;
```

So while the WebView has focus, the late handler never sees any key, and every app shortcut is swallowed.

## Suggested fix (either side)

**A. In the fork (`_handleKeyEvent`)** — keep forwarding to WPE, but return `KeyEventResult.ignored` for chords that are not text-editing keys, so the app's late handler also gets them:

```dart
final hasCtrl = HardwareKeyboard.instance.isControlPressed;
final hasAlt = HardwareKeyboard.instance.isAltPressed;
final hasMeta = HardwareKeyboard.instance.isMetaPressed;
const editingKeys = {
  LogicalKeyboardKey.keyA, LogicalKeyboardKey.keyC, LogicalKeyboardKey.keyV,
  LogicalKeyboardKey.keyX, LogicalKeyboardKey.keyZ, LogicalKeyboardKey.keyY,
  LogicalKeyboardKey.arrowLeft, LogicalKeyboardKey.arrowRight,
  LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowDown,
  LogicalKeyboardKey.home, LogicalKeyboardKey.end,
  LogicalKeyboardKey.backspace, LogicalKeyboardKey.delete,
};
final isChord = hasCtrl || hasAlt || hasMeta;
final isFunctionKey = event.logicalKey.keyId >= LogicalKeyboardKey.f1.keyId &&
    event.logicalKey.keyId <= LogicalKeyboardKey.f24.keyId;
if ((isChord && !editingKeys.contains(event.logicalKey)) || isFunctionKey) {
  return KeyEventResult.ignored; // already sent to WPE; let app shortcuts run too
}
return KeyEventResult.handled;
```

(Alt+Shift, the usual layout switch, is modifiers only and is unaffected.)

**B. In Otzaria** — in `_handleEarlyKeyEvent`, when the primary focus is inside a plugin WebView, match the configured app shortcuts there (before the WebView gets the key) and leave plain typing / editing chords to the WebView.

A keeps the change local to the WebView; B gives the app full control over which chords win. Either fixes it.

## Steps to reproduce

1. Linux build, open any plugin tab (e.g. Hameshiv) and click inside it.
2. Press `Alt+X` (or `Ctrl+1`, `Ctrl+W`, a tab-number shortcut…).
3. Nothing happens. Click a book tab and the same shortcut works.

Related: #2945 (macOS focus after opening a book from a plugin — a different cause).

## Comments
**aagprojectsteam-max** 2026-11-30T14:34:
Proposed fix (option A): Otzaria/flutter_inappwebview#75

