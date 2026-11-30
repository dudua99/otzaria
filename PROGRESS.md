# lib-2911 progress (rerun 30.11) — 2026-11-30 14:25:24 UTC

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
Info: (DatabaseGenerator) Book 7865 'איזהו מקומן על בכורות': 12000/12696 lines (94%)
Info: (DatabaseGenerator) books 2047/2831 (72.3%) · lines 2.8M · toc 487.1K · elapsed 2:09:38 · eta ~49:38
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 1000/8062 lines (12%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 2000/8062 lines (24%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 3000/8062 lines (37%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 4000/8062 lines (49%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 5000/8062 lines (62%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 6000/8062 lines (74%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 7000/8062 lines (86%)
Info: (DatabaseGenerator) Book 7866 'איזהו מקומן על זבחים': 8000/8062 lines (99%)
Info: (DatabaseGenerator) Book 7867 'איזהו מקומן על חולין': 3000/26147 lines (11%)
Info: (DatabaseGenerator) Book 7867 'איזהו מקומן על חולין': 6000/26147 lines (22%)
Info: (DatabaseGenerator) Book 7867 'איזהו מקומן על חולין': 9000/26147 lines (34%)
Info: (DatabaseGenerator) Book 7867 'איזהו מקומן על חולין': 12000/26147 lines (45%)
Info: (DatabaseGenerator) Book 7867 'איזהו מקומן על חולין': 15000/26147 lines (57%)
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6319        1721          12        8503        9767
Swap:              0           0           0
/dev/vda        252G   39G   31G  56% /
 14:25:24 up  3:34,  0 user,  load average: 1.17, 1.19, 1.18
```
