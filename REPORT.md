DONE (shots taken; one defect found in the AFTER build, see VERDICT.md)

8220b real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0; WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, release-URL fallback, sha256 verified) + lunar libicu72 / libavif15 (0.11.1-1ubuntu2) / libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; openjdk-17; CMakeCache from prepare_native_build_dependencies.py + CMAKE_INSTALL_PREFIX=build/linux/x64/debug/bundle (the prepared cache had no such line; appended).
BEFORE: 5d32e38bf (upstream/dev = merge base of the fix branch). AFTER: 5c11a284a = head of fix/renamed-book-saved-tab-8220 (5 commits on 5d32e38bf), checked out in the same worktree.
Library: v44-20261218123905 seforim.db (archive sha256 13ba97ef931718a29a8d16a6f9c5f9cc512df095e574410677c9de7a2b294fc7, verified against the release manifest, tool/perf_probe/fetch_real_library.sh of wip/fix-btn-harness) + lexical-v2.db. No search index; auto index update off. LANG=he_IL.UTF-8, font NotoSansHebrew-Regular.ttf, window 1280x800, DPR 1, light theme.

Method: each phase = two runs of integration_test/shots_8220_test.dart (file in this branch):
1. MODE=seed: the app starts, then TabsRepository().importRaw({tabs: [...], currentTab: 0}) writes the window session (the same call a backup restore uses) and the process exits. Saved tabs (raw JSON as an older version wrote them):
   - TextBookTab, book TextBook(id 1984, title 'חידושי רמב"ן על בבא בתרא', categoryId 314, source o), initalIndex 416
   - TextBookTab, book TextBook(id null, title 'חידושי רבינו פלוני על בבא בתרא', categoryId 314, source o), initalIndex 0 (invented title, not in the library)
2. MODE=shot: the app starts normally; TabsBloc restores both tabs from the session (log: 'restored tabs at startup: [TextBookTab, TextBookTab]'). The test switches to each tab, waits for Loaded/Error, logs the state and takes the shot.

Pixel comparison (compare -metric AE): 1984 before vs after 111403 px; missing before vs after 87076 px. PNG sizes: before_1984 25862 B (blank), after_1984 253066 B (text), before_missing 26045 B, after_missing 39841 B.
PNGs in qa-shots/8220-real @ 29377d671 (all 1280x800, pairs 1280x1600): before_saved_tab_1984.png, after_saved_tab_1984.png, before_missing_book.png, after_missing_book.png, saved_tab_1984_before_after.png, missing_book_before_after.png (top = dev, bottom = branch).

Did not go as planned:
- The AFTER error screen shows the English prefix 'Bad state: ' before the Hebrew message (StateError.toString()). Not changed here (shots only); see VERDICT.md.
- AFTER was run twice: the second run only added the 'error text widget' log line to the harness; its PNGs/log are the ones used. BEFORE ran once with the first version of the harness (same behaviour, without that log line).
- The test process exits 79 after exit(0) in the harness (all shots taken), as in earlier shots runs. FLUTTER ERROR lines: before=0 after=0.

## before log
```
mode=shot phase=before
lib=/root/.local/share/otzaria/books
restored tabs at startup: [TextBookTab, TextBookTab] current=0
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
[before_1984] settled=true
[before_1984] tab.title="חידושי רמב"ן על בבא בתרא" book.id=1984 book.title="חידושי רמב"ן על בבא בתרא" state=TextBookLoaded lines=0 visible=[416] currentTitle="" firstVisibleLine=""
[before_1984] onScreen "הספר לא נמצא במסד הנתונים"=0 "טעינה נכשלה"=0 "טוען את הספר"=0
pre-shot before_1984 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_1984 window=1280x800 view=1280x800 dpr=1.0
[before_missing] settled=true
[before_missing] tab.title="חידושי רבינו פלוני על בבא בתרא" book.id=null book.title="חידושי רבינו פלוני על בבא בתרא" state=TextBookLoaded lines=0 visible=[0] currentTitle="" firstVisibleLine=""
[before_missing] onScreen "הספר לא נמצא במסד הנתונים"=0 "טעינה נכשלה"=0 "טוען את הספר"=0
pre-shot before_missing navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_missing window=1280x800 view=1280x800 dpr=1.0
done
```

## after log
```
mode=shot phase=after
lib=/root/.local/share/otzaria/books
restored tabs at startup: [TextBookTab, TextBookTab] current=0
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
[after_1984] settled=true
[after_1984] tab.title="חידושי הרמב"ן על בבא בתרא" book.id=1984 book.title="חידושי הרמב"ן על בבא בתרא" state=TextBookLoaded lines=952 visible=[416] currentTitle="דף סה:" firstVisibleLine="צנור שחקקו ולבסוף קבעו אינו פוסל את המקוה. פיר' האי צנור דפו"
[after_1984] onScreen "הספר לא נמצא במסד הנתונים"=0 "טעינה נכשלה"=0 "טוען את הספר"=0
pre-shot after_1984 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_1984 window=1280x800 view=1280x800 dpr=1.0
[after_missing] settled=true
[after_missing] tab.title="חידושי רבינו פלוני על בבא בתרא" book.id=null book.title="חידושי רבינו פלוני על בבא בתרא" state=TextBookError message="Bad state: הספר לא נמצא במסד הנתונים"
[after_missing] onScreen "הספר לא נמצא במסד הנתונים"=1 "טעינה נכשלה"=0 "טוען את הספר"=0
[after_missing] error text widget: "Bad state: הספר לא נמצא במסד הנתונים"
pre-shot after_missing navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_missing window=1280x800 view=1280x800 dpr=1.0
done
```

## watch.log
```
08:08:26 watching /root/w/shots_before
08:09:59 captured before_1984 wid=8388611 size=1280x800
08:10:05 captured before_missing wid=8388611 size=1280x800
08:10:06 finished
08:14:03 watching /root/w/shots_after
08:14:42 captured after_1984 wid=8388611 size=1280x800
08:14:49 captured after_missing wid=8388611 size=1280x800
08:14:50 finished
```
