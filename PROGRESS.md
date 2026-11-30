# lib-2911 progress (rerun 30.11) — 2026-11-30 12:55:17 UTC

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
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 3000/8784 lines (34%)
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 4000/8784 lines (45%)
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 5000/8784 lines (56%)
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 6000/8784 lines (68%)
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 7000/8784 lines (79%)
Info: (DatabaseGenerator) Book 6282 'ברכי יוסף על אורח חיים': 8000/8784 lines (91%)
Info: (DatabaseGenerator) books 464/2831 (16.3%) · lines 776.8K · toc 161.9K · elapsed 37:12 · eta ~3:09:47
Info: (DatabaseGenerator) Book 6288 'דברי המשפט': 1000/5578 lines (17%)
Info: (DatabaseGenerator) Book 6288 'דברי המשפט': 2000/5578 lines (35%)
Info: (DatabaseGenerator) Book 6288 'דברי המשפט': 3000/5578 lines (53%)
Info: (DatabaseGenerator) Book 6288 'דברי המשפט': 4000/5578 lines (71%)
Info: (DatabaseGenerator) Book 6288 'דברי המשפט': 5000/5578 lines (89%)
Info: (DatabaseGenerator) books 476/2831 (16.8%) · lines 795.8K · toc 167.5K · elapsed 38:13 · eta ~3:09:06
Info: (DatabaseGenerator) books 491/2831 (17.3%) · lines 821.6K · toc 171.6K · elapsed 39:17 · eta ~3:07:14
Info: (DatabaseGenerator) books 507/2831 (17.9%) · lines 844.6K · toc 176.7K · elapsed 40:25 · eta ~3:05:18
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        5950        1721          12        8871       10137
Swap:              0           0           0
/dev/vda        252G   36G   34G  52% /
 12:55:17 up  2:04,  0 user,  load average: 1.10, 1.08, 1.16
```
