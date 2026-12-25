DONE

#8192 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1 (Dart 3.14.0); rustc 1.101.0 (4fe83d837 2026-12-22); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache install prefix set to build/linux/x64/debug/bundle (the prepared cache had no CMAKE_INSTALL_PREFIX line; appended).
BEFORE: 8e3de824c (upstream/dev). AFTER: 59cc87a94 = clean cherry-pick of 56fe40e6b..0c9fa5da3 (6 commits of fix/personal-notes-in-panels-8192 @ 0c9fa5da3) onto the same dev, local only.
Library: v44-20261218123905 seforim.db only (part sha256 896855774120baf6... / dfbd9a0eb8bec6d4..., archive 13ba97ef...7c9de7a2b294fc7, all verified against seforim-schema7.db.zst.manifest.json); no search index, auto index update off in the harness. Window 1400x900, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every shot.

Scenario (harness shots_8192_test.dart, local only):
- Personal note created through PersonalNotesRepository.createNote (same call path as the editor) on 'רש"י על בראשית' line 7 (1-based; "ברא אלהים"), selectedText 'בְּמִדַּת הַדִּין', requireWordAnchor -> anchorText "במדת הדין", located. Old notes of that book removed first, so both phases have exactly one note.
- TextBookTab(בראשית, index 2, commentators [רש"י על בראשית], split view, commentary pane open). Real mouse wheel over the commentary panel until the words are in view; real hover (xdotool) on the marked words; shot.
- Real wheel over the main text to בראשית ב, ד and a real click on it (selectedIndex=37). Real click on the "קישורים" tab; the list's own search field set to 'רש"י על בראשית' (tester.enterText after a real click on the field: xdotool typing of Hebrew has no physical key and trips HardwareKeyboard's debug assertion); real click opens the item whose key has index2=7; real hover on the words; shots.
- Deviation from the QA comment: a commentary link (בראשית א, א -> רש"י) is never listed in the links tab (computeVisibleLinks drops LinkTypes.isDependentTextLink), so the Rashi item is reached through בראשית ב, ד, which has a REFERENCE link to the same Rashi line.

Did not go as planned: the first BEFORE run was the first app start on this data root (tour shown, indexing toast) and the harness was still being developed (words off-screen, links tab without the verse selected, no Rashi in the list, xdotool Hebrew typing assertion). BEFORE was run 6 times; only the last run is used (tour 0, no indexing text). AFTER ran once. Each run exits through exit(0) inside the test, so flutter prints "No tests were found" / exit 79 (same as earlier shots runs).
Pixel diff (computed, images not opened): commentary_hover before vs after differs only in (12,704)-(411,748) = the note popup under the words (words at 214.9..318 x 677..710). links_hover vs links_open in AFTER differs only in (12,573)-(411,617) = the popup (words at 229.9..334 x 546..579); in BEFORE the two are identical (no popup). Between phases the main text is scrolled slightly differently (wheel scrolling), the panel content is the same apart from the marking/popup.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=before
note: removed 1 old; created id=pn_1798195098917512b77c6573 book=רש"י על בראשית line=7 anchorText="במדת הדין" wordAnchored=true status=PersonalNoteStatus.located
book open: title="בראשית" panels=1 wordsFound=true tabs=1
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1400 Height: 900 
window origin x=0 y=0
[before_commentary_before_hover] wordsRect=Rect.fromLTRB(214.9, 677.0, 318.0, 710.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=false cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=0
[before_commentary_hover] wordsRect=Rect.fromLTRB(214.9, 677.0, 318.0, 710.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=false cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=0
pre-shot before_commentary_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_commentary_hover window=1400x900 view=1400x900 dpr=1.0
verse 2:4 rect=Rect.fromLTRB(932.9, 680.7, 1251.0, 718.2)
select click attempt 1 -> selectedIndex=37
selected: selectedIndex=37 selectedIndices={37} visibleLinks=494
links tab labels: 1
links search fields: 1
typed via enterText: "רש"י על בראשית"
links: views=1 tiles=2 keys=[רש"י על בראשית_38_7__רש"י על בראשית, א, א, ג_null_null_REFERENCE_o_655_3695, רש"י על בראשית_38_911__רש"י על בראשית, יז, כד, א_null_null_REFERENCE_o_655_3695]
rashi tile opened: wordsVisible=true
[before_links_open] wordsRect=Rect.fromLTRB(229.9, 546.0, 334.0, 579.0) span(decoration=null decorationStyle=null hover=false cursor=defer) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=1
pre-shot before_links_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_links_open window=1400x900 view=1400x900 dpr=1.0
[before_links_hover] wordsRect=Rect.fromLTRB(229.9, 546.0, 334.0, 579.0) span(decoration=null decorationStyle=null hover=false cursor=defer) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=1
pre-shot before_links_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_links_hover window=1400x900 view=1400x900 dpr=1.0
done
10:37:35 watching /root/w/shots_before
10:38:56 captured before_commentary_hover wid=8388611 size=1400x900
10:39:50 captured before_links_open wid=8388611 size=1400x900
10:39:53 captured before_links_hover wid=8388611 size=1400x900
10:39:53 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=after
note: removed 1 old; created id=pn_179819534297310885aee9f9 book=רש"י על בראשית line=7 anchorText="במדת הדין" wordAnchored=true status=PersonalNoteStatus.located
book open: title="בראשית" panels=1 wordsFound=true tabs=1
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1400 Height: 900 
window origin x=0 y=0
[after_commentary_before_hover] wordsRect=Rect.fromLTRB(214.9, 677.0, 318.0, 710.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=true cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=0
[after_commentary_hover] wordsRect=Rect.fromLTRB(214.9, 677.0, 318.0, 710.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=true cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=1 popupShowsNote=true linksViews=0
pre-shot after_commentary_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_commentary_hover window=1400x900 view=1400x900 dpr=1.0
verse 2:4 rect=Rect.fromLTRB(932.9, 629.4, 1251.0, 666.9)
select click attempt 1 -> selectedIndex=37
selected: selectedIndex=37 selectedIndices={37} visibleLinks=494
links tab labels: 1
links search fields: 1
typed via enterText: "רש"י על בראשית"
links: views=1 tiles=2 keys=[רש"י על בראשית_38_7__רש"י על בראשית, א, א, ג_null_null_REFERENCE_o_655_3695, רש"י על בראשית_38_911__רש"י על בראשית, יז, כד, א_null_null_REFERENCE_o_655_3695]
rashi tile opened: wordsVisible=true
[after_links_open] wordsRect=Rect.fromLTRB(229.9, 546.0, 334.0, 579.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=true cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=0 popupShowsNote=false linksViews=1
pre-shot after_links_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_links_open window=1400x900 view=1400x900 dpr=1.0
[after_links_hover] wordsRect=Rect.fromLTRB(229.9, 546.0, 334.0, 579.0) span(decoration=TextDecoration.underline decorationStyle=TextDecorationStyle.dotted hover=true cursor=SystemMouseCursor(click)) panelRect=Rect.fromLTRB(12.0, 110.0, 362.0, 885.0) notePopups=1 popupShowsNote=true linksViews=1
pre-shot after_links_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_links_hover window=1400x900 view=1400x900 dpr=1.0
done
10:40:31 watching /root/w/shots_after
10:43:01 captured after_commentary_hover wid=8388611 size=1400x900
10:43:57 captured after_links_open wid=8388611 size=1400x900
10:44:00 captured after_links_hover wid=8388611 size=1400x900
10:44:00 finished
```

FLUTTER ERROR lines: before=0 after=0

## PNGs (qa-shots/8192-real @ e10ca21fe)
after_commentary_hover.png 1400x900
after_links_hover.png 1400x900
after_links_open.png 1400x900
before_commentary_hover.png 1400x900
before_links_hover.png 1400x900
before_links_open.png 1400x900
commentary_hover_before_after.png 1440x800
links_hover_before_after.png 1440x800
commentary_hover_before_after.png / links_hover_before_after.png = crop 720x800+0+100 of before | after, left to right.

Harness: shots_8192_test.dart in this branch (local only, never committed to the app).
