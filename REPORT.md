DONE

# shots7883: real-app report
Ubuntu 24.04 native cloud, x86_64, 4 CPU; Flutter 3.50.1; apt deps of CI Build (Linux) + clang-14; WPE 2.48.7 SDK (sha aba3c899…) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib. Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset. Library v41-20261126162443 DB only (part sha256 verified). Windows 960x1000 each, DPR 1.0; capture = import -window root, cropped to 1920x1000.
BEFORE = upstream/dev b4e72077799a46d516cf5937df18c2ed4ca2986a. AFTER = origin/fix/disabled-plugin-tabs-7883-v7 71249c5564a112cdadf7d2a0768e29974c12358f (4 commits on that dev).
Plugin: docs/plugin-sdk/examples/design-gallery packed as .otzplugin; only in the PACKAGED COPY minAppVersion 0.9.99->0.9.98 and ui.setFullscreen->ui.showMessage (as in 7883z).

Method: integration_test binding cannot open a second window (installWindowingOwner needs hasRealPlatformDispatcher). So the harness is an alternative entrypoint built into the real app: flutter build linux --debug -t integration_test/shots_7883_main.dart, then the bundle binary. Taps: PointerDown/Up through GestureBinding in the view of the button. Keys: xdotool on the main X window. Unsaved changes: PluginUnsavedChangesRegistry.set (the exact call of the bridge for ui.setUnsavedChanges).

Deviations: several earlier runs while building the harness (context above the Navigator; dialog appearing after a delay; a run overlapping a previous one, which crashed with GLX BadAccess); only the last BEFORE run and the last AFTER run are used. The AFTER run closes the sticky list message (UiSnack.hide) after shot 3b. Ctrl+Shift+T with no closed tab reopens the last closed window (dev behaviour): it was empty (F lines).

## [SHOTS] before
```
phase=before lib=/root/.local/share/otzaria/books archive=/tmp/w/design-gallery.otzplugin exists=true
dialogs at start: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
windows at start: [AppWindowId(window-primary)]
windows after closing restored ones: [AppWindowId(window-primary)]
tabs at start: 0
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
FLUTTER ERROR A RenderFlex overflowed by 242 pixels on the right.
FLUTTER ERROR A RenderFlex overflowed by 31 pixels on the bottom.
FLUTTER ERROR A RenderFlex overflowed by 15 pixels on the right.
second window opened=true
instances main=1798823500045991-0-15358302 second=1798823506058887-2-12922349
two windows main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
pre-shot before_0_two_windows navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready before_0_two_windows window=960x1000 windows=2 errorWidgets=0
captured before_0_two_windows 1920x1080
book tab active in main, current=0 main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
C delete dialog texts=[, למחוק את התוסף?, האם למחוק את "גלריית עיצוב"?, פעולה זו אינה הפיכה! נתוני התוסף יימחקו, וגם טיוטות תיקון שלא נשלחו., ביטול, מחק]
pre-shot before_3_delete_dialog navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=1
ready before_3_delete_dialog window=960x1000 windows=2 errorWidgets=0
captured before_3_delete_dialog 1920x1080
tap "ביטול" found=1
C after cancel installed=true main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
pluginState -> PluginSystemLoaded savedEnabled=false
E events=[]
E after disable main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=false disabledMsg=1 closeTabBtn=1
pre-shot before_4_after_disable navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready before_4_after_disable window=960x1000 windows=2 errorWidgets=0
captured before_4_after_disable 1920x1080
pluginState -> PluginSystemLoaded savedEnabled=true
windows at end: [AppWindowId(window-primary)]
finished
```
## [SHOTS] after
```
phase=after lib=/root/.local/share/otzaria/books archive=/tmp/w/design-gallery.otzplugin exists=true
dialogs at start: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
windows at start: [AppWindowId(window-primary)]
windows after closing restored ones: [AppWindowId(window-primary)]
tabs at start: 0
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
plugin com.otzaria.design-gallery name=גלריית עיצוב enabled=true savedEnabled=true
FLUTTER ERROR A RenderFlex overflowed by 242 pixels on the right.
FLUTTER ERROR A RenderFlex overflowed by 31 pixels on the bottom.
FLUTTER ERROR A RenderFlex overflowed by 15 pixels on the right.
second window opened=true
instances main=1798824134606460-0-14663699 second=1798824140628670-2-14967318
two windows main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
pre-shot after_0_two_windows navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready after_0_two_windows window=960x1000 windows=2 errorWidgets=0
captured after_0_two_windows 1920x1080
book tab active in main, current=0 main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
A disable warning dialogs=1 texts=[, כרטיסיות פתוחות, נמצאו כרטיסיות פתוחות של התוסף, הן ייסגרו: | • גלריית עיצוב | • גלריית עיצוב, ביטול, המשך]
pre-shot after_1_disable_warning navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=1
ready after_1_disable_warning window=960x1000 windows=2 errorWidgets=0
captured after_1_disable_warning 1920x1080
tap "ביטול" found=1
A after cancel main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
B warning with unsaved dialogs=1 texts=[, כרטיסיות פתוחות, נמצאו כרטיסיות פתוחות של התוסף, הן ייסגרו: | • גלריית עיצוב | • גלריית עיצוב | ב"גלריית עיצוב" יש שינויים שלא נשמרו. | טיוטת הערה בגלריה עדיין לא נשמרה, השינויים שלא נשמרו יימחקו, ביטול, המשך]
pre-shot after_2_warning_unsaved navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=1
ready after_2_warning_unsaved window=960x1000 windows=2 errorWidgets=0
captured after_2_warning_unsaved 1920x1080
tap "ביטול" found=1
B after cancel main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
C delete dialog texts=[, למחוק את התוסף?, האם למחוק את "גלריית עיצוב"? |  | נמצאו כרטיסיות פתוחות של התוסף, הן ייסגרו: | • גלריית עיצוב | • גלריית עיצוב, פעולה זו אינה הפיכה! נתוני התוסף יימחקו, וגם טיוטות תיקון שלא נשלחו., ביטול, מחק]
pre-shot after_3_delete_dialog navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=1
ready after_3_delete_dialog window=960x1000 windows=2 errorWidgets=0
captured after_3_delete_dialog 1920x1080
tap "ביטול" found=1
C after cancel installed=true main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
D warning before the late edit dialogs=1 texts=[, כרטיסיות פתוחות, נמצאו כרטיסיות פתוחות של התוסף, הן ייסגרו: | • גלריית עיצוב | • גלריית עיצוב, ביטול, המשך]
tap "המשך" found=1
D snack=[] stoppedText=[לא בוצע, כי נוספו שינויים שלא נשמרו אחרי האזהרה: | גלריית עיצוב.]
D after late edit main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[ToolTab:גלריית עיצוב] savedEnabled=true disabledMsg=0 closeTabBtn=0
pre-shot after_3b_late_edit_stopped navRail he={ספרייה: 2, איתור: 2, עיון: 2, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready after_3b_late_edit_stopped window=960x1000 windows=2 errorWidgets=0
captured after_3b_late_edit_stopped 1920x1080
D stopped message gone=true
E disable warning dialogs=1 texts=[, כרטיסיות פתוחות, נמצאו כרטיסיות פתוחות של התוסף, הן ייסגרו: | • גלריית עיצוב | • גלריית עיצוב, ביטול, המשך]
tap "המשך" found=1
pluginState -> PluginSystemLoaded savedEnabled=false
E main tab gone; database savedEnabled=false
E second tab gone; database savedEnabled=false
E events=[main tab gone; database savedEnabled=false, second tab gone; database savedEnabled=false]
E after disable main=[TextBookTab:ברכות] second=[] savedEnabled=false disabledMsg=0 closeTabBtn=0
pre-shot after_4_after_disable navRail he={ספרייה: 2, איתור: 2, עיון: 3, חיפוש: 2, כלים: 2, הגדרות: 2} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready after_4_after_disable window=960x1000 windows=2 errorWidgets=0
captured after_4_after_disable 1920x1080
F main X window=8388611
F xdotool: 
FLUTTER ERROR A RenderFlex overflowed by 242 pixels on the right.
FLUTTER ERROR A RenderFlex overflowed by 31 pixels on the bottom.
FLUTTER ERROR A RenderFlex overflowed by 15 pixels on the right.
F ctrl+shift+T tabs 1 -> 1 pluginTab=false
F window AppWindowId(window-primary) tabs=[TextBookTab:ברכות]
F window AppWindowId(window-view-2) tabs=[]
F window AppWindowId(window-view-3) tabs=[]
F disabledMsg=0
F after ctrl+shift+T main=[TextBookTab:ברכות] second=[] savedEnabled=false disabledMsg=0 closeTabBtn=0
F2 xdotool: 
F2 control: user-closed "ברכות" then ctrl+shift+T: tabs 0 -> 1
F2 after control main=[TextBookTab:ברכות] second=[] savedEnabled=false disabledMsg=0 closeTabBtn=0
pluginState -> PluginSystemLoaded savedEnabled=true
G enabled again, new tab main=[TextBookTab:ברכות, ToolTab:גלריית עיצוב] second=[] savedEnabled=true disabledMsg=0 closeTabBtn=0
pre-shot after_5_enabled_again navRail he={ספרייה: 3, איתור: 3, עיון: 5, חיפוש: 3, כלים: 3, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] snackbars=0 dialogs=0
ready after_5_enabled_again window=960x1000 windows=3 errorWidgets=0
captured after_5_enabled_again 1920x1080
windows at end: [AppWindowId(window-primary)]
finished
```
## PNGs (qa-shots/real7883 @ f86e879adcc08a273015d190bad266f864a4e58a)
after_0_two_windows.png 1920x1000
after_1_disable_warning.png 1920x1000
after_2_warning_unsaved.png 1920x1000
after_3_delete_dialog.png 1920x1000
after_3b_late_edit_stopped.png 1920x1000
after_4_after_disable.png 1920x1000
after_5_enabled_again.png 1920x1000
before_0_two_windows.png 1920x1000
before_3_delete_dialog.png 1920x1000
before_4_after_disable.png 1920x1000
