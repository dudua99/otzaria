# lib-2911 progress (rerun 2, 01.12) — 2026-12-01 09:20:11 UTC

## Notes
- 09:00 UTC rerun 2 started (fresh container). Inputs re-downloaded, sha256 verified: Sefaria 6c6a7adb…, otzaria_latest.zip 7aa72f6b…, ForDB a2500c01…. acronymizer 20261125.72 = still the newest tag of Otzaria/SeforimAcronymizer (so it was the latest when v41 was built), sha256 8eefc174…; lexical v0.5.0.
- 09:18 v1 build started (code adb91b28 + local workarounds).

## v1 markers
```
2026-12-01 09:18:22 START sefaria phase (/home/user/work/SeforimLibrary adb91b28, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract)
```
### current log tail (build_v1.log)
```
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:pluginDescriptors
> Task :buildSrc:processResources NO-SOURCE
> Task :buildSrc:compileKotlin
> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:classes UP-TO-DATE

> Task :buildSrc:jar
:jar: No valid plugin descriptors were found in META-INF/gradle-plugins

> Configure project :cli
Native cleanup transform registered for Linux amd64
  Keeping: com/sun/jna/linux-x86-64, linux/amd64, org/sqlite/native/Linux/x86_64
  Removing 67 platform-specific native folders
```
## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        2378       12879          12        1128       13708
Swap:              0           0           0
/dev/vda        252G   19G   51G  27% /
 09:20:11 up 11 min,  0 user,  load average: 1.85, 0.65, 0.27
```
