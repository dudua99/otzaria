DONE
# 7101s — real-app shots for 7101s13
Environment: Ubuntu 24.04 (cloud), native build, Flutter 3.50.1, rustup (super_native_extensions toolchain 1.99.0), WPE SDK 2.48.7 (tool/ci/download_verified_wpe_sdk.sh) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) in /opt/wpe-sdk/lib; Xvfb :99 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8; RUST_BACKTRACE unset; DPR 1; window 1920x1080.
Library: SeforimLibrary v41-20261126162443 seforim.db + search index (sha256 of all parts verified). Clean profile per phase: everything under ~/.local/share/otzaria except books/, index/, library_loaded.marker deleted before each run.
BEFORE = upstream/dev 6f0668b34; AFTER = feat/default-text-column-width-7101 8eabed88d (its own base is 6f0668b34, no cherry-pick needed).
Column measurement (colprof: band y=300..900, threshold 55%, dark columns merged over gaps <25px):
before_book: 33-581(549) 654-1811(1158) | after_book: 49-565(517) 671-1795(1125)  (Mishna Berura, commentary pane on the left)
before_book_plain: 30-1815(1786) | after_book_plain: 358-1487(1130)  (Mesilat Yesharim)
settings diff bbox 783x71+408+188 (the "רוחב הטקסט" value row).
## [SHOTS] BEFORE
```
stored text width at start = null
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
book: משנה ברורה
stored text width now = 0.0
state: showSplitView=true showLeftPane=false commentators=1
indexing texts: [], progress=0
ready book window=1920x1080
plain book מסילת ישרים: showSplitView=true showLeftPane=false commentators=0
indexing texts: [], progress=0
ready book_plain window=1920x1080
settings tab "כתב" found (1)
"רוחב הטקסט" found=1
width labels: {מלא}
ready settings window=1920x1080
finished
```
## [SHOTS] AFTER
```
stored text width at start = null
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav labels: [ספרייה, חיפוש, הגדרות]
book: משנה ברורה
stored text width now = 1133.8582677165355
state: showSplitView=true showLeftPane=false commentators=1
indexing texts: [], progress=0
ready book window=1920x1080
plain book מסילת ישרים: showSplitView=true showLeftPane=false commentators=0
indexing texts: [], progress=0
ready book_plain window=1920x1080
settings tab "כתב" found (1)
"רוחב הטקסט" found=1
width labels: {30 ס"מ}
ready settings window=1920x1080
finished
```
PNGs (qa-shots/7101-real ddc37f38e): before/after_book, before/after_book_plain, before/after_settings (1920x1080 each), compare_book_plain.png 960x1080 (50%, before on top), compare_settings.png 1100x260 (crop 1100x130+250+160, before on top).
Not as planned: the in-tree RichText width probe found no RichText in the reading area (the reader paints lines itself), so widths were measured from the PNGs. Toggling ToggleSplitView(false)/ToggleLeftPane(false) on the Mishna Berura bloc did not change the screen within 4 s, so a second book without commentators (מסילת ישרים) was used for the clean comparison. "showSplitView=true" is logged for it too, but no commentary pane is drawn (0 commentators).
Test file: integration_test/shots_7101_test.dart (local only), based on the 7067bs template.
