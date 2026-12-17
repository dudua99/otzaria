DONE

# 7673c — real Linux app shots of the plugin install confirmation dialog (issue #7673)

## Environment
Ubuntu 24.04.5 LTS native (cloud), x86_64, 4 cores, 15 GiB; Flutter 3.50.1 (/root/flutter); rustc 1.100.1 (rustup stable) + 1.99.0 toolchain present; deps of CI job "Build (Linux)" via apt (noble) + clang-14 alternatives; WPE 2.48.7 SDK (release-URL fallback, sha256 ca7e706c… verified; api.github.com 403) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) in /opt/wpe-sdk/lib; `pkg-config --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0` OK.
Xvfb :99 1920x1080x24 + openbox (dbus-launch); LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE/RUST_LIB_BACKTRACE unset; fc-match "Noto Sans Hebrew": NotoSansHebrew-Regular.ttf "Noto Sans Hebrew" "Regular". No GDK_SCALE → DPR 1.0.
Run: `flutter test integration_test/shots_7673c_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=… --dart-define=PHASE=… --dart-define=ARCHIVE=/root/work/design-gallery.otzplugin` in a separate worktree /home/user/shots (test file local only, never committed to a code branch).

Library: SeforimLibrary v41-20261126162443, DB only (part sha256 9ab3a8f4…/ae0cd413…, combined f768b8f8… verified) → $HOME/.local/share/otzaria/books/seforim.db. No search index; auto index set off by the test.

BEFORE = upstream/dev e0293da15e5f3a0bcbe2fe9e67a5b9ab687bc2cf. AFTER = feat/plugin-install-disclaimer-7673 head eefd05d28ecd7ea4e8ad3a3c345e4f51fe9b781c (= dev + 60eaa59de test + eefd05d28 change; checked out directly, no cherry-pick).

Window sizes (windowManager.setSize, logged back from windowManager.getSize and the Flutter view): wide 1400x900, narrow 600x900; DPR 1.0; captured client window 1400x900 / 600x900 (xdotool + import -window).

How the dialog was opened: real package built from docs/plugin-sdk/examples/design-gallery (zip, manifest.json at root, `.otzplugin`), then `context.read<PluginSystemBloc>().add(InstallPluginRequested(archive, isUserInitiated: true))`. State went Loaded → PluginSystemInstallRequiresPermissions → MainWindowScreen showed PluginInstallScreen (first install, prev=null). Closed each time with the dialog's own "ביטול" (state → Loading → Loaded; plugin never installed). Theme via SettingsBloc UpdateThemeMode.

## Not as planned / deviations
- The example manifest declares `minAppVersion: 0.9.99` but the app at both SHAs is 0.9.98.3, so prepareInstall rejected it ("התוסף דורש אוצריא בגרסה 0.9.99 לפחות, אך מותקנת 0.9.98.3"). In the PACKAGED COPY only (/root/work/pkg) minAppVersion was lowered to 0.9.98; the validator then rejected js/gallery.js for using `ui.setFullscreen` (exists from 0.9.99), so in the packaged copy `ui.setFullscreen` → `ui.showMessage` (2 occurrences in js/gallery.js). Manifest id/name/author (אוצריא)/homepage/version/permissions unchanged. Nothing in the repo changed.
- First BEFORE runs: (1) dialog did not open (the version rejection above; diagnosed via a direct PluginInstallerService().prepareInstall call in the test); (1) also showed the "אינדוקס ספרים" indexing toast on the very first app start. Final runs: no indexing text, no progress indicator, no snackbar, errorWidgets=0.
- In AFTER the dialog body is scrollable (pixels=0 max=87 viewport=644): the bottom of the "הרשאות" section is below the fold in the shot (banner, contact tile and developer line are fully inside the window, see rects). BEFORE fits without scrolling (max=0).
- During the 1400→600 resize, a transient debug assertion was printed from the library grid (lib/library/view/grid_items.dart:1490 `childAspectRatio > 0`) in both phases — pre-existing on dev, during the resize frame only; errorWidgets=0 at every shot.
- Crops: dialog card rect = outermost Material above the title that is smaller than the window, +16 px margin. compare_*.png = crop BEFORE (left) + crop AFTER (right), top aligned (padded with white / #202020 in dark).

## PNGs (qa-shots/7673c-real @ ffbcccb38f86633bced6df23bb42d8fbcf02e453)
```
after_install_dark_wide.png 1400x900
after_install_light_narrow.png 600x900
after_install_light_wide.png 1400x900
before_install_dark_wide.png 1400x900
before_install_light_narrow.png 600x900
before_install_light_wide.png 1400x900
compare_dark_wide.png 1184x797
compare_light_narrow.png 1184x797
compare_light_wide.png 1184x797
crop_after_install_dark_wide.png 592x797
crop_after_install_light_narrow.png 592x797
crop_after_install_light_wide.png 592x797
crop_before_install_dark_wide.png 592x545
crop_before_install_light_narrow.png 592x545
crop_before_install_light_wide.png 592x545
```
Mean luminance sanity (fx:mean): before light_wide 0.837 / dark_wide 0.125 / light_narrow 0.856; after 0.841 / 0.139 / 0.868.

## [SHOTS] log — before
```
phase=before paths portable=false lib=/root/.local/share/otzaria/books archive=/root/work/design-gallery.otzplugin exists=true
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pluginState=PluginSystemLoaded
diag prepareInstall ok id=com.otzaria.design-gallery prev=null
install_light_wide requested window=1400x900 theme=ThemeMode.light
pluginState -> PluginSystemInstallRequiresPermissions
install_light_wide dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_light_wide navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_light_wide dialog texts(11)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מחבר: אוצריא, גרסה 0.1.0, הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_light_wide title "התקנת תוסף: גלריית עיצוב" count=1 rect=L685.1 T210.3 R900.0 B233.3 insideWindow=true
install_light_wide "מחבר:" count=1 rect=L468.0 T418.0 R904.0 B442.0 insideWindow=true
install_light_wide "מפתח:" absent
install_light_wide "לתשומת ליבכם!" absent
install_light_wide "אינם חלק רשמי" absent
install_light_wide "דיווח על תקלות ופנייה למפתח" absent
install_light_wide homepage url absent
install_light_wide "המפתח לא ציין כתובת לפנייה" absent
install_light_wide buttons ביטול=1 התקן=1
install_light_wide scrollables=[pixels=0 max=0 viewport=392]
install_light_wide errorWidgets=0
install_light_wide dialogRect=L420.0 T193.8 R980.0 B706.3 ok=true
ready install_light_wide window=1400x900 view=1400x900 dpr=1.0 brightness=Brightness.light
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_light_wide closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
install_dark_wide requested window=1400x900 theme=ThemeMode.dark
pluginState -> PluginSystemInstallRequiresPermissions
install_dark_wide dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_dark_wide navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_dark_wide dialog texts(11)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מחבר: אוצריא, גרסה 0.1.0, הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_dark_wide title "התקנת תוסף: גלריית עיצוב" count=1 rect=L685.1 T210.3 R900.0 B233.3 insideWindow=true
install_dark_wide "מחבר:" count=1 rect=L468.0 T418.0 R904.0 B442.0 insideWindow=true
install_dark_wide "מפתח:" absent
install_dark_wide "לתשומת ליבכם!" absent
install_dark_wide "אינם חלק רשמי" absent
install_dark_wide "דיווח על תקלות ופנייה למפתח" absent
install_dark_wide homepage url absent
install_dark_wide "המפתח לא ציין כתובת לפנייה" absent
install_dark_wide buttons ביטול=1 התקן=1
install_dark_wide scrollables=[pixels=0 max=0 viewport=392]
install_dark_wide errorWidgets=0
install_dark_wide dialogRect=L420.0 T193.8 R980.0 B706.3 ok=true
ready install_dark_wide window=1400x900 view=1400x900 dpr=1.0 brightness=Brightness.dark
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_dark_wide closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
install_light_narrow requested window=600x900 theme=ThemeMode.light
pluginState -> PluginSystemInstallRequiresPermissions
install_light_narrow dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_light_narrow navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_light_narrow dialog texts(11)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מחבר: אוצריא, גרסה 0.1.0, הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_light_narrow title "התקנת תוסף: גלריית עיצוב" count=1 rect=L285.1 T210.3 R500.0 B233.3 insideWindow=true
install_light_narrow "מחבר:" count=1 rect=L68.0 T418.0 R504.0 B442.0 insideWindow=true
install_light_narrow "מפתח:" absent
install_light_narrow "לתשומת ליבכם!" absent
install_light_narrow "אינם חלק רשמי" absent
install_light_narrow "דיווח על תקלות ופנייה למפתח" absent
install_light_narrow homepage url absent
install_light_narrow "המפתח לא ציין כתובת לפנייה" absent
install_light_narrow buttons ביטול=1 התקן=1
install_light_narrow scrollables=[pixels=0 max=0 viewport=392]
install_light_narrow errorWidgets=0
install_light_narrow dialogRect=L20.0 T193.8 R580.0 B706.3 ok=true
ready install_light_narrow window=600x900 view=600x900 dpr=1.0 brightness=Brightness.light
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_light_narrow closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
finished
```
watch.log (before):
```
13:03:29 watching /root/work/s_before
13:04:14 captured install_light_wide wid=8388611 size=1400x900
13:04:24 captured install_dark_wide wid=8388611 size=1400x900
13:04:34 captured install_light_narrow wid=8388611 size=600x900
13:04:36 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false lib=/root/.local/share/otzaria/books archive=/root/work/design-gallery.otzplugin exists=true
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pluginState=PluginSystemLoaded
diag prepareInstall ok id=com.otzaria.design-gallery prev=null
install_light_wide requested window=1400x900 theme=ThemeMode.light
pluginState -> PluginSystemInstallRequiresPermissions
install_light_wide dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_light_wide navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_light_wide dialog texts(15)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מפתח: אוצריא, גרסה 0.1.0, דיווח על תקלות ופנייה למפתח, https://github.com/Otzaria/otzaria/tree/dev/docs/plugin-sdk/examples/design-gallery, לתשומת ליבכם!, התוספים מפותחים על ידי מפתחים עצמאיים ואינם חלק רשמי מתוכנת אוצריא. /  / התקנה מרובה של תוספים עלולה להכביד על התוכנה, ליצור התנגשויות בין תוספים ולפגוע בחוויית השימוש. /  / מומלץ להתקין רק תוספים הנחוצים לכם ולהסיר תוספים שאינם בשימוש. /  / בכל תקלה הנובעת מתוסף, יש לפנות למפתח התוסף. התקנת התוספים והשימוש בהם הם באחריות המשתמש., הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_light_wide title "התקנת תוסף: גלריית עיצוב" count=1 rect=L685.1 T84.0 R900.0 B107.0 insideWindow=true
install_light_wide "מחבר:" absent
install_light_wide "מפתח:" count=1 rect=L468.0 T291.7 R904.0 B315.7 insideWindow=true
install_light_wide "לתשומת ליבכם!" count=1 rect=L818.3 T449.5 R918.0 B469.5 insideWindow=true
install_light_wide "אינם חלק רשמי" count=1 rect=L456.0 T473.5 R918.0 B673.5 insideWindow=true
install_light_wide "דיווח על תקלות ופנייה למפתח" count=1 rect=L468.0 T353.5 R904.0 B377.5 insideWindow=true
install_light_wide homepage url count=1 rect=L468.0 T377.5 R904.0 B415.5 insideWindow=true
install_light_wide "המפתח לא ציין כתובת לפנייה" absent
install_light_wide buttons ביטול=1 התקן=1
install_light_wide scrollables=[pixels=0 max=87 viewport=644]
install_light_wide errorWidgets=0
install_light_wide dialogRect=L420.0 T67.5 R980.0 B832.5 ok=true
ready install_light_wide window=1400x900 view=1400x900 dpr=1.0 brightness=Brightness.light
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_light_wide closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
install_dark_wide requested window=1400x900 theme=ThemeMode.dark
pluginState -> PluginSystemInstallRequiresPermissions
install_dark_wide dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_dark_wide navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_dark_wide dialog texts(15)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מפתח: אוצריא, גרסה 0.1.0, דיווח על תקלות ופנייה למפתח, https://github.com/Otzaria/otzaria/tree/dev/docs/plugin-sdk/examples/design-gallery, לתשומת ליבכם!, התוספים מפותחים על ידי מפתחים עצמאיים ואינם חלק רשמי מתוכנת אוצריא. /  / התקנה מרובה של תוספים עלולה להכביד על התוכנה, ליצור התנגשויות בין תוספים ולפגוע בחוויית השימוש. /  / מומלץ להתקין רק תוספים הנחוצים לכם ולהסיר תוספים שאינם בשימוש. /  / בכל תקלה הנובעת מתוסף, יש לפנות למפתח התוסף. התקנת התוספים והשימוש בהם הם באחריות המשתמש., הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_dark_wide title "התקנת תוסף: גלריית עיצוב" count=1 rect=L685.1 T84.0 R900.0 B107.0 insideWindow=true
install_dark_wide "מחבר:" absent
install_dark_wide "מפתח:" count=1 rect=L468.0 T291.7 R904.0 B315.7 insideWindow=true
install_dark_wide "לתשומת ליבכם!" count=1 rect=L818.3 T449.5 R918.0 B469.5 insideWindow=true
install_dark_wide "אינם חלק רשמי" count=1 rect=L456.0 T473.5 R918.0 B673.5 insideWindow=true
install_dark_wide "דיווח על תקלות ופנייה למפתח" count=1 rect=L468.0 T353.5 R904.0 B377.5 insideWindow=true
install_dark_wide homepage url count=1 rect=L468.0 T377.5 R904.0 B415.5 insideWindow=true
install_dark_wide "המפתח לא ציין כתובת לפנייה" absent
install_dark_wide buttons ביטול=1 התקן=1
install_dark_wide scrollables=[pixels=0 max=87 viewport=644]
install_dark_wide errorWidgets=0
install_dark_wide dialogRect=L420.0 T67.5 R980.0 B832.5 ok=true
ready install_dark_wide window=1400x900 view=1400x900 dpr=1.0 brightness=Brightness.dark
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_dark_wide closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
install_light_narrow requested window=600x900 theme=ThemeMode.light
pluginState -> PluginSystemInstallRequiresPermissions
install_light_narrow dialog opened=true pluginState=PluginSystemInstallRequiresPermissions
pre-shot install_light_narrow navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
install_light_narrow dialog texts(15)=[התקנת תוסף: גלריית עיצוב, מידע על התוסף, תכונות, רכיבי העיצוב של אוצריא לתוספים: כל הרכיבים, מצבים, ערכות נושא ורוחבים, להשוואה במקום אחד., מפתח: אוצריא, גרסה 0.1.0, דיווח על תקלות ופנייה למפתח, https://github.com/Otzaria/otzaria/tree/dev/docs/plugin-sdk/examples/design-gallery, לתשומת ליבכם!, התוספים מפותחים על ידי מפתחים עצמאיים ואינם חלק רשמי מתוכנת אוצריא. /  / התקנה מרובה של תוספים עלולה להכביד על התוכנה, ליצור התנגשויות בין תוספים ולפגוע בחוויית השימוש. /  / מומלץ להתקין רק תוספים הנחוצים לכם ולהסיר תוספים שאינם בשימוש. /  / בכל תקלה הנובעת מתוסף, יש לפנות למפתח התוסף. התקנת התוספים והשימוש בהם הם באחריות המשתמש., הרשאות, אין הרשאות מיוחדות נדרשות, תוסף זה אינו מבקש גישה למשאבים רגישים, ביטול, התקן]
install_light_narrow title "התקנת תוסף: גלריית עיצוב" count=1 rect=L285.1 T84.0 R500.0 B107.0 insideWindow=true
install_light_narrow "מחבר:" absent
install_light_narrow "מפתח:" count=1 rect=L68.0 T291.7 R504.0 B315.7 insideWindow=true
install_light_narrow "לתשומת ליבכם!" count=1 rect=L418.3 T449.5 R518.0 B469.5 insideWindow=true
install_light_narrow "אינם חלק רשמי" count=1 rect=L56.0 T473.5 R518.0 B673.5 insideWindow=true
install_light_narrow "דיווח על תקלות ופנייה למפתח" count=1 rect=L68.0 T353.5 R504.0 B377.5 insideWindow=true
install_light_narrow homepage url count=1 rect=L68.0 T377.5 R504.0 B415.5 insideWindow=true
install_light_narrow "המפתח לא ציין כתובת לפנייה" absent
install_light_narrow buttons ביטול=1 התקן=1
install_light_narrow scrollables=[pixels=0 max=87 viewport=644]
install_light_narrow errorWidgets=0
install_light_narrow dialogRect=L20.0 T67.5 R580.0 B832.5 ok=true
ready install_light_narrow window=600x900 view=600x900 dpr=1.0 brightness=Brightness.light
pluginState -> PluginSystemLoading
pluginState -> PluginSystemLoaded
install_light_narrow closed with ביטול; dialogs=0 pluginState=PluginSystemLoaded
finished
```
watch.log (after):
```
13:04:40 watching /root/work/s_after
13:06:18 captured install_light_wide wid=8388611 size=1400x900
13:06:28 captured install_dark_wide wid=8388611 size=1400x900
13:06:37 captured install_light_narrow wid=8388611 size=600x900
13:06:40 finished
```

## Test file
Included in this branch: shots_7673c_test.dart (local only; lived in integration_test/ of the worktree).
