# winacc30 — bridges to the accessibility components of WINDOWS (30.12, request of the repo owner of this fork)
The request: not accessibility settings inside the app; the app must follow what the user already chose in Windows. NO new setting, NO colour picker. A forum user with sensitive eyes cannot read white letters and needs yellow on black: Windows has exactly that (Settings > Accessibility > Contrast themes), and the app ignores it.
All of part A/B must do nothing at all when the Windows option is off, and nothing on other systems (macOS/Linux/Android keep what they have).

## What the coordinator found (dev 283ae3762; engine source, shell/platform/windows)
| Windows component | engine | app |
|---|---|---|
| Narrator / UIA (WM_GETOBJECT) | passes, semantics on demand | Semantics are used; quality not audited -> part C |
| Text size (Accessibility\TextScaleFactor) | passes, live (settings_plugin.cc) | MediaQuery.textScaler is used |
| Contrast theme on/off | passes AccessibilityFeatures.highContrast, on WM_THEMECHANGED | NOT read anywhere: no highContrastTheme in lib/app.dart. The engine passes only the flag, not the colours |
| Animation effects off (SPI_GETCLIENTAREAANIMATION) | NOT passed: only HighContrast is ever set in flutter_windows_engine.cc | AppMotion.reduced / reducedByPlatform are ready and used everywhere, but are always false on Windows. Only the native splash reads the option (splash_window.cpp:303) |
| Message duration (SPI_GETMESSAGEDURATION) | - | not read (UiSnack) |
| Text cursor thickness / blink (SPI_GETCARETWIDTH, GetCaretBlinkTime) | - | not read |
| Transparency effects off, always show scrollbars | - | check whether relevant |
Verify each line yourself in the PINNED engine (palmoni5/flutter otzaria-3.50.1-native.2) before you build on it.

## Rules
- Plain Win32 reads only (GetSysColor, SystemParametersInfoW, GetCaretBlinkTime): microseconds. No COM / WinRT on the UI thread, nothing heavy in main() (AGENTS.md, startup path). Measure the added startup time.
- One small module that reads the values and notifies on change; all windows of the app (second window, multi-view) follow. Changes arrive live: the engine flag does not change when the user goes from one contrast theme to ANOTHER, so WM_SYSCOLORCHANGE / WM_SETTINGCHANGE must be handled in the runner.
- Before opening Dart files read docs/agent_ui_reference.md. Colours only through the theme, no overrides in feature files.
- Check with real Windows (windows-2025 runner, time limit, own tmp/ branch): switch the theme with SystemParametersInfo(SPI_SETHIGHCONTRAST) and SPI_SETCLIENTAREAANIMATION while the app runs, and log what the app received. Never on the owner's PC.
- PRs are by problem: A and B are separate branches. In BODY.md: what was missing, how Windows users turn it on, before/after pictures, list of open PRs that touch the same files.

## Part A: wincontrast30
1. Read the 8 system colours: WINDOW, WINDOWTEXT, HOTLIGHT, GRAYTEXT, HIGHLIGHT, HIGHLIGHTTEXT, 3DFACE (button), BTNTEXT, and build ColorScheme + AppThemeData from them for highContrastTheme / highContrastDarkTheme (MaterialApp picks them by the flag), or a simpler equivalent. Brightness comes from the background colour, not from the app's light/dark choice.
2. The contrast theme replaces the app theme while it is on, also when the user chose light/dark/seed colour; switching it off returns exactly the previous theme.
3. Every surface: reader text, headings by level (their tint), links, commentators pane, search highlight, selection, chips, menus, dialogs, title bar + caption buttons, borders where a surface was told apart only by a shade, disabled items, focus ring, icons, calendar event colours, personal-note colours, native splash. Text drawn with an own colour from a book's HTML must stay readable (readable_ink.dart).
4. Contrast of text on its background is at least what the Windows theme gives; test it for the 4 built-in themes (Aquatic, Desert, Dusk, Night sky) and a custom black + yellow one.
5. WebView2 pages follow by themselves (forced-colors): check that plugins do not become unreadable from colours we send them (theme topic of the bridge). PDF pages: leave as they are, say so.
6. Tests first; pictures of reader + settings + search in Night sky and in black/yellow.

## Part B: winmotion30
1. When Windows says no animations, AppMotion.reduced, AppMotion.reducedByPlatform, MediaQuery.disableAnimations and Flutter's own widgets must all see it, from one place, live.
2. UiSnack: display time not shorter than the Windows message duration (default 5 s must change nothing for the default user).
3. Caret width / blink of the text fields only if it is small and clean; otherwise write it down as a finding.
4. Search for animations that do not go through AppMotion and would still move.

## Part C: winreader30 (audit, no code)
In the real app on windows-2025 with a UI Automation client (as Narrator sees it): title bar, navigation, library tree, reader lines, commentators pane, search results, context menu, settings, dialogs, PDF. For each: name, role, state, actions, focus order, announcements (UiSnack, search progress). Also: does Magnifier follow the keyboard focus and the text cursor (UIA focus + caret events)? Claims from the forum to check, not to believe: no accessibility action that opens a context menu; no action for selecting several reader lines; PDF text can be read by line but text selection is not exposed.
Performance: semantics already caused hangs (#5994, #8418), so every proposal needs its cost. Output: TABLE.tsv (place, what is missing, severity, size of the fix, risk), sorted, with the three that matter most.
