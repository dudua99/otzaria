# lib-2911 progress (rerun 3, 01.12 evening) — 2026-12-01 18:49:53 UTC

## Notes
- 18:43 UTC rerun 3 started (fresh container; nothing of the 01.12 09:00 run survived). Inputs re-downloaded, sha256 verified: Sefaria 6c6a7adb…, otzaria_latest.zip 7aa72f6b…, ForDB a2500c01…. acronymizer 20261125.72 sha256 8eefc174… (tag 20261201 appeared only on 01.12, so 20261125.72 was the latest when v41 was built 26.11); lexical v0.5.0.
- ForDB re-zip of extracted v41 = a2500c01 ✔; v2a ForDB = 50a97fab ✔ (book_info.csv offsets +4/+4/+7/+7); v2c ForDB = b21c4894 ✔.
- v2a code: worktree adb91b28 + cherry-pick b8c8da21 (clean) + same local workarounds.
- 18:49 pipeline started detached (v1 -> compress v1 -> v2a -> compress -> patch -> v2c -> compress -> patch).

## Pipeline markers
```
2026-12-01 18:49:36 v1 build
-- v1
2026-12-01 18:49:36 START sefaria phase (/home/user/work/SeforimLibrary adb91b28, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract, seed -)
```
### current log tail (build_v1.log)
```
> Task :core:jvmJar UP-TO-DATE
> Task :sefariasqlite:jvmProcessResources UP-TO-DATE
> Task :sefariasqlite:processJvmMainResources SKIPPED
> Task :dao:compileKotlinJvm UP-TO-DATE
> Task :dao:compileJvmMainJava NO-SOURCE
> Task :dao:jvmMainClasses UP-TO-DATE
> Task :dao:jvmJar UP-TO-DATE
> Task :generator-common:compileKotlinJvm UP-TO-DATE
> Task :generator-common:compileJvmMainJava NO-SOURCE
> Task :generator-common:jvmMainClasses UP-TO-DATE
> Task :generator-common:jvmJar UP-TO-DATE
> Task :sefariasqlite:compileKotlinJvm UP-TO-DATE
> Task :sefariasqlite:compileJvmMainJava NO-SOURCE
> Task :sefariasqlite:jvmMainClasses UP-TO-DATE
> Task :sefariasqlite:jvmJar UP-TO-DATE
```
## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        1392        3227          12       11810       14694
Swap:              0           0           0
/dev/vda        252G   20G   49G  30% /
 18:49:53 up 6 min,  0 user,  load average: 2.00, 1.33, 0.58
```
