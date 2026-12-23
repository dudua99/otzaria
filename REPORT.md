DONE

# 7961c — real-app verification log
dev 5d9aabf7e, Flutter 3.50.1, Ubuntu 24.04 native, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 (universe pool) + libjpeg62 (2.1.5 WITH_SIMD=OFF), library v44-20261218123905 (part sha256 = manifest), 1400x900.
Runs: full (regular 100/125/150 + pageshape 100; Xvfb hit the 30-min background limit during pageshape 125 → rerun) and full2 (pageshape 125/150).

## Results
```
OK   regular@100% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@100% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@100% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@100% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@100% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@100% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@125% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@125% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@125% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@125% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@125% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@125% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@150% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@150% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@150% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@150% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   regular@150% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" CombinedView+SplitedViewScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   regular@150% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@100% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@100% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@100% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@100% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@100% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@100% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@125% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@125% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@125% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@125% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@125% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@125% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@150% B1: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@150% B1: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@150% B2: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@150% B2: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
OK   pageshape@150% B3: location expected "שיט" → book="שולחן ערוך, אורח חיים" PageShapeScreen index=2722 title="סימן שיט" tooltip="סימן שיט"
OK   pageshape@150% B3: Tur expected "שיט" → book="טור" CombinedView+SplitedViewScreen index=669 title="אורח חיים, סימן שיט" tooltip="אורח חיים, סימן שיט"
```

## Log (full + full2)
```
scen=ABC height=900 lib=/root/.local/share/otzaria/books
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
regular@100%: opened book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0 continuous=false pageShape=false
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@100% B1 after jump: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
regular@100% B1: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.000, align 0.05006257822277847)
regular@100% B1: position topLine=2722 frac=0.000 visibleLines=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] isTarget=false hint=null window=2721..2729
regular@100% B1: last visible item 2729:0.914..1.061 bookLines=5554 (last line index 5553)
regular@100% B1: itemPositions(top 8)=[2721:-0.053..0.048, 2722:0.048..0.123, 2723:0.123..0.175, 2724:0.175..0.418, 2725:0.418..0.471, 2726:0.471..0.713, 2727:0.713..0.814, 2728:0.814..0.914]
regular@100% B1: bloc visibleIndices=[2722, 2723, 2724, 2725, 2726, 2727, 2728, 2729] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
regular@100% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
regular@100% B1: tooltips with book title={}
CHECK OK   regular@100% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
B1_regular_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B1_regular_jump window=1400x900
regular@100% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@100% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@100% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@100% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
B1_regular_tur: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B1_regular_tur window=1400x900
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
regular@100% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@100% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
CHECK OK   regular@100% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
regular@100% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@100% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@100% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@100% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@100% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
B2_regular_tur: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B2_regular_tur window=1400x900
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
regular@100% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@100% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
CHECK OK   regular@100% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
regular@100% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@100% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@100% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@100% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@100% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
regular@125%: opened book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25 continuous=false pageShape=false
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@125% B1 after jump: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
regular@125% B1: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.000, align 0.05006257822277847)
regular@125% B1: position topLine=2722 frac=0.000 visibleLines=[2722, 2723, 2724, 2725, 2726, 2727] isTarget=false hint=null window=2721..2727
regular@125% B1: last visible item 2727:0.925..1.048 bookLines=5554 (last line index 5553)
regular@125% B1: itemPositions(top 8)=[2721:-0.075..0.048, 2722:0.048..0.140, 2723:0.140..0.204, 2724:0.204..0.503, 2725:0.503..0.567, 2726:0.567..0.925, 2727:0.925..1.048]
regular@125% B1: bloc visibleIndices=[2722, 2723, 2724, 2725, 2726, 2727] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
regular@125% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
regular@125% B1: tooltips with book title={}
CHECK OK   regular@125% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
regular@125% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@125% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@125% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@125% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
regular@125% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@125% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
CHECK OK   regular@125% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
regular@125% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@125% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@125% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@125% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@125% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
regular@125% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@125% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
CHECK OK   regular@125% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
regular@125% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@125% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@125% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@125% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@125% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
regular@150%: opened book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5 continuous=false pageShape=false
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@150% B1 after jump: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
regular@150% B1: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.000, align 0.05006257822277847)
regular@150% B1: position topLine=2722 frac=0.000 visibleLines=[2722, 2723, 2724, 2725, 2726] isTarget=false hint=null window=2721..2726
regular@150% B1: last visible item 2726:0.874..1.369 bookLines=5554 (last line index 5553)
regular@150% B1: itemPositions(top 8)=[2721:-0.098..0.048, 2722:0.048..0.158, 2723:0.158..0.233, 2724:0.233..0.728, 2725:0.728..0.874, 2726:0.874..1.369]
regular@150% B1: bloc visibleIndices=[2722, 2723, 2724, 2725, 2726] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
regular@150% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
regular@150% B1: tooltips with book title={}
CHECK OK   regular@150% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
regular@150% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@150% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@150% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@150% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
regular@150% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@150% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
CHECK OK   regular@150% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
regular@150% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@150% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@150% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@150% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@150% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
regular@150% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
regular@150% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
CHECK OK   regular@150% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=CombinedView+SplitedViewScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
regular@150% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
regular@150% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
regular@150% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
regular@150% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   regular@150% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
pageshape@100%: opened book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0 continuous=false pageShape=true
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@100% B1 after jump: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
pageshape@100% B1: book="שולחן ערוך, אורח חיים" view=PageShapeScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.006, align 0.05)
pageshape@100% B1: position topLine=2722 frac=0.006 visibleLines=[2722, 2723, 2724, 2725, 2726] isTarget=false hint=null window=2721..2726
pageshape@100% B1: last visible item 2726:0.843..1.386 bookLines=5554 (last line index 5553)
pageshape@100% B1: itemPositions(top 8)=[2721:-0.095..0.046, 2722:0.046..0.152, 2723:0.152..0.226, 2724:0.226..0.702, 2725:0.702..0.843, 2726:0.843..1.386]
pageshape@100% B1: bloc visibleIndices=[2722] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
pageshape@100% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
pageshape@100% B1: tooltips with book title={}
CHECK OK   pageshape@100% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
B1_pageshape_jump: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B1_pageshape_jump window=1400x900
pageshape@100% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@100% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@100% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@100% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
B1_pageshape_tur: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B1_pageshape_tur window=1400x900
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
pageshape@100% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@100% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
CHECK OK   pageshape@100% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
pageshape@100% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@100% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@100% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@100% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@100% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
B2_pageshape_tur: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready B2_pageshape_tur window=1400x900
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
pageshape@100% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@100% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0
CHECK OK   pageshape@100% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=25.0"
pageshape@100% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@100% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@100% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@100% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@100% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
pageshape@125%: opened book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25 continuous=false pageShape=true
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
scen=ABC height=900 lib=/root/.local/share/otzaria/books
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
pageshape@125%: opened book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25 continuous=false pageShape=true
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@125% B1 after jump: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
pageshape@125% B1: book="שולחן ערוך, אורח חיים" view=PageShapeScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.005, align 0.05)
pageshape@125% B1: position topLine=2722 frac=0.005 visibleLines=[2722, 2723, 2724] isTarget=false hint=null window=2721..2724
pageshape@125% B1: last visible item 2724:0.266..1.019 bookLines=5554 (last line index 5553)
pageshape@125% B1: itemPositions(top 8)=[2721:-0.210..0.046, 2722:0.046..0.176, 2723:0.176..0.266, 2724:0.266..1.019]
pageshape@125% B1: bloc visibleIndices=[2722, 2723, 2724] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
pageshape@125% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
pageshape@125% B1: tooltips with book title={}
CHECK OK   pageshape@125% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
pageshape@125% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@125% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@125% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@125% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
pageshape@125% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@125% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
CHECK OK   pageshape@125% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
pageshape@125% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@125% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@125% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@125% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@125% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
pageshape@125% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@125% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25
CHECK OK   pageshape@125% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
pageshape@125% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@125% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@125% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@125% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@125% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
open "שולחן ערוך אורח חיים": candidates=[שולחן ערוך, אורח חיים#382, חק יעקב על שולחן ערוך אורח חיים#3872, בית מאיר על שולחן ערוך אורח חיים#5960, טורי זהב על שולחן ערוך אורח חיים#3843, כף החיים על שולחן ערוך אורח חיים#3819, אשל אברהם על שולחן ערוך אורח חיים#3814, באר הגולה על שולחן ערוך אורח חיים#3848, חכמת שלמה על שולחן ערוך, אורח חיים#3826]
open "שולחן ערוך אורח חיים": 17 ids=[382, 3872, 5960, 3843, 3819, 3814, 3848, 3826, 5975, 3874, 3810, 3816, 7504, 7505, 7506, 7507, 7508]
book "שולחן ערוך, אורח חיים" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים]
pageshape@150%: opened book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=0 currentTitle="" tabTooltip="" topBar=[שולחן ערוך, אורח חיים, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5 continuous=false pageShape=true
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@150% B1 after jump: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
pageshape@150% B1: book="שולחן ערוך, אורח חיים" view=PageShapeScreen tab.index=2722 target=null readingAnchor=(line 2722, frac 0.004, align 0.05)
pageshape@150% B1: position topLine=2722 frac=0.004 visibleLines=[2722, 2723, 2724] isTarget=false hint=null window=2721..2724
pageshape@150% B1: last visible item 2724:0.307..1.301 bookLines=5554 (last line index 5553)
pageshape@150% B1: itemPositions(top 8)=[2721:-0.257..0.046, 2722:0.046..0.201, 2723:0.201..0.307, 2724:0.307..1.301]
pageshape@150% B1: bloc visibleIndices=[2722] currentTitle="סימן שיט" showLeftPane=true showSplitView=true
pageshape@150% B1: top bar title texts=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]]
pageshape@150% B1: tooltips with book title={}
CHECK OK   pageshape@150% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
pageshape@150% B1: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@150% B1: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@150% B1: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@150% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "שיח]": entries=[[סימן שיח] דין המבשל בשבת, [סימן שיח] דין המבשל בשבת]
pageshape@150% B2 at "שיח]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2701 currentTitle="סימן שיח" tabTooltip="סימן שיח" topBar=[שולחן ערוך, אורח חיים, , סימן שיח, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@150% B2 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
CHECK OK   pageshape@150% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
pageshape@150% B2 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@150% B2: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@150% B2: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@150% B2: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@150% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
jump "תרע]": entries=[[סימן תרע] דברים האסורים והמותרים בחנוכה, [סימן תרע] דברים האסורים והמותרים בחנוכה]
pageshape@150% B3 at "תרע]": book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=5376 currentTitle="סימן תרע" tabTooltip="סימן תרע" topBar=[שולחן ערוך, אורח חיים, , סימן תרע, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
jump "שיט": entries=[[סימן שיט] דיני הבורר בשבת, [סימן שיט] דיני הבורר בשבת]
pageshape@150% B3 after jump to שיט: book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5
CHECK OK   pageshape@150% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
pageshape@150% B3 tabs before Tur: שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
pageshape@150% B3: Tur buttons=1
book "טור" loaded=true tabs=[TextBookTab:שולחן ערוך, אורח חיים, TextBookTab:טור]
pageshape@150% B3: after Tur: book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0
pageshape@150% B3: tabs=שולחן ערוך, אורח חיים@2722"סימן שיט" | טור@669"אורח חיים, סימן שיט"
CHECK OK   pageshape@150% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
RESULTS:
OK   pageshape@125% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
OK   pageshape@125% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
OK   pageshape@125% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
OK   pageshape@125% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
OK   pageshape@125% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=31.25"
OK   pageshape@125% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
OK   pageshape@150% B1: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
OK   pageshape@150% B1: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
OK   pageshape@150% B2: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
OK   pageshape@150% B2: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
OK   pageshape@150% B3: location expected "שיט" actual "book="שולחן ערוך, אורח חיים" view=PageShapeScreen index=2722 currentTitle="סימן שיט" tabTooltip="סימן שיט" topBar=[שולחן ערוך, אורח חיים, , סימן שיט, רבנו יוסף קארו [מרן הבית יוסף]] fontSize=37.5"
OK   pageshape@150% B3: Tur expected "שיט" actual "book="טור" view=CombinedView+SplitedViewScreen index=669 currentTitle="אורח חיים, סימן שיט" tabTooltip="אורח חיים, סימן שיט" topBar=[טור, , אורח חיים, סימן שיט, רבנו יעקב ב"ר אשר] fontSize=25.0"
finished
```

## watch.log
```
07:35:56 watching /tmp/w/shots_full
07:37:39 captured B1_regular_jump wid=8388611 size=1400x900
07:37:44 captured B1_regular_tur wid=8388611 size=1400x900
07:38:12 captured B2_regular_tur wid=8388611 size=1400x900
07:42:02 captured B1_pageshape_jump wid=8388611 size=1400x900
07:42:08 captured B1_pageshape_tur wid=8388611 size=1400x900
07:42:35 captured B2_pageshape_tur wid=8388611 size=1400x900
07:43:35 finished
```
