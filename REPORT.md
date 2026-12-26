DONE

#8279 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache from prepare_native_build_dependencies.py.
BEFORE: 29ee380c6 (upstream/dev). AFTER: fd20e8942 = cherry-pick of 43037a99d + 7c68ca45b (fix/link-target-message-8279) onto the same dev, local only, clean.
Library: v44-20261218123905 seforim.db only (parts sha256: 896855774120baf6 dfbd9a0eb8bec6d4 ); no search index, auto index update off in the harness. Window 1280x800, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every phase.
Flow: בראשית in a TextBookTab with commentators [רש"י על בראשית] and the commentary pane open; real right click (xdotool) on the first commentary item; hover 'דווח על שגיאה'; real click on 'על יעד הקישור'; shot of the empty dialog; tester.enterText 2001 x 'א' into ValueKey('link-proposed-target-field'); shot.

Did not go as planned: the first BEFORE run was the first app start on this data root ('אינדוקס ספרים' toast in indexingTexts). It was repeated; only the second BEFORE run is used. AFTER ran once. The test process exits with code 79 after exit(0) in the harness (all shots taken, 'done' logged).

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=before
[before] book "בראשית" source=o lines=1584 active=[רש"י על בראשית] rashi links on first lines=[3->5:COMMENTARY, 3->6:COMMENTARY, 3->7:COMMENTARY, 3->36:OTHER]
[before] book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before] commentary items=2
[before] first item texts=[פרק א, פסוק א]
[before] item rect=Rect.fromLTRB(12.0, 261.0, 350.0, 734.0) body rect=Rect.fromLTRB(222.7, 269.0, 318.0, 293.0) body="פרק א, פסוק א"
[before] right-click at Offset(181.0, 341.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[before] menu "דווח על שגיאה" found=1
[before] submenu על טעות בספר=enabled color=ff201b13 | על יעד הקישור=enabled color=ff201b13
[before] dialog opened=true dialogs=1
[before/empty] fieldTextLength=[0] guidanceTexts=["יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(296.0, 652.0, 984.0, 668.0)] richWith2000=[יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת.]
pre-shot before_empty navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready before_empty window=1280x800 view=1280x800 dpr=1.0
[before/too_long] fieldTextLength=[2001] guidanceTexts=["יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(547.7, 378.0, 968.0, 394.0), "יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(296.0, 652.0, 984.0, 668.0)] richWith2000=[יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת.]
pre-shot before_too_long navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready before_too_long window=1280x800 view=1280x800 dpr=1.0
done
22:05:38 watching /tmp/shots_before
22:06:57 captured before_empty wid=8388611 size=1280x800
22:07:01 captured before_too_long wid=8388611 size=1280x800
22:07:03 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=after
[after] book "בראשית" source=o lines=1584 active=[רש"י על בראשית] rashi links on first lines=[3->5:COMMENTARY, 3->6:COMMENTARY, 3->7:COMMENTARY, 3->36:OTHER]
[after] book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after] commentary items=2
[after] first item texts=[פרק א, פסוק א]
[after] item rect=Rect.fromLTRB(12.0, 261.0, 350.0, 734.0) body rect=Rect.fromLTRB(222.7, 269.0, 318.0, 293.0) body="פרק א, פסוק א"
[after] right-click at Offset(181.0, 341.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[after] menu "דווח על שגיאה" found=1
[after] submenu על טעות בספר=enabled color=ff201b13 | על יעד הקישור=enabled color=ff201b13
[after] dialog opened=true dialogs=1
[after/empty] fieldTextLength=[0] guidanceTexts=["יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(296.0, 652.0, 984.0, 668.0)] richWith2000=[יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת.]
pre-shot after_empty navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready after_empty window=1280x800 view=1280x800 dpr=1.0
[after/too_long] fieldTextLength=[2001] guidanceTexts=["יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(376.1, 378.0, 968.0, 394.0), "יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת." at Rect.fromLTRB(296.0, 652.0, 984.0, 668.0)] richWith2000=[יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת.]
pre-shot after_too_long navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready after_too_long window=1280x800 view=1280x800 dpr=1.0
done
22:07:24 watching /tmp/shots_after
22:10:26 captured after_empty wid=8388611 size=1280x800
22:10:29 captured after_too_long wid=8388611 size=1280x800
22:10:31 finished
```

FLUTTER ERROR lines: before=0 after=0

## PNGs (qa-shots/8279-real @ 6e45ea3ea)
after_empty.png 1280x800
after_too_long.png 1280x800
before_empty.png 1280x800
before_too_long.png 1280x800
dialog_too_long_before_after.png 740x840
dialog_too_long_before_after.png = crop 740x420+270+290 of before_too_long (top) and after_too_long (bottom).

Harness: shots_8279_test.dart in this branch (local only, never committed to the app).
