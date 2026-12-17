DONE

# 6893n — real-app shots (Linux build on Xvfb, library v41-20261126162443)

- OS: Ubuntu 24.04.5 LTS native, Flutter 3.50.1, WPE SDK 2.48.7 (+ lunar compat libs per SHOTS.md), LANG=he_IL.UTF-8, RUST_BACKTRACE unset; NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
- Library v41 DB only (parts 9ab3a8f4…/ae0cd413…, combined f768b8f8… verified), no search index, auto index off
- BEFORE = upstream/dev 9497f8c6140a49261f78b0b00f5a48fd8fc6ad74 (run 2; run 1 showed the first-start 'אינדוקס ספרים' toast, not pushed)
- AFTER = branch feat/library-names-path-second-line-6893 head d72e20d95602f99378e22d1057125a77955d4be0 (2 commits directly on the same dev)
- Window 1600x900 and 900x900, DPR 1; library search queries: 'שולחן ערוך' (shulchan_*), 'באר היטב' (beer_*); grid view
- compare_*.png: top = before, red line, bottom = after (window crop y=100..330)

## [SHOTS] log BEFORE
```
paths lib=/root/.local/share/otzaria/books
library text fields=1
shulchan_light_1600 compactShelves=2 books=100
shulchan_light_1600 shelf title="שולחן ערוך" path="הלכה" card=290x54 texts=["שולחן ערוך" 1389,177-1471,201 cut=false, "הלכה" 1266,181-1381,197 cut=false, "" 1245,181-1260,196 cut=false]
shulchan_light_1600 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=290x54 texts=["שולחן ערוך הרב" 1053,177-1167,201 cut=false, "הלכה, אחרונים" 930,181-1045,197 cut=false, "" 909,181-924,196 cut=false]
shulchan_light_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_light_1600 window=1600x900 indexingTexts=0 progress=0
shulchan_light_900 compactShelves=2 books=100
shulchan_light_900 shelf title="שולחן ערוך" path="הלכה" card=214x37 texts=["שולחן ערוך" 694,249-771,273 cut=true, "הלכה" 609,253-686,269 cut=false, "" 587,253-602,268 cut=false]
shulchan_light_900 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=214x37 texts=["שולחן ערוך הרב" 466,249-543,273 cut=true, "הלכה, אחרונים" 381,253-458,269 cut=true, "" 359,253-374,268 cut=false]
shulchan_light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_light_900 window=900x900 indexingTexts=0 progress=0
shulchan_dark_1600 compactShelves=2 books=100
shulchan_dark_1600 shelf title="שולחן ערוך" path="הלכה" card=290x54 texts=["שולחן ערוך" 1389,177-1471,201 cut=false, "הלכה" 1266,181-1381,197 cut=false, "" 1245,181-1260,196 cut=false]
shulchan_dark_1600 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=290x54 texts=["שולחן ערוך הרב" 1053,177-1167,201 cut=false, "הלכה, אחרונים" 930,181-1045,197 cut=false, "" 909,181-924,196 cut=false]
shulchan_dark_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_dark_1600 window=1600x900 indexingTexts=0 progress=0
shulchan_dark_900 compactShelves=2 books=100
shulchan_dark_900 shelf title="שולחן ערוך" path="הלכה" card=214x37 texts=["שולחן ערוך" 694,249-771,273 cut=true, "הלכה" 609,253-686,269 cut=false, "" 587,253-602,268 cut=false]
shulchan_dark_900 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=214x37 texts=["שולחן ערוך הרב" 466,249-543,273 cut=true, "הלכה, אחרונים" 381,253-458,269 cut=true, "" 359,253-374,268 cut=false]
shulchan_dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_dark_900 window=900x900 indexingTexts=0 progress=0
beer_light_1600 compactShelves=1 books=5
beer_light_1600 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=294x54 texts=["באר היטב" 1414,177-1483,201 cut=false, "הלכה, שולחן ערוך, מפרשים" 1289,181-1406,197 cut=true, "" 1267,182-1282,197 cut=false]
beer_light_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_light_1600 window=1600x900 indexingTexts=0 progress=0
beer_light_900 compactShelves=1 books=5
beer_light_900 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=220x37 texts=["באר היטב" 714,169-783,193 cut=false, "הלכה, שולחן ערוך, מפרשים" 626,173-706,189 cut=true, "" 604,173-619,188 cut=false]
beer_light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_light_900 window=900x900 indexingTexts=0 progress=0
beer_dark_1600 compactShelves=1 books=5
beer_dark_1600 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=294x54 texts=["באר היטב" 1414,177-1483,201 cut=false, "הלכה, שולחן ערוך, מפרשים" 1289,181-1406,197 cut=true, "" 1267,182-1282,197 cut=false]
beer_dark_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_dark_1600 window=1600x900 indexingTexts=0 progress=0
beer_dark_900 compactShelves=1 books=5
beer_dark_900 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=220x37 texts=["באר היטב" 714,169-783,193 cut=false, "הלכה, שולחן ערוך, מפרשים" 626,173-706,189 cut=true, "" 604,173-619,188 cut=false]
beer_dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_dark_900 window=900x900 indexingTexts=0 progress=0
finished
```
## [SHOTS] log AFTER
```
paths lib=/root/.local/share/otzaria/books
library text fields=1
shulchan_light_1600 compactShelves=2 books=100
shulchan_light_1600 shelf title="שולחן ערוך" path="הלכה" card=290x54 texts=["שולחן ערוך" 1233,169-1471,193 cut=false, "הלכה" 1233,193-1471,209 cut=false, "" 1212,181-1227,196 cut=false]
shulchan_light_1600 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=290x54 texts=["שולחן ערוך הרב" 930,169-1167,193 cut=false, "הלכה, אחרונים" 930,193-1167,209 cut=false, "" 908,181-923,196 cut=false]
shulchan_light_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_light_1600 window=1600x900 indexingTexts=0 progress=0
shulchan_light_900 compactShelves=2 books=100
shulchan_light_900 shelf title="שולחן ערוך" path="הלכה" card=214x48 texts=["שולחן ערוך" 609,246-771,270 cut=false, "הלכה" 609,270-771,286 cut=false, "" 587,259-602,274 cut=false]
shulchan_light_900 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=214x48 texts=["שולחן ערוך הרב" 381,246-543,270 cut=false, "הלכה, אחרונים" 381,270-543,286 cut=false, "" 359,259-374,274 cut=false]
shulchan_light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_light_900 window=900x900 indexingTexts=0 progress=0
shulchan_dark_1600 compactShelves=2 books=100
shulchan_dark_1600 shelf title="שולחן ערוך" path="הלכה" card=290x54 texts=["שולחן ערוך" 1233,169-1471,193 cut=false, "הלכה" 1233,193-1471,209 cut=false, "" 1212,181-1227,196 cut=false]
shulchan_dark_1600 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=290x54 texts=["שולחן ערוך הרב" 930,169-1167,193 cut=false, "הלכה, אחרונים" 930,193-1167,209 cut=false, "" 908,181-923,196 cut=false]
shulchan_dark_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_dark_1600 window=1600x900 indexingTexts=0 progress=0
shulchan_dark_900 compactShelves=2 books=100
shulchan_dark_900 shelf title="שולחן ערוך" path="הלכה" card=214x48 texts=["שולחן ערוך" 609,246-771,270 cut=false, "הלכה" 609,270-771,286 cut=false, "" 587,259-602,274 cut=false]
shulchan_dark_900 shelf title="שולחן ערוך הרב" path="הלכה, אחרונים" card=214x48 texts=["שולחן ערוך הרב" 381,246-543,270 cut=false, "הלכה, אחרונים" 381,270-543,286 cut=false, "" 359,259-374,274 cut=false]
shulchan_dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready shulchan_dark_900 window=900x900 indexingTexts=0 progress=0
beer_light_1600 compactShelves=1 books=5
beer_light_1600 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=294x54 texts=["באר היטב" 1241,169-1483,193 cut=false, "הלכה, שולחן ערוך, מפרשים" 1241,193-1483,209 cut=false, "" 1220,182-1235,197 cut=false]
beer_light_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_light_1600 window=1600x900 indexingTexts=0 progress=0
beer_light_900 compactShelves=1 books=5
beer_light_900 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=220x48 texts=["באר היטב" 615,166-783,190 cut=false, "הלכה, שולחן ערוך, מפרשים" 615,190-783,206 cut=false, "" 593,179-608,194 cut=false]
beer_light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_light_900 window=900x900 indexingTexts=0 progress=0
beer_dark_1600 compactShelves=1 books=5
beer_dark_1600 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=294x54 texts=["באר היטב" 1241,169-1483,193 cut=false, "הלכה, שולחן ערוך, מפרשים" 1241,193-1483,209 cut=false, "" 1220,182-1235,197 cut=false]
beer_dark_1600 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_dark_1600 window=1600x900 indexingTexts=0 progress=0
beer_dark_900 compactShelves=1 books=5
beer_dark_900 shelf title="באר היטב" path="הלכה, שולחן ערוך, מפרשים" card=220x48 texts=["באר היטב" 615,166-783,190 cut=false, "הלכה, שולחן ערוך, מפרשים" 615,190-783,206 cut=false, "" 593,179-608,194 cut=false]
beer_dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready beer_dark_900 window=900x900 indexingTexts=0 progress=0
finished
```
## watch.log
```
08:04:13 watching /tmp/shots_before
08:05:02 captured shulchan_light_1600 wid=8388611 size=1600x900
08:05:09 captured shulchan_light_900 wid=8388611 size=900x900
08:05:17 captured shulchan_dark_1600 wid=8388611 size=1600x900
08:05:25 captured shulchan_dark_900 wid=8388611 size=900x900
08:05:38 captured beer_light_1600 wid=8388611 size=1600x900
08:05:45 captured beer_light_900 wid=8388611 size=900x900
08:05:52 captured beer_dark_1600 wid=8388611 size=1600x900
08:05:59 captured beer_dark_900 wid=8388611 size=900x900
08:06:00 finished
07:59:28 watching /tmp/shots_after
08:01:28 captured shulchan_light_1600 wid=8388611 size=1600x900
08:01:35 captured shulchan_light_900 wid=8388611 size=900x900
08:01:44 captured shulchan_dark_1600 wid=8388611 size=1600x900
08:01:51 captured shulchan_dark_900 wid=8388611 size=900x900
08:02:04 captured beer_light_1600 wid=8388611 size=1600x900
08:02:11 captured beer_light_900 wid=8388611 size=900x900
08:02:18 captured beer_dark_1600 wid=8388611 size=1600x900
08:02:25 captured beer_dark_900 wid=8388611 size=900x900
08:02:26 finished
```
## PNGs
```
after_beer_dark_1600.png 1600x900
after_beer_dark_900.png 900x900
after_beer_light_1600.png 1600x900
after_beer_light_900.png 900x900
after_shulchan_dark_1600.png 1600x900
after_shulchan_dark_900.png 900x900
after_shulchan_light_1600.png 1600x900
after_shulchan_light_900.png 900x900
before_beer_dark_1600.png 1600x900
before_beer_dark_900.png 900x900
before_beer_light_1600.png 1600x900
before_beer_light_900.png 900x900
before_shulchan_dark_1600.png 1600x900
before_shulchan_dark_900.png 900x900
before_shulchan_light_1600.png 1600x900
before_shulchan_light_900.png 900x900
compare_beer_dark_1600.png 1600x466
compare_beer_dark_900.png 900x466
compare_beer_light_1600.png 1600x466
compare_beer_light_900.png 900x466
compare_shulchan_dark_1600.png 1600x466
compare_shulchan_dark_900.png 900x466
compare_shulchan_light_1600.png 1600x466
compare_shulchan_light_900.png 900x466
```
