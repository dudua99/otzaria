DONE

# Real-app "after" shot 7927s (commentators panel empty: only "אין מפרשים לשורה זו")

Env: Ubuntu 24.04 native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, rustup toolchain 1.99.0 (pinned by super_native_extensions), WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb :99 + openbox, RUST_BACKTRACE unset. Font "Noto Sans Hebrew". Window 1280x800 at (0,0), DPR 1.0, light theme.
Library **v44** (v44-20261218123905), same as the "before" shot: parts sha256 896855774120baf6… / dfbd9a0eb8bec6d4…, joined archive 13ba97ef931718a2… — all match seforim-schema7.db.zst.manifest.json of the release.
AFTER = fix/commentators-panel-empty-message-7927 @ c6c08c776 (merge-base with upstream/dev = a1ec75174, the same dev the "before" was taken on). Built and run as is. No app code changed.
Harness = shots_7927_test.dart from qa-shots/7927-real (11a6a086f) plus ONE extra log field (counts of "מפרשים עם קישורים מעטים" and all Text strings inside CommentatorsSelectionPanel). The harness used is on qa-shots/7927-real2 too.

## Scenario (same as before)
"נודע ביהודה מהדורא תניינא" (id 5795) at line 0, split view, commentary pane open, commentators filter button (CommentatorsFilterButton) tapped.

## Result (widget tree)
- CommentatorsSelectionPanel=1, checkboxes=0.
- Texts in the panel: [ראשונים, על נודע ביהודה מהדורא תניינא, מפרשים על נודע ביהודה מהדורא תניינא, אין מפרשים לשורה זו].
- "אין מפרשים לשורה זו"=1, "מפרשים עם קישורים מעטים…" (the removed line)=0, "לא נמצאו מפרשים תואמים"=0.
- Book state: available=1, rare=1, selected=1 (same as the earlier runs).
- No indexing text, 0 progress indicators, 0 snackbars, 0 dialogs, nav rail in Hebrew, 0 FLUTTER ERROR lines.

Pixel check: new AFTER vs the old AFTER (11a6a086f, with the second line) differs only in a 301x26 box at (36,453) — the removed line. New AFTER vs BEFORE differs only in 134x61 at (120,381) — the message.

## Images (pinned, qa-shots/7927-real2 @ fbd0f666e1901bc3794bebae0a0bfa852aaeb0ca)
- after_panel (1280x800): https://raw.githubusercontent.com/dudua99/otzaria/fbd0f666e1901bc3794bebae0a0bfa852aaeb0ca/after_panel.png
- compare_panel (crop 460x220+0+330, BEFORE left | AFTER right): https://raw.githubusercontent.com/dudua99/otzaria/fbd0f666e1901bc3794bebae0a0bfa852aaeb0ca/compare_panel.png
- compare_old_vs_new_after (old AFTER with the 2nd line left | new AFTER right): https://raw.githubusercontent.com/dudua99/otzaria/fbd0f666e1901bc3794bebae0a0bfa852aaeb0ca/compare_old_vs_new_after.png

## Ready for BODY.md (replaces the REAL SHOTS NEEDED marker; the "before" row stays as it is)
```
| לפני | אחרי |
|---|---|
| ![before](https://raw.githubusercontent.com/dudua99/otzaria/11a6a086f828aa17750416fc6eeb3329c981d20d/before_panel.png) | ![after](https://raw.githubusercontent.com/dudua99/otzaria/fbd0f666e1901bc3794bebae0a0bfa852aaeb0ca/after_panel.png) |

"אחרי" צולם מהאפליקציה האמיתית באותו תרחיש ובאותה ספרייה (v44, 1280×800) על הענף c6c08c776: בפאנל מוצגת רק "אין מפרשים לשורה זו".
```

## Log (AFTER)
```
phase=after lib=/root/.local/share/otzaria/books
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book id=5795 title=נודע ביהודה מהדורא תניינא cat=1544
loaded split=true available=1 rare=1 selected=1
split widgets: {SplitPaneView, SplitedViewScreen, SplitBookNextPartButton, TabbedCommentaryPanel, PanelTabHeader, PanelTab, CommentaryListBase, CommentaryPanelToolbar, BarSplitButton<int>, BarSplitButton<void>}
filter buttons=1
panel=1 "אין מפרשים לשורה זו"=1 "לא נמצאו מפרשים תואמים"=0 "מפרשים עם קישורים מעטים"=0 panelTexts=[ראשונים, על נודע ביהודה מהדורא תניינא, מפרשים על נודע ביהודה מהדורא תניינא, אין מפרשים לשורה זו] checkboxes=0
pre-shot after_panel navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_panel window=1280x800 view=1280x800 dpr=1.0
DONE after
```
## watch.log
```
06:32:37 watching /tmp/w/s27_after
06:35:26 captured after_panel wid=8388611 size=1280x800
06:35:27 finished
```
## PNGs
```
after_panel.png 1280x800 162301B
compare_old_vs_new_after.png 920x220 11648B
compare_panel.png 920x220 7681B
```
## What did not go as planned
- The cloud machine first had library v41 (used for another item); it was replaced by v44 (sha256-verified) before this run, so BEFORE and AFTER use the same library.
- Only AFTER was run (BEFORE is the existing shot of 11a6a086f, dev a1ec75174, same scenario/window/library).
