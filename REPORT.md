DONE

# Real-app screenshots for PR #6660 (issue #6608) — smart-search source badge — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_6660_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. The smart search really ran in the app: the app's own install job (`SemanticSearchRepository.enableAndDownload`) installed the model + vectors, and each search went through the search dialog ("חיפוש" → mode "חכם" → query → "חפש"), returning real engine results (`isDebugPreview=false`, real semantic scores).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   29G   40G  43% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (2 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (15 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); WPE SDK bookworm sonames supplied as in SHOTS.md
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 → release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2 (lunar main), libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (lunar universe — not main), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
ONNX Runtime: 1.28.0 (bundled by the app's CMake into bundle/onnxruntime/libonnxruntime.so)
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
```

## Code
- BEFORE = upstream/dev `b40ed9b459a43662cbb2675ddabd00e72715d32a` (Otzaria/otzaria dev, fetched 2026-12-03)
- AFTER = local branch `shots-after` `b32fadea81ad08bd001917a3c579c2769eecbccf` = upstream/dev + clean cherry-picks (no conflicts) of 09aaf94c3 (test) → 6b457bb56, 521469e6f (fix) → b32fadea8 (never pushed)
- Same Flutter 3.50.1, same library, same window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical).

## Library and smart-search assets
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db` (schema_meta db_version=41).
- Full-text index (needed: hybrid mode merges lexical hits): parts 7420c6d0…/bcaaf635… verified, whole 2f5dbbec… verified → `/root/.local/share/otzaria/index/` (53 files). `library_loaded.marker` touched.
- Model `model-meivin-qa491-int8-v1` (Otzaria/otzaria-semantic-search): query.int8.onnx 82b87180…, document.fp32.onnx 46ba402c…, tokenizer.json 06642879…, tokenizer.json.zip 07353eea…, model.json 58227b5d…, LICENSE 92267258… — all equal to the SHA-256 pinned in lib/semantic_search/models/semantic_model_release.dart.
- Vectors `vectors-qa491-v41-20261126162443` (Linux/base, anchor family): `otzaria-vectors-0e87cbd9-v41-base.manifest.json` + `.oxv.zst` (1,884,437,910 B, sha256 a6fad176… = manifest), gates.json, validation.json.
- Installed the way the APP finds them: placed in the helper-staging layout `<root>/semantic-import/meivin-qa491-onnx/` and `<root>/semantic-import/vectors/` (lib/semantic_search/models/semantic_import_layout.dart, semantic_staged_import.dart). In the BEFORE run the test granted the feedback consent (`SearchFeedbackService.instance.grant()`) and called the app's `SemanticSearchRepository.instance.enableAndDownload()`; the job adopted the staged files (SHA-verified), decompressed/installed the vectors (40 s) → `phase=ready`, vectors `0e87cbd9…`, `otzaria/Meivin-Embed-QA491-native256`, library 41, 1 segment 2,041,049,540 B; model in `books/meivin-qa491-onnx/`. AFTER reused the same installation (`phase=ready` at start).
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.

## Hebrew UI / no indexing
- Test sets `keySettingsLanguage`='he' (+ `UpdateSettingsLanguageCode('he')`), auto-index off, tour skipped, DEBUG banner off, light theme. Logged `platformLocale=he settingsLanguage=he autoIndex=false`.
- Before EVERY shot: nav rail he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all ≥1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0.

## What was captured (query "קריאת שמע על המיטה", whole library)
| file | phase | mode (read from the widgets) | badges on the first 5 cards |
|---|---|---|---|
| before_semantic_only.png | BEFORE | smart, chip "שלב גם התאמה מילולית" selected=false (= לפי עניין בלבד), options.includeLexical=false | "התאמה לפי עניין" ×5 (one per built card) |
| after_semantic_only.png | AFTER | same | none (SemanticSourceLabel widgets=0 on every card) |
| after_hybrid.png | AFTER | smart, chip selected=true (hybrid), options.includeLexical=true | "התאמה מילולית ולפי עניין" ×3, "התאמה מילולית" ×1, "התאמה לפי עניין" ×1 |

- Semantic-only, both phases: status=loaded, 30 results loaded (morePages=true), all 30 `source=semantic`, identical ranking/scores in both phases. First 5: 1) סידור חב"ד לימות החול (סדר קריאת שמע על המיטה) 0.9587, 2) פסקי הסידור (סדר קריאת שמע על המטה) 0.8861, 3) אספקלריה אותיות נ - ת (ק, קריאת שמע על המטה) 0.8437, 4) אספקלריה אותיות נ - ת (same reference) 0.8437, 5) ליקוטי הלכות (הלכות קריאת שמע שעל המטה) 0.8247.
- Hybrid (AFTER): 30 loaded; sources both=3, lexical=12, semantic=15. First 5: סידור חב"ד לימות החול [both], דור המלקטים על יורה דעה [both], מנורת המאור [both], בלבבי משכן אבנה - ד [lexical], פסקי הסידור [semantic] — badges as in the table, i.e. the hybrid badges are unchanged.
- First search took 20–22 s (cold), the hybrid one 1 s.

## PNGs (branch qa-shots/6660-real, commit c2925f920f94762f9cccabb1c662477fb17dab7c, at root)
```
after_hybrid.png 1280x800 135272B
after_semantic_only.png 1280x800 115073B
before_semantic_only.png 1280x800 120812B
cards_before_after.png 1860x465 65337B
```
- `cards_before_after.png`: crop 926x465+16+160 (= union of the first 3 cards' ResultCardFrame rects: BEFORE L16 T160 R942 B625, AFTER L16 T160 R942 B622) of before_semantic_only (left) | 8px grey divider | after_semantic_only (right). `compare -metric AE` between the two crops: 37538 px differ. Window coords = image coords.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
semantic availability at start: phase=needsDownload consent=true usable=false installedDataUsable=false staged=true hidden=null failure=null:null progress=-
semantic data not ready: running the app install job (enableAndDownload)
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 0/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 0/1929259329 step=1/3 checking=true staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 0/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 42625431/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 42625431/1929259329 step=1/3 checking=true staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 42625431/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44816793/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44816793/1929259329 step=1/3 checking=true staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44816793/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44820785/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44820785/1929259329 step=1/3 checking=true staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=model 44820785/1929259329 step=1/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=vectors 44821419/1929259329 step=2/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=vectors 44821419/1929259329 step=2/3 checking=true staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=vectors 44821419/1929259329 step=2/3 checking=false staged=true
  availability phase=downloading consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=vectors 1929259329/1929259329 step=2/3 checking=false staged=true
  availability phase=installing consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=install 1929259329/1929259329 step=3/3 checking=false staged=true
  availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
install job finished in 40s: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=null catalogModelInstalled=false
vectors info: SemanticVectorsSummary(true, 0e87cbd9570c35cdf4c9163310b08cd1508bc22dbd8f7baf8cb9aff2920043f3, otzaria/Meivin-Embed-QA491-native256, 41, v41-20261126162443, 1, [SemanticSegmentSummary(a770746a3b0c9ca0ff7574b6ac3f27df, base, 0, 41, 2041049540)], 2041049540, false, false)
before/semantic_only nav rail "חיפוש" items=1 iconButtons=1
before/semantic_only search dialog open=true
before/semantic_only semantic mode segment found=1; tapping it
before/semantic_only smart mode panel shown; availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
before/semantic_only chip "שלב גם התאמה מילולית" found=1 selected=true wanted=false
before/semantic_only toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=false groupIdentical.selected=true field="קריאת שמע על המיטה"
before/semantic_only submit buttons=1
before/semantic_only search done in 22s status=loaded items=30 morePages=true onlyLexical=false isDebugPreview=false message=null options.includeLexical=false options.query="קריאת שמע על המיטה" tab.options.includeLexical=false tabTitle="חיפוש חכם: קריאת שמע על המיטה"
before/semantic_only item sources: {semantic: 30}
before/semantic_only result 1: title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=semantic textStatus=ok semantic=0.9587 lexical=null fused=0.0164
before/semantic_only result 2: title="פסקי הסידור" reference="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8861 lexical=null fused=0.0159
before/semantic_only result 3: title="אספקלריה אותיות נ - ת" reference="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8437 lexical=null fused=0.0154
before/semantic_only result 4: title="אספקלריה אותיות נ - ת" reference="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8437 lexical=null fused=0.0152
before/semantic_only result 5: title="ליקוטי הלכות" reference="ליקוטי הלכות, אורח חיים, הלכות קריאת שמע שעל המטה" source=semantic textStatus=ok semantic=0.8247 lexical=null fused=0.0149
before/semantic_only cards built=5 screen=1280x800
before/semantic_only card rank=1 title="סידור חב"ד לימות החול" titleText="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=semantic rect=L16 T160 R942 B315 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
before/semantic_only card rank=2 title="פסקי הסידור" titleText="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic rect=L16 T315 R942 B470 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
before/semantic_only card rank=3 title="אספקלריה אותיות נ - ת" titleText="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic rect=L16 T470 R942 B625 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
before/semantic_only card rank=4 title="אספקלריה אותיות נ - ת" titleText="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic rect=L16 T625 R942 B749 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
before/semantic_only card rank=5 title="ליקוטי הלכות" titleText="ליקוטי הלכות, אורח חיים, הלכות קריאת שמע שעל המטה" source=semantic rect=L16 T749 R942 B873 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
before/semantic_only all badges on built cards: {התאמה לפי עניין: 5}
before/semantic_only first3cards rect=L16 T160 R942 B625
pre-shot semantic_only navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready semantic_only window=1280x800 view=1280x800 dpr=1.0
cards3 rect=L16 T160 R942 B625
finished
```
watch.log (before):
```
15:13:56 watching /tmp/shots_before
15:15:52 captured semantic_only wid=8388611 size=1280x800
15:15:53 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
semantic model: modelChoice=meivin activeModelChoice=meivin catalogLabel=null catalogModelInstalled=false
vectors info: SemanticVectorsSummary(true, 0e87cbd9570c35cdf4c9163310b08cd1508bc22dbd8f7baf8cb9aff2920043f3, otzaria/Meivin-Embed-QA491-native256, 41, v41-20261126162443, 1, [SemanticSegmentSummary(a770746a3b0c9ca0ff7574b6ac3f27df, base, 0, 41, 2041049540)], 2041049540, false, false)
after/semantic_only nav rail "חיפוש" items=1 iconButtons=1
after/semantic_only search dialog open=true
after/semantic_only semantic mode segment found=1; tapping it
after/semantic_only smart mode panel shown; availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
after/semantic_only chip "שלב גם התאמה מילולית" found=1 selected=false wanted=false
after/semantic_only toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=false groupIdentical.selected=true field="קריאת שמע על המיטה"
after/semantic_only submit buttons=1
after/semantic_only search done in 20s status=loaded items=30 morePages=true onlyLexical=false isDebugPreview=false message=null options.includeLexical=false options.query="קריאת שמע על המיטה" tab.options.includeLexical=false tabTitle="חיפוש חכם: קריאת שמע על המיטה"
after/semantic_only item sources: {semantic: 30}
after/semantic_only result 1: title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=semantic textStatus=ok semantic=0.9587 lexical=null fused=0.0164
after/semantic_only result 2: title="פסקי הסידור" reference="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8861 lexical=null fused=0.0159
after/semantic_only result 3: title="אספקלריה אותיות נ - ת" reference="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8437 lexical=null fused=0.0154
after/semantic_only result 4: title="אספקלריה אותיות נ - ת" reference="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8437 lexical=null fused=0.0152
after/semantic_only result 5: title="ליקוטי הלכות" reference="ליקוטי הלכות, אורח חיים, הלכות קריאת שמע שעל המטה" source=semantic textStatus=ok semantic=0.8247 lexical=null fused=0.0149
after/semantic_only cards built=5 screen=1280x800
after/semantic_only card rank=1 title="סידור חב"ד לימות החול" titleText="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=semantic rect=L16 T160 R942 B314 SemanticSourceLabel widgets=0 badgeTexts=[] textsStartingהתאמה=[]
after/semantic_only card rank=2 title="פסקי הסידור" titleText="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic rect=L16 T314 R942 B468 SemanticSourceLabel widgets=0 badgeTexts=[] textsStartingהתאמה=[]
after/semantic_only card rank=3 title="אספקלריה אותיות נ - ת" titleText="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic rect=L16 T468 R942 B622 SemanticSourceLabel widgets=0 badgeTexts=[] textsStartingהתאמה=[]
after/semantic_only card rank=4 title="אספקלריה אותיות נ - ת" titleText="אספקלריה אותיות נ - ת, ק, קריאת שמע על המטה" source=semantic rect=L16 T622 R942 B745 SemanticSourceLabel widgets=0 badgeTexts=[] textsStartingהתאמה=[]
after/semantic_only card rank=5 title="ליקוטי הלכות" titleText="ליקוטי הלכות, אורח חיים, הלכות קריאת שמע שעל המטה" source=semantic rect=L16 T745 R942 B868 SemanticSourceLabel widgets=0 badgeTexts=[] textsStartingהתאמה=[]
after/semantic_only all badges on built cards: {}
after/semantic_only first3cards rect=L16 T160 R942 B622
pre-shot semantic_only navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready semantic_only window=1280x800 view=1280x800 dpr=1.0
after/hybrid nav rail "חיפוש" items=1 iconButtons=1
after/hybrid search dialog open=true
after/hybrid smart mode panel shown; availability phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
after/hybrid chip "שלב גם התאמה מילולית" found=1 selected=false wanted=true
after/hybrid toggles read from widgets: includeLexical(chip "שלב גם התאמה מילולית").selected=true groupIdentical.selected=true field="קריאת שמע על המיטה"
after/hybrid submit buttons=1
after/hybrid search done in 1s status=loaded items=30 morePages=true onlyLexical=false isDebugPreview=false message=null options.includeLexical=true options.query="קריאת שמע על המיטה" tab.options.includeLexical=true tabTitle="חיפוש חכם: קריאת שמע על המיטה"
after/hybrid item sources: {both: 3, lexical: 12, semantic: 15}
after/hybrid result 1: title="סידור חב"ד לימות החול" reference="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=both textStatus=ok semantic=0.9587 lexical=2005.0000 fused=0.0318
after/hybrid result 2: title="דור המלקטים על יורה דעה" reference="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" source=both textStatus=ok semantic=0.7783 lexical=2005.0000 fused=0.0286
after/hybrid result 3: title="מנורת המאור" reference="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" source=both textStatus=ok semantic=0.6227 lexical=2005.0000 fused=0.0215
after/hybrid result 4: title="בלבבי משכן אבנה - ד" reference="בלבבי משכן אבנה - ד, פרק ו - יצירת קשר תמידי עם הרבש"ע, תפילה על כל פרט ופרט מהחיים" source=lexical textStatus=ok semantic=null lexical=2005.0000 fused=0.0161
after/hybrid result 5: title="פסקי הסידור" reference="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic textStatus=ok semantic=0.8861 lexical=null fused=0.0159
after/hybrid cards built=5 screen=1280x800
after/hybrid card rank=1 title="סידור חב"ד לימות החול" titleText="סידור חב"ד לימות החול, סדר קריאת שמע על המיטה" source=both rect=L16 T160 R942 B318 SemanticSourceLabel widgets=1 badgeTexts=[התאמה מילולית ולפי עניין] textsStartingהתאמה=[התאמה מילולית ולפי עניין]
after/hybrid card rank=2 title="דור המלקטים על יורה דעה" titleText="דור המלקטים על יורה דעה, סימן שמ"א – אונן, א] ברכות" source=both rect=L16 T318 R942 B445 SemanticSourceLabel widgets=1 badgeTexts=[התאמה מילולית ולפי עניין] textsStartingהתאמה=[התאמה מילולית ולפי עניין]
after/hybrid card rank=3 title="מנורת המאור" titleText="מנורת המאור, ב; פרק התפילה, קריאת שמע על המיטה" source=both rect=L16 T445 R942 B603 SemanticSourceLabel widgets=1 badgeTexts=[התאמה מילולית ולפי עניין] textsStartingהתאמה=[התאמה מילולית ולפי עניין]
after/hybrid card rank=4 title="בלבבי משכן אבנה - ד" titleText="בלבבי משכן אבנה - ד, פרק ו - יצירת קשר תמידי עם הרבש"ע, תפילה על כל פרט ופרט מהחיים" source=lexical rect=L16 T603 R942 B768 SemanticSourceLabel widgets=1 badgeTexts=[התאמה מילולית] textsStartingהתאמה=[התאמה מילולית]
after/hybrid card rank=5 title="פסקי הסידור" titleText="פסקי הסידור, סדר קריאת שמע על המטה" source=semantic rect=L16 T768 R942 B926 SemanticSourceLabel widgets=1 badgeTexts=[התאמה לפי עניין] textsStartingהתאמה=[התאמה לפי עניין]
after/hybrid all badges on built cards: {התאמה מילולית ולפי עניין: 3, התאמה מילולית: 1, התאמה לפי עניין: 1}
after/hybrid first3cards rect=L16 T160 R942 B603
pre-shot hybrid navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hybrid window=1280x800 view=1280x800 dpr=1.0
cards3 rect=L16 T160 R942 B603
finished
```
watch.log (after):
```
15:16:03 watching /tmp/shots_after
15:18:28 captured semantic_only wid=8388611 size=1280x800
15:18:48 captured hybrid wid=8388611 size=1280x800
15:18:49 finished
```

## What did not go as planned
1. **Flutter 3.50.1, not 3.47.9**: upstream/dev now declares `flutter: ">=3.50.1"` (pubspec) and the CI "Build (Linux)" job uses 3.50.1, so 3.47.9 cannot build it. Used `flutter_linux_3.50.1-stable.tar.xz` from storage.googleapis.com. SHOTS.md should be updated.
2. **Segfault at startup inside `flutter test -d linux`** (~4 s, every run; kernel: `segfault … in libflutter_linux_gtk.so`). gdb on the core: `unw_get_reg ← _Unwind_GetIP` (libflutter's bundled libunwind) ← `std::backtrace::Backtrace::capture` in `libsearch_engine.so` ← anyhow context on a rusqlite error ← `MagicDictionary::open` ← `SearchEngine::set_magic_dictionary_path`. Cause: this cloud shell exports `RUST_BACKTRACE=1`, so Rust captures a backtrace on that (handled) error and the unwinder resolved into libflutter crashes. Fix for the runs: `unset RUST_BACKTRACE RUST_LIB_BACKTRACE`. (Users don't have that variable, but any user who sets RUST_BACKTRACE would crash the same way — possibly worth an issue.) SHOTS.md should add the unset.
3. **The app's catalog steers smart search to a different model**: current dev fetches `raw.githubusercontent.com/Otzaria/otzaria/dev/assets/semantic/catalog.json` (revision 2, recommended profile "דעת" `daas-p256-e4l8-v2`, vectors prefix `vectors-daas-p256-windows-`). With it the install job only looks for Daas vectors via api.github.com (403 here) and fails: `failure=network: ClientException: GitHub API returned 403 …/releases?per_page=100&page=1`; the staged qa491 set is not a candidate. The Daas vector asset names cannot be discovered here (api.github.com and expanded_assets are 403). So, to use the qa491 assets this task specifies, the runs blocked only the catalog host for the app (`/etc/hosts` 0.0.0.0 raw.githubusercontent.com + that host added to NO_PROXY), and the cached `books/semantic-model-catalog.json` from the first attempt was deleted. The app then took its built-in path (catalog refresh failure is caught): `modelChoice=meivin activeModelChoice=meivin catalogLabel=null`, candidates windows→anchor, staged anchor (qa491) set adopted. /etc/hosts was restored afterwards. The card/badge UI under test does not depend on the model.
4. Old-releases paths: libavif15 and libdav1d6 are in `pool/universe`, not `pool/main` (first URL 404, fallback worked).
5. `at-spi2-core` and `gdb` were installed while diagnosing (2); not needed for the final runs. The pre-build `flutter build linux --debug` ended with "File modified during build" (test file added); `flutter test -d linux` rebuilt fine.
6. BEFORE was run several times before the successful run (crash in 2, then the catalog failure in 3, aborted before any shot); only the last run's PNG/log are used. AFTER ran once. No FLUTTER ERROR lines in the final runs.

## פסקה לשרשור ה-PR
צילומי מסך מהאפליקציה האמיתית בלינוקס (ספרייה v41, ממשק בעברית), עם חיפוש חכם אמיתי: מודל meivin‑qa491 int8 וסט הוקטורים `vectors-qa491-v41-20261126162443`, שהותקנו בתהליך ההתקנה של האפליקציה עצמה. השאילתה: "קריאת שמע על המיטה".
לפני התיקון (dev), בחיפוש "לפי עניין בלבד", כל כרטיס על המסך מסומן "התאמה לפי עניין" (כל 30 התוצאות שנטענו הן ממקור "לפי עניין"):
![לפני](https://github.com/dudua99/otzaria/raw/c2925f920f94762f9cccabb1c662477fb17dab7c/before_semantic_only.png)
אחרי התיקון, אותו חיפוש עם אותן תוצאות ובאותו סדר, והתווית לא מוצגת:
![אחרי](https://github.com/dudua99/otzaria/raw/c2925f920f94762f9cccabb1c662477fb17dab7c/after_semantic_only.png)
השוואה של שלושת הכרטיסים הראשונים (משמאל לפני, מימין אחרי):
![השוואה](https://github.com/dudua99/otzaria/raw/c2925f920f94762f9cccabb1c662477fb17dab7c/cards_before_after.png)
בחיפוש המשולב, עם "שלב גם התאמה מילולית", התוויות עדיין מוצגות: "התאמה מילולית ולפי עניין", "התאמה מילולית" ו"התאמה לפי עניין":
![משולב](https://github.com/dudua99/otzaria/raw/c2925f920f94762f9cccabb1c662477fb17dab7c/after_hybrid.png)

## Test file used (local only, integration_test/shots_6660_test.dart)
```dart
// Local-only helper for the #6660 screenshots (never committed).
// Drives the real Otzaria Linux app with a real smart (semantic) search;
// shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6660_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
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
      prog == 0 &&
      snacks == 0 &&
      (allowDialog || dialogs == 0);
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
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

  testWidgets('smart search source badge (#6660) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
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
      a = await repo.refresh();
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

    Rect? cards3;
    void logCards(String label) {
      final cards = find.byType(SemanticResultCard).evaluate().toList();
      final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
      _note('$label cards built=${cards.length} screen=${screen.width.round()}x${screen.height.round()}');
      Rect? union;
      final sorted = cards
          .map((e) => e.widget as SemanticResultCard)
          .toList()
        ..sort((x, y) => x.rank.compareTo(y.rank));
      for (final w in sorted) {
        if (w.rank > 5) continue;
        final card = find.byWidget(w);
        final frame = find.ancestor(of: card, matching: find.byType(ResultCardFrame));
        final rect = frame.evaluate().isEmpty
            ? _rectOf(card.evaluate().first)
            : _rectOf(frame.evaluate().first);
        if (w.rank <= 3 && rect != null) {
          union = union == null ? rect : union.expandToInclude(rect);
        }
        final labels = find.descendant(of: card, matching: find.byType(SemanticSourceLabel));
        final badgeTexts = _textsUnder(labels);
        final all = _textsUnder(card);
        final badgeLike = all
            .where((t) => t.startsWith('התאמה'))
            .toList();
        _note(
          '$label card rank=${w.rank} title="${w.item.title}" titleText="${w.titleText}" source=${w.item.source.name} '
          'rect=${rect == null ? '-' : _r(rect)} SemanticSourceLabel widgets=${labels.evaluate().length} '
          'badgeTexts=$badgeTexts textsStartingהתאמה=$badgeLike',
        );
      }
      final allBadges = <String, int>{};
      for (final e in find.byType(SemanticSourceLabel).evaluate()) {
        final t = _textsUnder(find.byWidget(e.widget)).join('|');
        allBadges[t] = (allBadges[t] ?? 0) + 1;
      }
      _note('$label all badges on built cards: $allBadges');
      if (union != null) {
        cards3 = union;
        _note('$label first3cards rect=${_r(union)}');
      }
    }

    // 1. smart search, "לפי עניין בלבד" (lexical OFF)
    await runSearch('$_phase/semantic_only', false);
    logCards('$_phase/semantic_only');
    await _shot(tester, 'semantic_only');

    if (_phase == 'after') {
      // 2. hybrid (lexical ON)
      await runSearch('after/hybrid', true);
      logCards('after/hybrid');
      await _shot(tester, 'hybrid');
    }
    _note('cards3 rect=${cards3 == null ? '-' : _r(cards3!)}');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
