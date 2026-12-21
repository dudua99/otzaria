claimed: 2026-12-21T23:23:12Z worker 99-U8
item: lib7989 research — Tiferet Yisrael Yachin letters Ohalot 7:1-2
instructions: FIX.md + notes/lib7989.md
wip: wip/fix-lib7989 (none yet)
next: query v44 DB, clone SeforimLibrary generator
heartbeat: 2026-12-21T23:25:31Z 99-U8 — CAUSE found in v44: Mishna 7:1 links 15/anchors 13 (ג 'אפי' הן עשר' truncated-token vs defective אפלו fails; ד 'טמאות' then requireUnique, 2 occurrences → skipped); 7:2 links 18/anchors 16: טז 'באהלין' (text כאהלין) FUZZY-matched later 'באהל' at 116, so יז/יח (earlier in line) not found. Generator: SeforimLibrary generator/common .../anchors/DibburMatcher.kt matchInOrder/findCandidate/uniqueTypo. Scope: 3000/31392 Yachin links unanchored (2006 mishnayot). next: try generator test build, patch.
done: prbody/lib7989-fix 0cdbaf32e (NOT READY LIBRARY: patch for SeforimLibrary DibburMatcher.kt, tests via kotlinc 3/3, global +92/-10/4 moved) 2026-12-21T23:35:25Z 99-U8
