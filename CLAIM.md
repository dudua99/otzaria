claim: lib-lib7315
started: 2026-12-16T13:21Z
instructions: cloud-notes LIB_BUILD.md + LIB_BUILD_RESUME2.md (env workarounds) + notes/lib7315.md
wip: wip/lib7315 (scripts + patch, pushed to dudua99/otzaria)
build inputs (v43-20261212161059 build_provenance.json): SeforimLibrary source_commit beabce5f (+SeforimMagicIndexer a5a0245b),
  sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb-sha256-50e77d9b...3524,
  acronymizer 20261208, allocator seed v42-20261206004418 buildstate.zst (all sha256-checked by dl.sh from prbody/lib16b-seforim build/dl.sh)
plan: v1 = beabce5f; v2 = beabce5f + fix (cherry-pick of fix/declared-base-per-section-7315). Sefaria phase run once (fix is in the
  post-process synthesizeSeifimAltToc stage, after the Sefaria phase), snapshot copied, then `rest` for v1 and v2, cmpdb.py, compress, producePatchAndVerify.
  Re-run: wip/lib7315 work/pipeline.sh (resumes by done.* markers) with work/run.sh, local workarounds = prbody/lib16b-seforim build/local_workarounds.diff.

done so far:
- 13:27Z inputs downloaded + verified; env workarounds applied; v1 Sefaria phase started (work/pipeline.sh)
next: write fix + tests on a clone of upstream otzaria 1ccca151 (branch fix/declared-base-per-section-7315), cherry-pick onto beabce5f as v2 tree, touch work/v2.ready

## auto heartbeat 2026-12-16T13:27:36Z
pipeline step: v1-sefaria
```
WARNING: Restricted methods will be blocked in a future release unless native access is enabled


Welcome to Gradle 9.8.0!

Here are the highlights of this release:
 - Java 27 support
 - Maven mirror settings reuse
 - Linked problem locations in build output

For more details see https://docs.gradle.org/9.8.0/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle do
Daemon will be stopped at the end of the build 
Calculating task graph as no cached configuration is available for tasks: :sefariasqlite:generateSefariaSqlite
               total        used        free      shared  buff/cache   available
Mem:              15           1           3           0          11          14
/dev/vda        252G   37G   33G  54% /
```
