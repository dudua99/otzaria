DONE

#8211 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache install prefix = build/linux/x64/debug/bundle (already set by prepare_native_build_dependencies.py).
BEFORE: 6e64afe72 (upstream/dev). AFTER: 78163cf67 = cherry-pick of 3c52631732 + 84c34e27b4 (fix/hide-link-report-personal-books-8211) onto the same dev, local only.
Library: v44-20261218123905 seforim.db only (from the release parts; no search index, auto index update off in the harness). Window 1280x800, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every phase.

Seed: '<root>/הספרים שלי/ספר בדיקה אישי.txt' (3 lines, my own text); folder registered by the harness with AddCustomFolder (as the import panel does); seed-only run synced it to user_books.db (book id 1, categoryId 2). Then one row inserted with sqlite into <root>/databases/user_books.db user_link: sourceTitle='ספר בדיקה אישי', sourceIsUserBook=1, sourceLineIndex=0 -> targetTitle='רש"י על בראשית' (categoryId 655), targetLineIndex=4, targetRef='רש"י על בראשית, א, א, א', connectionType='commentary'. BEFORE and AFTER share that data root.
Flow: open the book in a TextBookTab with commentators [רש"י על בראשית] and the commentary pane open; real right click (xdotool) on the commentary item; hover 'דווח על שגיאה'; log both submenu entries (MenuItemButton.onPressed) and capture.

Did not go as planned: (1) first seed run: the personal folder is not synced until registered (fixed with AddCustomFolder). (2) first BEFORE runs right-clicked the item heading ('א, א') where no menu opens; the final runs click 80 px into the item body. Only the final BEFORE run and the single AFTER run are used. (3) The floating link preview (state 2 of the QA request) was not captured: the personal book has no anchor in its text to hover.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=before
personal folder /root/.local/share/otzaria/הספרים שלי registered=true
personal book found=true source=u isUserBook=true
[before_personal_report] book "ספר בדיקה אישי" source=u lines=4 active=[רש"י על בראשית] rashi links on first lines=[1->5:commentary]
[before_personal_report] book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before_personal_report] commentary items=1
[before_personal_report] first item texts=[א, א]
[before_personal_report] item rect=Rect.fromLTRB(12.0, 261.0, 362.0, 701.0) body rect=Rect.fromLTRB(303.2, 269.0, 330.0, 293.0) body="א, א"
[before_personal_report] right-click at Offset(187.0, 341.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[before_personal_report] menu "דווח על שגיאה" found=1
[before_personal_report] submenu על טעות בספר=enabled color=ff201b13 | על יעד הקישור=enabled color=ff201b13
pre-shot before_personal_report navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_personal_report window=1280x800 view=1280x800 dpr=1.0
done
09:03:24 watching /tmp/shots_before
09:04:22 captured before_personal_report wid=8388611 size=1280x800
09:04:24 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=after
personal folder /root/.local/share/otzaria/הספרים שלי registered=true
personal book found=true source=u isUserBook=true
[after_personal_report] book "ספר בדיקה אישי" source=u lines=4 active=[רש"י על בראשית] rashi links on first lines=[1->5:commentary]
[after_personal_report] book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after_personal_report] commentary items=1
[after_personal_report] first item texts=[א, א]
[after_personal_report] item rect=Rect.fromLTRB(12.0, 261.0, 362.0, 701.0) body rect=Rect.fromLTRB(303.2, 269.0, 330.0, 293.0) body="א, א"
[after_personal_report] right-click at Offset(187.0, 341.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[after_personal_report] menu "דווח על שגיאה" found=1
[after_personal_report] submenu על טעות בספר=enabled color=ff201b13 | על יעד הקישור=disabled color=61201b13
pre-shot after_personal_report navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_personal_report window=1280x800 view=1280x800 dpr=1.0
[after_official_report] book "בראשית" source=o lines=1584 active=[רש"י על בראשית] rashi links on first lines=[3->5:COMMENTARY, 3->6:COMMENTARY, 3->7:COMMENTARY, 3->36:OTHER]
[after_official_report] book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after_official_report] commentary items=2
[after_official_report] first item texts=[פרק א, פסוק א]
[after_official_report] item rect=Rect.fromLTRB(12.0, 261.0, 350.0, 734.0) body rect=Rect.fromLTRB(222.7, 269.0, 318.0, 293.0) body="פרק א, פסוק א"
[after_official_report] right-click at Offset(181.0, 341.0)
[after_official_report] menu "דווח על שגיאה" found=1
[after_official_report] submenu על טעות בספר=enabled color=ff201b13 | על יעד הקישור=enabled color=ff201b13
pre-shot after_official_report navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_official_report window=1280x800 view=1280x800 dpr=1.0
done
09:04:31 watching /tmp/shots_after
09:06:30 captured after_personal_report wid=8388611 size=1280x800
09:06:48 captured after_official_report wid=8388611 size=1280x800
09:06:50 finished
```

FLUTTER ERROR lines: before=0 after=0

## PNGs (qa-shots/8211-real @ 20807681a)
after_official_report.png 1280x800
after_personal_report.png 1280x800
before_personal_report.png 1280x800
personal_report_before_after.png 2560x800
personal_report_before_after.png = before_personal_report | after_personal_report side by side. compare -metric AE before vs after personal: 465.

Harness: shots_8211_test.dart in this branch (local only, never committed to the app).
