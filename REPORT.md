DONE
# Real-app shots #8054 (8054o)
Env: same as prbody/8088w-shots (Ubuntu 24.04 native, WPE SDK 2.48.7 + lunar sonames + libjpeg62, Flutter 3.50.1, Xvfb + openbox, he_IL.UTF-8), library v41, no search index.
BEFORE = upstream/dev 5d9aabf7e. AFTER = fcf165451 + 8624711ee (cherry-picks of 6663dbe67 + f8a64102c; f8a64102c has the same lib code as 0bdf661d5, which adds only 2 test adaptations).
Window 1280x800, dpr 1.0. Pointer: real X events via xdotool (binding.shouldPropagateDevicePointerEvents = true), because the submenu and the hover preview need real hover.
Several BEFORE runs were needed to build the harness (first runs right-clicked the book title line, which has no commentators). Only the last BEFORE run's log/PNGs are used. AFTER ran once.
## BEFORE log
lib=/root/.local/share/otzaria/books
tour visible: 1
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "בראשית" lines=1584 available=115 active=[]
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs [TextBookTab:בראשית] current=0
combined views=1
verse candidates=11
verse text=(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹה
verse rect=Rect.fromLTRB(44.0, 335.8, 1161.0, 373.8) click=Offset(1101.0, 347.8)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
menu "מפרשים על פסקה זו" found=1
submenu buttons=1 children=85
label rect=Rect.fromLTRB(926.9, 494.0, 1051.0, 510.0)
texts with רש: [מפרשים על פסקה זו, בחר מפרשים מרובים, הצג את כל המפרשים על פסקה זו, מדרש אגדה, מדרש לקח טוב, רש"י על בראשית, רשב"ם על בראשית, דברי דוד על רש״י, עוד יוסף חי; דרשות]
submenu rashi found=1
previews=3
preview openers=1 texts=[רש"י על בראשית, פרק א, פסוק א]
pre-shot 8054_hover_preview navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8054_hover_preview window=1280x800 view=1280x800 dpr=1.0
preview rect=Rect.fromLTRB(265.1, 444.0, 633.1, 810.0) opener=Offset(443.1, 454.0) rashi=Offset(810.6, 465.0)
after title click: tabs [TextBookTab:בראשית] current=0 source.active=[רש"י על בראשית] currentTab=TextBookTab:בראשית visible=[1, 2]
after click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot 8054_after_title_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8054_after_title_click window=1280x800 view=1280x800 dpr=1.0
done
## BEFORE watch.log
13:35:59 watching /tmp/w/s54_before
13:37:25 captured 8054_hover_preview wid=12582915 size=
13:37:25 captured 8054_hover_preview wid=12582915 size=1280x800
13:37:33 captured 8054_after_title_click wid=12582915 size=1280x800
13:37:33 captured 8054_after_title_click wid=12582915 size=1280x800
13:37:33 finished
13:37:33 finished
## AFTER log
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "בראשית" lines=1584 available=115 active=[]
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs [TextBookTab:בראשית] current=0
combined views=1
verse candidates=11
verse text=(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹה
verse rect=Rect.fromLTRB(44.0, 335.8, 1161.0, 373.8) click=Offset(1101.0, 347.8)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
menu "מפרשים על פסקה זו" found=1
submenu buttons=1 children=85
label rect=Rect.fromLTRB(926.9, 494.0, 1051.0, 510.0)
texts with רש: [מפרשים על פסקה זו, בחר מפרשים מרובים, הצג את כל המפרשים על פסקה זו, מדרש אגדה, מדרש לקח טוב, רש"י על בראשית, רשב"ם על בראשית, דברי דוד על רש״י, עוד יוסף חי; דרשות]
submenu rashi found=1
previews=3
preview openers=1 texts=[רש"י על בראשית, פרק א, פסוק א]
pre-shot 8054_hover_preview navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8054_hover_preview window=1280x800 view=1280x800 dpr=1.0
preview rect=Rect.fromLTRB(265.1, 444.0, 633.1, 810.0) opener=Offset(443.1, 454.0) rashi=Offset(810.6, 465.0)
after title click: tabs [TextBookTab:בראשית, TextBookTab:רש"י על בראשית] current=1 source.active=[] currentTab=TextBookTab:רש"י על בראשית visible=[4, 5, 6]
after click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot 8054_after_title_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 8054_after_title_click window=1280x800 view=1280x800 dpr=1.0
done
## AFTER watch.log
13:39:23 watching /tmp/w/s54_after
13:42:39 captured 8054_hover_preview wid=8388611 size=1280x800
13:42:46 captured 8054_after_title_click wid=8388611 size=1280x800
13:42:47 finished
## PNGs (1280x800 each)
after_8054_after_title_click.png
after_8054_hover_preview.png
before_8054_after_title_click.png
before_8054_hover_preview.png
