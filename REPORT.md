DONE

#8278 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified via the release-URL fallback) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache from prepare_native_build_dependencies.py with CMAKE_INSTALL_PREFIX set to build/linux/x64/debug/bundle.
BEFORE: 29ee380c6 (upstream/dev). AFTER: 067f8821a = head of fix/single-alt-toc-structure-root-8278 (f31e64f51 + 067f8821a). Its merge-base is exactly 29ee380c6 = current upstream/dev, so the branch head IS the cherry-pick onto dev; no extra local branch was needed.
Library: v41-20261126162443 seforim.db only (part sha256 9ab3a8f4... / ae0cd413..., archive f768b8f8... all verified); no search index, auto index update off in the harness. Window 1280x800, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every shot.
Data (my own content): folder $HOME/otzaria-8278-books registered as a custom (personal) folder through CustomFoldersBloc AddCustomFolder (first run) / RescanCustomFolders (later runs) — the real scan + sidecar sync path. Two books with the same 13-line text:
- 'ספר בדיקה כותרות.txt' + 'ספר בדיקה כותרות.כותרות.csv' WITHOUT a מבנה column (levels 1-3, see log);
- 'ספר בדיקה פרקים.txt' + 'ספר בדיקה פרקים.כותרות.csv' with מבנה 'פרקים' (levels 1-2).
Flow per book: TextBookTab(book, openLeftPane: true), real click (xdotool) on the pane tab 'כותרות', shot; then real click on the "expand all" button (NavTreeCollapseAllButton), shot.

Result (from the widget tree, NavTreeTile titles in order):
- unnamed, BEFORE: [כותרות, חלק ראשון, חלק שני] — the root node 'כותרות' the user never defined.
- unnamed, AFTER:  [חלק ראשון, חלק שני] — user level 1 is the root; expanded: levels 2-3 under it.
- named 'פרקים', BEFORE and AFTER identical: [פרקים, חלק ראשון, חלק שני] (pixel diff AE=24 = caret/cursor; expanded AE=0).
- Pixel diff of before_unnamed vs after_unnamed is confined to the box 272x250+919+160 (the pane), inside the side-by-side crops.

Did not go as planned: the first BEFORE run was the first app start on this data root ('אינדוקס ספרים' toast + a progress indicator in indexingTexts). It was repeated; only the second BEFORE run is used. AFTER ran once. The test process exits with code 79 after exit(0) in the harness (all shots taken, 'done' logged), as in 8279. FLUTTER ERROR lines: before=0 after=0.

## before log (run 2)
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=before
folder /root/otzaria-8278-books: [ספר בדיקה כותרות.txt, ספר בדיקה כותרות.כותרות.csv, ספר בדיקה פרקים.txt, ספר בדיקה פרקים.כותרות.csv]
unnamed csv:
רמה,כותרת,שורה
1,חלק ראשון,2
2,פרק א,3
3,סעיף א,4
3,סעיף ב,5
2,פרק ב,6
3,סעיף א,7
1,חלק שני,8
2,פרק א,9
3,סעיף א,10
2,פרק ב,11
3,סעיף א,12

named csv:
מבנה,רמה,כותרת,שורה
פרקים,1,חלק ראשון,2
פרקים,2,פרק א,3
פרקים,2,פרק ב,6
פרקים,1,חלק שני,8
פרקים,2,פרק א,9
פרקים,2,פרק ב,11

folder registered before=true folders=[/root/otzaria-8278-books]
scan done message=null error=null
[before_unnamed] book "ספר בדיקה כותרות" user=true source=u lines=14 leftPane=true
[before_unnamed] "כותרות" texts=1
[before_unnamed] click tab at Offset(1055.0, 125.5)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[before_unnamed] tiles=[כותרות(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot before_unnamed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_unnamed window=1280x800 view=1280x800 dpr=1.0
[before_unnamed] collapse-all buttons=1
[before_unnamed] button isCollapsed=true
[before_unnamed_expanded] tiles=[כותרות(level=0,children=true,expanded=true,x=1179), חלק ראשון(level=2,children=true,expanded=true,x=1179), פרק א(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), סעיף ב(level=4,children=false,expanded=false,x=1179), פרק ב(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), חלק שני(level=2,children=true,expanded=true,x=1179), פרק א(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), פרק ב(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179)]
pre-shot before_unnamed_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_unnamed_expanded window=1280x800 view=1280x800 dpr=1.0
[before_named] book "ספר בדיקה פרקים" user=true source=u lines=14 leftPane=true
[before_named] "כותרות" texts=1
[before_named] click tab at Offset(1055.0, 125.5)
[before_named] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot before_named navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_named window=1280x800 view=1280x800 dpr=1.0
[before_named] collapse-all buttons=1
[before_named] button isCollapsed=true
[before_named_expanded] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191)]
pre-shot before_named_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_named_expanded window=1280x800 view=1280x800 dpr=1.0
done
```

### watch.log (before)
```
23:04:38 watching /tmp/shots_before
23:05:39 captured before_unnamed wid=8388611 size=1280x800
23:05:44 captured before_unnamed_expanded wid=8388611 size=1280x800
23:05:58 captured before_named wid=8388611 size=1280x800
23:06:04 captured before_named_expanded wid=8388611 size=1280x800
23:06:04 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=after
folder /root/otzaria-8278-books: [ספר בדיקה כותרות.txt, ספר בדיקה כותרות.כותרות.csv, ספר בדיקה פרקים.txt, ספר בדיקה פרקים.כותרות.csv]
unnamed csv:
רמה,כותרת,שורה
1,חלק ראשון,2
2,פרק א,3
3,סעיף א,4
3,סעיף ב,5
2,פרק ב,6
3,סעיף א,7
1,חלק שני,8
2,פרק א,9
3,סעיף א,10
2,פרק ב,11
3,סעיף א,12

named csv:
מבנה,רמה,כותרת,שורה
פרקים,1,חלק ראשון,2
פרקים,2,פרק א,3
פרקים,2,פרק ב,6
פרקים,1,חלק שני,8
פרקים,2,פרק א,9
פרקים,2,פרק ב,11

folder registered before=true folders=[/root/otzaria-8278-books]
scan done message=null error=null
[after_unnamed] book "ספר בדיקה כותרות" user=true source=u lines=14 leftPane=true
[after_unnamed] "כותרות" texts=1
[after_unnamed] click tab at Offset(1055.0, 125.5)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[after_unnamed] tiles=[חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot after_unnamed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_unnamed window=1280x800 view=1280x800 dpr=1.0
[after_unnamed] collapse-all buttons=1
[after_unnamed] button isCollapsed=true
[after_unnamed_expanded] tiles=[חלק ראשון(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=true,expanded=true,x=1191), סעיף א(level=4,children=false,expanded=false,x=1191), סעיף ב(level=4,children=false,expanded=false,x=1191), פרק ב(level=3,children=true,expanded=true,x=1191), סעיף א(level=4,children=false,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=true,expanded=true,x=1191), סעיף א(level=4,children=false,expanded=false,x=1191), פרק ב(level=3,children=true,expanded=true,x=1191), סעיף א(level=4,children=false,expanded=false,x=1191)]
pre-shot after_unnamed_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_unnamed_expanded window=1280x800 view=1280x800 dpr=1.0
[after_named] book "ספר בדיקה פרקים" user=true source=u lines=14 leftPane=true
[after_named] "כותרות" texts=1
[after_named] click tab at Offset(1055.0, 125.5)
[after_named] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot after_named navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_named window=1280x800 view=1280x800 dpr=1.0
[after_named] collapse-all buttons=1
[after_named] button isCollapsed=true
[after_named_expanded] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191)]
pre-shot after_named_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_named_expanded window=1280x800 view=1280x800 dpr=1.0
done
```

### watch.log (after)
```
23:06:22 watching /tmp/shots_after
23:08:31 captured after_unnamed wid=8388611 size=1280x800
23:08:37 captured after_unnamed_expanded wid=8388611 size=1280x800
23:08:51 captured after_named wid=8388611 size=1280x800
23:08:56 captured after_named_expanded wid=8388611 size=1280x800
23:08:57 finished
```

## before run 1 (discarded: indexing toast)
```
[before_unnamed] tiles=[כותרות(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot before_unnamed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[before_unnamed_expanded] tiles=[כותרות(level=0,children=true,expanded=true,x=1179), חלק ראשון(level=2,children=true,expanded=true,x=1179), פרק א(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), סעיף ב(level=4,children=false,expanded=false,x=1179), פרק ב(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), חלק שני(level=2,children=true,expanded=true,x=1179), פרק א(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179), פרק ב(level=3,children=true,expanded=true,x=1179), סעיף א(level=4,children=false,expanded=false,x=1179)]
pre-shot before_unnamed_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[before_named] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=false,x=1191)]
pre-shot before_named navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
[before_named_expanded] tiles=[פרקים(level=0,children=true,expanded=true,x=1191), חלק ראשון(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191), חלק שני(level=2,children=true,expanded=true,x=1191), פרק א(level=3,children=false,expanded=false,x=1191), פרק ב(level=3,children=false,expanded=false,x=1191)]
pre-shot before_named_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
```

## PNGs (qa-shots/8278-real @ 4362a05ff)
after_named.png 1280x800
after_named_expanded.png 1280x800
after_unnamed.png 1280x800
after_unnamed_expanded.png 1280x800
before_named.png 1280x800
before_named_expanded.png 1280x800
before_unnamed.png 1280x800
before_unnamed_expanded.png 1280x800
unnamed_before_after.png 1000x600
unnamed_expanded_before_after.png 1000x600
unnamed_before_after.png / unnamed_expanded_before_after.png = crop 500x600+780+0 of BEFORE (left) and AFTER (right), +append.

Harness: shots_8278_test.dart in this branch (local only, never committed to the app).
