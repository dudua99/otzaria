DONE

# 7559f — real-app shots for feat/calendar-jump-keep-bar-7559 (issue #7559), 16.12 (worker 00-C)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores; Flutter 3.50.1; rustup toolchain 1.99.0 (pinned by super_native_extensions); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF, release asset URL); Xvfb :99 1920x1080x24 + openbox; LANG=he_IL.UTF-8; RUST_BACKTRACE unset; NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library v41-20261126162443, DB only (part sha256 9ab3a8f4…/ae0cd413…, combined f768b8f8… verified). No search index; auto index off (UpdateIndexUpdateMode.off).
BEFORE = upstream/dev 74bcc5186. AFTER = branch head fa22761c8 (2 commits directly on 74bcc5186, no cherry-pick needed). Window 1600x900 and 760x900, DPR 1, light theme. Calendar opened as ToolTab builtin.calendar; view switched with the real segmented control; jump opened by tapping the real 'מעבר לתאריך' button; closed with Escape.

## Not as planned
- BEFORE run 1 showed the 'אינדוקס ספרים' toast (first app start). BEFORE was re-run after the AFTER run; the pushed BEFORE PNGs are from run 2 (no indexing text, no progress indicator).
- AFTER run 1 (fix commit without slim:true, 2525eeebf) showed the whole date group scaled down when open (48-px row inside the bar's FittedBox; row local width 515 but children spanned 362 px). Found from the row/child render log below; fixed in the code (slim field), widget test extended to desktop platforms so it catches it. The pushed AFTER PNGs are from the final head fa22761c8.

## [SHOTS] log BEFORE (run 2)
```
phase=before paths portable=false lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
month_wide closed row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide closed  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide closed  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[5] RenderConstrainedBox L840.4 T68.0 R860.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[6] RenderConstrainedBox L586.2 T58.0 R840.4 B78.0 c=BoxConstraints(unconstrained)
month_wide closed  child[7] RenderConstrainedBox L566.2 T68.0 R586.2 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[8] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide closed bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=L910.4 T48.0 R950.4 B88.0 jumpClose=absent prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=absent week=1 month=1
pre-shot month_wide_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_wide_closed window=1600x900 dpr=1.0
month_wide open bar=L0.0 T40.0 R1525.0 B96.0 today=absent jump=absent jumpClose=absent prev=absent next=absent field=L631.5 T48.0 R987.5 B96.0 week=1 month=1
month_wide popup panels=1
pre-shot month_wide_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_wide_open window=1600x900 dpr=1.0
month_wide after escape row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide after escape  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[5] RenderConstrainedBox L840.4 T68.0 R860.4 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[6] RenderConstrainedBox L586.2 T58.0 R840.4 B78.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[7] RenderConstrainedBox L566.2 T68.0 R586.2 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[8] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide after escape bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=L910.4 T48.0 R950.4 B88.0 jumpClose=absent prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=absent week=1 month=1
week_wide closed row=L485.3 T48.0 R1074.3 B88.0 constraints=BoxConstraints(unconstrained)
week_wide closed  child[0] RenderSemanticsAnnotations L993.3 T52.0 R1074.3 B84.0 c=BoxConstraints(unconstrained)
week_wide closed  child[1] RenderConstrainedBox L989.3 T68.0 R993.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[2] RenderPadding L945.3 T48.0 R989.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  child[3] RenderConstrainedBox L941.3 T68.0 R945.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[4] RenderPadding L897.3 T48.0 R941.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  child[5] RenderConstrainedBox L885.3 T68.0 R897.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[6] RenderConstrainedBox L541.3 T58.5 R885.3 B77.5 c=BoxConstraints(unconstrained)
week_wide closed  child[7] RenderConstrainedBox L529.3 T68.0 R541.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[8] RenderPadding L485.3 T48.0 R529.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  datetext "ג-ט טבת ה׳תשפ״ז  •  13-19 דצמבר 2026" L592.6 T58.5 R834.0 B77.5
week_wide closed bar=L0.0 T40.0 R1525.0 B96.0 today=L1009.3 T58.0 R1036.3 B78.0 jump=L947.3 T48.0 R987.3 B88.0 jumpClose=absent prev=L899.3 T48.0 R939.3 B88.0 next=L487.3 T48.0 R527.3 B88.0 field=absent week=1 month=1
pre-shot week_wide_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready week_wide_closed window=1600x900 dpr=1.0
week_wide open bar=L0.0 T40.0 R1525.0 B96.0 today=absent jump=absent jumpClose=absent prev=absent next=absent field=L599.8 T48.0 R1031.8 B96.0 week=1 month=1
week_wide popup panels=1
pre-shot week_wide_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready week_wide_open window=1600x900 dpr=1.0
week_wide after escape row=L485.3 T48.0 R1074.3 B88.0 constraints=BoxConstraints(unconstrained)
week_wide after escape  child[0] RenderSemanticsAnnotations L993.3 T52.0 R1074.3 B84.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[1] RenderConstrainedBox L989.3 T68.0 R993.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[2] RenderPadding L945.3 T48.0 R989.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[3] RenderConstrainedBox L941.3 T68.0 R945.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[4] RenderPadding L897.3 T48.0 R941.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[5] RenderConstrainedBox L885.3 T68.0 R897.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[6] RenderConstrainedBox L541.3 T58.5 R885.3 B77.5 c=BoxConstraints(unconstrained)
week_wide after escape  child[7] RenderConstrainedBox L529.3 T68.0 R541.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[8] RenderPadding L485.3 T48.0 R529.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  datetext "ג-ט טבת ה׳תשפ״ז  •  13-19 דצמבר 2026" L592.6 T58.5 R834.0 B77.5
week_wide after escape bar=L0.0 T40.0 R1525.0 B96.0 today=L1009.3 T58.0 R1036.3 B78.0 jump=L947.3 T48.0 R987.3 B88.0 jumpClose=absent prev=L899.3 T48.0 R939.3 B88.0 next=L487.3 T48.0 R527.3 B88.0 field=absent week=1 month=1
month_narrow closed row=L84.9 T102.0 R600.1 B142.0 constraints=BoxConstraints(unconstrained)
month_narrow closed  child[0] RenderSemanticsAnnotations L519.1 T106.0 R600.1 B138.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[1] RenderConstrainedBox L515.1 T122.0 R519.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[2] RenderPadding L471.1 T102.0 R515.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[3] RenderConstrainedBox L467.1 T122.0 R471.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[4] RenderPadding L423.1 T102.0 R467.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[5] RenderConstrainedBox L403.1 T122.0 R423.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[6] RenderConstrainedBox L148.9 T112.0 R403.1 B132.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[7] RenderConstrainedBox L128.9 T122.0 R148.9 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[8] RenderPadding L84.9 T102.0 R128.9 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L148.9 T112.0 R403.1 B132.0
month_narrow closed bar=L0.0 T40.0 R685.0 B148.0 today=L535.1 T112.0 R562.1 B132.0 jump=L473.1 T102.0 R513.1 B142.0 jumpClose=absent prev=L425.1 T102.0 R465.1 B142.0 next=L86.9 T102.0 R126.9 B142.0 field=absent week=1 month=1
pre-shot month_narrow_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_narrow_closed window=760x900 dpr=1.0
month_narrow open bar=L0.0 T40.0 R685.0 B156.0 today=absent jump=absent jumpClose=absent prev=absent next=absent field=L164.5 T102.0 R520.5 B150.0 week=1 month=1
month_narrow popup panels=1
pre-shot month_narrow_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_narrow_open window=760x900 dpr=1.0
month_narrow after escape row=L84.9 T102.0 R600.1 B142.0 constraints=BoxConstraints(unconstrained)
month_narrow after escape  child[0] RenderSemanticsAnnotations L519.1 T106.0 R600.1 B138.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[1] RenderConstrainedBox L515.1 T122.0 R519.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[2] RenderPadding L471.1 T102.0 R515.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[3] RenderConstrainedBox L467.1 T122.0 R471.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[4] RenderPadding L423.1 T102.0 R467.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[5] RenderConstrainedBox L403.1 T122.0 R423.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[6] RenderConstrainedBox L148.9 T112.0 R403.1 B132.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[7] RenderConstrainedBox L128.9 T122.0 R148.9 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[8] RenderPadding L84.9 T102.0 R128.9 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L148.9 T112.0 R403.1 B132.0
month_narrow after escape bar=L0.0 T40.0 R685.0 B148.0 today=L535.1 T112.0 R562.1 B132.0 jump=L473.1 T102.0 R513.1 B142.0 jumpClose=absent prev=L425.1 T102.0 R465.1 B142.0 next=L86.9 T102.0 R126.9 B142.0 field=absent week=1 month=1
finished

19:19:48 watching /tmp/shots_before
19:20:47 captured month_wide_closed wid=8388611 size=1600x900
19:20:52 captured month_wide_open wid=8388611 size=1600x900
19:21:00 captured week_wide_closed wid=8388611 size=1600x900
19:21:04 captured week_wide_open wid=8388611 size=1600x900
19:21:11 captured month_narrow_closed wid=8388611 size=760x900
19:21:15 captured month_narrow_open wid=8388611 size=760x900
19:21:17 finished
```

## [SHOTS] log AFTER (final)
```
phase=after paths portable=false lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he platform=TargetPlatform.linux
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
month_wide closed row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide closed  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide closed  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[5] RenderPadding L566.2 T58.0 R860.4 B78.0 c=BoxConstraints(unconstrained)
month_wide closed  child[6] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide closed bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=L910.4 T48.0 R950.4 B88.0 jumpClose=absent prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=absent week=1 month=1
pre-shot month_wide_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_wide_closed window=1600x900 dpr=1.0
month_wide open row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide open  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide open  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide open  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide open  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide open  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide open  child[5] RenderStack L566.2 T50.0 R860.4 B86.0 c=BoxConstraints(unconstrained)
month_wide open  child[6] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide open  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide open  datetext "ז טבת ה׳תשפ״ז • 17 דצמבר 2026" L602.2 T58.0 R820.4 B78.0
month_wide open  datetext "טבת ה׳תשפ״ז" L661.5 T201.0 R759.3 B225.0
month_wide open bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=absent jumpClose=L910.4 T48.0 R950.4 B88.0 prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=L566.2 T50.0 R860.4 B86.0 week=1 month=1
month_wide popup panels=1
pre-shot month_wide_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_wide_open window=1600x900 dpr=1.0
month_wide after escape row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide after escape  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[5] RenderPadding L566.2 T58.0 R860.4 B78.0 c=BoxConstraints(unconstrained)
month_wide after escape  child[6] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide after escape  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide after escape  datetext "טבת ה׳תשפ״ז" L661.5 T201.0 R759.3 B225.0
month_wide after escape bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=L910.4 T48.0 R950.4 B88.0 jumpClose=absent prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=absent week=1 month=1
week_wide closed row=L485.3 T48.0 R1074.3 B88.0 constraints=BoxConstraints(unconstrained)
week_wide closed  child[0] RenderSemanticsAnnotations L993.3 T52.0 R1074.3 B84.0 c=BoxConstraints(unconstrained)
week_wide closed  child[1] RenderConstrainedBox L989.3 T68.0 R993.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[2] RenderPadding L945.3 T48.0 R989.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  child[3] RenderConstrainedBox L941.3 T68.0 R945.3 B68.0 c=BoxConstraints(unconstrained)
week_wide closed  child[4] RenderPadding L897.3 T48.0 R941.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  child[5] RenderPadding L529.3 T58.5 R897.3 B77.5 c=BoxConstraints(unconstrained)
week_wide closed  child[6] RenderPadding L485.3 T48.0 R529.3 B88.0 c=BoxConstraints(unconstrained)
week_wide closed  datetext "ג-ט טבת ה׳תשפ״ז  •  13-19 דצמבר 2026" L592.6 T58.5 R834.0 B77.5
week_wide closed bar=L0.0 T40.0 R1525.0 B96.0 today=L1009.3 T58.0 R1036.3 B78.0 jump=L947.3 T48.0 R987.3 B88.0 jumpClose=absent prev=L899.3 T48.0 R939.3 B88.0 next=L487.3 T48.0 R527.3 B88.0 field=absent week=1 month=1
pre-shot week_wide_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready week_wide_closed window=1600x900 dpr=1.0
week_wide open row=L485.3 T48.0 R1074.3 B88.0 constraints=BoxConstraints(unconstrained)
week_wide open  child[0] RenderSemanticsAnnotations L993.3 T52.0 R1074.3 B84.0 c=BoxConstraints(unconstrained)
week_wide open  child[1] RenderConstrainedBox L989.3 T68.0 R993.3 B68.0 c=BoxConstraints(unconstrained)
week_wide open  child[2] RenderPadding L945.3 T48.0 R989.3 B88.0 c=BoxConstraints(unconstrained)
week_wide open  child[3] RenderConstrainedBox L941.3 T68.0 R945.3 B68.0 c=BoxConstraints(unconstrained)
week_wide open  child[4] RenderPadding L897.3 T48.0 R941.3 B88.0 c=BoxConstraints(unconstrained)
week_wide open  child[5] RenderStack L529.3 T50.0 R897.3 B86.0 c=BoxConstraints(unconstrained)
week_wide open  child[6] RenderPadding L485.3 T48.0 R529.3 B88.0 c=BoxConstraints(unconstrained)
week_wide open  datetext "ג-ט טבת ה׳תשפ״ז  •  13-19 דצמבר 2026" L592.6 T58.5 R834.0 B77.5
week_wide open  datetext "ג-ט טבת ה׳תשפ״ז • 13-19 דצמבר 2026" L565.3 T58.0 R857.3 B78.0
week_wide open  datetext "טבת ה׳תשפ״ז" L678.4 T201.0 R776.2 B225.0
week_wide open bar=L0.0 T40.0 R1525.0 B96.0 today=L1009.3 T58.0 R1036.3 B78.0 jump=absent jumpClose=L947.3 T48.0 R987.3 B88.0 prev=L899.3 T48.0 R939.3 B88.0 next=L487.3 T48.0 R527.3 B88.0 field=L529.3 T50.0 R897.3 B86.0 week=1 month=1
week_wide popup panels=1
pre-shot week_wide_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready week_wide_open window=1600x900 dpr=1.0
week_wide after escape row=L485.3 T48.0 R1074.3 B88.0 constraints=BoxConstraints(unconstrained)
week_wide after escape  child[0] RenderSemanticsAnnotations L993.3 T52.0 R1074.3 B84.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[1] RenderConstrainedBox L989.3 T68.0 R993.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[2] RenderPadding L945.3 T48.0 R989.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[3] RenderConstrainedBox L941.3 T68.0 R945.3 B68.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[4] RenderPadding L897.3 T48.0 R941.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  child[5] RenderPadding L529.3 T58.5 R897.3 B77.5 c=BoxConstraints(unconstrained)
week_wide after escape  child[6] RenderPadding L485.3 T48.0 R529.3 B88.0 c=BoxConstraints(unconstrained)
week_wide after escape  datetext "ג-ט טבת ה׳תשפ״ז  •  13-19 דצמבר 2026" L592.6 T58.5 R834.0 B77.5
week_wide after escape bar=L0.0 T40.0 R1525.0 B96.0 today=L1009.3 T58.0 R1036.3 B78.0 jump=L947.3 T48.0 R987.3 B88.0 jumpClose=absent prev=L899.3 T48.0 R939.3 B88.0 next=L487.3 T48.0 R527.3 B88.0 field=absent week=1 month=1
month_narrow closed row=L84.9 T102.0 R600.1 B142.0 constraints=BoxConstraints(unconstrained)
month_narrow closed  child[0] RenderSemanticsAnnotations L519.1 T106.0 R600.1 B138.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[1] RenderConstrainedBox L515.1 T122.0 R519.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[2] RenderPadding L471.1 T102.0 R515.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[3] RenderConstrainedBox L467.1 T122.0 R471.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[4] RenderPadding L423.1 T102.0 R467.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[5] RenderPadding L128.9 T112.0 R423.1 B132.0 c=BoxConstraints(unconstrained)
month_narrow closed  child[6] RenderPadding L84.9 T102.0 R128.9 B142.0 c=BoxConstraints(unconstrained)
month_narrow closed  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L148.9 T112.0 R403.1 B132.0
month_narrow closed bar=L0.0 T40.0 R685.0 B148.0 today=L535.1 T112.0 R562.1 B132.0 jump=L473.1 T102.0 R513.1 B142.0 jumpClose=absent prev=L425.1 T102.0 R465.1 B142.0 next=L86.9 T102.0 R126.9 B142.0 field=absent week=1 month=1
pre-shot month_narrow_closed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_narrow_closed window=760x900 dpr=1.0
month_narrow open row=L84.9 T102.0 R600.1 B142.0 constraints=BoxConstraints(unconstrained)
month_narrow open  child[0] RenderSemanticsAnnotations L519.1 T106.0 R600.1 B138.0 c=BoxConstraints(unconstrained)
month_narrow open  child[1] RenderConstrainedBox L515.1 T122.0 R519.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow open  child[2] RenderPadding L471.1 T102.0 R515.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow open  child[3] RenderConstrainedBox L467.1 T122.0 R471.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow open  child[4] RenderPadding L423.1 T102.0 R467.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow open  child[5] RenderStack L128.9 T104.0 R423.1 B140.0 c=BoxConstraints(unconstrained)
month_narrow open  child[6] RenderPadding L84.9 T102.0 R128.9 B142.0 c=BoxConstraints(unconstrained)
month_narrow open  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L148.9 T112.0 R403.1 B132.0
month_narrow open  datetext "ז טבת ה׳תשפ״ז • 17 דצמבר 2026" L164.9 T112.0 R383.1 B132.0
month_narrow open  datetext "טבת ה׳תשפ״ז" L224.2 T255.0 R322.0 B279.0
month_narrow open bar=L0.0 T40.0 R685.0 B148.0 today=L535.1 T112.0 R562.1 B132.0 jump=absent jumpClose=L473.1 T102.0 R513.1 B142.0 prev=L425.1 T102.0 R465.1 B142.0 next=L86.9 T102.0 R126.9 B142.0 field=L128.9 T104.0 R423.1 B140.0 week=1 month=1
month_narrow popup panels=1
pre-shot month_narrow_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready month_narrow_open window=760x900 dpr=1.0
month_narrow after escape row=L84.9 T102.0 R600.1 B142.0 constraints=BoxConstraints(unconstrained)
month_narrow after escape  child[0] RenderSemanticsAnnotations L519.1 T106.0 R600.1 B138.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[1] RenderConstrainedBox L515.1 T122.0 R519.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[2] RenderPadding L471.1 T102.0 R515.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[3] RenderConstrainedBox L467.1 T122.0 R471.1 B122.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[4] RenderPadding L423.1 T102.0 R467.1 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[5] RenderPadding L128.9 T112.0 R423.1 B132.0 c=BoxConstraints(unconstrained)
month_narrow after escape  child[6] RenderPadding L84.9 T102.0 R128.9 B142.0 c=BoxConstraints(unconstrained)
month_narrow after escape  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L148.9 T112.0 R403.1 B132.0
month_narrow after escape bar=L0.0 T40.0 R685.0 B148.0 today=L535.1 T112.0 R562.1 B132.0 jump=L473.1 T102.0 R513.1 B142.0 jumpClose=absent prev=L425.1 T102.0 R465.1 B142.0 next=L86.9 T102.0 R126.9 B142.0 field=absent week=1 month=1
finished

19:17:58 watching /tmp/shots_after
19:19:11 captured month_wide_closed wid=8388611 size=1600x900
19:19:15 captured month_wide_open wid=8388611 size=1600x900
19:19:23 captured week_wide_closed wid=8388611 size=1600x900
19:19:28 captured week_wide_open wid=8388611 size=1600x900
19:19:35 captured month_narrow_closed wid=8388611 size=760x900
19:19:39 captured month_narrow_open wid=8388611 size=760x900
19:19:41 finished
```

## Debug run on 2525eeebf (first fix, without slim) — month_wide only
```
month_wide closed row=L522.2 T48.0 R1037.4 B88.0 constraints=BoxConstraints(unconstrained)
month_wide closed  child[0] RenderSemanticsAnnotations L956.4 T52.0 R1037.4 B84.0 c=BoxConstraints(unconstrained)
month_wide closed  child[1] RenderConstrainedBox L952.4 T68.0 R956.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[2] RenderPadding L908.4 T48.0 R952.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[3] RenderConstrainedBox L904.4 T68.0 R908.4 B68.0 c=BoxConstraints(unconstrained)
month_wide closed  child[4] RenderPadding L860.4 T48.0 R904.4 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  child[5] RenderPadding L566.2 T58.0 R860.4 B78.0 c=BoxConstraints(unconstrained)
month_wide closed  child[6] RenderPadding L522.2 T48.0 R566.2 B88.0 c=BoxConstraints(unconstrained)
month_wide closed  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L586.2 T58.0 R840.4 B78.0
month_wide closed bar=L0.0 T40.0 R1525.0 B96.0 today=L972.4 T58.0 R999.4 B78.0 jump=L910.4 T48.0 R950.4 B88.0 jumpClose=absent prev=L862.4 T48.0 R902.4 B88.0 next=L524.2 T48.0 R564.2 B88.0 field=absent week=1 month=1
month_wide open row=L565.2 T48.0 R1080.3 B96.0 constraints=BoxConstraints(unconstrained)
month_wide open  child[0] RenderSemanticsAnnotations L927.0 T54.7 R1007.9 B86.7 c=BoxConstraints(unconstrained)
month_wide open  child[1] RenderConstrainedBox L923.6 T68.0 R927.6 B68.0 c=BoxConstraints(unconstrained)
month_wide open  child[2] RenderPadding L887.0 T51.3 R931.0 B91.3 c=BoxConstraints(unconstrained)
month_wide open  child[3] RenderConstrainedBox L883.6 T68.0 R887.6 B68.0 c=BoxConstraints(unconstrained)
month_wide open  child[4] RenderPadding L847.0 T51.3 R891.0 B91.3 c=BoxConstraints(unconstrained)
month_wide open  child[5] RenderStack L601.8 T48.0 R896.0 B96.0 c=BoxConstraints(unconstrained)
month_wide open  child[6] RenderPadding L565.2 T51.3 R609.2 B91.3 c=BoxConstraints(unconstrained)
month_wide open  datetext "אור לז טבת ה׳תשפ״ז  •  17 דצמבר 2026" L618.5 T59.7 R872.7 B79.7
month_wide open  datetext "ז טבת ה׳תשפ״ז • 17 דצמבר 2026" L638.5 T58.0 R840.7 B82.0
month_wide open  datetext "טבת ה׳תשפ״ז" L697.1 T211.0 R794.9 B235.0
month_wide open bar=L0.0 T40.0 R1525.0 B96.0 today=L940.3 T59.7 R967.3 B79.7 jump=absent jumpClose=L888.6 T51.3 R928.6 B91.3 prev=L848.6 T51.3 R888.6 B91.3 next=L566.8 T51.3 R606.8 B91.3 field=L601.8 T48.0 R896.0 B96.0 week=1 month=1
```

## PNGs (qa-shots/7559-real @ 6dc276937)
```
after_month_narrow_closed.png 760x900
after_month_narrow_open.png 760x900
after_month_wide_closed.png 1600x900
after_month_wide_open.png 1600x900
after_week_wide_closed.png 1600x900
after_week_wide_open.png 1600x900
before_month_narrow_closed.png 760x900
before_month_narrow_open.png 760x900
before_month_wide_closed.png 1600x900
before_month_wide_open.png 1600x900
before_week_wide_closed.png 1600x900
before_week_wide_open.png 1600x900
compare_month_narrow.png 760x512
compare_month_wide.png 1600x288
compare_week_wide.png 1600x288
```
compare_*.png = crop of the bar (y 32..104 wide, 32..160 narrow), stacked: before-closed, before-open, after-closed, after-open.

## Test file (integration_test/shots_7559_test.dart, never committed)
```dart
// Local-only helper for the #7559 screenshots (never committed).
// Drives the real Otzaria Linux app: opens the calendar tool tab and captures
// the top bar with "מעבר לתאריך" closed and open, month/week, wide/narrow.
// Run: flutter test integration_test/shots_7559_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_top_bar.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 &&
      dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 800));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()} dpr=${tester.view.devicePixelRatio}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

String _rectOf(Finder f) {
  final e = f.evaluate();
  if (e.isEmpty) return 'absent';
  final ro = e.first.renderObject;
  if (ro is! RenderBox || !ro.hasSize) return 'nosize';
  return _r(ro.localToGlobal(Offset.zero) & ro.size);
}

void _logRow(String label) {
  final prev = find.byTooltip('קודם');
  if (prev.evaluate().isEmpty) return;
  final rowEl = find.ancestor(of: prev.first, matching: find.byType(Row)).evaluate().first;
  final ro = rowEl.renderObject as RenderBox;
  _note('$label row=${_r(ro.localToGlobal(Offset.zero) & ro.size)} constraints=${ro.constraints}');
  var child = (ro as RenderFlex).firstChild;
  var i = 0;
  while (child != null) {
    final r = child.localToGlobal(Offset.zero) & child.size;
    _note('$label  child[$i] ${child.runtimeType} ${_r(r)} c=${child.constraints}');
    child = (child.parentData as FlexParentData).nextSibling;
    i++;
  }
  for (final e in find.byType(RichText).evaluate()) {
    final t = (e.widget as RichText).text.toPlainText();
    if (t.contains('תשפ')) {
      final b = e.renderObject as RenderBox;
      _note('$label  datetext "$t" ${_r(b.localToGlobal(Offset.zero) & b.size)}');
    }
  }
}

void _logBar(String label) {
  _logRow(label);
  final bar = find.byType(CalendarTopBar);
  _note('$label bar=${_rectOf(bar)} '
      'today=${_rectOf(find.descendant(of: bar, matching: find.text('היום')))} '
      'jump=${_rectOf(find.byTooltip('מעבר לתאריך'))} '
      'jumpClose=${_rectOf(find.byTooltip('סגור מעבר לתאריך'))} '
      'prev=${_rectOf(find.byTooltip('קודם'))} '
      'next=${_rectOf(find.byTooltip('הבא'))} '
      'field=${_rectOf(find.descendant(of: bar, matching: find.byType(OtzariaSearchField)))} '
      'week=${find.text('שבוע').evaluate().length} month=${find.text('חודש').evaluate().length}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('calendar jump-to-date bar (#7559) $_phase',
      timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} platform=$defaultTargetPlatform');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1600, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _uiCheck('$_phase/startup');

    tabs.add(AddTab(ToolTab(toolId: 'builtin.calendar', title: 'לוח שנה')));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester,
        () => find.byType(CalendarTopBar).evaluate().isNotEmpty,
        timeout: const Duration(minutes: 1));
    await _pumpFor(tester, const Duration(seconds: 4));

    Future<void> pair(String view, double w, String name) async {
      await windowManager.setSize(Size(w, 900));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 2));
      await tester.tap(find.text(view).first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _logBar('$name closed');
      await _shot(tester, '${name}_closed');
      await tester.tap(find.byTooltip('מעבר לתאריך').first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _logBar('$name open');
      _note('$name popup panels=${find.text('לוח עברי').evaluate().length}');
      await _shot(tester, '${name}_open');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
      _logBar('$name after escape');
    }

    await pair('חודש', 1600, 'month_wide');
    await pair('שבוע', 1600, 'week_wide');
    await pair('חודש', 760, 'month_narrow');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
