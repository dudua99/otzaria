# lib-2911 progress (rerun 30.11) — 2026-11-30 13:25:19 UTC

## Notes
- 10:55 UTC rerun started; v1 (v41 inputs, all sha256 verified) building
- v2a inputs ready: ForDB 50a97fab (9 shipped diffs applied, book_info.csv offsets +4/+4/+7/+7), Otzaria tree = v41 + 128 moves + metadata/SourcesBooks/links/manifest; code adb91b28+b8c8da21 (cherry-pick clean). Queue: v1 -> compress v1 -> v2a -> compress -> patch -> v2c
- 12:20 #6236 commit 31efa102 on otzaria-library main 8b61469c (3 book_moves rows); ForDB v2c b21c4894. #6170: no verified mapping -> findings only, v2c code = adb91b28

## v1 markers
```
2026-11-30 10:54:58 START sefaria phase
2026-11-30 12:10:35 END sefaria phase; snapshot
2026-11-30 12:10:57 START rest
```
### v1 log tail
```
Info: (DatabaseGenerator) Book 6650 'ספר משכנות הרועים': 4000/5192 lines (77%)
Info: (DatabaseGenerator) Book 6650 'ספר משכנות הרועים': 5000/5192 lines (96%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 2000/15416 lines (12%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 4000/15416 lines (25%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 6000/15416 lines (38%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 8000/15416 lines (51%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 10000/15416 lines (64%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 12000/15416 lines (77%)
Info: (DatabaseGenerator) Book 6655 'קובץ יסודות וחקירות': 14000/15416 lines (90%)
Info: (DatabaseGenerator) books 837/2831 (29.5%) · lines 1.4M · toc 300.6K · elapsed 1:09:45 · eta ~2:46:10
Info: (DatabaseGenerator) Book 6669 'שדי חמד כללים מערכות א-כ': 1000/5325 lines (18%)
Info: (DatabaseGenerator) Book 6669 'שדי חמד כללים מערכות א-כ': 2000/5325 lines (37%)
Info: (DatabaseGenerator) Book 6669 'שדי חמד כללים מערכות א-כ': 3000/5325 lines (56%)
Info: (DatabaseGenerator) Book 6669 'שדי חמד כללים מערכות א-כ': 4000/5325 lines (75%)
Info: (DatabaseGenerator) Book 6669 'שדי חמד כללים מערכות א-כ': 5000/5325 lines (93%)
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        5942        1735          12        8864       10144
Swap:              0           0           0
/dev/vda        252G   37G   33G  53% /
 13:25:19 up  2:34,  0 user,  load average: 1.10, 1.13, 1.15
```
