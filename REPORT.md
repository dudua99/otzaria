DONE

# Real-app check #7883 round 2 (7883s)

Ubuntu 24.04 native cloud, x86_64, 4 CPU; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); CI Build (Linux) apt deps + clang-14; WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib. Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset. Library v41-20261126162443 DB only (sha256 verified, no index). Window 1400x900, DPR 1.0.

BEFORE = c34388b53 (head reviewed in PR #8073, 5e3b3bbf1, merged with upstream/dev 4badfe05e). AFTER = 5c7ca496e (fix/close-disabled-plugin-tabs-7883). Same build dir, same data root.

Plugin: docs/plugin-sdk/examples/design-gallery packed as .otzplugin (packaged copy only: minAppVersion 0.9.99->0.9.98, ui.setFullscreen->ui.showMessage, as in 7883z).

Scenario: saved workspace 'ב-7883' = [plugin tab, שבת]; window 1 = [ברכות, plugin tab (pinned)]; ברכות closed by hand; disable through togglePluginEnabled (real dialog, shot 1, tap השבת); Ctrl+Shift+T twice (shot 2 after the first); EnablePluginRequested; SwitchToWorkspace to 'ב-7883' (shot 3).

Not as planned:
- Second window: WindowOpener.current.openWindow returned false on Linux (no multi-view owner on this runner), so gap 2 (other window) is covered only by the unit tests (two real PluginSystemBlocs on a real DB, and the warning with a registered InProcessTabDrops target). Windows check needed for a real second window.
- Ctrl+Shift+T: the harness sends the real key; when neither the tabs nor the history changed it also sends RestoreLastClosedTab (the event the shortcut sends, keyboard_shortcuts.dart). In AFTER press #1 worked by key. In BEFORE every press left everything unchanged (the plugin tab is restored and closed+recorded again by the listener), which is exactly the review's finding.
- Earlier runs (discarded): run 1 BEFORE without the key fallback, and one BEFORE/AFTER pair whose watcher had no DISPLAY (no PNGs). Logs matched the final runs. Leftover workspaces from earlier runs appear in the logs ('ב-7883' twice); the harness deletes all non-active workspaces at start.

PNGs qa-shots/7883s-real @ 34953e82dffe733dc13e4194fc6f84e06103a680:
after_1_disable_dialog.png 1400x900
after_2_after_ctrl_shift_t.png 1400x900
after_3_workspace_b_after_reenable.png 1400x900
before_1_disable_dialog.png 1400x900
before_2_after_ctrl_shift_t.png 1400x900
before_3_workspace_b_after_reenable.png 1400x900
compare_2_ctrl_shift_t.png 2800x900
compare_3_workspace.png 2800x900

## [SHOTS] before
```
[SHOTS] phase=before lib=/root/.local/share/otzaria/books archive=/tmp/claude-0/design-gallery.otzplugin exists=true
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
[SHOTS] start workspaces=[ב-7883:1] tabs=0 closed=0 otherWindows=[]
[SHOTS] before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
[SHOTS] second window opened=false peers=[]
[SHOTS] before disable window1 tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] disable dialog: dialogs=1 warningTexts=1
[SHOTS] pre-shot before_1_disable_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
[SHOTS] ready before_1_disable_dialog window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] after disable window1 tabs=[] closedHistory=[ToolTab:גלריית עיצוב(pinned), TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] Ctrl+Shift+T #1: key had no effect, sending RestoreLastClosedTab
[SHOTS] after Ctrl+Shift+T #1 window1 tabs=[] closedHistory=[ToolTab:גלריית עיצוב(pinned), TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] pre-shot before_2_after_ctrl_shift_t navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready before_2_after_ctrl_shift_t window=1400x900 errorWidgets=0
[SHOTS] Ctrl+Shift+T #2: key had no effect, sending RestoreLastClosedTab
[SHOTS] after Ctrl+Shift+T #2 window1 tabs=[] closedHistory=[ToolTab:גלריית עיצוב(pinned), TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] re-enabled, switched to ב-7883 window1 tabs=[ToolTab:גלריית עיצוב, TextBookTab:שבת] closedHistory=[ToolTab:גלריית עיצוב(pinned), TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883:[], ב-7883*:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] pre-shot before_3_workspace_b_after_reenable navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready before_3_workspace_b_after_reenable window=1400x900 errorWidgets=0
[SHOTS] finished
00:06:50 watching /tmp/shots_before
00:07:46 captured before_1_disable_dialog wid=8388611 size=1400x900
00:07:59 captured before_2_after_ctrl_shift_t wid=8388611 size=1400x900
00:08:20 captured before_3_workspace_b_after_reenable wid=8388611 size=1400x900
00:08:21 finished
```

## [SHOTS] after
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books archive=/tmp/claude-0/design-gallery.otzplugin exists=true
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
[SHOTS] start workspaces=[ב-7883:2] tabs=0 closed=0 otherWindows=[]
[SHOTS] after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
[SHOTS] second window opened=false peers=[]
[SHOTS] before disable window1 tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[ToolTab:גלריית עיצוב, TextBookTab:שבת], ב-7883:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
[SHOTS] disable dialog: dialogs=1 warningTexts=1
[SHOTS] pre-shot after_1_disable_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
[SHOTS] ready after_1_disable_dialog window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] after disable window1 tabs=[] closedHistory=[TextBookTab:ברכות] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[TextBookTab:שבת]]
[SHOTS] after Ctrl+Shift+T #1 window1 tabs=[TextBookTab:ברכות] closedHistory=[] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[TextBookTab:שבת]]
[SHOTS] pre-shot after_2_after_ctrl_shift_t navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_2_after_ctrl_shift_t window=1400x900 errorWidgets=0
[SHOTS] Ctrl+Shift+T #2: key had no effect, sending RestoreLastClosedTab
[SHOTS] after Ctrl+Shift+T #2 window1 tabs=[TextBookTab:ברכות] closedHistory=[] window2 tabCounts=[] workspaces=[ב-7883*:[TextBookTab:שבת], ב-7883:[TextBookTab:שבת]]
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] re-enabled, switched to ב-7883 window1 tabs=[TextBookTab:שבת] closedHistory=[] window2 tabCounts=[] workspaces=[ב-7883:[TextBookTab:ברכות], ב-7883*:[TextBookTab:שבת]]
[SHOTS] pre-shot after_3_workspace_b_after_reenable navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_3_workspace_b_after_reenable window=1400x900 errorWidgets=0
[SHOTS] finished
00:08:21 watching /tmp/shots_after
00:09:15 captured after_1_disable_dialog wid=8388611 size=1400x900
00:09:29 captured after_2_after_ctrl_shift_t wid=8388611 size=1400x900
00:09:49 captured after_3_workspace_b_after_reenable wid=8388611 size=1400x900
00:09:50 finished
```
