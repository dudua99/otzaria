DONE

# Real-app shots #7883 (7883z)

Ubuntu 24.04 native cloud, x86_64, 4 CPU, 15 GiB; Flutter 3.50.1; Rust 1.99.0 toolchain; CI Build (Linux) apt deps + clang-14; WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib. Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset. Library v41-20261126162443 DB only (sha256 verified). Window 1400x900, DPR 1.0.

BEFORE = upstream/dev f4a5074dc78cfa604caf20700db7bf02680f2625. AFTER = same + cherry-picks of 35eba8b90 (test) and 937272abf (fix) -> local f3f3f8691 (never pushed).

Plugin: docs/plugin-sdk/examples/design-gallery packed as .otzplugin; in the PACKAGED COPY only minAppVersion 0.9.99->0.9.98 and ui.setFullscreen->ui.showMessage (as in 7673c). Installed via InstallPluginRequested(isUserInitiated) + tapping התקן. Scenario: book ברכות + pinned ToolTab of the plugin; shot 1; DisablePluginRequested; shot 2.

Deviation: the first AFTER run started with a leftover pinned plugin tab (CloseAllTabs keeps pinned tabs); its shots were discarded (both plugin tabs closed on disable there too). The harness now removes all tabs at start; AFTER was re-run and is used.
Indexing toast 'אינדוקס ספרים' visible in all shots (no index downloaded).

PNGs qa-shots/7883z-real @ f15d358ef1d096731fc8b670ec7c7570d2bef237:
after_1_pinned_enabled.png 1400x900
after_2_after_disable.png 1400x900
before_1_pinned_enabled.png 1400x900
before_2_after_disable.png 1400x900
compare_after_disable.png 2800x900

## [SHOTS] before
```
[SHOTS] phase=before lib=/root/.local/share/otzaria/books archive=/tmp/w/design-gallery.otzplugin exists=true
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
[SHOTS] before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[SHOTS] pluginState -> PluginSystemInstallRequiresPermissions
[SHOTS] pluginState -> PluginSystemLoading
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] installed via InstallPluginRequested + התקן
[SHOTS] plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
[SHOTS] enabled tabs=[TextBookTab:ברכות, ToolTab:גלריית עיצוב(pinned)] current=1 galleryTitleTexts=1 disabledMsg=0 closeTabBtn=0
[SHOTS] pre-shot before_1_pinned_enabled navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[SHOTS] ready before_1_pinned_enabled window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] after disable: plugin tab index=1
[SHOTS] disabled tabs=[TextBookTab:ברכות, ToolTab:גלריית עיצוב(pinned)] current=1 galleryTitleTexts=1 disabledMsg=1 closeTabBtn=1
[SHOTS] pre-shot before_2_after_disable navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[SHOTS] ready before_2_after_disable window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] finished
15:02:04 watching /tmp/shots_before
15:05:42 captured before_1_pinned_enabled wid=8388611 size=1400x900
15:05:51 captured before_2_after_disable wid=8388611 size=1400x900
15:05:56 finished
```
## [SHOTS] after (used)
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books archive=/tmp/w/design-gallery.otzplugin exists=true
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
[SHOTS] leftover tabs: []
[SHOTS] tabs at start: 0
[SHOTS] after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
[SHOTS] enabled tabs=[TextBookTab:ברכות, ToolTab:גלריית עיצוב(pinned)] current=1 galleryTitleTexts=1 disabledMsg=0 closeTabBtn=0
[SHOTS] pre-shot after_1_pinned_enabled navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_1_pinned_enabled window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] after disable: plugin tab index=-1
[SHOTS] disabled tabs=[TextBookTab:ברכות] current=0 galleryTitleTexts=0 disabledMsg=0 closeTabBtn=0
[SHOTS] pre-shot after_2_after_disable navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_2_after_disable window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] finished
15:10:07 watching /tmp/shots_after
15:11:04 captured after_1_pinned_enabled wid=8388611 size=1400x900
15:11:14 captured after_2_after_disable wid=8388611 size=1400x900
15:11:18 finished
```
## [SHOTS] after run 1 (discarded)
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books archive=/tmp/w/design-gallery.otzplugin exists=true
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
[SHOTS] after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
[SHOTS] enabled tabs=[ToolTab:גלריית עיצוב(pinned), TextBookTab:ברכות, ToolTab:גלריית עיצוב(pinned)] current=2 galleryTitleTexts=2 disabledMsg=0 closeTabBtn=0
[SHOTS] pre-shot after_1_pinned_enabled navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_1_pinned_enabled window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] after disable: plugin tab index=-1
[SHOTS] disabled tabs=[TextBookTab:ברכות] current=0 galleryTitleTexts=0 disabledMsg=0 closeTabBtn=0
[SHOTS] pre-shot after_2_after_disable navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready after_2_after_disable window=1400x900 errorWidgets=0
[SHOTS] pluginState -> PluginSystemLoaded
[SHOTS] finished
```
