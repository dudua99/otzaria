######## flutter_inappwebview#74 [linux] Hebrew typed in WebView comes out as Arabic: non-Latin-1 keysyms missing 0x01000000 offset by aagprojectsteam-max
## Bug
On Linux, typing Hebrew into any text field inside a WebView (for example the "Hameshiv" plugin in Otzaria) inserts **Arabic** letters instead of Hebrew ones.
## Environment
- Otzaria on Ubuntu 26.04, GNOME/Wayland, keyboard layouts `us` + `il` (IBus `xkb:il::heb`). No Arabic layout is installed.
- The page in the WebView does no input conversion of its own.
## Root cause
`flutter_inappwebview_linux/lib/src/in_app_webview/key_mappings.dart`, `getX11Keysym()`, returns the raw Unicode code point as the X11/XKB keysym for any character in `0x00a0..0xffff`:
```dart
// Extended Latin and other Unicode characters (keysym = Unicode codepoint)
if (codeUnit >= 0x00a0 && codeUnit <= 0xffff) {
  return codeUnit;
}
```
That is only true for Latin-1 (`0x20..0xff`). For every other character the keysym must be `0x01000000 + codepoint` (see `xkbcommon-keysyms.h` / X11 `keysymdef.h`, "Unicode characters" section).
Hebrew letters are `U+05D0..U+05EA`. Passed raw, `0x05D0..0x05EA` fall into the legacy **Arabic** keysym block (`0x05ac..0x05f2`, e.g. `0x05d4` = `XK_Arabic_ha`), so WebKit inserts Arabic characters. The same bug affects every non-Latin-1 script (Cyrillic, Greek, etc. map to other legacy blocks).
The `keyLabel` fallback at the end of the same function has the identical 
--- aagprojectsteam-max 2026-11-30T12:24: Verified on a real install (Otzaria 0.9.98.3, Ubuntu 26.04, Hebrew layout): applying exactly the proposed conversion — keysyms 0x100..0xFEFF sent as 0x01000000 | codepoint — makes Hebrew typing work correctly in plugin WebViews (tested in the Hameshiv plugin). Latin letters, Backspace and Delete are unaffected.
I tested it as a local LD_PRELOAD wrapper around wpe_event_keyboard_new, so the Dart c
