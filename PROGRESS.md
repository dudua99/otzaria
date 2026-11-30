# lib-2911 progress (rerun 30.11) — 2026-11-30 12:25:14 UTC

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
Info: (DatabaseGenerator) Book 5866 'דור המלקטים - עניינים כלליים': 5000/5598 lines (89%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 1000/6491 lines (15%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 2000/6491 lines (30%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 3000/6491 lines (46%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 4000/6491 lines (61%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 5000/6491 lines (77%)
Info: (DatabaseGenerator) Book 5868 'דור המלקטים על אבן העזר': 6000/6491 lines (92%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 20000/190453 lines (10%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 40000/190453 lines (21%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 60000/190453 lines (31%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 80000/190453 lines (42%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 100000/190453 lines (52%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 120000/190453 lines (63%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 140000/190453 lines (73%)
Info: (DatabaseGenerator) Book 5869 'דור המלקטים על אורח חיים': 160000/190453 lines (84%)
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        5849        1713          12        8985       10238
Swap:              0           0           0
/dev/vda        252G   36G   34G  51% /
 12:25:14 up  1:34,  0 user,  load average: 1.07, 1.22, 1.55
```
