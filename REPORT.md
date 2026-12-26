DONE

re8253 (#8176 v3) real-app captures. Ubuntu 24.04.5 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22); clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib. Debug build.
BEFORE: 29ee380c6e66acea845dcf819a0bd784d4274ceb (upstream/dev). AFTER: 4481e1f03c local = cherry-pick of cddd1fdb21 000ec62802 e74bf35cb5 (fix/page-shape-initial-links-8176-v3) onto 29ee380c6, clean (tree identical to e74bf35cb).
Library v41-20261126162443: DB + search index (all part and archive sha256 verified). Window 1280x1000, DPR 1, light theme, NotoSansHebrew-Regular, LANG=he_IL.UTF-8, nav rail Hebrew, no indexing toast, no dialogs/snackbars.
Harness: shots_8176_test.dart from prbody/8176-shots, plus: the book's page-shape config is reset at start and end; after warm2 a book config is saved with 'באר היטב אורח חיים' in the left column (not in activeCommentators) and two more opens are captured (column, column2). One run per phase, no discarded runs.
Captures: qa-shots/re8253-real @ baa9ba2ca0b0f471ce47aa9fa75fd3ec8f8d45ff.

## Findings
- (1) confirmed: before shows main text without markers, then rebuilds; after shows the loader, then text once with markers (bloc log: painted=false until awaiting=false; OCR shows no unmarked text in after).
- (2) final state: column AE=246 px, cold AE=898 px (near identical). warm AE=88951 px: same text and markers, but in before the main text sits 27 px lower (first paragraph y59 vs y32).
- (3) confirmed in the bloc: column-only commentator; after reveals at 1840/1973 ms already with its markers (len258), before renders 3 times (len216 -> len242 -> len258 at 4835 ms).
- ON SCREEN: a 2.8-3.8 s UI freeze (5.6-5.7 s cold) starts right when links arrive, in both phases. In after the reveal frame lands at the start of the freeze, so on screen the loader stays until 5.6 s (warm) / 4.8 s (column) / 9.5 s (cold); before showed unmarked text from 1.0 / 0.7 / 2.4 s. Final picture arrives at the same time in both.

## OCR timeline
```
== before warm
t=-172ms main="-" loaderText=False chars=508
t=-46ms main="-" loaderText=False chars=480
t=348ms main="-" loaderText=True chars=29
t=481ms main="-" loaderText=True chars=29
t=619ms main="-" loaderText=True chars=32
t=900ms main="-" loaderText=False chars=14
t=1044ms main="(ב) אסור להניח תפ" loaderText=False chars=892
t=1319ms main="(ב) אסור להניח תפ" loaderText=False chars=895
t=1596ms main="(ב) אסור להניח תפ" loaderText=False chars=912
t=1733ms main="(ב) אסור להניח תפ" loaderText=False chars=912
t=2027ms main="(ב) : אסור להניח " loaderText=False chars=1020
t=5799ms main="(ב) : אסור להניח " loaderText=False chars=971
t=6188ms main="(ב) : אסור להניח " loaderText=False chars=971
t=6938ms main="(ב) : אסור להניח " loaderText=False chars=2128
t=7308ms main="(ב) : אסור להניח " loaderText=False chars=2128
t=7568ms main="(ב) : אסור להניח " loaderText=False chars=2128
t=7842ms main="(ב) : אסור להניח " loaderText=False chars=2128
== before column
t=-244ms main="-" loaderText=False chars=480
t=-9ms main="-" loaderText=False chars=508
t=238ms main="-" loaderText=True chars=29
t=357ms main="-" loaderText=True chars=29
t=489ms main="-" loaderText=True chars=33
t=745ms main="(ב) אסור להניח תפ" loaderText=False chars=985
t=888ms main="(ב) אסור להניח תפ" loaderText=False chars=895
t=1013ms main="(ב) אסור להניח תפ" loaderText=False chars=895
t=1148ms main="(ב) אסור להניח תפ" loaderText=False chars=898
t=1281ms main="(ב) אסור להניח תפ" loaderText=False chars=919
t=1577ms main="-" loaderText=False chars=976
t=4861ms main="-" loaderText=False chars=1345
t=5257ms main="-" loaderText=False chars=1484
t=5394ms main="-" loaderText=False chars=1491
t=5894ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
t=6037ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
t=6705ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
t=6840ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
== before cold
t=-253ms main="-" loaderText=False chars=131
t=573ms main="-" loaderText=True chars=29
t=712ms main="-" loaderText=True chars=29
t=974ms main="-" loaderText=True chars=29
t=1095ms main="-" loaderText=True chars=29
t=1350ms main="-" loaderText=False chars=14
t=2414ms main="(ב) אסור להניח תפ" loaderText=False chars=892
t=2665ms main="(ב) אסור להניח תפ" loaderText=False chars=881
t=3036ms main="(ב) אסור להניח תפ" loaderText=False chars=889
t=3159ms main="(ב) אסור להניח תפ" loaderText=False chars=885
t=3435ms main="(ב) אסור להניח תפ" loaderText=False chars=889
t=3692ms main="(ב) אסור להניח תפ" loaderText=False chars=926
== after warm
t=-234ms main="-" loaderText=False chars=480
t=421ms main="-" loaderText=True chars=29
t=548ms main="-" loaderText=True chars=29
t=675ms main="-" loaderText=True chars=29
t=798ms main="-" loaderText=False chars=14
t=920ms main="-" loaderText=True chars=215
t=1058ms main="-" loaderText=True chars=228
t=1187ms main="-" loaderText=True chars=192
t=1454ms main="-" loaderText=True chars=192
t=1708ms main="-" loaderText=True chars=262
t=1964ms main="-" loaderText=True chars=244
t=5603ms main="(ב) : אסור להניח " loaderText=False chars=1271
t=5845ms main="(ב) : אסור להניח " loaderText=False chars=1271
t=6443ms main="(ב) : אסור להניח " loaderText=False chars=1843
t=6591ms main="(ב) : אסור להניח " loaderText=False chars=2014
t=6856ms main="(ב) : אסור להניח " loaderText=False chars=2014
t=7291ms main="(ב) : אסור להניח " loaderText=False chars=2014
t=7566ms main="(ב) : אסור להניח " loaderText=False chars=2014
== after column
t=-237ms main="-" loaderText=False chars=480
t=299ms main="-" loaderText=True chars=29
t=430ms main="-" loaderText=True chars=29
t=555ms main="-" loaderText=True chars=33
t=846ms main="-" loaderText=True chars=206
t=991ms main="-" loaderText=True chars=236
t=1122ms main="-" loaderText=True chars=200
t=1263ms main="-" loaderText=True chars=265
t=1387ms main="-" loaderText=True chars=265
t=1534ms main="-" loaderText=True chars=260
t=1678ms main="-" loaderText=True chars=246
t=1957ms main="-" loaderText=True chars=265
t=4821ms main="-" loaderText=False chars=1015
t=5580ms main="-" loaderText=False chars=1012
t=5703ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=1665
t=5961ms main="-" loaderText=False chars=1817
t=6095ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2186
t=6238ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
t=6514ms main="(ב) ב"י לדעת סמ"ק" loaderText=False chars=2193
== after cold
t=-250ms main="-" loaderText=False chars=131
t=341ms main="-" loaderText=True chars=29
t=599ms main="-" loaderText=True chars=33
t=726ms main="-" loaderText=True chars=29
t=860ms main="-" loaderText=True chars=29
t=1228ms main="-" loaderText=False chars=14
t=1941ms main="-" loaderText=True chars=215
t=2422ms main="-" loaderText=True chars=192
t=2548ms main="-" loaderText=True chars=228
t=2799ms main="-" loaderText=True chars=214
t=3077ms main="-" loaderText=True chars=192
t=3211ms main="-" loaderText=True chars=192
t=3480ms main="-" loaderText=True chars=192
t=3748ms main="(ב) ירושלמי  שולח" loaderText=True chars=675
```

## before log
```
phase=before portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false
shulchan aruch candidates: [שולחן ערוך, הקדמה, שולחן ערוך, אורח חיים, שולחן ערוך, יורה דעה, שולחן ערוך, אבן העזר, שולחן ערוך, חושן משפט, שולחן ערוך הרב]
book="שולחן ערוך, אורח חיים" cats=null
book page-shape config reset: null
view kind remembered: ReaderViewKind.columns columnsOf=true
before open navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] t0=1798326399970 openBook(index 250, ignoreHistory=true) tab.commentators=null
[cold] t=500ms epoch=1798326400470 state=TextBookLoading viewer=none loadingText=1
[cold] t=1238ms epoch=1798326401208 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[cold] t=1943ms epoch=1798326401913 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=2282ms epoch=1798326402252 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=2394ms epoch=1798326402364 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=2832ms epoch=1798326402802 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=3293ms epoch=1798326403263 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=0
[cold] t=9232ms epoch=1798326409202 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=0
[cold] longest gap between frames: 5605ms starting at t=3627ms
[cold] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[cold] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[cold] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[cold] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] final state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"]
[warm] t0=1798326414855 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm] t=226ms epoch=1798326415081 state=TextBookLoading viewer=none loadingText=1
[warm] t=477ms epoch=1798326415332 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[warm] t=717ms epoch=1798326415572 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=885ms epoch=1798326415740 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=1149ms epoch=1798326416004 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=1508ms epoch=1798326416363 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm] t=1724ms epoch=1798326416579 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm] longest gap between frames: 3849ms starting at t=1874ms
[warm] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[warm] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[warm] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm] final state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
[warm2] t0=1798326428788 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm2] t=241ms epoch=1798326429029 state=TextBookLoading viewer=none loadingText=1
[warm2] t=465ms epoch=1798326429253 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[warm2] t=644ms epoch=1798326429432 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=803ms epoch=1798326429591 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=1015ms epoch=1798326429803 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=1158ms epoch=1798326429946 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[warm2] t=1424ms epoch=1798326430212 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[warm2] longest gap between frames: 3260ms starting at t=1755ms
[warm2] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm2] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[warm2] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[warm2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm2] final state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len246 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"]
json defaults commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: מגן אברהם, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
column config saved: {right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} columnOnly="באר היטב אורח חיים" inActive=false
[column] t0=1798326444038 openBook(index 250, ignoreHistory=false) tab.commentators=null
[column] t=165ms epoch=1798326444203 state=TextBookLoading viewer=none loadingText=1
[column] t=417ms epoch=1798326444455 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[column] t=604ms epoch=1798326444642 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[column] t=854ms epoch=1798326444892 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[column] t=978ms epoch=1798326445016 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[column] t=1090ms epoch=1798326445128 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[column] t=1406ms epoch=1798326445444 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len242 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[column] t=4835ms epoch=1798326448873 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"] loadingText=0
[column] longest gap between frames: 3291ms starting at t=1544ms
[column] commentator texts on screen: {באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים}
[column] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[column] saved page-shape config key=page_shape_book_שולחן ערוך, אורח חיים commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
[column] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[column] final state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"]
[column2] t0=1798326458204 openBook(index 250, ignoreHistory=false) tab.commentators=null
[column2] t=227ms epoch=1798326458431 state=TextBookLoading viewer=none loadingText=1
[column2] t=561ms epoch=1798326458765 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[column2] t=784ms epoch=1798326458988 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=0
[column2] t=909ms epoch=1798326459113 state=Loaded awaiting=false linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[column2] t=1165ms epoch=1798326459369 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=0
[column2] t=1614ms epoch=1798326459818 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len242 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=0
[column2] t=1833ms epoch=1798326460037 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"] loadingText=0
[column2] longest gap between frames: 2837ms starting at t=2085ms
[column2] commentator texts on screen: {באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים}
[column2] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[column2] saved page-shape config key=page_shape_book_שולחן ערוך, אורח חיים commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
[column2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[column2] final state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"]
finished
```

## after log
```
phase=after portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false
shulchan aruch candidates: [שולחן ערוך, הקדמה, שולחן ערוך, אורח חיים, שולחן ערוך, יורה דעה, שולחן ערוך, אבן העזר, שולחן ערוך, חושן משפט, שולחן ערוך הרב]
book="שולחן ערוך, אורח חיים" cats=null
book page-shape config reset: null
view kind remembered: ReaderViewKind.columns columnsOf=true
before open navRail he={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] t0=1798326614788 openBook(index 250, ignoreHistory=true) tab.commentators=null
[cold] t=439ms epoch=1798326615227 state=TextBookLoading viewer=none loadingText=1
[cold] t=1046ms epoch=1798326615834 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[cold] t=1854ms epoch=1798326616642 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=2245ms epoch=1798326617033 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=2337ms epoch=1798326617125 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=2903ms epoch=1798326617691 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=3355ms epoch=1798326618143 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[cold] t=9466ms epoch=1798326624254 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=0
[cold] longest gap between frames: 5703ms starting at t=3763ms
[cold] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[cold] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[cold] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[cold] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[cold] final state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"]
[warm] t0=1798326630156 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm] t=345ms epoch=1798326630501 state=TextBookLoading viewer=none loadingText=1
[warm] t=564ms epoch=1798326630720 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[warm] t=739ms epoch=1798326630895 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=894ms epoch=1798326631050 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=986ms epoch=1798326631142 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1129ms epoch=1798326631285 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1473ms epoch=1798326631629 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm] t=1871ms epoch=1798326632027 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=0
[warm] longest gap between frames: 3632ms starting at t=1871ms
[warm] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[warm] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[warm] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm] final state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"]
[warm2] t0=1798326644390 openBook(index 250, ignoreHistory=false) tab.commentators=null
[warm2] t=256ms epoch=1798326644646 state=TextBookLoading viewer=none loadingText=1
[warm2] t=456ms epoch=1798326644846 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[warm2] t=636ms epoch=1798326645026 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=796ms epoch=1798326645186 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=868ms epoch=1798326645258 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=1011ms epoch=1798326645401 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=1151ms epoch=1798326645541 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[warm2] t=1540ms epoch=1798326645930 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=0
[warm2] longest gap between frames: 3496ms starting at t=1540ms
[warm2] commentator texts on screen: {מגן אברהם, טורי זהב על שולחן ערוך אורח חיים}
[warm2] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[warm2] saved page-shape config key=null commentators=null visibility={left: true, right: true, bottom: true, bottomRight: true}
[warm2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[warm2] final state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len246 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"]
json defaults commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: מגן אברהם, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
column config saved: {right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} columnOnly="באר היטב אורח חיים" inActive=false
[column] t0=1798326659472 openBook(index 250, ignoreHistory=false) tab.commentators=null
[column] t=225ms epoch=1798326659697 state=TextBookLoading viewer=none loadingText=1
[column] t=476ms epoch=1798326659948 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[column] t=693ms epoch=1798326660165 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y150 len112 "(ג) היה רוצה" | y230 len177 "(ד) היה בא ב"] loadingText=1
[column] t=814ms epoch=1798326660286 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[column] t=1071ms epoch=1798326660543 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[column] t=1480ms epoch=1798326660952 state=Loaded awaiting=true linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y59 len242 "(ב) ג אסור ל" | y215 len122 "(ג) ו היה רו" | y295 len187 "(ד) ז היה בא"] loadingText=1
[column] t=1840ms epoch=1798326661312 state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"] loadingText=0
[column] longest gap between frames: 2843ms starting at t=1840ms
[column] commentator texts on screen: {באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים}
[column] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[column] saved page-shape config key=page_shape_book_שולחן ערוך, אורח חיים commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
[column] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[column] final state=Loaded awaiting=false linksByLine=267 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y59 len258 "(ב) ג אסור ל" | y215 len126 "(ג) ו היה רו" | y295 len191 "(ד) ז היה בא"]
[column2] t0=1798326673557 openBook(index 250, ignoreHistory=false) tab.commentators=null
[column2] t=329ms epoch=1798326673886 state=TextBookLoading viewer=none loadingText=1
[column2] t=594ms epoch=1798326674151 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 viewer=none loadingText=0
[column2] t=874ms epoch=1798326674431 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y59 len216 "(ב) אסור להנ" | y215 len112 "(ג) היה רוצה" | y295 len177 "(ד) היה בא ב"] loadingText=1
[column2] t=970ms epoch=1798326674527 state=Loaded awaiting=true linksByLine=0 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[column2] t=1242ms epoch=1798326674799 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=false active=0 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[column2] t=1416ms epoch=1798326674973 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y32 len216 "(ב) אסור להנ" | y188 len112 "(ג) היה רוצה" | y268 len177 "(ד) היה בא ב"] loadingText=1
[column2] t=1654ms epoch=1798326675211 state=Loaded awaiting=true linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=false n=6 paras=[y32 len242 "(ב) ג אסור ל" | y188 len122 "(ג) ו היה רו" | y268 len187 "(ד) ז היה בא"] loadingText=1
[column2] t=1973ms epoch=1798326675530 state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len258 "(ב) ג אסור ל" | y188 len126 "(ג) ו היה רו" | y268 len191 "(ד) ז היה בא"] loadingText=0
[column2] longest gap between frames: 3052ms starting at t=1973ms
[column2] commentator texts on screen: {באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים}
[column2] activeCommentators=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
[column2] saved page-shape config key=page_shape_book_שולחן ערוך, אורח חיים commentators={right: טורי זהב על שולחן ערוך אורח חיים, left: באר היטב אורח חיים, bottom: באר הגולה על שולחן ערוך אורח חיים, bottomRight: null} visibility={left: true, right: true, bottom: true, bottomRight: true}
[column2] after burst navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} indexingTexts=[] snackbars=0 dialogs=0
[column2] final state=Loaded awaiting=false linksByLine=268 pageShape=true commentatorsLoaded=true active=3 painted=true n=6 paras=[y32 len258 "(ב) ג אסור ל" | y188 len126 "(ג) ו היה רו" | y268 len191 "(ד) ז היה בא"]
finished
```

## burst.log
```
23:04:55.809 watching /work/w/shots_before
23:06:39.469 burst cold start wid=8388611
23:06:51.060 burst cold stop frames=96
23:06:54.398 burst warm start wid=8388611
23:07:05.091 burst warm stop frames=84
23:07:08.236 burst warm2 start wid=8388611
23:07:19.063 burst warm2 stop frames=85
23:07:23.523 burst column start wid=8388611
23:07:34.303 burst column stop frames=83
23:07:37.654 burst column2 start wid=8388611
23:07:48.506 burst column2 stop frames=85
23:07:51.734 finished
23:08:32.500 watching /work/w/shots_after
23:10:14.288 burst cold start wid=8388611
23:10:26.295 burst cold stop frames=99
23:10:29.655 burst warm start wid=8388611
23:10:40.563 burst warm stop frames=86
23:10:43.852 burst warm2 start wid=8388611
23:10:54.615 burst warm2 stop frames=85
23:10:58.942 burst column start wid=8388611
23:11:09.725 burst column stop frames=83
23:11:13.001 burst column2 start wid=8388611
23:11:23.955 burst column2 stop frames=84
23:11:27.226 finished
```

## Files
```
after_cold_opening.gif 640x500
after_cold_t10.0s.png 1280x1000
after_cold_t5.0s.png 1280x1000
after_column_opening.gif 640x500
after_column_t1.5s.png 1280x1000
after_column_t3.0s.png 1280x1000
after_column_t8.0s.png 1280x1000
after_warm_opening.gif 640x500
after_warm_t1.5s.png 1280x1000
after_warm_t8.0s.png 1280x1000
before_cold_opening.gif 640x500
before_cold_t10.0s.png 1280x1000
before_cold_t5.0s.png 1280x1000
before_column_opening.gif 640x500
before_column_t1.5s.png 1280x1000
before_column_t3.0s.png 1280x1000
before_column_t8.0s.png 1280x1000
before_warm_opening.gif 640x500
before_warm_t1.5s.png 1280x1000
before_warm_t8.0s.png 1280x1000
cold_t10.0s_before_after.png 2568x1000
cold_t5.0s_before_after.png 2568x1000
column_t1.5s_before_after.png 2568x1000
column_t3.0s_before_after.png 2568x1000
column_t8.0s_before_after.png 2568x1000
warm_t1.5s_before_after.png 2568x1000
warm_t8.0s_before_after.png 2568x1000
```

## Test file (local only, integration_test/shots_re8253_test.dart)
```dart
// Local-only helper for the re8253 (#8176 v3) screenshots (never committed).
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
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_default_commentators.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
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
      'linksByLine=${s.linksByLine.length} pageShape=${s.showPageShapeView} '
      'commentatorsLoaded=${s.commentatorsLoaded} active=${s.activeCommentators.length}';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape opens once with markers (re8253) $_phase', timeout: Timeout.none, (tester) async {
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
    await PageShapeSettingsManager.resetBookCommentatorConfig(book.title);
    _note('book page-shape config reset: ${PageShapeSettingsManager.loadConfiguration(book.title, heCategories: book.heCategories)}');
    ViewModePreferences.rememberKind(book, ReaderViewKind.columns);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('view kind remembered: ${ViewModePreferences.kindOf(book)} columnsOf=${ViewModePreferences.columnsOf(book)}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 1));
    _uiCheck('before open');

    var lastAvailable = <String>[];
    var lastActive = <String>[];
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
          if (RegExp('מגן אברהם|משנה ברורה|ט"ז|באר היטב|מגן|טורי זהב|ביאור הלכה')
                  .hasMatch((e.widget as Text).data ?? '') &&
              ((e.widget as Text).data ?? '').length < 40)
            (e.widget as Text).data!,
      };
      _note('[$name] commentator texts on screen: $panels');
      final fs = tab.bloc.state;
      if (fs is TextBookLoaded) {
        _note('[$name] activeCommentators=${fs.activeCommentators}');
        lastAvailable = fs.availableCommentators;
        lastActive = fs.activeCommentators;
        final cfg = PageShapeSettingsManager.loadReaderConfiguration(book.title, heCategories: book.heCategories);
        _note('[$name] saved page-shape config key=${cfg.key} commentators=${cfg.commentators} visibility=${cfg.visibility}');
      }
      _uiCheck('[$name] after burst');
      _note('[$name] final ${_state(tab)} ${_mainText()}');
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    await burst('cold');
    await burst('warm');
    await burst('warm2');
    // State (3): a page-shape configuration whose left column holds a
    // commentator that is NOT in the active list.
    final defaults = await PageShapeDefaultCommentators.getPageShapeDefaults(
      book,
      availableCommentators: lastAvailable,
    );
    _note('json defaults commentators=${defaults.commentators} visibility=${defaults.visibility}');
    final columnOnly = lastAvailable.firstWhere(
      (c) => c.startsWith('באר היטב') && !lastActive.contains(c),
      orElse: () => lastAvailable.firstWhere(
        (c) => c.startsWith('משנה ברורה') && !lastActive.contains(c),
        orElse: () => _abort('no column-only candidate in $lastAvailable', 5),
      ),
    );
    final cfg = Map<String, String?>.of(defaults.commentators)..['left'] = columnOnly;
    await PageShapeSettingsManager.saveConfiguration(book.title, cfg);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('column config saved: $cfg columnOnly="$columnOnly" inActive=${lastActive.contains(columnOnly)}');
    await burst('column');
    await burst('column2');
    await PageShapeSettingsManager.resetBookCommentatorConfig(book.title);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```

## burst.sh / mk.py / ocr.py
```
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
import os,re,subprocess,glob
W='/work/w'; O=W+'/png'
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
        cmd+=['-gravity','NorthWest','-fill','#ffffff','-undercolor','#c62828' if label.startswith('BEFORE') else '#2e7d32','-pointsize','16','-annotate','+8+6',label]
    cmd.append(dst); subprocess.check_call(cmd)
PLAN={'warm':([1500,8000],8000,1),'column':([1500,3000,8000],8000,1),'cold':([5000,10000],10500,2)}
if __name__=='__main__':
  stills={}
  for phase in ['before','after']:
    for name,(ts,tmax,step) in PLAN.items():
        for t in ts:
            ft,f=at(phase,name,t)
            dst=f'{O}/{phase}_{name}_t{t/1000:.1f}s.png'
            conv(f,dst); stills[(phase,name,t)]=dst
            print('still',os.path.basename(dst),'frame t=%dms'%ft)
        fr=[x for x in frames(phase,name) if -300<=x[0]<=tmax][::step]
        tmp=[]
        for i,(ft,f) in enumerate(fr):
            d=f'{W}/gif_{phase}_{name}_{i:03d}.png'
            conv(f,d,label=f'{"BEFORE (dev)" if phase=="before" else "AFTER (fix)"}  t={ft/1000:.1f}s',scale='50%')
            tmp.append(d)
        cmd=['convert','-loop','0']
        for i,d in enumerate(tmp):
            nxt=fr[i+1][0] if i+1<len(fr) else fr[i][0]+1500
            cmd+=['-delay',str(max(4,round((nxt-fr[i][0])/10))),d]
        out=f'{O}/{phase}_{name}_opening.gif'
        cmd+=['-layers','Optimize',out]; subprocess.check_call(cmd)
        for d in tmp: os.remove(d)
        print('gif',os.path.basename(out),len(fr),'frames')
  for name,(ts,_,_) in PLAN.items():
    for t in ts:
        b=stills[('before',name,t)]; a=stills[('after',name,t)]
        out=f'{O}/{name}_t{t/1000:.1f}s_before_after.png'
        subprocess.check_call(['convert',b,'-size','8x1000','xc:#888888',a,'+append',out])
        print('sbs',os.path.basename(out))
import sys,subprocess,re
sys.path.insert(0,'/work/w')
from mk import frames
def ae(a,b):
    r=subprocess.run(['compare','-metric','AE','-fuzz','5%',a,b,'null:'],capture_output=True,text=True)
    return int(float(r.stderr.split()[0]))
for phase in ['before','after']:
  for name in sys.argv[1:]:
    fr=frames(phase,name); prev=None; print(f'== {phase} {name}')
    for ft,f in fr:
        if ft<-300 or ft>9000: continue
        if prev and ae(prev,f)==0: continue
        prev=f
        subprocess.run(['convert',f,'/work/w/tmp_ocr.png'])
        txt=subprocess.run(['tesseract','/work/w/tmp_ocr.png','-','-l','heb'],capture_output=True,text=True).stdout.replace('\n',' ')
        m=re.findall(r'\(ב\)[^()]{0,14}',txt)
        print(f't={ft}ms main="{m[0] if m else "-"}" loaderText={"טוען" in txt} chars={len(txt.strip())}')
```
