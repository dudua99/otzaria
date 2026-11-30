# lib-2911 progress (rerun 30.11) — 2026-11-30 13:55:21 UTC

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
Info: (DatabaseGenerator) books 1339/2831 (47.2%) · lines 1.9M · toc 375.0K · elapsed 1:32:41 · eta ~1:43:16
Info: (DatabaseGenerator) books 1365/2831 (48.2%) · lines 2.0M · toc 378.4K · elapsed 1:33:42 · eta ~1:40:36
Info: (DatabaseGenerator) books 1386/2831 (48.9%) · lines 2.0M · toc 380.7K · elapsed 1:34:47 · eta ~1:38:48
Info: (IdAllocator) Category key 'שו״ת/אחרונים/שות מהרשם' now holds 1472 (was unset)
Info: (DatabaseGenerator) books 1412/2831 (49.8%) · lines 2.0M · toc 383.7K · elapsed 1:35:48 · eta ~1:36:16
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 3000/21920 lines (13%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 6000/21920 lines (27%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 9000/21920 lines (41%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 12000/21920 lines (54%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 15000/21920 lines (68%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 18000/21920 lines (82%)
Info: (DatabaseGenerator) Book 7249 'שו״ת פרי עץ חיים': 21000/21920 lines (95%)
Info: (DatabaseGenerator) books 1431/2831 (50.5%) · lines 2.0M · toc 386.6K · elapsed 1:37:34 · eta ~1:35:27
Info: (DatabaseGenerator) books 1446/2831 (51.0%) · lines 2.1M · toc 388.7K · elapsed 1:38:37 · eta ~1:34:27
Info: (DatabaseGenerator) books 1469/2831 (51.8%) · lines 2.1M · toc 390.8K · elapsed 1:39:38 · eta ~1:32:21
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6253        1725          12        8564        9834
Swap:              0           0           0
/dev/vda        252G   38G   32G  55% /
 13:55:21 up  3:04,  0 user,  load average: 1.23, 1.21, 1.18
```
