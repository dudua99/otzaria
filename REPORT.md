DONE

# Real-app screenshots for #7686 (option א) — in-book search dialog with SMART search usable — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_7686_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, window captured with ImageMagick `import -window` by shot_watch.sh). No widget-test rendering. Smart search really ran in the app (real engine, `isDebugPreview=false`), a real result was opened in its book via the result card's own open callback, and the in-book advanced search dialog was opened via the search pane's own settings button callback.

## Result (read from the widget tree, every shot)
| shot | BEFORE (dev a1ec75174) | AFTER (a1903d47a) |
|---|---|---|
| 1. smart usable, book opened from a smart result (book in-book mode = fuzzy) → in-book dialog | 4 segments [מדויק, מתקדם, מקורב, חיפוש חכם], selected **מקורב**, "מרחק חיפוש" shown | 3 segments [מדויק, מתקדם, חיפוש חכם], selected **מדויק**, no "מרחק" control |
| 2. same book, smart NOT usable (feedback consent declined → phase=consentRequired) | 3 segments [מדויק, מתקדם, מקורב], selected מקורב | identical (pixel compare AE=0) |
| 3. global dialog, history entry made in fuzzy (made while smart was not usable), reopened with smart usable | 4 segments, selected מקורב | 4 segments, selected **מקורב** (kept) — pixel compare AE=0 vs BEFORE |

Also seen (AFTER, logged, no shot): a NEW global dialog opened with smart usable shows 3 segments selected מדויק, whereas BEFORE it opened with 4 segments selected מקורב (the remembered last mode).
After closing the in-book dialog (Esc) the book's own search state stays `searchMode=fuzzy` with the same query in both phases — the initial in-book highlight from the smart result is unchanged; only the dialog/selector changes.

## Environment
```
Ubuntu 24.04.5 LTS
x86_64
4
Mem:              15           0          10           0           5          15
/dev/vda        252G   29G   41G  42% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (5 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (1 months ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 → release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2 (lunar main), libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (lunar universe), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale he_IL.UTF-8; Xvfb/openbox/flutter with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```
prepare_native_build_dependencies.py's CMakeCache had no CMAKE_INSTALL_PREFIX line this time; the build found the bundle without changes.

## Code
- BEFORE = upstream/dev `a1ec75174b27afac396722ee403d042d532c1434` (Otzaria/otzaria dev, fetched 21.12 07:3xZ)
- AFTER = fork branch `fix/in-book-fuzzy-mode-7686` @ `a1903d47a1b981b16f088ae70e3c07ed6e947f77` (ada91555c test, 4da49b2c6 fix, a1903d47a test) — its parent is exactly a1ec75174, so no cherry-pick was needed (checked out directly). No app code changed for the shots.
- Same Flutter 3.50.1, same library, same window 1280x800 at (0,0), DPR 1.0.

## Library and smart-search assets
- SeforimLibrary `v41-20261126162443`: DB parts 9ab3a8f4…/ae0cd413… and whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db`; index parts 7420c6d0…/bcaaf635…, whole 2f5dbbec… verified → `/root/.local/share/otzaria/index/`; library_loaded.marker.
- Model `model-meivin-qa491-int8-v1` (query.int8.onnx 82b87180…, document.fp32.onnx 46ba402c…, tokenizer.json 06642879…, tokenizer.json.zip 07353eea…, model.json 58227b5d…, LICENSE 92267258…) and vectors `vectors-qa491-v41-20261126162443` (otzaria-vectors-0e87cbd9-v41-base .manifest.json + .oxv.zst sha a6fad176…, gates.json, validation.json), staged in `<root>/semantic-import/meivin-qa491-onnx/` and `<root>/semantic-import/vectors/` and installed by the app's own job (`SemanticSearchRepository.enableAndDownload`, 35 s) → phase=ready, vectors 0e87cbd9…, otzaria/Meivin-Embed-QA491-native256, library 41.
- The opened book "סידור חב\"ד לימות החול" (id:1398) is COVERED: the in-book dialog showed the smart segment (smartSegment=1) with usable smart, which requires `coveredBookFilePaths` to contain it.

## What did not go as planned (new vs run 6660 — read this for the next smart-search shot run)
1. **The bundled catalog now forces the "דעת" model.** Current dev loads `assets/semantic/catalog.json` from the app bundle (SemanticCatalogClient.bundled) on every start, `recommended: daas-p256-e4l8-v2` (vectors prefix `vectors-daas-p256-windows-`). Blocking raw.githubusercontent.com (6660's trick) is no longer enough: the job looked only for Daas vectors and failed with `network: GitHub API returned 403 …/SeforimLibrary/releases`; the Daas vector asset names cannot be discovered here (api.github.com and github.com release HTML pages are 403).
   Fix used, **harness only, no app code**: the screenshot test installs a mock handler for the `flutter/assets` channel that forwards every asset to the real bundle and, for `assets/semantic/catalog.json` only, serves the same JSON without the `recommended` key. The app then takes its built-in model path (modelChoice=meivin, catalogLabel=null → qa491), exactly the state 6660 reached. The dialog code under test reads only the repository's availability/coverage, not the model identity.
2. **Install job without the online lookup:** the test turned the app's offline mode ON only for the `enableAndDownload()` call (semantic_staged_import.dart `locate()` then adopts the staged set without the 403 API lookup) and OFF right after (logged `offline mode OFF again: false`). All shots were taken with offline mode OFF. /etc/hosts blocked raw.githubusercontent.com during the runs (NO_PROXY set) and was restored afterwards.
3. BEFORE was run 5 times while building the test (2 failed install attempts as above, 1 history lookup bug in the test, 1 overlapping run); only the last BEFORE run's PNGs/log are used. AFTER ran once. Settings/history persist between runs in the same data root: the fuzzy history entry "גמילות + חסדים" was re-made in each run (menu showed exactly 1 matching entry), and BEFORE left the global dialog's remembered mode at fuzzy — AFTER started from that same stored state (which is the case the fix handles). No FLUTTER ERROR lines in the final runs.

## PNGs (branch qa-shots/7686a-real, commit d2ae09a937b039604d52ba8595cde8726ee57239, at root)
```
after_history_fuzzy.png 1280x800 55311B
after_nosmart_inbook.png 1280x800 125219B
after_smart_inbook.png 1280x800 131022B
before_history_fuzzy.png 1280x800 55311B
before_nosmart_inbook.png 1280x800 125219B
before_smart_inbook.png 1280x800 126354B
smart_inbook_before_after.png 2568x800 149958B
```
- `smart_inbook_before_after.png` = before_smart_inbook | 8px grey | after_smart_inbook. `compare -metric AE`: smart_inbook before/after 24313 px differ; nosmart_inbook 0; history_fuzzy 0.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=null catalogModelInstalled=false
vectors info: SemanticVectorsSummary(true, 0e87cbd9570c35cdf4c9163310b08cd1508bc22dbd8f7baf8cb9aff2920043f3, otzaria/Meivin-Embed-QA491-native256, 2685558872390372738, 41, v41-20261126162443, 1, [SemanticSegmentSummary(a770746a3b0c9ca0ff7574b6ac3f27df, base, 0, 41, 2041049540)], 2041049540, false, false)
before/smart nav rail "חיפוש" items=1 iconButtons=1
before/smart search dialog open=true
before/smart semantic mode segment found=1; tapping it
before/smart smart mode panel shown; availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
before/smart chip "שלב גם התאמה מילולית" found=1 selected=true wanted=true
before/smart toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=true groupIdentical.selected=true field="קריאת שמע על המיטה"
before/smart submit buttons=1
before/smart search done in 6s status=loaded items=30 morePages=true onlyLexical=false isDebugPreview=false message=null options.includeLexical=true options.query="קריאת שמע על המיטה" tab.options.includeLexical=true tabTitle="חיפוש חכם: קריאת שמע על המיטה"
before/smart item sources: {both: 3, lexical: 12, semantic: 15}
before/smart result 1: title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=both textStatus=ok semantic=0.9587 lexical=2005.0000 fused=0.0318
before/smart result 2: title="דור המלקטים על יורה דעה" reference="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" source=both textStatus=ok semantic=0.7783 lexical=2005.0000 fused=0.0286
before/smart result 3: title="מנורת המאור" reference="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" source=both textStatus=ok semantic=0.6227 lexical=2005.0000 fused=0.0215
before/smart result 4: title="בלבבי משכן אבנה - ד" reference="בלבבי משכן אבנה - ד, פרק ו - יצירת קשר תמידי עם הרבש"ע, תפילה על כל פרט ופרט מהחיים" source=lexical textStatus=ok semantic=null lexical=2005.0000 fused=0.0161
before/smart result 5: title="פסקי הסידור" reference="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8861 lexical=null fused=0.0159
before/smart opening smart result rank=1 title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" filePath=id:1398 isPdf=false source=both (via the card's own onKeyboardOpen = Enter on the card)
before/smart book opened: title="סידור חב"ד לימות החול" searchText="קריאת שמע על המיטה" searchMode=fuzzy distance=0 tab.searchText="קריאת שמע על המיטה"
before/smart_inbook in-book search pane found=true
before/smart_inbook opening the in-book advanced search dialog (pane settings button)
before/smart_inbook in-book dialog open: bookTitle="סידור חב"ד לימות החול" semanticBook="סידור חב"ד לימות החול" smartSegment=1 availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
before/smart_inbook MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב]
before/smart_inbook texts מקורב=1 מדויק=1 מתקדם=1 מרחק חיפוש=1
pre-shot smart_inbook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready smart_inbook window=1280x800 view=1280x800 dpr=1.0
before/smart_inbook dialog closed=true book searchMode=fuzzy searchText="קריאת שמע על המיטה"
before/nosmart consent declined: phase=consentRequired consent=false usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
before/nosmart_inbook in-book search pane found=true
before/nosmart_inbook opening the in-book advanced search dialog (pane settings button)
before/nosmart_inbook in-book dialog open: bookTitle="סידור חב"ד לימות החול" semanticBook="סידור חב"ד לימות החול" smartSegment=0 availability phase=consentRequired consent=false usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
before/nosmart_inbook MODE SELECTOR segments=3 [מדויק, מתקדם, מקורב] selected=[מקורב]
before/nosmart_inbook texts מקורב=1 מדויק=1 מתקדם=1 מרחק חיפוש=1
pre-shot nosmart_inbook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready nosmart_inbook window=1280x800 view=1280x800 dpr=1.0
before/nosmart_inbook dialog closed=true book searchMode=fuzzy searchText="קריאת שמע על המיטה"
before/history_make global dialog open; MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[חיפוש חכם]
before/history_make after choosing מקורב: MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב] field="גמילות חסדים"
before/history_make after submit: dialogOpen=false tabs=[SemanticSearchTab:חיפוש חכם: קריאת שמע על המיטה, TextBookTab:סידור חב"ד לימות החול, SearchingTab:חיפוש: גמילות חסדים] historyState=HistoryLoaded len=3 first3=[גמילות + חסדים|search=true|fuzzy, חיפוש חכם: קריאת שמע על המיטה|search=true|null, סידור חב"ד לימות החול, סדר ספירת העומר,  נו|search=false|null]
before/history_make history entries for "גמילות חסדים": [ref="גמילות + חסדים" mode=fuzzy]
before consent restored: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
before/history_fuzzy global dialog open; MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב]
before/history_fuzzy history menu entries matching=1
before/history_fuzzy restored: MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב] field="גמילות חסדים" smartSegment=1
pre-shot history_fuzzy navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready history_fuzzy window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (before):
```
08:00:39 watching /tmp/shots_before
08:02:23 captured smart_inbook wid=8388611 size=1280x800
08:03:07 captured nosmart_inbook wid=8388611 size=1280x800
08:03:46 captured history_fuzzy wid=8388611 size=1280x800
08:03:48 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=null catalogModelInstalled=false
vectors info: SemanticVectorsSummary(true, 0e87cbd9570c35cdf4c9163310b08cd1508bc22dbd8f7baf8cb9aff2920043f3, otzaria/Meivin-Embed-QA491-native256, 2685558872390372738, 41, v41-20261126162443, 1, [SemanticSegmentSummary(a770746a3b0c9ca0ff7574b6ac3f27df, base, 0, 41, 2041049540)], 2041049540, false, false)
after/smart nav rail "חיפוש" items=1 iconButtons=1
after/smart search dialog open=true
after/smart semantic mode segment found=1; tapping it
after/smart smart mode panel shown; availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
after/smart chip "שלב גם התאמה מילולית" found=1 selected=true wanted=true
after/smart toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=true groupIdentical.selected=true field="קריאת שמע על המיטה"
after/smart submit buttons=1
after/smart search done in 4s status=loaded items=30 morePages=true onlyLexical=false isDebugPreview=false message=null options.includeLexical=true options.query="קריאת שמע על המיטה" tab.options.includeLexical=true tabTitle="חיפוש חכם: קריאת שמע על המיטה"
after/smart item sources: {both: 3, lexical: 12, semantic: 15}
after/smart result 1: title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=both textStatus=ok semantic=0.9587 lexical=2005.0000 fused=0.0318
after/smart result 2: title="דור המלקטים על יורה דעה" reference="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" source=both textStatus=ok semantic=0.7783 lexical=2005.0000 fused=0.0286
after/smart result 3: title="מנורת המאור" reference="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" source=both textStatus=ok semantic=0.6227 lexical=2005.0000 fused=0.0215
after/smart result 4: title="בלבבי משכן אבנה - ד" reference="בלבבי משכן אבנה - ד, פרק ו - יצירת קשר תמידי עם הרבש"ע, תפילה על כל פרט ופרט מהחיים" source=lexical textStatus=ok semantic=null lexical=2005.0000 fused=0.0161
after/smart result 5: title="פסקי הסידור" reference="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8861 lexical=null fused=0.0159
after/smart opening smart result rank=1 title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" filePath=id:1398 isPdf=false source=both (via the card's own onKeyboardOpen = Enter on the card)
after/smart book opened: title="סידור חב"ד לימות החול" searchText="קריאת שמע על המיטה" searchMode=fuzzy distance=0 tab.searchText="קריאת שמע על המיטה"
after/smart_inbook in-book search pane found=true
after/smart_inbook opening the in-book advanced search dialog (pane settings button)
after/smart_inbook in-book dialog open: bookTitle="סידור חב"ד לימות החול" semanticBook="סידור חב"ד לימות החול" smartSegment=1 availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
after/smart_inbook MODE SELECTOR segments=3 [מדויק, מתקדם, חיפוש חכם] selected=[מדויק]
after/smart_inbook texts מקורב=0 מדויק=1 מתקדם=1 מרחק חיפוש=0
pre-shot smart_inbook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready smart_inbook window=1280x800 view=1280x800 dpr=1.0
after/smart_inbook dialog closed=true book searchMode=fuzzy searchText="קריאת שמע על המיטה"
after/nosmart consent declined: phase=consentRequired consent=false usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
after/nosmart_inbook in-book search pane found=true
after/nosmart_inbook opening the in-book advanced search dialog (pane settings button)
after/nosmart_inbook in-book dialog open: bookTitle="סידור חב"ד לימות החול" semanticBook="סידור חב"ד לימות החול" smartSegment=0 availability phase=consentRequired consent=false usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
after/nosmart_inbook MODE SELECTOR segments=3 [מדויק, מתקדם, מקורב] selected=[מקורב]
after/nosmart_inbook texts מקורב=1 מדויק=1 מתקדם=1 מרחק חיפוש=1
pre-shot nosmart_inbook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready nosmart_inbook window=1280x800 view=1280x800 dpr=1.0
after/nosmart_inbook dialog closed=true book searchMode=fuzzy searchText="קריאת שמע על המיטה"
after/history_make global dialog open; MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[חיפוש חכם]
after/history_make after choosing מקורב: MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב] field="גמילות חסדים"
after/history_make after submit: dialogOpen=false tabs=[SemanticSearchTab:חיפוש חכם: קריאת שמע על המיטה, TextBookTab:סידור חב"ד לימות החול, SearchingTab:חיפוש: גמילות חסדים] historyState=HistoryLoaded len=3 first3=[גמילות + חסדים|search=true|fuzzy, חיפוש חכם: קריאת שמע על המיטה|search=true|null, סידור חב"ד לימות החול, סדר ספירת העומר,  נו|search=false|null]
after/history_make history entries for "גמילות חסדים": [ref="גמילות + חסדים" mode=fuzzy]
after consent restored: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
after/history_fuzzy global dialog open; MODE SELECTOR segments=3 [מדויק, מתקדם, חיפוש חכם] selected=[מדויק]
after/history_fuzzy history menu entries matching=1
after/history_fuzzy restored: MODE SELECTOR segments=4 [מדויק, מתקדם, מקורב, חיפוש חכם] selected=[מקורב] field="גמילות חסדים" smartSegment=1
pre-shot history_fuzzy navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready history_fuzzy window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (after):
```
08:03:54 watching /tmp/shots_after
08:06:09 captured smart_inbook wid=8388611 size=1280x800
08:06:53 captured nosmart_inbook wid=8388611 size=1280x800
08:07:32 captured history_fuzzy wid=8388611 size=1280x800
08:07:35 finished
```

## צילומים

צילומים מהתוכנה האמיתית (לינוקס, ספרייה v41, חיפוש חכם פעיל ושמיש עם נתוני qa491), חלון 1280x800.

**1. חיפוש חכם שמיש: פתיחת תוצאה מהחיפוש החכם בספר "סידור חב\"ד לימות החול" ואז חיפוש מתקדם בתוך הספר.**
לפני: ארבעה מצבים, "מקורב" נבחר ומוצג "מרחק חיפוש". אחרי: שלושה מצבים (מדויק / מתקדם / חיפוש חכם), "מדויק" נבחר.

![לפני ואחרי](https://github.com/dudua99/otzaria/raw/d2ae09a937b039604d52ba8595cde8726ee57239/smart_inbook_before_after.png)

<details><summary>לפני / אחרי בגודל מלא</summary>

![לפני](https://github.com/dudua99/otzaria/raw/d2ae09a937b039604d52ba8595cde8726ee57239/before_smart_inbook.png)
![אחרי](https://github.com/dudua99/otzaria/raw/d2ae09a937b039604d52ba8595cde8726ee57239/after_smart_inbook.png)
</details>

**2. אותו ספר בלי חיפוש חכם שמיש:** "מקורב" מוצג ונבחר כמו היום (לפני ואחרי זהים).

![אחרי, בלי חכם](https://github.com/dudua99/otzaria/raw/d2ae09a937b039604d52ba8595cde8726ee57239/after_nosmart_inbook.png)

**3. חיפוש מההיסטוריה שנעשה במצב "מקורב", כשהחכם שמיש:** "מקורב" נשאר מוצג ונבחר (לפני ואחרי זהים).

![אחרי, היסטוריה במקורב](https://github.com/dudua99/otzaria/raw/d2ae09a937b039604d52ba8595cde8726ee57239/after_history_fuzzy.png)

## Test file used (local only, integration_test/shots_7686_test.dart)
Run: `flutter test integration_test/shots_7686_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_<phase> --dart-define=PHASE=<before|after>` (wrapper run.sh below).
```dart
// Local-only helper for the #7686 screenshots (never committed).
// Drives the real Otzaria Linux app: real smart search -> open a result in a
// covered book -> in-book advanced search dialog; shot_watch.sh captures.
// Run: flutter test integration_test/shots_7686_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/material.dart';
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
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_history_menu.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/bloc/semantic_results_state.dart';
import 'package:otzaria/semantic_search/models/semantic_availability.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/semantic_search/view/semantic_mode_panel.dart';
import 'package:otzaria/semantic_search/view/widgets/semantic_result_card.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/semantic_search_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/result_card_frame.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/navigation/search_pane_base.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'קריאת שמע על המיטה';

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

bool _uiCheck(String label, {bool allowDialog = false}) {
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
  return heOk &&
      !enAny &&
      busy.isEmpty &&
      (allowDialog || prog == 0) &&
      snacks == 0 &&
      (allowDialog || dialogs == 0);
}

Future<void> _shot(WidgetTester tester, String name, {bool allowDialog = false}) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name', allowDialog: allowDialog);
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)', allowDialog: allowDialog);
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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

String _avail(SemanticAvailability a) =>
    'phase=${a.phase.name} consent=${a.consentGranted} usable=${a.isUsable} '
    'installedDataUsable=${a.installedDataUsable} staged=${a.stagedDataFound} '
    'hidden=${a.hiddenReason?.name} failure=${a.failure?.kind.name}:${a.failure?.message} '
    'progress=${a.progress == null ? '-' : '${a.progress!.item.name} ${a.progress!.receivedBytes}/${a.progress!.totalBytes} step=${a.progress!.step}/${a.progress!.stepCount} checking=${a.progress!.checking} staged=${a.progress!.staged}'}';

/// Texts of every Text/RichText under [root].
List<String> _textsUnder(Finder root) => [
  for (final e in find
      .descendant(of: root, matching: find.byType(RichText))
      .evaluate())
    (e.widget as RichText).text.toPlainText(),
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('in-book fuzzy mode (#7686) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    // HARNESS ONLY (no app code change): the bundled assets/semantic/catalog.json
    // recommends the "דעת" profile, whose vector assets cannot be discovered here
    // (api.github.com 403). Serve the same catalog WITHOUT "recommended" so the app
    // takes its built-in model path (qa491), as run 6660 did by blocking the catalog.
    final messenger =
        binding.defaultBinaryMessenger as TestDefaultBinaryMessenger;
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final real = await messenger.delegate.send('flutter/assets', message);
      final key = utf8.decode(message!.buffer.asUint8List(
          message.offsetInBytes, message.lengthInBytes));
      if (key != 'assets/semantic/catalog.json' || real == null) return real;
      final json = jsonDecode(utf8.decode(real.buffer
          .asUint8List(real.offsetInBytes, real.lengthInBytes))) as Map<String, dynamic>;
      _note('harness: catalog asset served without recommended=${json['recommended']}');
      json.remove('recommended');
      final out = utf8.encode(jsonEncode(json));
      return ByteData.sublistView(Uint8List.fromList(out));
    });
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    _note('blocs ok');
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'tabs closed; dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
      'searchShowPreview=${settings.state.searchShowPreview}',
    );

    // ---- smart search data: installed by the app's own job from <root>/semantic-import
    final repo = SemanticSearchRepository.instance;
    var a = await repo.refresh();
    _note('semantic availability at start: ${_avail(a)}');
    if (!a.consentGranted) {
      await SearchFeedbackService.instance.grant();
      a = await repo.refresh();
      _note('consent granted via SearchFeedbackService: ${_avail(a)}');
    }
    if (!a.isUsable) {
      _note('semantic data not ready: running the app install job (enableAndDownload)');
      final sub = repo.availabilityChanges.listen((x) {
        if (x.progress?.step != null || x.phase != SemanticAvailabilityPhase.downloading) {
          _note('  availability ${_avail(x)}');
        }
      });
      // api.github.com is 403 here: in offline mode the app's job adopts the
      // staged set without the online release lookup (semantic_staged_import.dart locate()).
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
      _note('offline mode ON for the install job only');
      final started = DateTime.now();
      final job = repo.enableAndDownload();
      var finished = false;
      job.whenComplete(() => finished = true);
      await _waitUntil(
        tester,
        () => finished,
        timeout: const Duration(minutes: 40),
      );
      await sub.cancel();
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      a = await repo.refresh();
      _note('offline mode OFF again: ${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)}');
      _note(
        'install job finished in ${DateTime.now().difference(started).inSeconds}s: ${_avail(a)}',
      );
    }
    if (!a.isUsable) _abort('smart search not usable: ${_avail(a)}', 8);
    _note(
      'semantic model: modelChoice=${repo.modelChoice.name} activeModelChoice=${repo.activeModelChoice.name} '
      'catalogLabel=${repo.preferredCatalogLabel} catalogModelInstalled=${repo.hasCatalogModelInstalled}',
    );
    final vi = await repo.vectorsInfo();
    _note('vectors info: $vi');

    Future<SemanticSearchTab> runSearch(String label, bool includeLexical) async {
      await _closeMenus(tester);
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navSearch = find.text('חיפוש');
      final navItem = find.ancestor(
        of: navSearch.first,
        matching: find.byType(NavRailItem),
      );
      final navBtn = find.descendant(
        of: navItem,
        matching: find.byType(IconButton),
      );
      _note('$label nav rail "חיפוש" items=${navItem.evaluate().length} iconButtons=${navBtn.evaluate().length}');
      await tester.tap(navBtn.first);
      final up = await _waitUntil(
        tester,
        () => find.byType(SearchDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
      _note('$label search dialog open=$up');
      if (!up) _abort('search dialog did not open', 6);
      await _pumpFor(tester, const Duration(seconds: 2));
      if (find.byType(SemanticModePanel).evaluate().isEmpty) {
        final seg = find.byKey(const ValueKey('search-dialog-semantic-mode'));
        _note('$label semantic mode segment found=${seg.evaluate().length}; tapping it');
        if (seg.evaluate().isEmpty) _abort('no smart-search mode segment', 9);
        await tester.tap(seg.first);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      final panel = find.byType(SemanticModePanel);
      if (panel.evaluate().isEmpty) _abort('smart-search panel did not show', 9);
      final pw = panel.evaluate().first.widget as SemanticModePanel;
      _note('$label smart mode panel shown; availability ${_avail(pw.availability)}');
      final field = find.descendant(
        of: panel,
        matching: find.byType(EditableText),
      );
      await tester.tap(field.first);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tester.enterText(field.first, _query);
      await _pumpFor(tester, const Duration(seconds: 1));
      final chip = find.byKey(const ValueKey('semantic-include-lexical'));
      bool chipSelected() => (chip.evaluate().first.widget as FilterChip).selected;
      _note('$label chip "שלב גם התאמה מילולית" found=${chip.evaluate().length} selected=${chipSelected()} wanted=$includeLexical');
      if (chipSelected() != includeLexical) {
        await tester.tap(chip.first);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      final groupChip = find.byKey(const ValueKey('semantic-group-identical'));
      _note(
        '$label toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=${chipSelected()} '
        'groupIdentical.selected=${(groupChip.evaluate().first.widget as FilterChip).selected} '
        'field="${(field.evaluate().first.widget as EditableText).controller.text}"',
      );
      if (chipSelected() != includeLexical) _abort('include-lexical chip did not change', 10);
      final submit = find.byKey(const ValueKey('search-dialog-submit'));
      _note('$label submit buttons=${submit.evaluate().length}');
      final before = tabs.state.tabs.whereType<SemanticSearchTab>().length;
      final t0 = DateTime.now();
      await tester.tap(submit.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      SemanticSearchTab? stab;
      await _waitUntil(tester, () {
        final s = tabs.state.tabs.whereType<SemanticSearchTab>().toList();
        if (s.length <= before) return false;
        stab = s.last;
        final st = stab!.createdResultsBloc?.state;
        return st != null &&
            (st.status == SemanticResultsStatus.loaded ||
                st.status == SemanticResultsStatus.failed ||
                st.status == SemanticResultsStatus.unavailable);
      }, timeout: const Duration(minutes: 8));
      final st = stab!.resultsBloc.state;
      _note(
        '$label search done in ${DateTime.now().difference(t0).inSeconds}s status=${st.status.name} '
        'items=${st.items.length} morePages=${st.morePages} onlyLexical=${st.onlyLexical} '
        'isDebugPreview=${st.isDebugPreview} message=${st.message} '
        'options.includeLexical=${st.options?.includeLexical} options.query="${st.options?.query}" '
        'tab.options.includeLexical=${stab!.options.includeLexical} tabTitle="${stab!.title}"',
      );
      if (st.status != SemanticResultsStatus.loaded || st.items.isEmpty) {
        _abort('smart search returned no results', 11);
      }
      if (st.isDebugPreview) _abort('debug preview results (not real)', 12);
      final srcCounts = <String, int>{};
      for (final it in st.items) {
        srcCounts[it.source.name] = (srcCounts[it.source.name] ?? 0) + 1;
      }
      _note('$label item sources: $srcCounts');
      for (var i = 0; i < 5 && i < st.items.length; i++) {
        final it = st.items[i];
        _note(
          '$label result ${i + 1}: title="${it.title}" reference="${it.reference}" source=${it.source.name} '
          'textStatus=${it.textStatus.name} semantic=${it.semanticScore?.toStringAsFixed(4)} '
          'lexical=${it.lexicalScore?.toStringAsFixed(4)} fused=${it.fusedScore.toStringAsFixed(4)}',
        );
      }
      await _waitUntil(
        tester,
        () => find.byType(SemanticResultCard).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60),
      );
      await _pumpFor(tester, const Duration(seconds: 5));
      return stab!;
    }


    String modeSelector() {
      final segs = find.byWidgetPredicate((w) => w is AppSegmentedControl);
      final out = <String>[];
      for (final e in segs.evaluate()) {
        final w = e.widget as AppSegmentedControl;
        final opts = w.options.cast<SegmentOption>();
        final labels = [for (final o in opts) o.label];
        if (!labels.contains('מדויק')) continue;
        final sel = [for (final o in opts) if (o.value == w.currentValue) o.label];
        out.add('segments=${labels.length} $labels selected=$sel');
      }
      return out.isEmpty ? 'no mode selector' : out.join(' | ');
    }

    TextBookTab? bookTab;
    Future<void> openBookFromSmartResult(String label) async {
      final cardF = find.byKey(const ValueKey('semantic-result-0'));
      await _waitUntil(tester, () => cardF.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 60));
      final card = cardF.evaluate().first.widget as SemanticResultCard;
      _note('$label opening smart result rank=${card.rank} title="${card.item.title}" '
          'reference="${card.item.reference}" filePath=${card.item.filePath} isPdf=${card.item.isPdf} '
          'source=${card.item.source.name} (via the card\'s own onKeyboardOpen = Enter on the card)');
      final before = tabs.state.tabs.whereType<TextBookTab>().length;
      card.onKeyboardOpen();
      await _waitUntil(tester, () {
        final t = tabs.state.tabs.whereType<TextBookTab>().toList();
        if (t.length <= before) return false;
        bookTab = t.last;
        return bookTab!.bloc.state is TextBookLoaded;
      }, timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 4));
      final st = bookTab!.bloc.state as TextBookLoaded;
      _note('$label book opened: title="${st.book.title}" searchText="${st.searchText}" '
          'searchMode=${st.searchMode.name} distance=${st.searchDistance} '
          'tab.searchText="${bookTab!.searchText}"');
    }

    Future<void> openInBookDialog(String label) async {
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 2));
      var pane = find.byWidgetPredicate(
          (w) => w is SearchPaneBase && w.onAdvancedSearch != null);
      if (pane.evaluate().isEmpty) {
        _note('$label search pane not visible; pressing Ctrl+F');
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      final ok = await _waitUntil(tester, () => pane.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      _note('$label in-book search pane found=$ok');
      if (!ok) _abort('in-book search pane not found', 14);
      final w = pane.evaluate().first.widget as SearchPaneBase;
      _note('$label opening the in-book advanced search dialog (pane settings button)');
      w.onAdvancedSearch!();
      final up = await _waitUntil(
          tester, () => find.byType(SearchDialog).evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      if (!up) _abort('in-book dialog did not open', 15);
      // the dialog asks the engine which books have vectors; wait for it
      await _waitUntil(
          tester,
          () => find.byKey(const ValueKey('search-dialog-semantic-mode'))
              .evaluate().isNotEmpty,
          timeout: const Duration(seconds: 30),
          throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 3));
      final dlg = find.byType(SearchDialog).evaluate().first.widget as SearchDialog;
      final a = await repo.refresh();
      _note('$label in-book dialog open: bookTitle="${dlg.bookTitle}" semanticBook="${dlg.semanticBook?.title}" '
          'smartSegment=${find.byKey(const ValueKey('search-dialog-semantic-mode')).evaluate().length} '
          'availability ${_avail(a)}');
      _note('$label MODE SELECTOR ${modeSelector()}');
      _note('$label texts מקורב=${find.text('מקורב').evaluate().length} '
          'מדויק=${find.text('מדויק').evaluate().length} '
          'מתקדם=${find.text('מתקדם').evaluate().length} '
          'מרחק חיפוש=${find.textContaining('מרחק').evaluate().length}');
    }

    Future<void> closeDialog(String label) async {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isEmpty,
          timeout: const Duration(seconds: 10), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 2));
      final st = bookTab!.bloc.state as TextBookLoaded;
      _note('$label dialog closed=${find.byType(SearchDialog).evaluate().isEmpty} '
          'book searchMode=${st.searchMode.name} searchText="${st.searchText}"');
    }

    // 1. smart usable: smart search -> open result in a covered book -> in-book dialog
    await runSearch('$_phase/smart', true);
    await openBookFromSmartResult('$_phase/smart');
    await openInBookDialog('$_phase/smart_inbook');
    await _shot(tester, 'smart_inbook', allowDialog: true);
    await closeDialog('$_phase/smart_inbook');

    // 2. same book, smart NOT usable (feedback consent declined -> consentRequired)
    await SearchFeedbackService.instance.decline();
    await _pumpFor(tester, const Duration(seconds: 2));
    a = await repo.refresh();
    _note('$_phase/nosmart consent declined: ${_avail(a)}');
    if (a.isUsable) _abort('smart still usable after decline', 16);
    await openInBookDialog('$_phase/nosmart_inbook');
    await _shot(tester, 'nosmart_inbook', allowDialog: true);
    await closeDialog('$_phase/nosmart_inbook');
    // 3a. still without smart: a GLOBAL search in "מקורב" -> saved in history by the dialog
    const histQuery = 'גמילות חסדים';
    Future<void> openGlobalDialog(String label) async {
      await _closeMenus(tester);
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navItem = find.ancestor(
          of: find.text('חיפוש').first, matching: find.byType(NavRailItem));
      final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
      await tester.tap(navBtn.first);
      final up = await _waitUntil(
          tester, () => find.byType(SearchDialog).evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      if (!up) _abort('global dialog did not open', 17);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('$label global dialog open; MODE SELECTOR ${modeSelector()}');
    }

    await openGlobalDialog('$_phase/history_make');
    final fuzzySeg = find.descendant(
        of: find.byType(SearchDialog), matching: find.text('מקורב'));
    if (fuzzySeg.evaluate().isEmpty) _abort('no מקורב segment without smart', 18);
    await tester.tap(fuzzySeg.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final qField = find.descendant(
        of: find.byType(SearchDialog), matching: find.byType(EditableText));
    await tester.tap(qField.first);
    await tester.enterText(qField.first, histQuery);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('$_phase/history_make after choosing מקורב: MODE SELECTOR ${modeSelector()} '
        'field="${(qField.evaluate().first.widget as EditableText).controller.text}"');
    await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
    await _pumpFor(tester, const Duration(seconds: 6));
    final allHist = ctx.read<HistoryBloc>().state.history;
    _note('$_phase/history_make after submit: dialogOpen=${find.byType(SearchDialog).evaluate().isNotEmpty} '
        'tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} '
        'historyState=${ctx.read<HistoryBloc>().state.runtimeType} len=${allHist.length} '
        'first3=${[for (final b in allHist.take(3)) '${b.ref}|search=${b.isSearch}|${b.searchMode?.name}']}');
    final hist = ctx.read<HistoryBloc>().state.history
        .where((b) => b.isSearch && b.ref.contains('גמילות'))
        .toList();
    _note('$_phase/history_make history entries for "$histQuery": '
        '${[for (final b in hist) 'ref="${b.ref}" mode=${b.searchMode?.name}']}');

    await SearchFeedbackService.instance.grant();
    await _pumpFor(tester, const Duration(seconds: 2));
    a = await repo.refresh();
    _note('$_phase consent restored: ${_avail(a)}');

    // 3b. smart usable again: reopen that fuzzy history entry in the global dialog
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await openGlobalDialog('$_phase/history_fuzzy');
    await tester.tap(find.byTooltip('היסטוריית חיפושים').first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final entry = find.descendant(
        of: find.byKey(searchHistoryMenuKey), matching: find.textContaining('גמילות'));
    _note('$_phase/history_fuzzy history menu entries matching=${entry.evaluate().length}');
    if (entry.evaluate().isEmpty) _abort('history entry not in menu', 19);
    await tester.tap(entry.first);
    await _pumpFor(tester, const Duration(seconds: 3));
    final f2 = find.descendant(
        of: find.byType(SearchDialog), matching: find.byType(EditableText));
    _note('$_phase/history_fuzzy restored: MODE SELECTOR ${modeSelector()} '
        'field="${(f2.evaluate().first.widget as EditableText).controller.text}" '
        'smartSegment=${find.byKey(const ValueKey('search-dialog-semantic-mode')).evaluate().length}');
    await _shot(tester, 'history_fuzzy', allowDialog: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 2));

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
run.sh:
```bash
#!/bin/bash
# usage: run.sh <phase>
P=$1
export PATH=/opt/flutter/bin:$HOME/.cargo/bin:$PATH DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
export WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
export NO_PROXY="raw.githubusercontent.com,${NO_PROXY:-}" no_proxy="raw.githubusercontent.com,${no_proxy:-}"
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
rm -rf /tmp/shots_$P; mkdir -p /tmp/shots_$P /home/user/out
rm -f /root/.local/share/otzaria/books/semantic-model-catalog.json
bash /home/user/shot_watch.sh /tmp/shots_$P /home/user/out $P &
cd /home/user/otzaria
flutter test integration_test/shots_7686_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_$P --dart-define=PHASE=$P > /home/user/run_$P.log 2>&1
echo "EXIT $?" >> /home/user/run_$P.log
touch /tmp/shots_$P/finished.txt
```
