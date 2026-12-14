DONE

# 6893fd — real-app shots (Linux build on Xvfb, library v41-20261126162443)

- OS: Ubuntu 24.04.5 LTS, native build, Flutter 3.50.1, WPE SDK 2.48.7 (+ lunar compat libs per SHOTS.md), Hebrew locale (he_IL.UTF-8)
- BEFORE = upstream/dev 85421b55e7b2ccb113877cf31895a0b3ebc27db3
- AFTER = feat/library-filters-one-row-6893 commits 6ab2ec8b5 + f161aecc7 cherry-picked on the same dev (local 1a04cbe8f1a474d0c1d5eae4119f74e3d0e420c9)
- Window 1280x800 and 900x800, DPR 1, library search query: שפת אמת
- compare_*_filters.png: top = before, bottom = after (crop y=80..190 of the window)

## [SHOTS] log BEFORE
```
paths lib=/root/.local/share/otzaria/books
library text fields=1
light_1280 matchRect=Rect.fromLTRB(681.4, 96.0, 955.4, 138.0) topicsRect=Rect.fromLTRB(697.4, 138.0, 939.3, 180.0) sameRow=false dividerBetween=0
light_1280 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
light_1280 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready light_1280 window=1280x800 indexingTexts=0 progress=0
light_900 matchRect=Rect.fromLTRB(424.9, 96.0, 698.9, 138.0) topicsRect=Rect.fromLTRB(440.9, 138.0, 682.8, 180.0) sameRow=false dividerBetween=0
light_900 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready light_900 window=900x800 indexingTexts=0 progress=0
dark_1280 matchRect=Rect.fromLTRB(681.4, 96.0, 955.4, 138.0) topicsRect=Rect.fromLTRB(697.4, 138.0, 939.3, 180.0) sameRow=false dividerBetween=0
dark_1280 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
dark_1280 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready dark_1280 window=1280x800 indexingTexts=0 progress=0
dark_900 matchRect=Rect.fromLTRB(424.9, 96.0, 698.9, 138.0) topicsRect=Rect.fromLTRB(440.9, 138.0, 682.8, 180.0) sameRow=false dividerBetween=0
dark_900 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready dark_900 window=900x800 indexingTexts=0 progress=0
finished
```
## [SHOTS] log AFTER
```
paths lib=/root/.local/share/otzaria/books
library text fields=1
light_1280 matchRect=Rect.fromLTRB(802.8, 96.0, 1076.9, 138.0) topicsRect=Rect.fromLTRB(559.9, 96.0, 801.8, 138.0) sameRow=true dividerBetween=1
light_1280 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
light_1280 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready light_1280 window=1280x800 indexingTexts=0 progress=0
light_900 matchRect=Rect.fromLTRB(424.9, 96.0, 698.9, 138.0) topicsRect=Rect.fromLTRB(440.9, 138.0, 682.8, 180.0) sameRow=false dividerBetween=0
light_900 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
light_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready light_900 window=900x800 indexingTexts=0 progress=0
dark_1280 matchRect=Rect.fromLTRB(802.8, 96.0, 1076.9, 138.0) topicsRect=Rect.fromLTRB(559.9, 96.0, 801.8, 138.0) sameRow=true dividerBetween=1
dark_1280 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
dark_1280 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready dark_1280 window=1280x800 indexingTexts=0 progress=0
dark_900 matchRect=Rect.fromLTRB(424.9, 96.0, 698.9, 138.0) topicsRect=Rect.fromLTRB(440.9, 138.0, 682.8, 180.0) sameRow=false dividerBetween=0
dark_900 chip labels=[שם הספר (12), כינוי (11), תיקיות (1), תלמוד בבלי, חסידות, אחרונים]
dark_900 nav labels=[ספרייה:2, איתור:1, עיון:1, חיפוש:1, כלים:1, הגדרות:1]
ready dark_900 window=900x800 indexingTexts=0 progress=0
finished
```
## watch.log
```
20:36:31 watching /tmp/shots_before
20:38:33 captured light_1280 wid=8388611 size=1280x800
20:38:40 captured light_900 wid=8388611 size=900x800
20:38:47 captured dark_1280 wid=8388611 size=1280x800
20:38:54 captured dark_900 wid=8388611 size=900x800
20:38:55 finished
20:47:16 watching /tmp/shots_after
20:48:11 captured light_1280 wid=8388611 size=1280x800
20:48:18 captured light_900 wid=8388611 size=900x800
20:48:25 captured dark_1280 wid=8388611 size=1280x800
20:48:32 captured dark_900 wid=8388611 size=900x800
20:48:34 finished
```
## files
- after_dark_1280.png 1280x800
- after_dark_900.png 900x800
- after_light_1280.png 1280x800
- after_light_900.png 900x800
- before_dark_1280.png 1280x800
- before_dark_900.png 900x800
- before_light_1280.png 1280x800
- before_light_900.png 900x800
- compare_dark_1280_filters.png 1280x220
- compare_dark_900_filters.png 900x220
- compare_light_1280_filters.png 1280x220
- compare_light_900_filters.png 900x220
- shots_6893_test.dart.txt (the local-only screenshot test)
