DONE

# Real-app screenshots for #6821 (fix/search-tree-smaller-indent-6821) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6821_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Native Ubuntu 24.04; WPE SDK 2.48.7 (sha verified, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) in /opt/wpe-sdk/lib; CMAKE_INSTALL_PREFIX appended to prepared cache
Locale he_IL.UTF-8 (LANG/LC_ALL/LANGUAGE=he); RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev 7c164843271670bcfc3399dd6a81932d75283701
- AFTER = branch head 9e3f30801 (= upstream/dev 7c1648432 + 605a93b47 test + 9e3f30801 fix; no cherry-pick needed)
- Library v41-20261126162443 (DB + full-text index, all sha256 verified). Window 1280x800, DPR 1.0, light, tour skipped, auto-index off, facet pane default width 235.

## States
- Query "שבת" (nav rail "חיפוש" → dialog): totalResults=257457. Results tree opened (tab.isLeftPaneOpen=true), "הרחב הכל" tapped.
- `*_tree.png`: tree top (offset 0). `*_deep.png`: tree scrolled to offset 600 (the first offset in BEFORE where a level≥3 row has a cut title); AFTER jumps to the same offset.
- Crops `tree_before_after.png` / `deep_before_after.png`: 235x644+970+156 (the tree pane) BEFORE left | 8px grey | AFTER right.
- Result: same rows in both; each title box gains 4px per level (8px at level 2, 16px at level 4). Deep view: titles cut 7 → 6 ("דברי הימים א" no longer cut); long titles at level 3-4 stay cut (OverflowTooltipText shows them on hover).

## PNGs (qa-shots/6821-real 2e9d1dbe5831acc43dbeb912d5f8c05452af4ced)
```
after_deep.png 1280x800
after_tree.png 1280x800
before_deep.png 1280x800
before_tree.png 1280x800
deep_before_after.png 478x644
tree_before_after.png 478x644
```

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
facetWidthSetting=235.0 tree=L970.0 T156.0 R1205.0 B800.0 (w235.0)
expand-all buttons=1
before row "תנ״ך" level=0 indentPerLevel=n/a(12) row=L984.0 T214.0 R1179.0 B262.0 (w195.0) titleBox=L1089.2 T228.0 R1132.0 B248.0 (w42.8) titleNeeds=31.0 cut=false
before row "תורה" level=1 indentPerLevel=n/a(12) row=L984.0 T263.0 R1179.0 B311.0 (w195.0) titleBox=L1064.8 T277.0 R1120.0 B297.0 (w55.2) titleNeeds=32.3 cut=false
before row "בראשית" level=2 indentPerLevel=n/a(12) row=L984.0 T312.0 R1179.0 B354.0 (w195.0) titleBox=L1020.7 T323.0 R1096.0 B343.0 (w75.3) titleNeeds=48.7 cut=false
before row "שמות" level=2 indentPerLevel=n/a(12) row=L984.0 T355.0 R1179.0 B397.0 (w195.0) titleBox=L1022.9 T366.0 R1096.0 B386.0 (w73.1) titleNeeds=34.3 cut=false
before row "ויקרא" level=2 indentPerLevel=n/a(12) row=L984.0 T398.0 R1179.0 B440.0 (w195.0) titleBox=L1023.6 T409.0 R1096.0 B429.0 (w72.4) titleNeeds=34.5 cut=false
before row "במדבר" level=2 indentPerLevel=n/a(12) row=L984.0 T441.0 R1179.0 B483.0 (w195.0) titleBox=L1020.7 T452.0 R1096.0 B472.0 (w75.3) titleNeeds=40.5 cut=false
before row "דברים" level=2 indentPerLevel=n/a(12) row=L984.0 T484.0 R1179.0 B526.0 (w195.0) titleBox=L1023.5 T495.0 R1096.0 B515.0 (w72.5) titleNeeds=36.5 cut=false
before row "נביאים" level=1 indentPerLevel=n/a(12) row=L984.0 T527.0 R1179.0 B575.0 (w195.0) titleBox=L1065.7 T541.0 R1120.0 B561.0 (w54.3) titleNeeds=43.4 cut=false
before row "שמואל א" level=2 indentPerLevel=n/a(12) row=L984.0 T576.0 R1179.0 B618.0 (w195.0) titleBox=L1020.7 T587.0 R1096.0 B607.0 (w75.3) titleNeeds=54.1 cut=false
before row "מלכים ב" level=2 indentPerLevel=n/a(12) row=L984.0 T619.0 R1179.0 B661.0 (w195.0) titleBox=L1020.7 T630.0 R1096.0 B650.0 (w75.3) titleNeeds=50.2 cut=false
before row "ישעיהו" level=2 indentPerLevel=n/a(12) row=L984.0 T662.0 R1179.0 B704.0 (w195.0) titleBox=L1022.9 T673.0 R1096.0 B693.0 (w73.1) titleNeeds=41.0 cut=false
before row "עמוס" level=2 indentPerLevel=n/a(12) row=L984.0 T705.0 R1179.0 B747.0 (w195.0) titleBox=L1020.7 T716.0 R1096.0 B736.0 (w75.3) titleNeeds=31.7 cut=false
before row "כתובים" level=1 indentPerLevel=n/a(12) row=L984.0 T748.0 R1179.0 B796.0 (w195.0) titleBox=L1059.6 T762.0 R1120.0 B782.0 (w60.4) titleNeeds=45.9 cut=false
before row "תהילים" level=2 indentPerLevel=n/a(12) row=L984.0 T797.0 R1179.0 B839.0 (w195.0) titleBox=L1023.6 T808.0 R1096.0 B828.0 (w72.4) titleNeeds=44.6 cut=false
before visibleRows=14 titlesCut=0
pre-shot tree navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tree window=1280x800 view=1280x800 dpr=1.0
scan@0 row "תנ״ך" level=0 indentPerLevel=n/a(12) row=L984.0 T214.0 R1179.0 B262.0 (w195.0) titleBox=L1089.2 T228.0 R1132.0 B248.0 (w42.8) titleNeeds=31.0 cut=false
scan@0 row "תורה" level=1 indentPerLevel=n/a(12) row=L984.0 T263.0 R1179.0 B311.0 (w195.0) titleBox=L1064.8 T277.0 R1120.0 B297.0 (w55.2) titleNeeds=32.3 cut=false
scan@0 row "בראשית" level=2 indentPerLevel=n/a(12) row=L984.0 T312.0 R1179.0 B354.0 (w195.0) titleBox=L1020.7 T323.0 R1096.0 B343.0 (w75.3) titleNeeds=48.7 cut=false
scan@0 row "שמות" level=2 indentPerLevel=n/a(12) row=L984.0 T355.0 R1179.0 B397.0 (w195.0) titleBox=L1022.9 T366.0 R1096.0 B386.0 (w73.1) titleNeeds=34.3 cut=false
scan@0 row "ויקרא" level=2 indentPerLevel=n/a(12) row=L984.0 T398.0 R1179.0 B440.0 (w195.0) titleBox=L1023.6 T409.0 R1096.0 B429.0 (w72.4) titleNeeds=34.5 cut=false
scan@0 row "במדבר" level=2 indentPerLevel=n/a(12) row=L984.0 T441.0 R1179.0 B483.0 (w195.0) titleBox=L1020.7 T452.0 R1096.0 B472.0 (w75.3) titleNeeds=40.5 cut=false
scan@0 row "דברים" level=2 indentPerLevel=n/a(12) row=L984.0 T484.0 R1179.0 B526.0 (w195.0) titleBox=L1023.5 T495.0 R1096.0 B515.0 (w72.5) titleNeeds=36.5 cut=false
scan@0 row "נביאים" level=1 indentPerLevel=n/a(12) row=L984.0 T527.0 R1179.0 B575.0 (w195.0) titleBox=L1065.7 T541.0 R1120.0 B561.0 (w54.3) titleNeeds=43.4 cut=false
scan@0 row "שמואל א" level=2 indentPerLevel=n/a(12) row=L984.0 T576.0 R1179.0 B618.0 (w195.0) titleBox=L1020.7 T587.0 R1096.0 B607.0 (w75.3) titleNeeds=54.1 cut=false
scan@0 row "מלכים ב" level=2 indentPerLevel=n/a(12) row=L984.0 T619.0 R1179.0 B661.0 (w195.0) titleBox=L1020.7 T630.0 R1096.0 B650.0 (w75.3) titleNeeds=50.2 cut=false
scan@0 row "ישעיהו" level=2 indentPerLevel=n/a(12) row=L984.0 T662.0 R1179.0 B704.0 (w195.0) titleBox=L1022.9 T673.0 R1096.0 B693.0 (w73.1) titleNeeds=41.0 cut=false
scan@0 row "עמוס" level=2 indentPerLevel=n/a(12) row=L984.0 T705.0 R1179.0 B747.0 (w195.0) titleBox=L1020.7 T716.0 R1096.0 B736.0 (w75.3) titleNeeds=31.7 cut=false
scan@0 row "כתובים" level=1 indentPerLevel=n/a(12) row=L984.0 T748.0 R1179.0 B796.0 (w195.0) titleBox=L1059.6 T762.0 R1120.0 B782.0 (w60.4) titleNeeds=45.9 cut=false
scan@0 row "תהילים" level=2 indentPerLevel=n/a(12) row=L984.0 T797.0 R1179.0 B839.0 (w195.0) titleBox=L1023.6 T808.0 R1096.0 B828.0 (w72.4) titleNeeds=44.6 cut=false
scan@0 visibleRows=14 titlesCut=0
scan@300 row "במדבר" level=2 indentPerLevel=n/a(12) row=L984.0 T141.0 R1179.0 B183.0 (w195.0) titleBox=L1020.7 T152.0 R1096.0 B172.0 (w75.3) titleNeeds=40.5 cut=false
scan@300 row "דברים" level=2 indentPerLevel=n/a(12) row=L984.0 T184.0 R1179.0 B226.0 (w195.0) titleBox=L1023.5 T195.0 R1096.0 B215.0 (w72.5) titleNeeds=36.5 cut=false
scan@300 row "נביאים" level=1 indentPerLevel=n/a(12) row=L984.0 T227.0 R1179.0 B275.0 (w195.0) titleBox=L1065.7 T241.0 R1120.0 B261.0 (w54.3) titleNeeds=43.4 cut=false
scan@300 row "שמואל א" level=2 indentPerLevel=n/a(12) row=L984.0 T276.0 R1179.0 B318.0 (w195.0) titleBox=L1020.7 T287.0 R1096.0 B307.0 (w75.3) titleNeeds=54.1 cut=false
scan@300 row "מלכים ב" level=2 indentPerLevel=n/a(12) row=L984.0 T319.0 R1179.0 B361.0 (w195.0) titleBox=L1020.7 T330.0 R1096.0 B350.0 (w75.3) titleNeeds=50.2 cut=false
scan@300 row "ישעיהו" level=2 indentPerLevel=n/a(12) row=L984.0 T362.0 R1179.0 B404.0 (w195.0) titleBox=L1022.9 T373.0 R1096.0 B393.0 (w73.1) titleNeeds=41.0 cut=false
scan@300 row "עמוס" level=2 indentPerLevel=n/a(12) row=L984.0 T405.0 R1179.0 B447.0 (w195.0) titleBox=L1020.7 T416.0 R1096.0 B436.0 (w75.3) titleNeeds=31.7 cut=false
scan@300 row "כתובים" level=1 indentPerLevel=n/a(12) row=L984.0 T448.0 R1179.0 B496.0 (w195.0) titleBox=L1059.6 T462.0 R1120.0 B482.0 (w60.4) titleNeeds=45.9 cut=false
scan@300 row "תהילים" level=2 indentPerLevel=n/a(12) row=L984.0 T497.0 R1179.0 B539.0 (w195.0) titleBox=L1023.6 T508.0 R1096.0 B528.0 (w72.4) titleNeeds=44.6 cut=false
scan@300 row "משלי" level=2 indentPerLevel=n/a(12) row=L984.0 T540.0 R1179.0 B582.0 (w195.0) titleBox=L1023.6 T551.0 R1096.0 B571.0 (w72.4) titleNeeds=31.9 cut=false
scan@300 row "איכה" level=2 indentPerLevel=n/a(12) row=L984.0 T583.0 R1179.0 B625.0 (w195.0) titleBox=L1020.7 T594.0 R1096.0 B614.0 (w75.3) titleNeeds=29.6 cut=false
scan@300 row "נחמיה" level=2 indentPerLevel=n/a(12) row=L984.0 T626.0 R1179.0 B668.0 (w195.0) titleBox=L1020.7 T637.0 R1096.0 B657.0 (w75.3) titleNeeds=37.7 cut=false
scan@300 row "דברי הימים א" level=2 indentPerLevel=n/a(12) row=L984.0 T669.0 R1179.0 B711.0 (w195.0) titleBox=L1020.7 T680.0 R1096.0 B700.0 (w75.3) titleNeeds=80.8 cut=true
scan@300 row "תרגומים" level=1 indentPerLevel=n/a(12) row=L984.0 T712.0 R1179.0 B760.0 (w195.0) titleBox=L1065.7 T726.0 R1120.0 B746.0 (w54.3) titleNeeds=53.8 cut=false
scan@300 row "תרגום אונקלוס" level=2 indentPerLevel=n/a(12) row=L984.0 T761.0 R1179.0 B809.0 (w195.0) titleBox=L1059.6 T775.0 R1108.0 B795.0 (w48.4) titleNeeds=95.5 cut=true
scan@300 visibleRows=15 titlesCut=2
scan@600 row "כתובים" level=1 indentPerLevel=n/a(12) row=L984.0 T148.0 R1179.0 B196.0 (w195.0) titleBox=L1059.6 T162.0 R1120.0 B182.0 (w60.4) titleNeeds=45.9 cut=false
scan@600 row "תהילים" level=2 indentPerLevel=n/a(12) row=L984.0 T197.0 R1179.0 B239.0 (w195.0) titleBox=L1023.6 T208.0 R1096.0 B228.0 (w72.4) titleNeeds=44.6 cut=false
scan@600 row "משלי" level=2 indentPerLevel=n/a(12) row=L984.0 T240.0 R1179.0 B282.0 (w195.0) titleBox=L1023.6 T251.0 R1096.0 B271.0 (w72.4) titleNeeds=31.9 cut=false
scan@600 row "איכה" level=2 indentPerLevel=n/a(12) row=L984.0 T283.0 R1179.0 B325.0 (w195.0) titleBox=L1020.7 T294.0 R1096.0 B314.0 (w75.3) titleNeeds=29.6 cut=false
scan@600 row "נחמיה" level=2 indentPerLevel=n/a(12) row=L984.0 T326.0 R1179.0 B368.0 (w195.0) titleBox=L1020.7 T337.0 R1096.0 B357.0 (w75.3) titleNeeds=37.7 cut=false
scan@600 row "דברי הימים א" level=2 indentPerLevel=n/a(12) row=L984.0 T369.0 R1179.0 B411.0 (w195.0) titleBox=L1020.7 T380.0 R1096.0 B400.0 (w75.3) titleNeeds=80.8 cut=true
scan@600 row "תרגומים" level=1 indentPerLevel=n/a(12) row=L984.0 T412.0 R1179.0 B460.0 (w195.0) titleBox=L1065.7 T426.0 R1120.0 B446.0 (w54.3) titleNeeds=53.8 cut=false
scan@600 row "תרגום אונקלוס" level=2 indentPerLevel=n/a(12) row=L984.0 T461.0 R1179.0 B509.0 (w195.0) titleBox=L1059.6 T475.0 R1108.0 B495.0 (w48.4) titleNeeds=95.5 cut=true
scan@600 row "תורה" level=3 indentPerLevel=n/a(12) row=L984.0 T510.0 R1179.0 B558.0 (w195.0) titleBox=L1059.6 T524.0 R1096.0 B544.0 (w36.4) titleNeeds=32.3 cut=false
scan@600 row "תרגום אונקלוס על שמות" level=4 indentPerLevel=n/a(12) row=L984.0 T559.0 R1179.0 B612.0 (w195.0) titleBox=L1023.6 T567.0 R1072.0 B587.0 (w48.4) titleNeeds=148.7 cut=true
scan@600 row "תרגום אונקלוס על ויקרא" level=4 indentPerLevel=n/a(12) row=L984.0 T613.0 R1179.0 B666.0 (w195.0) titleBox=L1023.6 T621.0 R1072.0 B641.0 (w48.4) titleNeeds=149.0 cut=true
scan@600 row "תרגום ותפסיר רס״ג" level=2 indentPerLevel=n/a(12) row=L984.0 T667.0 R1179.0 B715.0 (w195.0) titleBox=L1068.4 T681.0 R1108.0 B701.0 (w39.6) titleNeeds=122.7 cut=true
scan@600 row "שרח - ליקוטים מפי רס״ג והוספות" level=3 indentPerLevel=n/a(12) row=L984.0 T716.0 R1179.0 B769.0 (w195.0) titleBox=L1029.6 T724.0 R1084.0 B744.0 (w54.4) titleNeeds=201.8 cut=true
scan@600 row "תרגום ותפסיר רס״ג" level=3 indentPerLevel=n/a(12) row=L984.0 T770.0 R1179.0 B823.0 (w195.0) titleBox=L1029.4 T778.0 R1084.0 B798.0 (w54.6) titleNeeds=116.0 cut=true
scan@600 visibleRows=14 titlesCut=7
deep offset=600.0 max=698862.0
before_deep row "כתובים" level=1 indentPerLevel=n/a(12) row=L984.0 T148.0 R1179.0 B196.0 (w195.0) titleBox=L1059.6 T162.0 R1120.0 B182.0 (w60.4) titleNeeds=45.9 cut=false
before_deep row "תהילים" level=2 indentPerLevel=n/a(12) row=L984.0 T197.0 R1179.0 B239.0 (w195.0) titleBox=L1023.6 T208.0 R1096.0 B228.0 (w72.4) titleNeeds=44.6 cut=false
before_deep row "משלי" level=2 indentPerLevel=n/a(12) row=L984.0 T240.0 R1179.0 B282.0 (w195.0) titleBox=L1023.6 T251.0 R1096.0 B271.0 (w72.4) titleNeeds=31.9 cut=false
before_deep row "איכה" level=2 indentPerLevel=n/a(12) row=L984.0 T283.0 R1179.0 B325.0 (w195.0) titleBox=L1020.7 T294.0 R1096.0 B314.0 (w75.3) titleNeeds=29.6 cut=false
before_deep row "נחמיה" level=2 indentPerLevel=n/a(12) row=L984.0 T326.0 R1179.0 B368.0 (w195.0) titleBox=L1020.7 T337.0 R1096.0 B357.0 (w75.3) titleNeeds=37.7 cut=false
before_deep row "דברי הימים א" level=2 indentPerLevel=n/a(12) row=L984.0 T369.0 R1179.0 B411.0 (w195.0) titleBox=L1020.7 T380.0 R1096.0 B400.0 (w75.3) titleNeeds=80.8 cut=true
before_deep row "תרגומים" level=1 indentPerLevel=n/a(12) row=L984.0 T412.0 R1179.0 B460.0 (w195.0) titleBox=L1065.7 T426.0 R1120.0 B446.0 (w54.3) titleNeeds=53.8 cut=false
before_deep row "תרגום אונקלוס" level=2 indentPerLevel=n/a(12) row=L984.0 T461.0 R1179.0 B509.0 (w195.0) titleBox=L1059.6 T475.0 R1108.0 B495.0 (w48.4) titleNeeds=95.5 cut=true
before_deep row "תורה" level=3 indentPerLevel=n/a(12) row=L984.0 T510.0 R1179.0 B558.0 (w195.0) titleBox=L1059.6 T524.0 R1096.0 B544.0 (w36.4) titleNeeds=32.3 cut=false
before_deep row "תרגום אונקלוס על שמות" level=4 indentPerLevel=n/a(12) row=L984.0 T559.0 R1179.0 B612.0 (w195.0) titleBox=L1023.6 T567.0 R1072.0 B587.0 (w48.4) titleNeeds=148.7 cut=true
before_deep row "תרגום אונקלוס על ויקרא" level=4 indentPerLevel=n/a(12) row=L984.0 T613.0 R1179.0 B666.0 (w195.0) titleBox=L1023.6 T621.0 R1072.0 B641.0 (w48.4) titleNeeds=149.0 cut=true
before_deep row "תרגום ותפסיר רס״ג" level=2 indentPerLevel=n/a(12) row=L984.0 T667.0 R1179.0 B715.0 (w195.0) titleBox=L1068.4 T681.0 R1108.0 B701.0 (w39.6) titleNeeds=122.7 cut=true
before_deep row "שרח - ליקוטים מפי רס״ג והוספות" level=3 indentPerLevel=n/a(12) row=L984.0 T716.0 R1179.0 B769.0 (w195.0) titleBox=L1029.6 T724.0 R1084.0 B744.0 (w54.4) titleNeeds=201.8 cut=true
before_deep row "תרגום ותפסיר רס״ג" level=3 indentPerLevel=n/a(12) row=L984.0 T770.0 R1179.0 B823.0 (w195.0) titleBox=L1029.4 T778.0 R1084.0 B798.0 (w54.6) titleNeeds=116.0 cut=true
before_deep visibleRows=14 titlesCut=7
pre-shot deep navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready deep window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
10:38:19 watching /tmp/shots_before
10:39:25 captured tree wid=8388611 size=1280x800
10:39:32 captured deep wid=8388611 size=1280x800
10:39:32 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
facetWidthSetting=235.0 tree=L970.0 T156.0 R1205.0 B800.0 (w235.0)
expand-all buttons=1
after row "תנ״ך" level=0 indentPerLevel=8.0 row=L984.0 T214.0 R1179.0 B262.0 (w195.0) titleBox=L1089.2 T228.0 R1132.0 B248.0 (w42.8) titleNeeds=31.0 cut=false
after row "תורה" level=1 indentPerLevel=8.0 row=L984.0 T263.0 R1179.0 B311.0 (w195.0) titleBox=L1064.8 T277.0 R1124.0 B297.0 (w59.2) titleNeeds=32.3 cut=false
after row "בראשית" level=2 indentPerLevel=8.0 row=L984.0 T312.0 R1179.0 B354.0 (w195.0) titleBox=L1020.7 T323.0 R1104.0 B343.0 (w83.3) titleNeeds=48.7 cut=false
after row "שמות" level=2 indentPerLevel=8.0 row=L984.0 T355.0 R1179.0 B397.0 (w195.0) titleBox=L1022.9 T366.0 R1104.0 B386.0 (w81.1) titleNeeds=34.3 cut=false
after row "ויקרא" level=2 indentPerLevel=8.0 row=L984.0 T398.0 R1179.0 B440.0 (w195.0) titleBox=L1023.6 T409.0 R1104.0 B429.0 (w80.4) titleNeeds=34.5 cut=false
after row "במדבר" level=2 indentPerLevel=8.0 row=L984.0 T441.0 R1179.0 B483.0 (w195.0) titleBox=L1020.7 T452.0 R1104.0 B472.0 (w83.3) titleNeeds=40.5 cut=false
after row "דברים" level=2 indentPerLevel=8.0 row=L984.0 T484.0 R1179.0 B526.0 (w195.0) titleBox=L1023.5 T495.0 R1104.0 B515.0 (w80.5) titleNeeds=36.5 cut=false
after row "נביאים" level=1 indentPerLevel=8.0 row=L984.0 T527.0 R1179.0 B575.0 (w195.0) titleBox=L1065.7 T541.0 R1124.0 B561.0 (w58.3) titleNeeds=43.4 cut=false
after row "שמואל א" level=2 indentPerLevel=8.0 row=L984.0 T576.0 R1179.0 B618.0 (w195.0) titleBox=L1020.7 T587.0 R1104.0 B607.0 (w83.3) titleNeeds=54.1 cut=false
after row "מלכים ב" level=2 indentPerLevel=8.0 row=L984.0 T619.0 R1179.0 B661.0 (w195.0) titleBox=L1020.7 T630.0 R1104.0 B650.0 (w83.3) titleNeeds=50.2 cut=false
after row "ישעיהו" level=2 indentPerLevel=8.0 row=L984.0 T662.0 R1179.0 B704.0 (w195.0) titleBox=L1022.9 T673.0 R1104.0 B693.0 (w81.1) titleNeeds=41.0 cut=false
after row "עמוס" level=2 indentPerLevel=8.0 row=L984.0 T705.0 R1179.0 B747.0 (w195.0) titleBox=L1020.7 T716.0 R1104.0 B736.0 (w83.3) titleNeeds=31.7 cut=false
after row "כתובים" level=1 indentPerLevel=8.0 row=L984.0 T748.0 R1179.0 B796.0 (w195.0) titleBox=L1059.6 T762.0 R1124.0 B782.0 (w64.4) titleNeeds=45.9 cut=false
after row "תהילים" level=2 indentPerLevel=8.0 row=L984.0 T797.0 R1179.0 B839.0 (w195.0) titleBox=L1023.6 T808.0 R1104.0 B828.0 (w80.4) titleNeeds=44.6 cut=false
after visibleRows=14 titlesCut=0
pre-shot tree navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tree window=1280x800 view=1280x800 dpr=1.0
deep offset=600.0 max=698862.0
after_deep row "כתובים" level=1 indentPerLevel=8.0 row=L984.0 T148.0 R1179.0 B196.0 (w195.0) titleBox=L1059.6 T162.0 R1124.0 B182.0 (w64.4) titleNeeds=45.9 cut=false
after_deep row "תהילים" level=2 indentPerLevel=8.0 row=L984.0 T197.0 R1179.0 B239.0 (w195.0) titleBox=L1023.6 T208.0 R1104.0 B228.0 (w80.4) titleNeeds=44.6 cut=false
after_deep row "משלי" level=2 indentPerLevel=8.0 row=L984.0 T240.0 R1179.0 B282.0 (w195.0) titleBox=L1023.6 T251.0 R1104.0 B271.0 (w80.4) titleNeeds=31.9 cut=false
after_deep row "איכה" level=2 indentPerLevel=8.0 row=L984.0 T283.0 R1179.0 B325.0 (w195.0) titleBox=L1020.7 T294.0 R1104.0 B314.0 (w83.3) titleNeeds=29.6 cut=false
after_deep row "נחמיה" level=2 indentPerLevel=8.0 row=L984.0 T326.0 R1179.0 B368.0 (w195.0) titleBox=L1020.7 T337.0 R1104.0 B357.0 (w83.3) titleNeeds=37.7 cut=false
after_deep row "דברי הימים א" level=2 indentPerLevel=8.0 row=L984.0 T369.0 R1179.0 B411.0 (w195.0) titleBox=L1020.7 T380.0 R1104.0 B400.0 (w83.3) titleNeeds=80.8 cut=false
after_deep row "תרגומים" level=1 indentPerLevel=8.0 row=L984.0 T412.0 R1179.0 B460.0 (w195.0) titleBox=L1065.7 T426.0 R1124.0 B446.0 (w58.3) titleNeeds=53.8 cut=false
after_deep row "תרגום אונקלוס" level=2 indentPerLevel=8.0 row=L984.0 T461.0 R1179.0 B509.0 (w195.0) titleBox=L1059.6 T475.0 R1116.0 B495.0 (w56.4) titleNeeds=95.5 cut=true
after_deep row "תורה" level=3 indentPerLevel=8.0 row=L984.0 T510.0 R1179.0 B558.0 (w195.0) titleBox=L1059.6 T524.0 R1108.0 B544.0 (w48.4) titleNeeds=32.3 cut=false
after_deep row "תרגום אונקלוס על שמות" level=4 indentPerLevel=8.0 row=L984.0 T559.0 R1179.0 B612.0 (w195.0) titleBox=L1023.6 T567.0 R1088.0 B587.0 (w64.4) titleNeeds=148.7 cut=true
after_deep row "תרגום אונקלוס על ויקרא" level=4 indentPerLevel=8.0 row=L984.0 T613.0 R1179.0 B666.0 (w195.0) titleBox=L1023.6 T621.0 R1088.0 B641.0 (w64.4) titleNeeds=149.0 cut=true
after_deep row "תרגום ותפסיר רס״ג" level=2 indentPerLevel=8.0 row=L984.0 T667.0 R1179.0 B715.0 (w195.0) titleBox=L1068.4 T681.0 R1116.0 B701.0 (w47.6) titleNeeds=122.7 cut=true
after_deep row "שרח - ליקוטים מפי רס״ג והוספות" level=3 indentPerLevel=8.0 row=L984.0 T716.0 R1179.0 B769.0 (w195.0) titleBox=L1029.6 T724.0 R1096.0 B744.0 (w66.4) titleNeeds=201.8 cut=true
after_deep row "תרגום ותפסיר רס״ג" level=3 indentPerLevel=8.0 row=L984.0 T770.0 R1179.0 B823.0 (w195.0) titleBox=L1029.4 T778.0 R1096.0 B798.0 (w66.6) titleNeeds=116.0 cut=true
after_deep visibleRows=14 titlesCut=6
pre-shot deep navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready deep window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
10:39:39 watching /tmp/shots_after
10:42:02 captured tree wid=8388611 size=1280x800
10:42:07 captured deep wid=8388611 size=1280x800
10:42:07 finished
```

## What did not go as planned
- First BEFORE run had only the top capture (no cut titles at the top of the tree); the test was extended with the deep capture and BEFORE was re-run; the PNGs are from the second run.

## Test file (local only, integration_test/shots_6821_test.dart)
```dart
// Local-only helper for the #6821 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6821_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|mid|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_navigation_tree.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_tree_collapse_all_button.dart';
import 'package:otzaria/search/view/search_results_layout.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'שבת';
const _only600 = bool.fromEnvironment('ONLY600');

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
    await tester.pump(const Duration(milliseconds: 100));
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
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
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
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

String _ipl(NavTreeTile w) {
  try {
    return '${(w as dynamic).indentPerLevel}';
  } catch (_) {
    return 'n/a(12)';
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('search tree indent (#6821) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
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
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode} '
      'searchShowPreview=${settings.state.searchShowPreview}',
    );
    if (!settings.state.searchShowPreview) {
      settings.add(const UpdateSearchShowPreview(true));
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('searchShowPreview set -> ${settings.state.searchShowPreview}');
    }

    // ---- full-text search the way a user does: nav rail "חיפוש" → dialog
    final navSearch = find.text('חיפוש');
    final navItem = find.ancestor(of: navSearch.first, matching: find.byType(NavRailItem));
    final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
    _note('nav rail item "חיפוש": items=${navItem.evaluate().length} iconButtons=${navBtn.evaluate().length}');
    await tester.tap(navBtn.first);
    final dialogUp = await _waitUntil(
      tester,
      () => find.byType(SearchDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    _note('search dialog open=$dialogUp');
    if (!dialogUp) _abort('search dialog did not open', 6);
    await _pumpFor(tester, const Duration(seconds: 2));
    final field = find.descendant(
      of: find.byType(EnhancedSearchField),
      matching: find.byType(EditableText),
    );
    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.enterText(field.first, _query);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('field text="${(field.evaluate().first.widget as EditableText).controller.text}"');
    await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
    await _pumpFor(tester, const Duration(seconds: 1));

    SearchingTab? stab;
    await _waitUntil(tester, () {
      final s = tabs.state.tabs.whereType<SearchingTab>();
      if (s.isEmpty) return false;
      stab = s.last;
      final st = stab!.searchBloc.state;
      return !st.isLoading && st.results.isNotEmpty;
    });
    await _waitUntil(
      tester,
      () => find.byType(EngineResultCard).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final sst = stab!.searchBloc.state;
    _note('search query="${sst.searchQuery}" totalResults=${sst.totalResults} loaded=${sst.results.length}');
    for (var i = 0; i < 3 && i < sst.results.length; i++) {
      final r = sst.results[i];
      _note('result ${i + 1}: title="${r.title}" reference="${r.reference}" segment=${r.segment}');
    }


    // ---- the results tree (facet pane)
    stab!.isLeftPaneOpen.value = true;
    await _pumpFor(tester, const Duration(seconds: 3));
    final tree = find.byType(SearchNavigationTree);
    _note('facetWidthSetting=${settings.state.facetFilteringWidth} tree=${_r(_firstRect(tree))}');
    if (tree.evaluate().isEmpty) _abort('no SearchNavigationTree on screen', 7);
    final expand = find.descendant(
      of: tree,
      matching: find.byType(NavTreeCollapseAllButton),
    );
    _note('expand-all buttons=${expand.evaluate().length}');
    if (expand.evaluate().isEmpty) _abort('no expand-all button', 8);
    await tester.tap(expand.first);
    await _pumpFor(tester, const Duration(seconds: 3));

    List<(int, bool, String)> logRows(String label) {
      final out = <(int, bool, String)>[];
      final rows = find.descendant(of: tree, matching: find.byType(NavTreeTile))
          .evaluate()
          .toList();
      final treeRect = _firstRect(tree);
      var cut = 0;
      var shown = 0;
      for (final e in rows) {
        final w = e.widget as NavTreeTile;
        final r = _rectOf(e);
        if (r == null || treeRect == null || r.top > treeRect.bottom) continue;
        shown++;
        final t = find.descendant(of: find.byWidget(w), matching: find.text(w.title));
        final tr = t.evaluate().isEmpty ? null : _rectOf(t.evaluate().first);
        final para = t.evaluate().isEmpty
            ? null
            : t.evaluate().first.renderObject;
        final overflow = para is RenderParagraph && para.didExceedMaxLines;
        final needs = para is RenderParagraph
            ? para.getMaxIntrinsicWidth(double.infinity)
            : -1.0;
        if (overflow) cut++;
        out.add((w.level, overflow, w.title));
        _note(
          '$label row "${w.title}" level=${w.level} indentPerLevel=${_ipl(w)} '
          'row=${_r(r)} titleBox=${_r(tr)} titleNeeds=${needs.toStringAsFixed(1)} cut=$overflow',
        );
      }
      _note('$label visibleRows=$shown titlesCut=$cut');
      return out;
    }

    logRows(_phase);
    await _shot(tester, 'tree');

    // ---- deep rows: same scroll offset in both phases
    final scrollFinder = find.descendant(of: tree, matching: find.byType(Scrollable)).first;
    final pos = tester.state<ScrollableState>(scrollFinder).position;
    const fixedOffset = String.fromEnvironment('OFFSET');
    var offset = 0.0;
    if (fixedOffset.isNotEmpty) {
      offset = double.parse(fixedOffset);
      pos.jumpTo(offset);
      await _pumpFor(tester, const Duration(seconds: 2));
    } else {
      while (true) {
        pos.jumpTo(offset);
        await _pumpFor(tester, const Duration(milliseconds: 800));
        final rows = logRows('scan@${offset.toStringAsFixed(0)}');
        if (rows.any((r) => r.$1 >= 3 && r.$2)) break;
        if (offset >= pos.maxScrollExtent) break;
        offset = (offset + 300).clamp(0, pos.maxScrollExtent).toDouble();
      }
    }
    _note('deep offset=${pos.pixels} max=${pos.maxScrollExtent}');
    logRows('${_phase}_deep');
    await _shot(tester, 'deep');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
