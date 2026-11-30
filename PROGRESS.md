# lib-2911 progress (rerun 30.11) — 2026-11-30 14:55:26 UTC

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
Info: (DatabaseGenerator) Book 7968 'חברותא על קידושין': 8000/11513 lines (69%)
Info: (DatabaseGenerator) Book 7968 'חברותא על קידושין': 10000/11513 lines (86%)
Info: (DatabaseGenerator) Book 7969 'חברותא על ראש השנה': 1000/5373 lines (18%)
Info: (DatabaseGenerator) Book 7969 'חברותא על ראש השנה': 2000/5373 lines (37%)
Info: (DatabaseGenerator) Book 7969 'חברותא על ראש השנה': 3000/5373 lines (55%)
Info: (DatabaseGenerator) Book 7969 'חברותא על ראש השנה': 4000/5373 lines (74%)
Info: (DatabaseGenerator) Book 7969 'חברותא על ראש השנה': 5000/5373 lines (93%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 2000/15419 lines (12%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 4000/15419 lines (25%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 6000/15419 lines (38%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 8000/15419 lines (51%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 10000/15419 lines (64%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 12000/15419 lines (77%)
Info: (DatabaseGenerator) Book 7971 'חברותא על שבת': 14000/15419 lines (90%)
Info: (DatabaseGenerator) books 2153/2831 (76.0%) · lines 3.5M · toc 581.9K · elapsed 2:40:29 · eta ~50:32
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6444        1709          12        8390        9642
Swap:              0           0           0
/dev/vda        252G   39G   31G  56% /
 14:55:26 up  4:04,  0 user,  load average: 1.16, 1.23, 1.19
```
