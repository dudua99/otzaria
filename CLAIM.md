claim: 8089a
time: 2026-12-23T12:10:54Z
worker: 99-U9
plan: measure #8089 find-ref on dev with real DB v44 per notes/8089a.md
instructions: WORKER.md + FIX.md + notes/8089a.md
wip: wip/fix-8089a (none yet)
next: get DB v44, run queries
progress 2026-12-23T12:23:04Z: dev 5d9aabf7e on real v44: "רן עז לה" -> only ר"ן נדרים עז (BUG STILL ON DEV). Root: 6902 חידושי הר"ן על ע"ז owns literal 'רן ע"ז'/'רן עבודה זרה' (exact r3), so _QueryScan.select drops the connector-alias hit of 2264 ר"ן על ע"ז ('רן על ע"ז'). Simulated adding 'רן ע"ז','רן עבודה זרה' to 2264 -> ר"ן ע"ז דף לה first, other 22 queries unchanged. Part 2 "עז לה ב" OK on dev.
next: SeforimAcronymizer patch (like 7849), prbody/8089a-fix LIBRARY
done: prbody/8089a-fix 71b460bd69 (2026-12-23T12:24:50Z)
