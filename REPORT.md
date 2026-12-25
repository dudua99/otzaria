DONE

#8176 real-app captures. Ubuntu 24.04.5 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22); clang-14; WPE 2.48.7 (api.github.com 403 -> release-URL fallback, sha256 verified) + lunar libicu72/libavif15/libdav1d6 (pool/universe for avif+dav1d; pool/main 404) + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib.
BEFORE: 8e3de824c88f97b443f38b87e2a286f5daefa0e0 (upstream/dev). AFTER: 7846e57c8 local = cherry-pick of 482d4fd89 39fa407f4 94a70d016 f07ab884a (fix/page-shape-initial-links-8176) onto 8e3de824c, clean.
Library v41-20261126162443: DB + search index (all part and archive sha256 verified). Window 1280x1000, DPR 1, light theme, NotoSansHebrew-Regular, LANG=he_IL.UTF-8, nav rail Hebrew, no indexing toast.
prepare_native_build_dependencies.py no longer writes CMAKE_INSTALL_PREFIX; I appended CMAKE_INSTALL_PREFIX=<repo>/build/linux/x64/debug/bundle to the cache before the first build. xwd needs apt x11-apps (not in the SHOTS.md list).

Method: integration test opens שולחן ערוך, אורח חיים at index 250 with the app's openBook (ViewModePreferences.rememberKind(columns); cold = ignoreHistory, warm* = history), 4 opens per phase (cold, warm, warm2, warm3). burst.sh grabs the window with xwd every ~120 ms (file name = epoch ms); the test logs, in the same clock, the bloc state (awaitingInitialLinks, linksByLine) and the main SimpleTextViewer render tree (painted = no Visibility(false) above it; first visible paragraphs y/len/head) at every change, plus the longest gap between frames. On-screen state was checked with tesseract (heb) OCR on every changed frame (ocr.py output below).
Discarded runs: run 1 (xwd missing, index not installed -> indexing toast), run 2/3 (harness built TextBookTab(commentators: []) instead of openBook; see VERDICT note 3), run 4/5 (5 s bursts, 2 opens). Final runs: the last BEFORE and the last AFTER.

## OCR timeline of changed frames (warm = first repeat open, cold = first open)
```
== before warm
t=-562ms main="-" loaderText=False chars=512
t=-162ms main="-" loaderText=False chars=484
t=351ms main="-" loaderText=True chars=29
t=490ms main="-" loaderText=True chars=29
t=609ms main="-" loaderText=False chars=14
t=959ms main="(ב) אסור להניח תפ" loaderText=False chars=1051
t=1084ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=1198ms main="(ב) אסור להניח תפ" loaderText=False chars=986
t=1461ms main="(ב) אסור להניח תפ" loaderText=False chars=986
t=1723ms main="(ב) אסור להניח תפ" loaderText=False chars=986
t=5434ms main="(ב) : אסור להניח " loaderText=False chars=1478
t=5807ms main="(ב) : אסור להניח " loaderText=False chars=1478
t=6403ms main="(ב) : אסור להניח " loaderText=False chars=2164
t=6775ms main="(ב) : אסור להניח " loaderText=False chars=2235
t=7051ms main="(ב) : אסור להניח " loaderText=False chars=2235
t=7178ms main="(ב) : אסור להניח " loaderText=False chars=2235
== before cold
t=-499ms main="-" loaderText=False chars=131
t=459ms main="-" loaderText=True chars=29
t=582ms main="-" loaderText=True chars=32
t=841ms main="-" loaderText=True chars=29
t=1208ms main="-" loaderText=False chars=14
t=1801ms main="(ב) אסור להניח תפ" loaderText=False chars=1051
t=2165ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=2401ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=2645ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=2774ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=3029ms main="(ב) אסור להניח תפ" loaderText=False chars=962
t=3154ms main="(ב) אסור להניח תפ" loaderText=False chars=986
t=3273ms main="(ב) אסור להניח תפ" loaderText=False chars=986
t=8551ms main="(ב) : אסור להניח " loaderText=False chars=1038
t=9028ms main="(ב) : אסור להניח " loaderText=False chars=1038
t=9151ms main="(ב) : אסור להניח " loaderText=False chars=1038
== after warm
t=-538ms main="-" loaderText=False chars=512
t=-279ms main="-" loaderText=False chars=484
t=346ms main="-" loaderText=True chars=29
t=476ms main="-" loaderText=True chars=29
t=603ms main="-" loaderText=True chars=29
t=1003ms main="-" loaderText=False chars=14
t=1119ms main="-" loaderText=True chars=215
t=1234ms main="-" loaderText=True chars=225
t=1508ms main="-" loaderText=True chars=262
t=1787ms main="-" loaderText=True chars=267
t=2151ms main="-" loaderText=True chars=241
t=5720ms main="(ב) : אסור להניח " loaderText=False chars=1478
t=6089ms main="(ב) : אסור להניח " loaderText=False chars=1478
t=6820ms main="(ב) : אסור להניח " loaderText=False chars=2235
t=7178ms main="(ב) : אסור להניח " loaderText=False chars=2235
t=7438ms main="(ב) : אסור להניח " loaderText=False chars=2235
t=7575ms main="(ב) : אסור להניח " loaderText=False chars=2235
== after cold
t=-495ms main="-" loaderText=False chars=131
t=430ms main="-" loaderText=True chars=29
t=693ms main="-" loaderText=True chars=29
t=809ms main="-" loaderText=True chars=29
t=938ms main="-" loaderText=True chars=29
t=1055ms main="-" loaderText=True chars=29
t=1415ms main="-" loaderText=False chars=14
t=2013ms main="-" loaderText=True chars=215
t=2365ms main="-" loaderText=True chars=192
t=2747ms main="-" loaderText=True chars=226
t=3010ms main="-" loaderText=True chars=229
t=3262ms main="-" loaderText=True chars=262
t=3609ms main="-" loaderText=True chars=823
t=3731ms main="-" loaderText=True chars=805
t=9045ms main="(ב) : אסור להניח " loaderText=False chars=1038
t=9541ms main="(ב) : אסור להניח " loaderText=False chars=1038
t=9665ms main="(ב) : אסור להניח " loaderText=False chars=1038
```

## before log ([SHOTS] lines)
```
phase=before portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false
shulchan aruch candidates: [שולחן ערוך, הקדמה, שולחן ערוך, אורח חיים, שולחן ערוך, יורה דעה, שולחן ערוך, אבן העזר, שולחן ערוך, חושן משפט, שולחן ערוך הרב]
book="שולחן ערוך, אורח חיים" cats=null
view kind remembered: ReaderViewKind.columns columnsOf=true
before open navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] t0=1798193347001 openBook(index 250, ignoreHistory=true) tab.commentators=null
[cold] t=485ms state=TextBookLoading viewer=none loadingText=1
[cold] t=1030ms state=Loaded awaiting=false linksByLine=0 pageShape=true viewer=none loadingText=0
[cold] t=1710ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=2041ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=2547ms state=Loaded awaiting=false linksByLine=269 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=8476ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[cold] longest gap between frames: 5119ms starting at t=3357ms
[cold] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[cold] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm] t0=1798193361536 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm] t=293ms state=TextBookLoading viewer=none loadingText=1
[warm] t=520ms state=Loaded awaiting=false linksByLine=0 pageShape=true viewer=none loadingText=0
[warm] t=758ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=960ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=1313ms state=Loaded awaiting=false linksByLine=269 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=1677ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm] longest gap between frames: 3665ms starting at t=1677ms
[warm] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm2] t0=1798193375569 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm2] t=251ms state=TextBookLoading viewer=none loadingText=1
[warm2] t=546ms state=Loaded awaiting=false linksByLine=0 pageShape=true viewer=none loadingText=0
[warm2] t=786ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=939ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=1162ms state=Loaded awaiting=false linksByLine=269 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=1572ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm2] longest gap between frames: 3022ms starting at t=1572ms
[warm2] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm2] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm3] t0=1798193389846 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm3] t=286ms state=TextBookLoading viewer=none loadingText=1
[warm3] t=511ms state=Loaded awaiting=false linksByLine=0 pageShape=true viewer=none loadingText=0
[warm3] t=708ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[warm3] t=854ms state=Loaded awaiting=false linksByLine=0 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm3] t=1132ms state=Loaded awaiting=false linksByLine=269 pageShape=true painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm3] t=1740ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm3] longest gap between frames: 2830ms starting at t=1740ms
[warm3] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm3] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm3] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
finished
```

## after log
```
phase=after portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false
shulchan aruch candidates: [שולחן ערוך, הקדמה, שולחן ערוך, אורח חיים, שולחן ערוך, יורה דעה, שולחן ערוך, אבן העזר, שולחן ערוך, חושן משפט, שולחן ערוך הרב]
book="שולחן ערוך, אורח חיים" cats=null
view kind remembered: ReaderViewKind.columns columnsOf=true
before open navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] t0=1798193509709 openBook(index 250, ignoreHistory=true) tab.commentators=null
[cold] t=536ms state=TextBookLoading viewer=none loadingText=1
[cold] t=1206ms state=Loaded awaiting=true linksByLine=0 pageShape=true viewer=none loadingText=0
[cold] t=2283ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=2857ms state=Loaded awaiting=true linksByLine=269 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=8961ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[cold] longest gap between frames: 5435ms starting at t=3526ms
[cold] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[cold] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm] t0=1798193524412 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm] t=307ms state=TextBookLoading viewer=none loadingText=1
[warm] t=690ms state=Loaded awaiting=true linksByLine=0 pageShape=true viewer=none loadingText=0
[warm] t=897ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1038ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1404ms state=Loaded awaiting=true linksByLine=269 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1999ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm] longest gap between frames: 3663ms starting at t=1999ms
[warm] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm2] t0=1798193538527 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm2] t=236ms state=TextBookLoading viewer=none loadingText=1
[warm2] t=494ms state=Loaded awaiting=true linksByLine=0 pageShape=true viewer=none loadingText=0
[warm2] t=723ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=859ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=1216ms state=Loaded awaiting=true linksByLine=269 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=1721ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm2] longest gap between frames: 2996ms starting at t=1721ms
[warm2] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm2] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm3] t0=1798193552493 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm3] t=279ms state=TextBookLoading viewer=none loadingText=1
[warm3] t=454ms state=Loaded awaiting=true linksByLine=0 pageShape=true viewer=none loadingText=0
[warm3] t=596ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=7 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[warm3] t=820ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm3] t=906ms state=Loaded awaiting=true linksByLine=0 pageShape=true painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm3] t=1031ms state=Loaded awaiting=true linksByLine=269 pageShape=true painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm3] t=1891ms state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=0
[warm3] longest gap between frames: 2896ms starting at t=1891ms
[warm3] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm3] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm3] final state=Loaded awaiting=false linksByLine=268 pageShape=true painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"]
finished
```

## burst.log / watch.log
```
10:08:26.182 watching /root/w/shots_before
10:09:06.500 burst cold start wid=8388611
10:09:17.463 burst cold stop frames=93
10:09:20.970 burst warm start wid=8388611
10:09:31.775 burst warm stop frames=87
10:09:35.088 burst warm2 start wid=8388611
10:09:45.898 burst warm2 stop frames=86
10:09:49.250 burst warm3 start wid=8388611
10:10:00.227 burst warm3 stop frames=87
10:10:03.615 finished
10:11:08.350 watching /root/w/shots_after
10:11:49.213 burst cold start wid=8388611
10:12:00.541 burst cold stop frames=96
10:12:03.868 burst warm start wid=8388611
10:12:14.790 burst warm stop frames=88
10:12:17.993 burst warm2 start wid=8388611
10:12:28.734 burst warm2 stop frames=86
10:12:31.982 burst warm3 start wid=8388611
10:12:42.706 burst warm3 stop frames=86
10:12:45.899 finished
```

## Files (qa-shots/8176-real @ 21f6050af612a85b9416c21b5e91ccdd806eb88c)
```
png/after_cold_t4.9s.png 1280x1000
png/after_cold_t9.7s.png 1280x1000
png/after_warm_t2.9s.png 1280x1000
png/after_warm_t8.0s.png 1280x1000
png/before_cold_t4.9s.png 1280x1000
png/before_cold_t9.6s.png 1280x1000
png/before_warm_t3.0s.png 1280x1000
png/before_warm_t8.0s.png 1280x1000
png/cold_t5.0s_before_after.png 2568x1000
png/cold_t9.7s_before_after.png 2568x1000
png/warm_t3.0s_before_after.png 2568x1000
png/warm_t8.0s_before_after.png 2568x1000
png/after_cold_opening.gif 45 frames 640x500
png/after_warm_opening.gif 71 frames 640x500
png/before_cold_opening.gif 45 frames 640x500
png/before_warm_opening.gif 71 frames 640x500
```
*_before_after.png = before | 8 px grey | after, full windows. GIFs: 50% scale, label = phase + ms since open, real inter-frame delays.

## Test file (local only, integration_test/shots_8176_test.dart)
```dart
// Local-only helper for the #8176 screenshots (never committed).
// Real Otzaria Linux app: open שולחן ערוך אורח חיים in page-shape view and grab a
// burst of window frames (burst.sh, xwd) while it opens; the test logs, with the
// same epoch-ms clock, what the main text shows at each moment.
// Run: flutter test integration_test/shots_8176_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/utils/view_mode_preferences.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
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
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 50));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = [
    for (final e in find.byType(RichText).evaluate())
      if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  _note(
    '$label navRail he=$he en=$en indexingTexts=$busy '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

final _mainViewer = find.byWidgetPredicate(
  (w) => w is SimpleTextViewer && w.isMainText,
);

/// What the main page-shape text shows right now: whether it is painted
/// (no Visibility(visible:false) above it), and the first visible paragraphs
/// (top y inside the viewer, text length, head of the text).
String _mainText() {
  final viewers = _mainViewer.evaluate().toList();
  if (viewers.isEmpty) return 'viewer=none';
  final v = viewers.first;
  var painted = true;
  v.visitAncestorElements((a) {
    final w = a.widget;
    if (w is Visibility && !w.visible) painted = false;
    return true;
  });
  final viewerBox = v.renderObject;
  if (viewerBox is! RenderBox || !viewerBox.attached || !viewerBox.hasSize) {
    return 'painted=$painted viewer=unlaid';
  }
  final top0 = viewerBox.localToGlobal(Offset.zero).dy;
  final viewerH = viewerBox.size.height;
  final items = <({double top, int len, String head})>[];
  void walk(RenderObject r) {
    if (r is RenderParagraph && r.attached && r.hasSize) {
      final y = r.localToGlobal(Offset.zero).dy - top0;
      final plain = r.text.toPlainText();
      if (y >= 0 && y < viewerH && plain.trim().length >= 20) {
        items.add((top: y, len: plain.length, head: plain.trim().substring(0, 12)));
      }
      return;
    }
    r.visitChildren(walk);
  }
  walk(viewerBox);
  items.sort((a, b) => a.top.compareTo(b.top));
  final paras = [
    for (final i in items.take(3)) 'y${i.top.round()} len${i.len} "${i.head}"',
  ];
  return 'painted=$painted n=${items.length} paras=[${paras.join(' | ')}]';
}

String _state(TextBookTab tab) {
  final s = tab.bloc.state;
  if (s is! TextBookLoaded) return 'state=${s.runtimeType}';
  return 'state=Loaded awaiting=${s.awaitingInitialLinks} '
      'linksByLine=${s.linksByLine.length} pageShape=${s.showPageShapeView}';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape opens once with markers (#8176) $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final root = await AppPaths.getDataRootPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase portable=${AppPaths.isPortable} root=$root lib=$libPath');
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
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 1000));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note(
      'shulchan aruch candidates: '
      '${books.where((b) => b.title.startsWith('שולחן ערוך')).map((b) => b.title).take(12).toList()}',
    );
    final book = books.firstWhere(
      (b) => b.title == 'שולחן ערוך, אורח חיים' || b.title == 'שולחן ערוך אורח חיים',
      orElse: () => _abort('book not found', 4),
    );
    _note('book="${book.title}" cats=${book.heCategories}');
    ViewModePreferences.rememberKind(book, ReaderViewKind.columns);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('view kind remembered: ${ViewModePreferences.kindOf(book)} columnsOf=${ViewModePreferences.columnsOf(book)}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 1));
    _uiCheck('before open');

    Future<void> burst(String name) async {
      File('$_dir/burst_start_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/burst_on_$name.txt').existsSync(),
        timeout: const Duration(seconds: 30),
      );
      await _pumpFor(tester, const Duration(milliseconds: 400));
      final t0 = DateTime.now().millisecondsSinceEpoch;
      // The app's own open path (library click): page-shape view remembered for
      // the book, default commentators (cold: no history; warm: history of cold).
      openBook(ctx, book, 250, '', explicitIndex: true, ignoreHistory: name == 'cold');
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await tester.pump();
      final tab = tabs.state.tabs.whereType<TextBookTab>().last;
      _note('[$name] t0=$t0 openBook(index 250, ignoreHistory=${name == 'cold'}) '
          'tab.commentators=${tab.commentators}');
      String last = '';
      final end = DateTime.now().add(const Duration(seconds: 10));
      var prev = DateTime.now().millisecondsSinceEpoch;
      var maxGap = 0;
      var maxGapAt = 0;
      while (DateTime.now().isBefore(end)) {
        await tester.pump(const Duration(milliseconds: 16));
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now - prev > maxGap) {
          maxGap = now - prev;
          maxGapAt = prev - t0;
        }
        prev = now;
        final line = '${_state(tab)} ${_mainText()} '
            'loadingText=${find.text('טוען את הספר').evaluate().length}';
        if (line != last) {
          _note('[$name] t=${now - t0}ms epoch=$now $line');
          last = line;
        }
      }
      _note('[$name] longest gap between frames: ${maxGap}ms starting at t=${maxGapAt}ms');
      File('$_dir/burst_stop_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/burst_done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 30),
      );
      final panels = <String>{
        for (final e in find.byType(Text).evaluate())
          if (RegExp('מגן אברהם|משנה ברורה|ט"ז|באר היטב|מגן|טורי זהב')
                  .hasMatch((e.widget as Text).data ?? '') &&
              ((e.widget as Text).data ?? '').length < 40)
            (e.widget as Text).data!,
      };
      _note('[$name] commentator texts on screen: $panels');
      _uiCheck('[$name] after burst');
      _note('[$name] final ${_state(tab)} ${_mainText()}');
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    await burst('cold');
    await burst('warm');
    await burst('warm2');
    await burst('warm3');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```

## burst.sh
```bash
#!/usr/bin/env bash
# Usage: burst.sh <SHOTS_DIR> <OUT_DIR> <prefix>
# Test writes burst_start_<name>.txt -> we ack burst_on_<name>.txt and grab the window with xwd as fast as possible
# (file name = epoch ms) until burst_stop_<name>.txt, then write burst_done_<name>.txt. Exit on finished.txt.
set -u
D=$1; O=$2; P=$3
mkdir -p "$D" "$O"
log() { echo "$(date -u +%H:%M:%S.%3N) $*" >> "$D/burst.log"; }
log "watching $D"
while [ ! -f "$D/finished.txt" ]; do
  for r in "$D"/burst_start_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename "$r" .txt); n=${n#burst_start_}
    [ -f "$D/burst_done_$n.txt" ] && continue
    wid=$(xdotool search --onlyvisible --classname otzaria 2>/dev/null | tail -1)
    [ -n "$wid" ] || wid=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
    mkdir -p "$O/raw_${P}_$n"
    : > "$D/burst_on_$n.txt"
    log "burst $n start wid=$wid"
    c=0
    while [ ! -f "$D/burst_stop_$n.txt" ]; do
      t=$(date +%s%3N)
      xwd -silent -id "$wid" > "$O/raw_${P}_$n/$t.xwd" 2>>"$D/burst.log"
      c=$((c+1)); sleep 0.1
    done
    log "burst $n stop frames=$c"
    : > "$D/burst_done_$n.txt"
  done
  sleep 0.05
done
log "finished"
```

## mk.py / ocr.py
```python
import os,re,subprocess,glob
W='/root/w'; O=W+'/png'
def t0(phase,name):
    for l in open(f'{W}/keep/{phase}_log.txt'):
        m=re.match(rf'\[{name}\] t0=(\d+)',l)
        if m: return int(m.group(1))
def frames(phase,name):
    z=t0(phase,name)
    fs=sorted(glob.glob(f'{W}/out/raw_{phase}_{name}/*.xwd'))
    return [(int(os.path.basename(f)[:-4])-z,f) for f in fs]
def at(phase,name,t):
    best=None
    for ft,f in frames(phase,name):
        if ft<=t: best=(ft,f)
    return best
def conv(src,dst,label=None,scale=None):
    cmd=['convert',src]
    if scale: cmd+=['-resize',scale]
    if label:
        cmd+=['-gravity','NorthWest','-fill','#ffffff','-undercolor','#c62828' if label.startswith('BEFORE') else '#2e7d32','-pointsize','22' if not scale else '16','-annotate','+8+6',label]
    cmd.append(dst); subprocess.check_call(cmd)
stills={}
for phase in ['before','after']:
    for name,ts in [('warm',[3000,8000]),('cold',[5000,9700])]:
        for t in ts:
            ft,f=at(phase,name,t)
            dst=f'{O}/{phase}_{name}_t{ft/1000:.1f}s.png'
            conv(f,dst)
            stills[(phase,name,t)]=dst
            print('still',os.path.basename(dst),'frame t=%dms'%ft)
    # GIFs
    for name,tmax,step in [('warm',8000,1),('cold',10000,2)]:
        fr=[x for x in frames(phase,name) if x[0]<=tmax][::step]
        tmp=[]
        for i,(ft,f) in enumerate(fr):
            d=f'/root/w/gif_{phase}_{name}_{i:03d}.png'
            conv(f,d,label=f'{"BEFORE (dev)" if phase=="before" else "AFTER (fix)"}  t={ft/1000:.1f}s',scale='50%')
            tmp.append(d)
        delays=[]
        cmd=['convert','-loop','0']
        for i,d in enumerate(tmp):
            nxt=fr[i+1][0] if i+1<len(fr) else fr[i][0]+1500
            cmd+=['-delay',str(max(4,round((nxt-fr[i][0])/10))),d]
        out=f'{O}/{phase}_{name}_opening.gif'
        cmd+=['-layers','Optimize',out]; subprocess.check_call(cmd)
        for d in tmp: os.remove(d)
        print('gif',os.path.basename(out),len(fr),'frames')
# side by side
for name,ts in [('warm',[3000,8000]),('cold',[5000,9700])]:
    for t in ts:
        b=stills[('before',name,t)]; a=stills[('after',name,t)]
        out=f'{O}/{name}_t{t/1000:.1f}s_before_after.png'
        subprocess.check_call(['convert',b,'-size','8x1000','xc:#888888',a,'+append',out])
        print('sbs',os.path.basename(out))

import sys,subprocess,re
exec(open('/root/w/mk.py').read().split('stills={}')[0])
def ae(a,b):
    r=subprocess.run(['compare','-metric','AE','-fuzz','5%',a,b,'null:'],capture_output=True,text=True)
    return int(float(r.stderr.split()[0]))
for phase in ['before','after']:
  for name in sys.argv[1:]:
    fr=frames(phase,name); prev=None; print(f'== {phase} {name}')
    for ft,f in fr:
        if prev and ae(prev,f)==0: continue
        prev=f
        subprocess.run(['convert',f,'/root/w/tmp_ocr.png'])
        txt=subprocess.run(['tesseract','/root/w/tmp_ocr.png','-','-l','heb'],capture_output=True,text=True).stdout.replace('\n',' ')
        m=re.findall(r'\(ב\)[^()]{0,14}',txt)
        load='טוען' in txt
        print(f't={ft}ms main="{m[0] if m else "-"}" loaderText={load} chars={len(txt.strip())}')
```
