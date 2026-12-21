DONE

# 7961r — real-app repro of #7961 (jump lands before the target; current location shows the previous section)

Real Otzaria Linux desktop app on Xvfb (`flutter test integration_test/shots_7961r_test.dart -d linux`, GTK runner, openbox, ImageMagick capture by shot_watch.sh). No app code changed. Code = upstream/dev a1ec75174b27afac396722ee403d042d532c1434 (dev did not move). ONE build.

## Bottom line
| Scenario | Reproduced | What really happens (from the widget tree) |
|---|---|---|
| A. daf yomi ערכין לד | **YES**, exactly as reported (4 last lines of לג: on top, "דף לד." 5th, title "דף לג:") | The jump target is RIGHT (TOC "דף לד." = line 1239; the tab is created with index 1239). But ערכין לד is the **last daf of the tractate**: lines 1239–1248 are less than one screen, so the list is clamped at the END of the book (last line 1248 ends at exactly 1.000 of the viewport) and 1239 sits at 0.215 instead of 0.05. The reading position is then measured from the 5% line = 1236 (previous daf) → tab.index 1236, visibleIndices [1236…], currentTitle "דף לג:". At 1400x2000 it is worse: lands at 1216 (23 lines of לג: above). |
| B. שו"ע או"ח → "כותרות" → [סימן שיט] דיני הבורר בשבת, then "טור" | **NO** (fresh state, 1400x900) | Lands with 2722 "סימן שיט" at 0.048; currentTitle "סימן שיט"; "טור" opens טור at line 669, title "אורח חיים, סימן שיט". Reporter had an already-open טור tab and maybe another window size; not reproduced here. |
| C. search "והאופה" → double-click "שבת, דף עד:" (new tab) | **YES** | The jump lands RIGHT first: target 1853 at 0.343 (search alignment 0.35), position isTarget=true, currentTitle "דף עד:" (+1223 ms). ~0.8 s later navigation ends (nav=false) and the reading position is re-measured from the 5% anchor line: item 1849 spans 0.015..0.115 → topLine 1849, tab.index 1849, visibleIndices [1849…] → currentTitle "דף עד." because 1849 is ABOVE the "דף עד:" heading (line 1850). The target is still on screen at 0.343. |

So there are two different mechanisms, neither is a wrong landing of the target line itself:
- **A = end-of-book clamp**: a target in the last screen of a book cannot reach the 5% line; the location is then taken from whatever is at 5% (the previous section). Any "last daf" / last siman jump behaves like this.
- **C = alignment mismatch**: jumps that use a larger alignment (search result 0.35, kSearchResultAnchorAlignment) leave several lines of context above the target; once navigation ends, LineScrollController._measure → readingPositionFromItems takes topLine from the 5% line (kReadingAnchorAlignment), so the "current location" (title, tab tooltip, tab.index, history, "טור" button) becomes the context line above the target — the previous section whenever a heading lies between them.
Candidate places (for the next fixer, not verified as a fix): line_scroll_controller.dart _onItemPositions/_measure (keeps the target only while navigating), reading_position.dart readingPositionFromItems (topLine = first visible line at the 5% anchor), combined_book_screen.dart initialScrollIndex/initialAlignment (A: clamped list).

## Environment
Ubuntu 24.04.5 x86_64 native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, rustc 1.100.1 (preinstalled rustup), WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 (old-releases.ubuntu.com) + libjpeg.so.62 from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, CI env vars, he_IL.UTF-8 (LANG/LC_ALL/LANGUAGE=he), Xvfb :99 1920x2100x24 + openbox, RUST_BACKTRACE unset. Font "Noto Sans Hebrew" (NotoSansHebrew-Regular.ttf). Window 1400x900 at (0,0), DPR 1.0 (+ A at 1400x2000). Light theme (default). Nav labels Hebrew in every shot; no "אינדוקס" text, no dialog in any shot. keyAutoUpdateIndex=false. Data root /root/.local/share/otzaria. Commentary panel: CombinedView + SplitedViewScreen (split view on by default, commentary pane state as the app opened it); left pane open only in B (opened by the harness for "כותרות") and C (the search opener opens it).
New vs SHOTS.md: prepare_native_build_dependencies.py on current dev writes a CMakeCache with no CMAKE_INSTALL_PREFIX line — the bundle was found without the manual fix.

## Library v44 (v44-20261218123905), sha256 from the release *.manifest.json — all verified
- seforim-schema7.db.zst.part-000 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279, part-001 dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3, joined 13ba97ef931718a29a8d16a6f9c5f9cc512df095e574410677c9de7a2b294fc7 → books/seforim.db
- otzaria-library-index.tar.zst.part-000 2c32300992973ba7ffa0bc340e3ab18cad7391c0cf151d4a82541633bd332a3d, part-001 3bc43fa13bfe2ce290581f213c6ca635aee2c20b8835ee7aeeb1b2e1804cfa52, joined a59ace02468b3ed7af679d8fcc139e7982844fb736cb05f4b496951d1d24a7ef → index/ (53 files)

## How each scenario was driven (real UI / the app's own callbacks)
- A: library screen, tap on the daf-yomi button (tooltip "פתח דף יומי: תמורה ב" — the run's calendar day after nightfall in Israel is 22.12 = תמורה ב, since ערכין ends at לד). Then ערכין לד via the SAME callback the button calls: LibraryDafYomi.onDafYomiTap("ערכין","לד") → openDafYomiBook → findReference "דף לד" → openBook(index 1239, ignoreHistory, requiresStableLayout).
- B: openBook(שולחן ערוך, אורח חיים #382, 0) (as from the library), left pane, tab "כותרות", field "איתור כותרת..." = "דיני הבורר", tap on the entry "[סימן שיט] דיני הבורר בשבת"; then tap on the toolbar button with tooltip "פתח את טור באותו סימן".
- C: nav rail "חיפוש" → SearchDialog, mode "מדויק", "והאופה", submit; the result card "שבת, דף עד:": two synthetic taps did not register as a double-tap (first tap opened the preview), so the harness invoked the card InkWell's own onDoubleTap (= _openResultLocation, the double-click action).
- Values recorded at ~1.5 s and ~4 s after each jump, plus a frame trace (every ~5–20 ms) right after the open for A2 and C.

## TOC check (rules out data)
ערכין: provider TOC and bloc TOC 66 entries, every entry's index is exactly its heading line (offset histogram {0: 66}); "דף לד." index 1239. שבת: 313/313 entries exact; "דף עד." 1842, "דף עד:" 1850. Lines 1236–1238 of ערכין are the end of לג:.

## Images (pinned, qa-shots/7961r-real @ 02a677281c9ac69c242cb77f168b834e77ea811f)
- A_after_jump (today's daf, תמורה ב, lands right at line 1): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/A_after_jump.png
- A_arachin_34 (ערכין לד, 1400x900 — reproduced): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/A_arachin_34.png
- A_tall (ערכין לד, 1400x2000 — lands at 1216): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/A_tall.png
- A_tall_today (תמורה ב, 1400x2000): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/A_tall_today.png
- B_after_jump (סימן שיט — correct): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/B_after_jump.png
- B_tur (טור at סימן שיט — correct): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/B_tur.png
- C_after_jump (שבת עד: — title "דף עד."): https://raw.githubusercontent.com/dudua99/otzaria/02a677281c9ac69c242cb77f168b834e77ea811f/C_after_jump.png

## Final run log (1400x900, SCEN=ABC)
```
scen=ABC height=900 paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
A: daf yomi tooltips=[פתח דף יומי: תמורה ב]
book "" loaded=true tabs=[TextBookTab:תמורה]
A[פתח דף יומי: תמורה ב]@1.5s: book="תמורה" view=CombinedView+SplitedViewScreen tab.index=1 target=null readingAnchor=(line 1, frac 0.000, align 0.05006257822277847)
A[פתח דף יומי: תמורה ב]@1.5s: position topLine=1 frac=0.000 visibleLines=[1, 2, 3, 4, 5, 6, 7, 8] isTarget=false hint=null window=0..15
A[פתח דף יומי: תמורה ב]@1.5s: last visible item 15:0.924..1.024 bookLines=1216 (last line index 1215)
A[פתח דף יומי: תמורה ב]@1.5s: itemPositions(top 8)=[0:-0.051..0.048, 1:0.048..0.123, 2:0.123..0.175, 3:0.175..0.228, 4:0.228..0.280, 5:0.280..0.380, 6:0.380..0.433, 7:0.433..0.486]
A[פתח דף יומי: תמורה ב]@1.5s: bloc visibleIndices=[1, 2, 3, 4, 5, 6, 7, 8] currentTitle="דף ב." showLeftPane=false showSplitView=true
A[פתח דף יומי: תמורה ב]@1.5s:   content[1]="דף ב."
A[פתח דף יומי: תמורה ב]@1.5s:   content[2]="מַתְנִי׳ הַכֹּל מְמִירִין, אֶחָד אֲנָשִׁים וְאֶחָד"
A[פתח דף יומי: תמורה ב]@1.5s:   content[3]="גְּמָ׳ הָא גוּפָא קַשְׁיָא: אָמְרַתְּ ״הַכֹּל מְמִ"
A[פתח דף יומי: תמורה ב]@1.5s:   content[4]="וְתִיסְבְּרָא ״הַכֹּל מְמִירִין״ — לְכַתְּחִילָּה?"
A[פתח דף יומי: תמורה ב]@1.5s:   content[5]="אֶלָּא אָמַר רַב יְהוּדָה: הָכִי קָתָנֵי — הַכֹּל "
A[פתח דף יומי: תמורה ב]@1.5s:   content[6]="הַכׇּל לְאֵיתוֹיֵי מַאי? לְאֵיתוֹיֵי יוֹרֵשׁ, וּדְ"
A[פתח דף יומי: תמורה ב]@1.5s: top bar title texts=[תמורה, , דף ב.]
A[פתח דף יומי: תמורה ב]@1.5s: tooltips with book title={}
A[פתח דף יומי: תמורה ב]@4s: book="תמורה" view=CombinedView+SplitedViewScreen tab.index=1 target=null readingAnchor=(line 1, frac 0.000, align 0.05006257822277847)
A[פתח דף יומי: תמורה ב]@4s: position topLine=1 frac=0.000 visibleLines=[1, 2, 3, 4, 5, 6, 7, 8] isTarget=false hint=null window=0..15
A[פתח דף יומי: תמורה ב]@4s: last visible item 15:0.924..1.024 bookLines=1216 (last line index 1215)
A[פתח דף יומי: תמורה ב]@4s: itemPositions(top 8)=[0:-0.051..0.048, 1:0.048..0.123, 2:0.123..0.175, 3:0.175..0.228, 4:0.228..0.280, 5:0.280..0.380, 6:0.380..0.433, 7:0.433..0.486]
A[פתח דף יומי: תמורה ב]@4s: bloc visibleIndices=[1, 2, 3, 4, 5, 6, 7, 8] currentTitle="דף ב." showLeftPane=false showSplitView=true
A[פתח דף יומי: תמורה ב]@4s:   content[1]="דף ב."
A[פתח דף יומי: תמורה ב]@4s:   content[2]="מַתְנִי׳ הַכֹּל מְמִירִין, אֶחָד אֲנָשִׁים וְאֶחָד"
A[פתח דף יומי: תמורה ב]@4s:   content[3]="גְּמָ׳ הָא גוּפָא קַשְׁיָא: אָמְרַתְּ ״הַכֹּל מְמִ"
A[פתח דף יומי: תמורה ב]@4s:   content[4]="וְתִיסְבְּרָא ״הַכֹּל מְמִירִין״ — לְכַתְּחִילָּה?"
A[פתח דף יומי: תמורה ב]@4s:   content[5]="אֶלָּא אָמַר רַב יְהוּדָה: הָכִי קָתָנֵי — הַכֹּל "
A[פתח דף יומי: תמורה ב]@4s:   content[6]="הַכׇּל לְאֵיתוֹיֵי מַאי? לְאֵיתוֹיֵי יוֹרֵשׁ, וּדְ"
A[פתח דף יומי: תמורה ב]@4s: top bar title texts=[תמורה, , דף ב.]
A[פתח דף יומי: תמורה ב]@4s: tooltips with book title={}
A_after_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready A_after_jump window=1400x900
A2: calling LibraryDafYomi.onDafYomiTap("ערכין", "לד") (same callback as the button)
TRACE A2 +404ms state=TextBookLoading tab.index=1239 pos=null/null pending=false nav=false itemAt5%=null first=null vis=null title=null loaded=null tgt1239=null items=0 leftPane=null size=Size(1400.0, 900.0)
TRACE A2 +1185ms state=TextBookLoaded tab.index=1236 pos=1236/false pending=false nav=false itemAt5%=1235 first=1234:-0.049 vis=[1236, 1237, 1238] title=דף לג: loaded=true tgt1239=0.215 items=15 leftPane=false size=Size(1400.0, 900.0)
book "ערכין" loaded=true tabs=[TextBookTab:ערכין]
A2[ערכין לד.]@1.5s: book="ערכין" view=CombinedView+SplitedViewScreen tab.index=1236 target=null readingAnchor=(line 1236, frac 0.000, align 0.060075093867334166)
A2[ערכין לד.]@1.5s: position topLine=1236 frac=0.000 visibleLines=[1236, 1237, 1238, 1239, 1240, 1241, 1242, 1243] isTarget=false hint=null window=1234..1248
A2[ערכין לד.]@1.5s: last visible item 1248:0.901..1.000 bookLines=1249 (last line index 1248)
A2[ערכין לד.]@1.5s: itemPositions(top 8)=[1234:-0.049..0.005, 1235:0.005..0.058, 1236:0.058..0.110, 1237:0.110..0.163, 1238:0.163..0.215, 1239:0.215..0.290, 1240:0.290..0.390, 1241:0.390..0.491]
A2[ערכין לד.]@1.5s: bloc visibleIndices=[1236, 1237, 1238, 1239, 1240, 1241, 1242, 1243] currentTitle="דף לג:" showLeftPane=false showSplitView=true
A2[ערכין לד.]@1.5s:   content[1236]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ יִשְׂרָאֵל? נֶאֱמַר כ"
A2[ערכין לד.]@1.5s:   content[1237]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ גּוֹיִם לְאַחַר מִכֵּ"
A2[ערכין לד.]@1.5s:   content[1238]="תַּרְגְּמַהּ רַב יוֹסֵף בְּרֵיהּ דְּרַב סַלָּא חֲס"
A2[ערכין לד.]@1.5s:   content[1239]="דף לד."
A2[ערכין לד.]@1.5s:   content[1240]="הֵן וּמִגְרְשֵׁיהֶן, הֵן וּמִגְרְשֵׁיהֶן לְמִיסְתּ"
A2[ערכין לד.]@1.5s:   content[1241]="תָּנוּ רַבָּנַן: ״כִּשְׂדֵה הַחֵרֶם לַכֹּהֵן תִּהְ"
A2[ערכין לד.]@1.5s: top bar title texts=[ערכין, , דף לג:]
A2[ערכין לד.]@1.5s: tooltips with book title={}
A2[ערכין לד.]@4s: book="ערכין" view=CombinedView+SplitedViewScreen tab.index=1236 target=null readingAnchor=(line 1236, frac 0.000, align 0.060075093867334166)
A2[ערכין לד.]@4s: position topLine=1236 frac=0.000 visibleLines=[1236, 1237, 1238, 1239, 1240, 1241, 1242, 1243] isTarget=false hint=null window=1234..1248
A2[ערכין לד.]@4s: last visible item 1248:0.901..1.000 bookLines=1249 (last line index 1248)
A2[ערכין לד.]@4s: itemPositions(top 8)=[1234:-0.049..0.005, 1235:0.005..0.058, 1236:0.058..0.110, 1237:0.110..0.163, 1238:0.163..0.215, 1239:0.215..0.290, 1240:0.290..0.390, 1241:0.390..0.491]
A2[ערכין לד.]@4s: bloc visibleIndices=[1236, 1237, 1238, 1239, 1240, 1241, 1242, 1243] currentTitle="דף לג:" showLeftPane=false showSplitView=true
A2[ערכין לד.]@4s:   content[1236]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ יִשְׂרָאֵל? נֶאֱמַר כ"
A2[ערכין לד.]@4s:   content[1237]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ גּוֹיִם לְאַחַר מִכֵּ"
A2[ערכין לד.]@4s:   content[1238]="תַּרְגְּמַהּ רַב יוֹסֵף בְּרֵיהּ דְּרַב סַלָּא חֲס"
A2[ערכין לד.]@4s:   content[1239]="דף לד."
A2[ערכין לד.]@4s:   content[1240]="הֵן וּמִגְרְשֵׁיהֶן, הֵן וּמִגְרְשֵׁיהֶן לְמִיסְתּ"
A2[ערכין לד.]@4s:   content[1241]="תָּנוּ רַבָּנַן: ״כִּשְׂדֵה הַחֵרֶם לַכֹּהֵן תִּהְ"
A2[ערכין לד.]@4s: top bar title texts=[ערכין, , דף לג:]
A2[ערכין לד.]@4s: tooltips with book title={}
PROBE ערכין: lines=1249 providerToc=66 stateToc=66 stateContent=1249
PROBE provider offset histogram (heading line - toc index): {0: 66}
PROBE provider entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE state offset histogram (heading line - toc index): {0: 66}
PROBE state entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE line[1230]="הַכֹּהֲנִים וְהַלְוִיִּם מוֹכְרִין לְעוֹלָם וְגוֹא"
PROBE line[1231]="לְפִי שֶׁנֶּאֱמַר: ״וְהָיָה הַשָּׂדֶה בְּצֵאתוֹ בַ"
PROBE line[1232]="לְפִי שֶׁנֶּאֱמַר: ״וְקָם הַבַּיִת אֲשֶׁר בָּעִיר "
PROBE line[1233]="בִּשְׁלָמָא הָנֵי תַּרְתֵּי לְחַיֵּי, אֶלָּא בָּתּ"
PROBE line[1234]="אָמַר רַב כָּהֲנָא: לָא קַשְׁיָא, כָּאן — שֶׁהוּקּ"
PROBE line[1235]="וְכִי הַאי גַּוְונָא מִי הָוְיָא חוֹמָה? וְהָתַנְי"
PROBE line[1236]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ יִשְׂרָאֵל? נֶאֱמַר כ"
PROBE line[1237]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ גּוֹיִם לְאַחַר מִכֵּ"
PROBE line[1238]="תַּרְגְּמַהּ רַב יוֹסֵף בְּרֵיהּ דְּרַב סַלָּא חֲס"
PROBE line[1239]="דף לד."
PROBE line[1240]="הֵן וּמִגְרְשֵׁיהֶן, הֵן וּמִגְרְשֵׁיהֶן לְמִיסְתּ"
PROBE line[1241]="תָּנוּ רַבָּנַן: ״כִּשְׂדֵה הַחֵרֶם לַכֹּהֵן תִּהְ"
A_arachin_34: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready A_arachin_34 window=1400x900
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך אורח חיים" loaded=false tabs=[TextBookTab:שולחן ערוך, אורח חיים]
B: "כותרות" tab labels=1
B: alt-toc search fields=1
B: entries rich=[[סימן שיט] דיני הבורר בשבת] text=[[סימן שיט] דיני הבורר בשבת]
B[סימן שיט]@1.5s: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.000, align 0.05006257822277847)
B[סימן שיט]@1.5s: position topLine=2722 frac=0.000 visibleLines=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] isTarget=false hint=null window=2721..2729
B[סימן שיט]@1.5s: last visible item 2729:0.914..1.061 bookLines=5554 (last line index 5553)
B[סימן שיט]@1.5s: itemPositions(top 8)=[2721:-0.053..0.048, 2722:0.048..0.123, 2723:0.123..0.175, 2724:0.175..0.418, 2725:0.418..0.471, 2726:0.471..0.713, 2727:0.713..0.814, 2728:0.814..0.914]
B[סימן שיט]@1.5s: bloc visibleIndices=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
B[סימן שיט]@1.5s:   content[2722]="סימן שיט"
B[סימן שיט]@1.5s:   content[2723]="דיני הבורר בשבת. ובו יז סעיפים:"
B[סימן שיט]@1.5s:   content[2724]="(א) הבורר אוכל מתוך פסולת או שהיו לפניו שני מיני א"
B[סימן שיט]@1.5s:   content[2725]="(ב) הבורר אוכל מתוך הפסולת בידו להניחו אפי' לבו בי"
B[סימן שיט]@1.5s:   content[2726]="(ג) היו לפניו שני מיני אוכלים מעורבים בורר אחד מאח"
B[סימן שיט]@1.5s:   content[2727]="(ד) הבורר פסולת מתוך אוכל אפי' בידו אחת חייב: הגה "
B[סימן שיט]@1.5s: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
B[סימן שיט]@1.5s: tooltips with book title={}
B[סימן שיט]@1.5s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
B[סימן שיט]@4s: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.000, align 0.05006257822277847)
B[סימן שיט]@4s: position topLine=2722 frac=0.000 visibleLines=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] isTarget=false hint=null window=2721..2729
B[סימן שיט]@4s: last visible item 2729:0.914..1.061 bookLines=5554 (last line index 5553)
B[סימן שיט]@4s: itemPositions(top 8)=[2721:-0.053..0.048, 2722:0.048..0.123, 2723:0.123..0.175, 2724:0.175..0.418, 2725:0.418..0.471, 2726:0.471..0.713, 2727:0.713..0.814, 2728:0.814..0.914]
B[סימן שיט]@4s: bloc visibleIndices=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
B[סימן שיט]@4s:   content[2722]="סימן שיט"
B[סימן שיט]@4s:   content[2723]="דיני הבורר בשבת. ובו יז סעיפים:"
B[סימן שיט]@4s:   content[2724]="(א) הבורר אוכל מתוך פסולת או שהיו לפניו שני מיני א"
B[סימן שיט]@4s:   content[2725]="(ב) הבורר אוכל מתוך הפסולת בידו להניחו אפי' לבו בי"
B[סימן שיט]@4s:   content[2726]="(ג) היו לפניו שני מיני אוכלים מעורבים בורר אחד מאח"
B[סימן שיט]@4s:   content[2727]="(ד) הבורר פסולת מתוך אוכל אפי' בידו אחת חייב: הגה "
B[סימן שיט]@4s: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
B[סימן שיט]@4s: tooltips with book title={}
B[סימן שיט]@4s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
B_after_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B_after_jump window=1400x900
B: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
B_tur@1.5s: book="טור" view=CombinedView+SplitedViewScreen tab.index=669 target=null readingAnchor=(line 669, frac 0.000, align 0.05006257822277847)
B_tur@1.5s: position topLine=669 frac=0.000 visibleLines=[669] isTarget=false hint=null window=668..669
B_tur@1.5s: last visible item 669:0.048..1.194 bookLines=7874 (last line index 7873)
B_tur@1.5s: itemPositions(top 8)=[668:-0.016..0.048, 669:0.048..1.194]
B_tur@1.5s: bloc visibleIndices=[669] currentTitle="אורח חיים, סימן שיט" showLeftPane=false showSplitView=true
B_tur@1.5s:   content[669]="[סעיף א] הבורר חייב והני מילי בבורר בנפה וכברה או "
B_tur@1.5s: top bar title texts=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר]
B_tur@1.5s: tooltips with book title={הצג היסטוריה (CTRL + H)}
B_tur@1.5s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
B_tur@4s: book="טור" view=CombinedView+SplitedViewScreen tab.index=669 target=null readingAnchor=(line 669, frac 0.000, align 0.05006257822277847)
B_tur@4s: position topLine=669 frac=0.000 visibleLines=[669] isTarget=false hint=null window=668..669
B_tur@4s: last visible item 669:0.048..1.194 bookLines=7874 (last line index 7873)
B_tur@4s: itemPositions(top 8)=[668:-0.016..0.048, 669:0.048..1.194]
B_tur@4s: bloc visibleIndices=[669] currentTitle="אורח חיים, סימן שיט" showLeftPane=false showSplitView=true
B_tur@4s:   content[669]="[סעיף א] הבורר חייב והני מילי בבורר בנפה וכברה או "
B_tur@4s: top bar title texts=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר]
B_tur@4s: tooltips with book title={הצג היסטוריה (CTRL + H)}
B_tur@4s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
B_tur: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B_tur window=1400x900
C: search dialog open=true
C: tabs=[SearchingTab:חיפוש: והאופה] cards with "שבת, דף עד:"=2
C: InkWell ancestors=1 doubleTap=[true]
C: invoking the card InkWell.onDoubleTap (the double-click callback, _openResultLocation)
TRACE C +370ms state=TextBookInitial tab.index=1853 pos=null/null pending=false nav=false itemAt5%=null first=null vis=null title=null loaded=null tgt1853=null items=0 leftPane=null size=Size(1400.0, 900.0)
TRACE C +1223ms state=TextBookLoaded tab.index=1853 pos=1853/true pending=false nav=true itemAt5%=1849 first=1848:-0.085 vis=[1853] title=דף עד: loaded=true tgt1853=0.343 items=11 leftPane=true size=Size(1400.0, 900.0)
TRACE C +1996ms state=TextBookLoaded tab.index=1849 pos=1849/false pending=false nav=false itemAt5%=1849 first=1848:-0.085 vis=[1853] title=דף עד: loaded=true tgt1853=0.343 items=11 leftPane=true size=Size(1400.0, 900.0)
TRACE C +2220ms state=TextBookLoaded tab.index=1849 pos=1849/false pending=false nav=false itemAt5%=1849 first=1848:-0.085 vis=[1849, 1850, 1851] title=דף עד. loaded=true tgt1853=0.343 items=11 leftPane=true size=Size(1400.0, 900.0)
book "שבת" loaded=true tabs=[SearchingTab:חיפוש: והאופה, TextBookTab:שבת]
C[שבת עד:]@1.5s: book="שבת" view=CombinedView+SplitedViewScreen tab.index=1849 target=null readingAnchor=(line 1849, frac 0.341, align 0.05)
C[שבת עד:]@1.5s: position topLine=1849 frac=0.341 visibleLines=[1849, 1850, 1851, 1852, 1853, 1854, 1855, 1856] isTarget=false hint=null window=1848..1858
C[שבת עד:]@1.5s: last visible item 1858:0.986..1.229 bookLines=4091 (last line index 4090)
C[שבת עד:]@1.5s: itemPositions(top 8)=[1848:-0.085..0.015, 1849:0.015..0.115, 1850:0.115..0.190, 1851:0.190..0.243, 1852:0.243..0.343, 1853:0.343..0.443, 1854:0.443..0.591, 1855:0.591..0.691]
C[שבת עד:]@1.5s: bloc visibleIndices=[1849, 1850, 1851, 1852, 1853, 1854, 1855, 1856] currentTitle="דף עד." showLeftPane=true showSplitView=true
C[שבת עד:]@1.5s:   content[1849]="חִזְקִיָּה אָמַר: הַבּוֹרֵר תּוּרְמוֹסִים מִתּוֹךְ"
C[שבת עד:]@1.5s:   content[1850]="דף עד:"
C[שבת עד:]@1.5s:   content[1851]="דְּשָׁלְקִי לֵיהּ שִׁבְעָא זִימְנֵי, וְאִי לָא שָׁ"
C[שבת עד:]@1.5s:   content[1852]="וְהַטּוֹחֵן. אָמַר רַב פָּפָּא: הַאי מַאן דְּפָרֵי"
C[שבת עד:]@1.5s:   content[1853]="וְהַלָּשׁ וְהָאוֹפֶה. אָמַר רַב פָּפָּא: שְׁבַק תּ"
C[שבת עד:]@1.5s:   content[1854]="אָמַר רַב אַחָא בַּר רַב עַוִּירָא: הַאי מַאן דִּש"
C[שבת עד:]@1.5s: top bar title texts=[שבת, , דף עד.]
C[שבת עד:]@1.5s: tooltips with book title={}
C[שבת עד:]@1.5s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
C[שבת עד:]@4s: book="שבת" view=CombinedView+SplitedViewScreen tab.index=1849 target=null readingAnchor=(line 1849, frac 0.341, align 0.05)
C[שבת עד:]@4s: position topLine=1849 frac=0.341 visibleLines=[1849, 1850, 1851, 1852, 1853, 1854, 1855, 1856] isTarget=false hint=null window=1848..1858
C[שבת עד:]@4s: last visible item 1858:0.986..1.229 bookLines=4091 (last line index 4090)
C[שבת עד:]@4s: itemPositions(top 8)=[1848:-0.085..0.015, 1849:0.015..0.115, 1850:0.115..0.190, 1851:0.190..0.243, 1852:0.243..0.343, 1853:0.343..0.443, 1854:0.443..0.591, 1855:0.591..0.691]
C[שבת עד:]@4s: bloc visibleIndices=[1849, 1850, 1851, 1852, 1853, 1854, 1855, 1856] currentTitle="דף עד." showLeftPane=true showSplitView=true
C[שבת עד:]@4s:   content[1849]="חִזְקִיָּה אָמַר: הַבּוֹרֵר תּוּרְמוֹסִים מִתּוֹךְ"
C[שבת עד:]@4s:   content[1850]="דף עד:"
C[שבת עד:]@4s:   content[1851]="דְּשָׁלְקִי לֵיהּ שִׁבְעָא זִימְנֵי, וְאִי לָא שָׁ"
C[שבת עד:]@4s:   content[1852]="וְהַטּוֹחֵן. אָמַר רַב פָּפָּא: הַאי מַאן דְּפָרֵי"
C[שבת עד:]@4s:   content[1853]="וְהַלָּשׁ וְהָאוֹפֶה. אָמַר רַב פָּפָּא: שְׁבַק תּ"
C[שבת עד:]@4s:   content[1854]="אָמַר רַב אַחָא בַּר רַב עַוִּירָא: הַאי מַאן דִּש"
C[שבת עד:]@4s: top bar title texts=[שבת, , דף עד.]
C[שבת עד:]@4s: tooltips with book title={}
C[שבת עד:]@4s:   screen y=759 x=985 "בכל ספר פתוח אפשר ללחוץ על "אודות הספר" "
PROBE שבת: lines=4091 providerToc=313 stateToc=313 stateContent=4091
PROBE provider offset histogram (heading line - toc index): {0: 313}
PROBE provider entry "דף עד." index=1842 level=1 parent="שבת"
PROBE provider entry "דף עד:" index=1850 level=1 parent="שבת"
PROBE state offset histogram (heading line - toc index): {0: 313}
PROBE state entry "דף עד." index=1842 level=1 parent="שבת"
PROBE state entry "דף עד:" index=1850 level=1 parent="שבת"
C_after_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready C_after_jump window=1400x900
finished
```
## watch.log (final)
```
21:54:46 watching /tmp/w/shots_final
21:57:05 captured A_after_jump wid=12582915 size=1400x900
21:57:17 captured A_arachin_34 wid=12582915 size=1400x900
21:58:42 captured B_after_jump wid=12582915 size=1400x900
21:58:49 captured B_tur wid=12582915 size=1400x900
21:59:17 captured C_after_jump wid=12582915 size=1400x900
21:59:18 finished
```
## A at 1400x2000 (run r5, SCEN=A HEIGHT=2000)
```
scen=A height=2000 paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
A: daf yomi tooltips=[פתח דף יומי: תמורה ב]
book "" loaded=true tabs=[TextBookTab:תמורה]
A[פתח דף יומי: תמורה ב]@1.5s: book="תמורה" view=CombinedView+SplitedViewScreen tab.index=0 target=null readingAnchor=(line 0, frac 1.000, align 0.05)
A[פתח דף יומי: תמורה ב]@1.5s: position topLine=0 frac=1.000 visibleLines=[0, 1, 2, 3, 4, 5, 6, 7] isTarget=false hint=null window=0..31
A[פתח דף יומי: תמורה ב]@1.5s: itemPositions(top 8)=[0:0.000..0.042, 1:0.042..0.073, 2:0.073..0.095, 3:0.095..0.117, 4:0.117..0.140, 5:0.140..0.182, 6:0.182..0.204, 7:0.204..0.226]
A[פתח דף יומי: תמורה ב]@1.5s: bloc visibleIndices=[0, 1, 2, 3, 4, 5, 6, 7] currentTitle="" showLeftPane=false showSplitView=true
A[פתח דף יומי: תמורה ב]@1.5s:   content[0]="תמורה"
A[פתח דף יומי: תמורה ב]@1.5s:   content[1]="דף ב."
A[פתח דף יומי: תמורה ב]@1.5s:   content[2]="מַתְנִי׳ הַכֹּל מְמִירִין, אֶחָד אֲנָשִׁים וְאֶחָד"
A[פתח דף יומי: תמורה ב]@1.5s:   content[3]="גְּמָ׳ הָא גוּפָא קַשְׁיָא: אָמְרַתְּ ״הַכֹּל מְמִ"
A[פתח דף יומי: תמורה ב]@1.5s:   content[4]="וְתִיסְבְּרָא ״הַכֹּל מְמִירִין״ — לְכַתְּחִילָּה?"
A[פתח דף יומי: תמורה ב]@1.5s:   content[5]="אֶלָּא אָמַר רַב יְהוּדָה: הָכִי קָתָנֵי — הַכֹּל "
A[פתח דף יומי: תמורה ב]@1.5s: top bar title texts=[תמורה]
A[פתח דף יומי: תמורה ב]@1.5s: tooltips with book title={}
A[פתח דף יומי: תמורה ב]@4s: book="תמורה" view=CombinedView+SplitedViewScreen tab.index=0 target=null readingAnchor=(line 0, frac 1.000, align 0.05)
A[פתח דף יומי: תמורה ב]@4s: position topLine=0 frac=1.000 visibleLines=[0, 1, 2, 3, 4, 5, 6, 7] isTarget=false hint=null window=0..31
A[פתח דף יומי: תמורה ב]@4s: itemPositions(top 8)=[0:0.000..0.042, 1:0.042..0.073, 2:0.073..0.095, 3:0.095..0.117, 4:0.117..0.140, 5:0.140..0.182, 6:0.182..0.204, 7:0.204..0.226]
A[פתח דף יומי: תמורה ב]@4s: bloc visibleIndices=[0, 1, 2, 3, 4, 5, 6, 7] currentTitle="" showLeftPane=false showSplitView=true
A[פתח דף יומי: תמורה ב]@4s:   content[0]="תמורה"
A[פתח דף יומי: תמורה ב]@4s:   content[1]="דף ב."
A[פתח דף יומי: תמורה ב]@4s:   content[2]="מַתְנִי׳ הַכֹּל מְמִירִין, אֶחָד אֲנָשִׁים וְאֶחָד"
A[פתח דף יומי: תמורה ב]@4s:   content[3]="גְּמָ׳ הָא גוּפָא קַשְׁיָא: אָמְרַתְּ ״הַכֹּל מְמִ"
A[פתח דף יומי: תמורה ב]@4s:   content[4]="וְתִיסְבְּרָא ״הַכֹּל מְמִירִין״ — לְכַתְּחִילָּה?"
A[פתח דף יומי: תמורה ב]@4s:   content[5]="אֶלָּא אָמַר רַב יְהוּדָה: הָכִי קָתָנֵי — הַכֹּל "
A[פתח דף יומי: תמורה ב]@4s: top bar title texts=[תמורה]
A[פתח דף יומי: תמורה ב]@4s: tooltips with book title={}
A_after_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready A_after_jump window=1400x2000
A2: calling LibraryDafYomi.onDafYomiTap("ערכין", "לד") (same callback as the button)
TRACE A2 +595ms state=TextBookLoading tab.index=1239 pos=null/null pending=false nav=false itemAt5%=null first=null vis=null title=null loaded=null
TRACE A2 +2355ms state=TextBookLoaded tab.index=1216 pos=1216/false pending=false nav=false itemAt5%=1216 first=1214:-0.013 vis=[1216, 1217, 1218] title=דף לג: loaded=true
book "ערכין" loaded=true tabs=[TextBookTab:ערכין]
A2[ערכין לד.]@1.5s: book="ערכין" view=CombinedView+SplitedViewScreen tab.index=1216 target=null readingAnchor=(line 1216, frac 0.197, align 0.05)
A2[ערכין לד.]@1.5s: position topLine=1216 frac=0.197 visibleLines=[1216, 1217, 1218, 1219, 1220, 1221, 1222, 1223] isTarget=false hint=null window=1214..1248
A2[ערכין לד.]@1.5s: itemPositions(top 8)=[1214:-0.013..0.019, 1215:0.019..0.041, 1216:0.041..0.083, 1217:0.083..0.105, 1218:0.105..0.127, 1219:0.127..0.150, 1220:0.150..0.172, 1221:0.172..0.194]
A2[ערכין לד.]@1.5s: bloc visibleIndices=[1216, 1217, 1218, 1219, 1220, 1221, 1222, 1223] currentTitle="דף לג:" showLeftPane=false showSplitView=true
A2[ערכין לד.]@1.5s:   content[1216]="גְּמָ׳ תָּנוּ רַבָּנַן: מִמַּשְׁמַע שֶׁנֶּאֱמַר ״ב"
A2[ערכין לד.]@1.5s:   content[1217]="וְאֵימָא בַּיִת וְחָצֵר! אִם כֵּן לִיכְתּוֹב רַחֲמ"
A2[ערכין לד.]@1.5s:   content[1218]="מַתְנִי׳ יִשְׂרָאֵל שֶׁיָּרַשׁ אֲבִי אִמּוֹ לֵוִי "
A2[ערכין לד.]@1.5s:   content[1219]="שֶׁנֶּאֱמַר: ״כִּי בָתֵּי עָרֵי הַלְוִיִּם הִוא אֲ"
A2[ערכין לד.]@1.5s:   content[1220]="גְּמָ׳ וְאֶלָּא כְּמַאן? כְּבֶן לֵוִי. וַהֲדַר תָּ"
A2[ערכין לד.]@1.5s:   content[1221]="אֵימָא: אֵינוֹ גּוֹאֵל אֶלָּא כַּסֵּדֶר הַזֶּה, עַ"
A2[ערכין לד.]@1.5s: top bar title texts=[ערכין, , דף לג:]
A2[ערכין לד.]@1.5s: tooltips with book title={}
A2[ערכין לד.]@4s: book="ערכין" view=CombinedView+SplitedViewScreen tab.index=1216 target=null readingAnchor=(line 1216, frac 0.197, align 0.05)
A2[ערכין לד.]@4s: position topLine=1216 frac=0.197 visibleLines=[1216, 1217, 1218, 1219, 1220, 1221, 1222, 1223] isTarget=false hint=null window=1214..1248
A2[ערכין לד.]@4s: itemPositions(top 8)=[1214:-0.013..0.019, 1215:0.019..0.041, 1216:0.041..0.083, 1217:0.083..0.105, 1218:0.105..0.127, 1219:0.127..0.150, 1220:0.150..0.172, 1221:0.172..0.194]
A2[ערכין לד.]@4s: bloc visibleIndices=[1216, 1217, 1218, 1219, 1220, 1221, 1222, 1223] currentTitle="דף לג:" showLeftPane=false showSplitView=true
A2[ערכין לד.]@4s:   content[1216]="גְּמָ׳ תָּנוּ רַבָּנַן: מִמַּשְׁמַע שֶׁנֶּאֱמַר ״ב"
A2[ערכין לד.]@4s:   content[1217]="וְאֵימָא בַּיִת וְחָצֵר! אִם כֵּן לִיכְתּוֹב רַחֲמ"
A2[ערכין לד.]@4s:   content[1218]="מַתְנִי׳ יִשְׂרָאֵל שֶׁיָּרַשׁ אֲבִי אִמּוֹ לֵוִי "
A2[ערכין לד.]@4s:   content[1219]="שֶׁנֶּאֱמַר: ״כִּי בָתֵּי עָרֵי הַלְוִיִּם הִוא אֲ"
A2[ערכין לד.]@4s:   content[1220]="גְּמָ׳ וְאֶלָּא כְּמַאן? כְּבֶן לֵוִי. וַהֲדַר תָּ"
A2[ערכין לד.]@4s:   content[1221]="אֵימָא: אֵינוֹ גּוֹאֵל אֶלָּא כַּסֵּדֶר הַזֶּה, עַ"
A2[ערכין לד.]@4s: top bar title texts=[ערכין, , דף לג:]
A2[ערכין לד.]@4s: tooltips with book title={}
PROBE ערכין: lines=1249 providerToc=66 stateToc=66 stateContent=1249
PROBE provider offset histogram (heading line - toc index): {0: 66}
PROBE provider entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE state offset histogram (heading line - toc index): {0: 66}
PROBE state entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE line[1230]="הַכֹּהֲנִים וְהַלְוִיִּם מוֹכְרִין לְעוֹלָם וְגוֹא"
PROBE line[1231]="לְפִי שֶׁנֶּאֱמַר: ״וְהָיָה הַשָּׂדֶה בְּצֵאתוֹ בַ"
PROBE line[1232]="לְפִי שֶׁנֶּאֱמַר: ״וְקָם הַבַּיִת אֲשֶׁר בָּעִיר "
PROBE line[1233]="בִּשְׁלָמָא הָנֵי תַּרְתֵּי לְחַיֵּי, אֶלָּא בָּתּ"
PROBE line[1234]="אָמַר רַב כָּהֲנָא: לָא קַשְׁיָא, כָּאן — שֶׁהוּקּ"
PROBE line[1235]="וְכִי הַאי גַּוְונָא מִי הָוְיָא חוֹמָה? וְהָתַנְי"
PROBE line[1236]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ יִשְׂרָאֵל? נֶאֱמַר כ"
PROBE line[1237]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ גּוֹיִם לְאַחַר מִכֵּ"
PROBE line[1238]="תַּרְגְּמַהּ רַב יוֹסֵף בְּרֵיהּ דְּרַב סַלָּא חֲס"
PROBE line[1239]="דף לד."
PROBE line[1240]="הֵן וּמִגְרְשֵׁיהֶן, הֵן וּמִגְרְשֵׁיהֶן לְמִיסְתּ"
PROBE line[1241]="תָּנוּ רַבָּנַן: ״כִּשְׂדֵה הַחֵרֶם לַכֹּהֵן תִּהְ"
A_arachin_34: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready A_arachin_34 window=1400x2000
finished
```
## TOC probe (run r3)
```
PROBE ערכין: lines=1249 providerToc=66 stateToc=66 stateContent=1249
PROBE provider offset histogram (heading line - toc index): {0: 66}
PROBE provider entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE state offset histogram (heading line - toc index): {0: 66}
PROBE state entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE line[1230]="הַכֹּהֲנִים וְהַלְוִיִּם מוֹכְרִין לְעוֹלָם וְגוֹא"
PROBE line[1231]="לְפִי שֶׁנֶּאֱמַר: ״וְהָיָה הַשָּׂדֶה בְּצֵאתוֹ בַ"
PROBE line[1232]="לְפִי שֶׁנֶּאֱמַר: ״וְקָם הַבַּיִת אֲשֶׁר בָּעִיר "
PROBE line[1233]="בִּשְׁלָמָא הָנֵי תַּרְתֵּי לְחַיֵּי, אֶלָּא בָּתּ"
PROBE line[1234]="אָמַר רַב כָּהֲנָא: לָא קַשְׁיָא, כָּאן — שֶׁהוּקּ"
PROBE line[1235]="וְכִי הַאי גַּוְונָא מִי הָוְיָא חוֹמָה? וְהָתַנְי"
PROBE line[1236]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ יִשְׂרָאֵל? נֶאֱמַר כ"
PROBE line[1237]="יָכוֹל אֲפִילּוּ הִקִּיפוּהָ גּוֹיִם לְאַחַר מִכֵּ"
PROBE line[1238]="תַּרְגְּמַהּ רַב יוֹסֵף בְּרֵיהּ דְּרַב סַלָּא חֲס"
PROBE line[1239]="דף לד."
PROBE line[1240]="הֵן וּמִגְרְשֵׁיהֶן, הֵן וּמִגְרְשֵׁיהֶן לְמִיסְתּ"
PROBE line[1241]="תָּנוּ רַבָּנַן: ״כִּשְׂדֵה הַחֵרֶם לַכֹּהֵן תִּהְ"
PROBE ערכין: lines=1249 providerToc=66 stateToc=66 stateContent=1249
PROBE provider offset histogram (heading line - toc index): {0: 66}
PROBE provider entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE state offset histogram (heading line - toc index): {0: 66}
PROBE state entry "דף לד." index=1239 level=1 parent="ערכין"
PROBE שבת: lines=4091 providerToc=313 stateToc=313 stateContent=4091
PROBE provider offset histogram (heading line - toc index): {0: 313}
PROBE provider entry "דף עד." index=1842 level=1 parent="שבת"
PROBE provider entry "דף עד:" index=1850 level=1 parent="שבת"
PROBE state offset histogram (heading line - toc index): {0: 313}
PROBE state entry "דף עד." index=1842 level=1 parent="שבת"
PROBE state entry "דף עד:" index=1850 level=1 parent="שבת"
```
## What did not go as planned
- Runs r1–r4 built the harness (r1: ערכין call passed "לד." and found nothing; r1/r2: book lookup by exact title failed — the catalog title is "שולחן ערוך, אורח חיים"; r3: synthetic double-tap on the C card only opened the preview). Only the final run and r5 (tall) are used for the shots; r2–r4 gave the same A/B/C values.
- B not reproduced from a fresh state; the reporter had a טור tab already open at שיט. Not tried: B with a pre-opened טור tab / other window sizes.
- Local `flutter pub get` rewrote pubspec.lock in the build checkout only (never committed).

## Harness (integration_test/shots_7961r_test.dart, local only; also on wip/shots-7961r)
```dart
// Local-only harness for the #7961 real-app repro (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/library/view/library_daf_yomi.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/alt_toc_sidebar_view.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/splited_view/splited_view_screen.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _scen = String.fromEnvironment('SCEN', defaultValue: 'ABC');
const _height = int.fromEnvironment('HEIGHT', defaultValue: 900);
const _suffix = String.fromEnvironment('SUFFIX');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

Rect? _rectOf(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

String _cut(String s, [int n = 40]) {
  final t = s.replaceAll(RegExp('<[^>]*>'), '').replaceAll('\n', ' ').trim();
  return t.length > n ? t.substring(0, n) : t;
}

String _view() => [
  if (find.byType(CombinedView).evaluate().isNotEmpty) 'CombinedView',
  if (find.byType(PageShapeScreen).evaluate().isNotEmpty) 'PageShapeScreen',
  if (find.byType(SplitedViewScreen).evaluate().isNotEmpty) 'SplitedViewScreen',
].join('+');

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

void _record(WidgetTester tester, BuildContext ctx, String tag, {int? target}) {
  final tab = _currentTab(ctx);
  if (tab == null) {
    _note('$tag: current tab is ${ctx.read<TabsBloc>().state.currentTab.runtimeType}');
    return;
  }
  final p = tab.lines.position.value;
  _note('$tag: book="${tab.book.title}" view=${_view()} tab.index=${tab.index} target=$target '
      'readingAnchor=(line ${tab.readingAnchor.line}, frac ${tab.readingAnchor.intraLineFraction.toStringAsFixed(3)}, align ${tab.readingAnchor.alignment})');
  _note('$tag: position topLine=${p?.topLine} frac=${p?.intraLineFraction.toStringAsFixed(3)} '
      'visibleLines=${p?.visibleLines.take(8).toList()} isTarget=${p?.isTarget} hint=${p?.viewHint} '
      'window=${p?.windowFirstLine}..${p?.windowLastLine}');
  // ignore: invalid_use_of_internal_member
  final items = tab.lines.positionsListener.itemPositions.value.toList()
    ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
  final st0 = tab.bloc.state;
  final lastItem = items.isEmpty ? null : items.last;
  _note('$tag: last visible item ${lastItem?.index}:${lastItem?.itemLeadingEdge.toStringAsFixed(3)}..${lastItem?.itemTrailingEdge.toStringAsFixed(3)} '
      'bookLines=${st0 is TextBookLoaded ? st0.content.length : null} (last line index ${st0 is TextBookLoaded ? st0.content.length - 1 : null})');
  _note('$tag: itemPositions(top 8)=${items.take(8).map((i) => '${i.index}:${i.itemLeadingEdge.toStringAsFixed(3)}..${i.itemTrailingEdge.toStringAsFixed(3)}').toList()}');
  final st = tab.bloc.state;
  if (st is TextBookLoaded) {
    _note('$tag: bloc visibleIndices=${st.visibleIndices.take(8).toList()} currentTitle="${st.currentTitle}" '
        'showLeftPane=${st.showLeftPane} showSplitView=${st.showSplitView}');
    for (final i in [...st.visibleIndices.take(6), if (target != null) target]) {
      if (i >= 0 && i < st.content.length && st.isContentLineLoaded(i)) {
        _note('$tag:   content[$i]="${_cut(st.content[i], 50)}"');
      }
    }
    if (target != null) {
      for (var i = target - 3; i < target; i++) {
        if (i >= 0 && st.isContentLineLoaded(i)) _note('$tag:   before-target content[$i]="${_cut(st.content[i], 50)}"');
      }
    }
  } else {
    _note('$tag: bloc state=${st.runtimeType}');
  }
  final titles = <String>[
    for (final e in find.descendant(of: find.byType(AppTopBarTitle), matching: find.byType(RichText)).evaluate())
      (e.widget as RichText).text.toPlainText(),
  ];
  _note('$tag: top bar title texts=$titles');
  final tips = <String>{
    for (final e in find.byType(Tooltip).evaluate())
      if (((e.widget as Tooltip).message ?? '').contains(tab.book.title)) (e.widget as Tooltip).message!,
  };
  _note('$tag: tooltips with book title=$tips');
  // השורות הגלויות על המסך: RichText ארוכים מספיק באזור הקורא, לפי y.
  final rows = <(double, double, String)>[];
  for (final e in find.byType(RichText).evaluate()) {
    final r = _rectOf(e);
    if (r == null || r.height < 8 || r.bottom < 120 || r.top > _height || r.width < 250) continue;
    final t = (e.widget as RichText).text.toPlainText();
    if (t.trim().length < 12) continue;
    rows.add((r.top, r.left, t));
  }
  rows.sort((a, b) => a.$1.compareTo(b.$1));
  for (final r in rows.take(8)) {
    _note('$tag:   screen y=${r.$1.round()} x=${r.$2.round()} "${_cut(r.$3)}"');
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  final n = '$name$_suffix';
  final texts = _texts();
  _note('$n: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'dialogs=${find.byType(Dialog).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $n window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$n.txt').writeAsStringSync(n);
  final done = File('$_dir/done_$n.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _settleAndRecord(WidgetTester tester, BuildContext ctx, String tag, {int? target}) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _record(tester, ctx, '$tag@1.5s', target: target);
  await _pumpFor(tester, const Duration(milliseconds: 2500));
  _record(tester, ctx, '$tag@4s', target: target);
}

Future<void> _waitBookLoaded(WidgetTester tester, BuildContext ctx, String title) async {
  final ok = await _waitUntil(tester, () {
    final t = _currentTab(ctx);
    return t != null && t.book.title.contains(title) && t.bloc.state is TextBookLoaded;
  }, timeout: const Duration(seconds: 60));
  _note('book "$title" loaded=$ok tabs=${[for (final t in ctx.read<TabsBloc>().state.tabs) '${t.runtimeType}:${t.title}']}');
}


Future<void> _probeToc(BuildContext ctx, String needle) async {
  final tab = _currentTab(ctx);
  if (tab == null) return;
  final book = tab.book;
  final provToc = flattenToc(await book.tableOfContents);
  final st = tab.bloc.state;
  final stateToc = st is TextBookLoaded ? flattenToc(st.tableOfContents) : const <TocEntry>[];
  final lines = (await book.text).split('\n');
  String strip(String s) => s.replaceAll(RegExp('<[^>]*>'), '').trim();
  _note('PROBE ${book.title}: lines=${lines.length} providerToc=${provToc.length} stateToc=${stateToc.length} '
      'stateContent=${st is TextBookLoaded ? st.content.length : null}');
  for (final (name, toc) in [('provider', provToc), ('state', stateToc)]) {
    final hist = <int, int>{};
    var shown = 0;
    for (final e in toc) {
      if (e.text.trim().isEmpty || e.index < 0) continue;
      int? off;
      for (var d = 0; d <= 12 && off == null; d++) {
        for (final k in [e.index + d, e.index - d]) {
          if (k >= 0 && k < lines.length && strip(lines[k]) == strip(e.text)) { off = k - e.index; break; }
        }
      }
      hist[off ?? 999] = (hist[off ?? 999] ?? 0) + 1;
      if ((off ?? 999) != 0 && shown < 6) {
        shown++;
        _note('PROBE $name mismatch: "${e.text}" index=${e.index} level=${e.level} line@index="${e.index < lines.length ? _cut(lines[e.index]) : '-'}" realOffset=$off');
      }
    }
    _note('PROBE $name offset histogram (heading line - toc index): $hist');
    for (final e in toc.where((e) => e.text.contains(needle))) {
      _note('PROBE $name entry "${e.text}" index=${e.index} level=${e.level} parent="${e.parent?.text}"');
    }
  }
  for (var i = 1230; i < 1242 && i < lines.length && needle == 'לד'; i++) {
    _note('PROBE line[$i]="${_cut(lines[i], 50)}"');
  }
}


Future<void> _trace(WidgetTester tester, BuildContext ctx, String tag, String title, int tgt) async {
  final start = DateTime.now();
  String? last;
  while (DateTime.now().difference(start) < const Duration(milliseconds: 4500)) {
    await tester.pump(const Duration(milliseconds: 5));
    final tab = _currentTab(ctx);
    if (tab == null || !tab.book.title.contains(title)) continue;
    final p = tab.lines.position.value;
    // ignore: invalid_use_of_internal_member
    final items = tab.lines.positionsListener.itemPositions.value.toList()
      ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
    final st = tab.bloc.state;
    final at005 = items.where((i) => i.itemLeadingEdge <= 0.05 && i.itemTrailingEdge > 0.05).map((i) => i.index).firstOrNull;
    final line = 'state=${st.runtimeType} tab.index=${tab.index} pos=${p?.topLine}/${p?.isTarget} pending=${tab.lines.hasPendingTarget} nav=${tab.lines.isNavigating} '
        'itemAt5%=$at005 first=${items.isEmpty ? null : '${items.first.index}:${items.first.itemLeadingEdge.toStringAsFixed(3)}'} '
        'vis=${st is TextBookLoaded ? st.visibleIndices.take(3).toList() : null} title=${st is TextBookLoaded ? st.currentTitle : null} '
        'loaded=${st is TextBookLoaded ? '${st.isContentLineLoaded(at005 ?? 0)}' : null} '
        'tgt$tgt=${items.where((i) => i.index == tgt).map((i) => i.itemLeadingEdge.toStringAsFixed(3)).firstOrNull} '
        'items=${items.length} leftPane=${st is TextBookLoaded ? st.showLeftPane : null} size=${tester.view.physicalSize}';
    if (line != last) {
      _note('$tag +${DateTime.now().difference(start).inMilliseconds}ms $line');
      last = line;
    }
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7961 jump landing repro', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    _note('scen=$_scen height=$_height paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(Size(1400, _height.toDouble()));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---------------- A: daf yomi ----------------
    if (_scen.contains('A')) {
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 3));
      final dafTip = find.byWidgetPredicate((w) => w is Tooltip && (w.message ?? '').startsWith('פתח דף יומי'));
      _note('A: daf yomi tooltips=${dafTip.evaluate().map((e) => (e.widget as Tooltip).message).toList()}');
      final tip = dafTip.evaluate().isEmpty ? '' : (dafTip.evaluate().first.widget as Tooltip).message!;
      if (tip.isNotEmpty && !const bool.fromEnvironment('SKIPA1')) {
        await tester.tap(find.descendant(of: dafTip.first, matching: find.byType(InkWell)).first, warnIfMissed: false);
        await _waitBookLoaded(tester, ctx, '');
        await _settleAndRecord(tester, ctx, 'A[$tip]');
        await _shot(tester, 'A_after_jump');
      }
      if (!tip.contains('ערכין לד')) {
        // אותו מסלול כמו הלחיצה: onDafYomiTap של LibraryDafYomi.
        tabs.add(CloseAllTabs());
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
        await _pumpFor(tester, const Duration(seconds: 3));
        final w = tester.widget<LibraryDafYomi>(find.byType(LibraryDafYomi).first);
        _note('A2: calling LibraryDafYomi.onDafYomiTap("ערכין", "לד") (same callback as the button)');
        w.onDafYomiTap('ערכין', 'לד');
        await _trace(tester, ctx, 'TRACE A2', 'ערכין', 1239);
        await _waitBookLoaded(tester, ctx, 'ערכין');
        await _settleAndRecord(tester, ctx, 'A2[ערכין לד.]');
        await _probeToc(ctx, 'לד');
        await _shot(tester, 'A_arachin_34');
      }
    }

    // ---------------- B: alt-toc heading + Tur ----------------
    if (_scen.contains('B')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final lib = ctx.read<NavigationBloc>();
      lib.add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _openByTitle(tester, ctx, 'שולחן ערוך אורח חיים');
      await _waitBookLoaded(tester, ctx, 'שולחן ערוך אורח חיים');
      await _pumpFor(tester, const Duration(seconds: 3));
      var tab = _currentTab(ctx)!;
      final st = tab.bloc.state as TextBookLoaded;
      if (!st.showLeftPane) {
        tab.bloc.add(const ToggleLeftPane(true));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      final altTab = find.descendant(of: find.byType(Tab), matching: find.text('כותרות'));
      _note('B: "כותרות" tab labels=${altTab.evaluate().length}');
      await tester.tap(altTab.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 3));
      final field = find.descendant(of: find.byType(AltTocSidebarView), matching: find.byType(TextField));
      _note('B: alt-toc search fields=${field.evaluate().length}');
      await tester.enterText(field.first, 'דיני הבורר');
      await _pumpFor(tester, const Duration(seconds: 3));
      final entry = find.descendant(
        of: find.byType(AltTocSidebarView),
        matching: find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains('שיט') && w.text.toPlainText().contains('הבורר')),
      );
      final entryText = find.descendant(
        of: find.byType(AltTocSidebarView),
        matching: find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('הבורר')),
      );
      _note('B: entries rich=${entry.evaluate().map((e) => (e.widget as RichText).text.toPlainText()).toList()} '
          'text=${entryText.evaluate().map((e) => (e.widget as Text).data).toList()}');
      final tapTarget = entry.evaluate().isNotEmpty ? entry.first : entryText.first;
      await tester.tap(tapTarget, warnIfMissed: false);
      await _settleAndRecord(tester, ctx, 'B[סימן שיט]');
      await _shot(tester, 'B_after_jump');
      tab = _currentTab(ctx)!;
      final tur = find.byTooltip('פתח את טור באותו סימן');
      _note('B: Tur buttons=${tur.evaluate().length}');
      if (tur.evaluate().isNotEmpty) {
        await tester.tap(tur.first, warnIfMissed: false);
        await _waitBookLoaded(tester, ctx, 'טור');
        await _settleAndRecord(tester, ctx, 'B_tur');
        await _shot(tester, 'B_tur');
      }
    }

    // ---------------- C: search result in a new tab ----------------
    if (_scen.contains('C')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navItem = find.ancestor(of: find.text('חיפוש').first, matching: find.byType(NavRailItem));
      final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
      await tester.tap(navBtn.first);
      final up = await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20));
      _note('C: search dialog open=$up');
      final exact = find.descendant(of: find.byType(SearchDialog), matching: find.text('מדויק'));
      if (exact.evaluate().isNotEmpty) {
        await tester.tap(exact.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      final qField = find.descendant(of: find.byType(SearchDialog), matching: find.byType(EditableText));
      await tester.tap(qField.first);
      await tester.enterText(qField.first, 'והאופה');
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
      await _pumpFor(tester, const Duration(seconds: 10));
      final card = find.byWidgetPredicate((w) =>
          (w is Text && (w.data ?? '').contains('שבת, דף עד:')) ||
          (w is RichText && w.text.toPlainText().contains('שבת, דף עד:')));
      _note('C: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} cards with "שבת, דף עד:"=${card.evaluate().length}');
      if (card.evaluate().isNotEmpty) {
        final ink = find.ancestor(of: card.first, matching: find.byType(InkWell));
        _note('C: InkWell ancestors=${ink.evaluate().length} doubleTap=${ink.evaluate().map((e) => (e.widget as InkWell).onDoubleTap != null).toList()}');
        final target = ink.evaluate().firstWhere((e) => (e.widget as InkWell).onDoubleTap != null, orElse: () => ink.evaluate().first);
        _note('C: invoking the card InkWell.onDoubleTap (the double-click callback, _openResultLocation)');
        (target.widget as InkWell).onDoubleTap!();
        await _trace(tester, ctx, 'TRACE C', 'שבת', 1853);
        await _waitBookLoaded(tester, ctx, 'שבת');
        await _settleAndRecord(tester, ctx, 'C[שבת עד:]');
        await _probeToc(ctx, 'עד');
        await _shot(tester, 'C_after_jump');
      }
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

Future<void> _openByTitle(WidgetTester tester, BuildContext ctx, String title) async {
  // פתיחה מתוך הספרייה דרך openBook, כמו לחיצה על ספר בעץ הספרייה.
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList();
  var books = all.where((b) => b.title == title).toList();
  if (books.isEmpty) {
    final words = title.split(' ');
    books = all.where((b) => words.every(b.title.contains)).toList()
      ..sort((a, b) => a.title.length.compareTo(b.title.length));
    _note('open "$title": candidates=${books.take(8).map((b) => '${b.title}#${b.id}').toList()}');
  }
  _note('open "$title": ${books.length} ids=${books.map((b) => b.id).toList()}');
  if (!ctx.mounted) return;
  openBook(ctx, books.first, 0, '');
  await _pumpFor(tester, const Duration(seconds: 2));
}
```
