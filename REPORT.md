DONE

#8108 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 (api.github.com 403 → release-URL fallback, sha256 verified) + lunar icu72/avif15/dav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib.
BEFORE: 4ba95a19da952f1d9c168ff41dce15c30a1289e3 (upstream/dev). AFTER: 02edc1b71 (= tree of feat/print-continuous-text-8108 @ 516a4037b; only the commit message was amended afterwards).
Library v41-20261126162443 (DB only, sha256 of parts and archive verified; no index — auto index update turned off by the harness, no indexing text/progress on screen at shot time). Window 1280x800, DPR 1. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every phase.
Flow: book תהילים (2678 lines) opened at line 1 (פרק א), reader switched to continuous mode (ToggleContinuousReadingMode(true)), then the reader's own print-button handler (ReaderPrintActions.handlePrintPress) opened the print screen; the default range is פרק א. PrintingScreen.debugOnPrintBlocks logs the blocks the PDF is built from.
An earlier AFTER run (same behavior, earlier shape of the same change) is not used; the AFTER shots are from the final tree. The first AFTER attempt aborted on a wrong book title (תהלים instead of תהילים).

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "תהילים" lines=2678 tocRoots=1 supportsContinuous=true continuous=false
reader continuous=true tab.index=1 visible=[1, 2, 3]
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
viewer widgets=1
print blocks=7 text=7 first=[[7]  פרק א , [139] (א) אַ֥שְֽׁרֵי־הָאִ֗ישׁ אֲשֶׁ֤ר ׀ לֹ֥א הָלַךְ֮ בַּעֲצַ֢ת רְש, [89] (ב) כִּ֤י אִ֥ם־בְּתוֹרַ֥ת יְקֹוָ֗ק חֶ֫פְצ֥וֹ וּֽבְתוֹרָת֥וֹ , [152] (ג) וְֽהָיָ֗ה כְּעֵץ֮ שָׁת֢וּל עַֽל־פַּלְגֵ֫י־מָ֥יִם אֲשֶׁ֤ר]
print screen: switch "טקסט רציף" found=0
  row "כלול מפרשים" found=1
  row "כלול הערות אישיות" found=1
pre-shot print navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready print window=1280x800 view=1280x800 dpr=1.0
done
19:11:09 watching /tmp/w/shots_before
19:13:21 captured print wid=8388611 size=1280x800
19:13:21 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "תהילים" lines=2678 tocRoots=1 supportsContinuous=true continuous=false
reader continuous=true tab.index=1 visible=[1, 2, 3]
book open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
viewer widgets=1
print blocks=2 text=2 first=[[5] פרק א, [634] (א) אַ֥שְֽׁרֵי־הָאִ֗ישׁ אֲשֶׁ֤ר ׀ לֹ֥א הָלַךְ֮ בַּעֲצַ֢ת רְש]
print screen: switch "טקסט רציף" found=1 value=true
  row "כלול מפרשים" found=1
  row "כלול הערות אישיות" found=1
pre-shot print navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready print window=1280x800 view=1280x800 dpr=1.0
print blocks=7 text=7 first=[[7]  פרק א , [139] (א) אַ֥שְֽׁרֵי־הָאִ֗ישׁ אֲשֶׁ֤ר ׀ לֹ֥א הָלַךְ֮ בַּעֲצַ֢ת רְש, [89] (ב) כִּ֤י אִ֥ם־בְּתוֹרַ֥ת יְקֹוָ֗ק חֶ֫פְצ֥וֹ וּֽבְתוֹרָת֥וֹ , [152] (ג) וְֽהָיָ֗ה כְּעֵץ֮ שָׁת֢וּל עַֽל־פַּלְגֵ֫י־מָ֥יִם אֲשֶׁ֤ר]
switch toggled: value=false
pre-shot print_off navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready print_off window=1280x800 view=1280x800 dpr=1.0
done
19:14:07 watching /tmp/w/shots_after
19:15:12 captured print wid=8388611 size=1280x800
19:15:25 captured print_off wid=8388611 size=1280x800
19:15:25 finished
```

## PNGs (qa-shots/8108-real @ d535c5bdc)
8108_after_before.png 2560x800
after_print.png 1280x800
after_print_off.png 1280x800
before_print.png 1280x800

8108_after_before.png = after_print | before_print side by side.
Image differences (compare -metric AE, pixels): before_print vs after_print 87888; after_print vs after_print_off 53336.
